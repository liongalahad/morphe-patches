package app.sensibo.morphe.key;

import android.app.Activity;
import android.content.Context;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemClock;
import android.widget.Toast;
import java.util.HashMap;
import java.util.UUID;
import java.time.Instant;
import java.time.ZoneId;
import app.sensibo.morphe.schedule.LocalRow;
import app.sensibo.morphe.schedule.EnableConfirmation;
import app.sensibo.morphe.schedule.PendingSaves;
import java.util.LinkedHashMap;
import java.util.Map;
import app.sensibo.morphe.schedule.ScheduleDraft;
import app.sensibo.morphe.schedule.SchedulePreferences;
import app.sensibo.morphe.schedule.ScheduleRule;

/** JNI-facing adapter for the existing Schedule editor. Never saves an AC action itself. */
public final class ScheduleEditor {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    // JNI detaches transient Java Thread instances between the two calls.
    // The native thread ID lasts across that pair.
    private static final Map<Integer, DeviceBinding> devices = new LinkedHashMap<>();
    private record DeviceBinding(String id, long time) {}
    private static Context context;
    private static SchedulePreferences saved;
    private static ScheduleExecutor executor;
    private static ScheduleDraft draft;
    private static String boundDevice;
    private static String boundId;
    private static boolean pending;
    private static ScheduleRule.Action initialAction;
    private static final PendingSaves saving = new PendingSaves();

    private ScheduleEditor() {}

    public static synchronized void attach(Activity owner) {
        if (context == null) {
            context = owner.getApplicationContext();
            saved = new SchedulePreferences(context);
            executor = new ScheduleExecutor(context, saved);
            ScheduleAlarms.restore(context,false);
            for (ScheduleRule r:saved.all()) executor.refresh(r.deviceId(),r.scheduleId());
        }
    }

    public static synchronized boolean setting(String value, int operation) {
        int thread = Process.myTid();
        long now = SystemClock.elapsedRealtime();
        if (operation == 10) {
            devices.remove(thread);
            if (context == null) return false;
            if (devices.size() >= 16) devices.remove(devices.keySet().iterator().next());
            devices.put(thread, new DeviceBinding(value, now));
            return true;
        }
        DeviceBinding binding = devices.remove(thread);
        if (context == null || binding == null || now - binding.time() > 5000) return false;
        String pod = binding.id();
        try {
            if (operation == 11 || !pod.equals(boundDevice) || !value.equals(boundId)) {
                boundDevice = pod;
                boundId = value;
                draft = "new".equals(value)
                        ? new ScheduleDraft(pod, null, saved) : new ScheduleDraft(pod, value, saved);
                LocalRow local=ScheduleAlarms.get(context,pod,value);
                if(local!=null) draft.choose(local.on()?ScheduleRule.Action.TURN_ON:ScheduleRule.Action.TURN_OFF);
                pending = draft.checked();
                initialAction=draft.action();
                Telemetry.log(LogEvent.SCHEDULE_LOADED, pod, value);
            }
            switch (operation) {
                case 11:
                    Telemetry.log(LogEvent.SCHEDULE_OPEN, pod, value);
                    return false; // Open editor. Start a fresh local draft.
                case 12:
                    return pending;
                case 13:
                    Telemetry.log(LogEvent.SCHEDULE_UNTICK, pod, value);
                    pending = false;
                    draft.choose(ScheduleRule.Action.USE_EXISTING);
                    return true;
                case 14:
                    if (!requireAction(pod, value)) return false;
                    pending = true;
                    Telemetry.log(LogEvent.SCHEDULE_TICK, pod, value);
                    return true;
                case 15:
                    if (pending && requireAction(pod, value)) {
                        draft.choose(ScheduleRule.Action.TURN_OFF);
                        Telemetry.log(LogEvent.SCHEDULE_OFF, pod, value);
                    }
                    return pending;
                case 16:
                    if (pending && requireAction(pod, value)) {
                        draft.choose(ScheduleRule.Action.TURN_ON);
                        Telemetry.log(LogEvent.SCHEDULE_ON, pod, value);
                    }
                    return pending;
                case 17:
                    return pending && draft.action() == ScheduleRule.Action.TURN_ON;
                case 18:
                    return pending && draft.action() == ScheduleRule.Action.TURN_OFF;
                case 19:
                    return pending && !draft.checked();
                case 21:
                    if (!"new".equals(value)) {
                        saved.delete(pod, value);
                        Telemetry.log(LogEvent.SCHEDULE_DELETED, pod, value);
                        executor.refresh(pod, value);
                    }
                    draft = null;
                    boundDevice = null;
                    boundId = null;
                    pending = false;
                    return true;
                case 22:
                    if (pending) {
                        draft.choose(ScheduleRule.Action.USE_EXISTING);
                        Telemetry.log(LogEvent.SCHEDULE_UNSET, pod, value);
                    }
                    return pending;
                case 24:
                case 25:
                    if (pending && !requireAction(pod, value)) return true;
                    if (pending && !draft.checked()) {
                        Telemetry.log(LogEvent.SCHEDULE_NO_CHOICE, pod, value);
                        feedback("Choose Climate React On or Off before saving.");
                        return true;
                    }
                    if (saving.busy(pod + ":" + value,now)) {
                        feedback("Wait for the previous schedule save to finish.");
                        return true;
                    }
                    return false;
                default:
                    return false;
            }
        } catch (RuntimeException failed) {
            Telemetry.log(LogEvent.SCHEDULE_EDITOR_FAILED, pod, value);
            feedback("Local Climate React setting could not be updated.");
            return false;
        }
    }

    private static final Map<String,LocalRow> converting=new HashMap<>();
    private static final String[] OK={"1"}, STOP={"2"}, DELETE={"3"}, CREATE={"4"};
    private static final String[] STOCK={"0"};
    // Back comparison uses 1 = clean, 3 = changed, other = stock equality.
    private static final String[] CLEAN=OK, CHANGED=DELETE;

    // Only the active editor's explicit selection can create an alarm. A list read never saves.
    public static synchronized String[] route(int op,String pod,String id,String text,int minute,int days) {
        if(op>=30 && op<=33) {
            try {return Geo.route(op,pod,id,minute==1)?OK:STOP;}
            catch(RuntimeException ignored){Telemetry.log(LogEvent.GEO_SKIPPED);return STOP;}
        }
        if(context==null) return STOP;
        try {
            new ScheduleRule(pod,id,ScheduleRule.Action.USE_EXISTING);
            String key=pod+":"+id;
            boolean local=id.matches("mr_[0-9a-f]{24}");
            switch(op) {
                case 1: return ScheduleAlarms.list(context,pod);
                case 19:
                case 20: {
                    if(!local) return STOCK;
                    LocalRow row=ScheduleAlarms.get(context,pod,id);
                    if(row==null || draft==null || !pod.equals(boundDevice) || !id.equals(boundId)) return STOP;
                    if(row.enabled()) return STOCK;
                    if(days<0) {
                        feedback("Select an AC power state and a valid time before saving.");
                        return STOP;
                    }
                    if(op==19) return CREATE;
                    return EnableConfirmation.labels(days,draft.action());
                }
                case 2: { // Save, after the stock eligibility and key checks.
                    if(saving.busy(key,SystemClock.elapsedRealtime())) {
                        feedback("Wait for the previous schedule save to finish.");
                        return STOP;
                    }
                    if(!pod.equals(boundDevice)||!id.equals(boundId)||draft==null) return STOP;
                    if(minute==-1 || minute<=-10) { // AC enabled
                        if(!local) return STOCK;
                        LocalRow original=ScheduleAlarms.get(context,pod,id);
                        if(original==null || days==-4 ||
                                (!original.enabled() && !EnableConfirmation.approved(minute,draft.action()))) {
                            Telemetry.log(LogEvent.SCHEDULE_CONVERSION_BLOCKED,pod,id);
                            feedback(original!=null && !original.enabled()
                                    ? "Schedule changed. Review the settings and save again."
                                    : "Select an AC power state before converting this schedule.");
                            return STOP;
                        }
                        return CREATE;
                    }
                    if(!pending || !draft.checked()) return local?STOP:STOCK;
                    if(days==-3) {
                        feedback("Could not confirm whether this schedule is enabled. Reopen Schedules and try again.");
                        return STOP;
                    }
                    if(days==-2) {
                        feedback("Keep AC selected to retain other Sensibo actions.");
                        return STOP;
                    }
                    if(minute<0 || days<0) throw new IllegalArgumentException();
                    LocalRow old=local?ScheduleAlarms.get(context,pod,id):null;
                    if(local && old==null) return STOP;
                    boolean enabled=old!=null?old.enabled():(days&128)==0;
                    days&=127;
                    String target=local?id:"mr_"+UUID.randomUUID().toString().replace("-","").substring(0,24);
                    String zone=old!=null?old.zone():ZoneId.systemDefault().getId();
                    LocalRow row=new LocalRow(pod,target,text==null?"":text,minute,days,
                            draft.action()==ScheduleRule.Action.TURN_ON,enabled,zone,
                            LocalRow.next(minute,days,zone,Instant.now()));
                    if(!local && !"new".equals(id)) {
                        converting.put(key,row);
                        return DELETE;
                    }
                    ScheduleAlarms.put(context,row);
                    Telemetry.log(LogEvent.SCHEDULE_SAVED,pod,target);
                    if(old==null && row.enabled()) AlarmPrompt.forActivation().run();
                    return OK;
                }
                case 3:
                    converting.remove(key);
                    if(!local) return STOCK;
                    ScheduleAlarms.remove(context,pod,id);
                    Telemetry.log(LogEvent.SCHEDULE_DELETED,pod,id);
                    return OK;
                case 4: {
                    LocalRow row=ScheduleAlarms.get(context,pod,id);
                    if(row==null) return STOP;
                    if (minute != 0 && !row.enabled() && !ApiKeyRequirement.require(context)) return STOP;
                    ScheduleAlarms.put(context,row.enabled(minute!=0,Instant.now()));
                    Telemetry.log(LogEvent.SCHEDULE_SAVED,pod,id);
                    if(!row.enabled() && minute!=0) AlarmPrompt.forActivation().run();
                    return OK;
                }
                case 5: { // Successful cloud delete, including an explicit AC -> local conversion.
                    LocalRow row=converting.remove(key);
                    if(row!=null) ScheduleAlarms.put(context,row);
                    saved.delete(pod,id);
                    ScheduleAlarms.cancel(context,pod,id);
                    Telemetry.log(LogEvent.SCHEDULE_DELETED,pod,id);
                    if(row!=null && row.enabled()) AlarmPrompt.forActivation().run();
                    return OK;
                }
                case 14: {
                    if(!pod.equals(boundDevice)||!id.equals(boundId)||draft==null) return STOP;
                    boolean changed=draft.action()!=initialAction ||
                            pending!=(initialAction!=ScheduleRule.Action.USE_EXISTING);
                    if(!local) return changed?CHANGED:STOCK;
                    LocalRow row=ScheduleAlarms.get(context,pod,id);
                    if(row==null) return STOCK;
                    return !changed && row.matchesEditor(text,minute,days) ? CLEAN : CHANGED;
                }
                case 16: { // Called synchronously before the first await in stock Save.
                    if(!pod.equals(boundDevice)||!id.equals(boundId)||draft==null) return STOCK;
                    boolean create=local || "new".equals(id);
                    if(create && !local && !draft.checked()) return STOCK;
                    int token=saving.start(key,draft.action(),create,text,days,SystemClock.elapsedRealtime());
                    if(token==0) return STOCK;
                    Telemetry.log(LogEvent.SCHEDULE_SAVE,pod,id);
                    MAIN.postDelayed(() -> {
                        synchronized(ScheduleEditor.class) {
                            if(saving.cancel(key,token)) {
                                Telemetry.log(LogEvent.SCHEDULE_SAVE_FAILED,pod,id);
                                feedback("Schedule confirmation timed out. Check Climate React.");
                            }
                        }
                    },PendingSaves.TIMEOUT);
                    return new String[]{Integer.toString(token)};
                }
                case 17:
                    if(saving.cancel(key,minute)) {
                        Telemetry.log(LogEvent.SCHEDULE_SAVE_FAILED,pod,id);
                        feedback("Schedule confirmation failed. Check Climate React.");
                    }
                    return STOCK;
                case 18: {
                    PendingSaves.Request request=saving.find(key,minute,SystemClock.elapsedRealtime());
                    return request!=null && request.sameEditor(text,days)?OK:STOCK;
                }
                case 15:
                case 6: {
                    // For callbacks, minute carries the original closure's save token.
                    long now=SystemClock.elapsedRealtime();
                    PendingSaves.Request request=saving.find(key,minute,now);
                    if(request==null || request.waiting()!=(op==15)) return STOCK;
                    ScheduleRule.Action action=request.action;
                    if(op==6 && request.create) {
                        if(saving.await(key,minute,text,now)) Telemetry.log(LogEvent.SCHEDULE_WAIT_ID,pod,id);
                        return STOCK;
                    }
                    if(op==15) {
                        if(!saving.finish(key,minute,text,now) ||
                                (local && ScheduleAlarms.get(context,pod,id)==null)) {
                            Telemetry.log(LogEvent.refreshFailure(days),pod,id);
                            feedback("AC saved. Sensibo did not confirm the new ID. Check Climate React.");
                            Telemetry.log(LogEvent.SCHEDULE_SAVE_FAILED,pod,id);
                            return STOP;
                        }
                    } else {
                        saving.cancel(key,minute);
                        if(text!=null && !text.equals(id)) {
                            Telemetry.log(LogEvent.SCHEDULE_SAVE_FAILED,pod,id);
                            feedback("Sensibo returned a different schedule ID. Check Climate React.");
                            return STOP;
                        }
                        text=id;
                    }
                    Telemetry.log(op==15?LogEvent.SCHEDULE_REFRESH_ID:LogEvent.SCHEDULE_CONFIRMED,pod,text);
                    ScheduleRule rule=new ScheduleRule(pod,text,action);
                    boolean added=action!=ScheduleRule.Action.USE_EXISTING &&
                            (request.create || saved.load(pod,text)==ScheduleRule.Action.USE_EXISTING);
                    saved.save(rule);
                    if(local) ScheduleAlarms.remove(context,pod,id);
                    Telemetry.log(LogEvent.SCHEDULE_SAVED,pod,text);
                    if(added) executor.activate(pod,text);
                    else executor.refresh(pod,text);
                    return OK;
                }
                case 7: {
                    ScheduleRule.Action a=saved.load(pod,id);
                    return a==ScheduleRule.Action.USE_EXISTING?STOCK:a==ScheduleRule.Action.TURN_ON?OK:STOP;
                }
                case 26: // Before enabling a stock schedule with a locally linked action.
                    if ("new".equals(id)) return STOP;
                    if (minute != 0 && saved.load(pod,id) != ScheduleRule.Action.USE_EXISTING
                            && !ApiKeyRequirement.require(context)) return STOP;
                    return STOCK;
                case 8: // Stock enabled state changed.
                    if(saved.load(pod,id)!=ScheduleRule.Action.USE_EXISTING) {
                        if(minute==0) ScheduleAlarms.cancel(context,pod,id);
                        else executor.activate(pod,id);
                    }
                    return OK;
                case 9: converting.remove(key); return STOP;
                case 13: // List and TalkBack require exact device + local row ownership.
                    if(local) return ScheduleAlarms.get(context,pod,id)!=null ? OK : STOCK;
                    return saved.load(pod,id)!=ScheduleRule.Action.USE_EXISTING ? OK : STOCK;
                case 10: { // Local → AC. Recheck at the stock request boundary.
                    LocalRow row=local?ScheduleAlarms.get(context,pod,id):null;
                    // Only a validated Save reaches this synchronous serializer.
                    // A disabled source has just received explicit consent.
                    return row!=null?OK:STOP;
                }
                default: return STOP;
            }
        } catch(Exception ex) {
            Telemetry.log(LogEvent.SCHEDULE_EDITOR_FAILED,pod,id);
            if(op==26) return STOP;
            if(op!=1 && op!=7) feedback("Could not update the Climate React schedule.");
            return STOP;
        }
    }

    private static boolean requireAction(String pod, String id) {
        if (ApiKeyRequirement.require(context)) return true;
        pending = false;
        draft.choose(ScheduleRule.Action.USE_EXISTING);
        LocalRow local = ScheduleAlarms.get(context, pod, id);
        if (local != null && local.enabled()) {
            try {
                ScheduleAlarms.put(context, local.enabled(false, Instant.now()));
            } catch (Exception failed) {
                feedback("Could not disable this phone schedule.");
            }
        }
        if (saved.load(pod, id) != ScheduleRule.Action.USE_EXISTING) {
            saved.delete(pod, id);
            ScheduleAlarms.cancel(context, pod, id);
        }
        initialAction = ScheduleRule.Action.USE_EXISTING;
        Telemetry.log(LogEvent.SCHEDULE_NO_KEY, pod, id);
        return false;
    }

    private static void feedback(String message) {
        Context app = context;
        MAIN.post(() -> Toast.makeText(app, message, Toast.LENGTH_SHORT).show());
    }
}
