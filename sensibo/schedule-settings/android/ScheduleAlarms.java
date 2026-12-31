package app.sensibo.morphe.key;

import android.app.*;
import android.content.*;
import android.os.PowerManager;
import app.sensibo.morphe.schedule.*;
import java.time.*;
import java.util.*;
import java.util.concurrent.*;
import org.json.*;

/** Independent immutable alarm identities share the existing manifest receiver only. */
public final class ScheduleAlarms {
    static final String FIRE="app.sensibo.morphe.SCHEDULE_V2";
    static final String PREFIX="mr_";
    static final ExecutorService WORK=Executors.newSingleThreadExecutor();
    private static SharedPreferences db(Context c) {
        return c.getSharedPreferences("morphe_editor_alarms",0);
    }
    private static PendingIntent intent(Context c,String id) {
        return PendingIntent.getBroadcast(c,0,new Intent(FIRE).setClassName(c,
                "app.sensibo.morphe.key.ReactAlarm").setIdentifier(id),
                PendingIntent.FLAG_IMMUTABLE|PendingIntent.FLAG_UPDATE_CURRENT);
    }
    static void alarm(Context c,String id,long due) {
        AlarmManager m=c.getSystemService(AlarmManager.class);
        PendingIntent pi=intent(c,id);
        if (due<=0) {m.cancel(pi); return;}
        try {
            if(m.canScheduleExactAlarms()) {m.setExactAndAllowWhileIdle(AlarmManager.RTC_WAKEUP,due,pi); return;}
        } catch(SecurityException denied) { /* Fall back to inexact alarms. */ }
        m.setAndAllowWhileIdle(AlarmManager.RTC_WAKEUP,due,pi);
    }
    static synchronized LocalRow get(Context c,String device,String id) {
        try {
            LocalRow r=LocalRow.decode(db(c).getString(id,""));
            if(id.equals(r.id()) && device.equals(r.device())) return r;
        } catch(Exception bad) {}
        return null;
    }
    static synchronized String[] list(Context c,String device) {
        List<String> out=new ArrayList<>();
        for(String key:new TreeSet<>(db(c).getAll().keySet())) {
            if(!key.startsWith(PREFIX)) continue;
            LocalRow row=get(c,device,key);
            if(row!=null) Collections.addAll(out,row.fields());
        }
        return out.toArray(new String[0]);
    }
    static synchronized void put(Context c,LocalRow r) throws Exception {
        SharedPreferences p=db(c);
        String old=p.getString(r.id(),null);
        if(!p.edit().putString(r.id(),r.encode()).commit()) throw new IllegalStateException();
        try {alarm(c,r.id(),r.enabled()?r.due():0);}
        catch(RuntimeException ex) {
            p.edit().putString(r.id(),old).commit();
            throw ex;
        }
    }
    static synchronized void remove(Context c,String pod,String id) {
        if(get(c,pod,id)==null || !db(c).edit().remove(id).commit()) throw new IllegalStateException();
        alarm(c,id,0);
    }
    private static synchronized LocalRow take(Context c,String id) throws Exception {
        String raw=db(c).getString(id,null);
        if(raw==null) return null;
        LocalRow r=LocalRow.decode(raw);
        Instant now=Instant.now();
        if(!id.equals(r.id()) || !r.enabled()) return null;
        if(now.toEpochMilli()<r.due()) {alarm(c,id,r.due()); return null;}
        put(c,r.afterFire(now));
        return now.toEpochMilli()-r.due()<=900000 ? r : null;
    }
    static synchronized void restore(Context c,boolean clockChanged) {
        for(var entry:db(c).getAll().entrySet()) {
            if(!entry.getKey().startsWith(PREFIX)) continue;
            try {
                LocalRow r=LocalRow.decode((String)entry.getValue());
                if(!r.enabled() || !r.id().equals(entry.getKey())) continue;
                if(clockChanged && r.days()!=0) put(c,r.enabled(true,Instant.now()));
                else alarm(c,r.id(),r.due());
            } catch(Exception failed) {Telemetry.log(LogEvent.SCHEDULE_EDITOR_FAILED);}
        }
    }
    // A disable/delete may race a GET already running on WORK. Its result
    // must not rearm either the occurrence or the separate planning alarm.
    private static final Map<String,Object> planning=new HashMap<>();
    static synchronized Object beginPlan(String key) {
        Object ticket=new Object();
        planning.put(key,ticket);
        return ticket;
    }
    static synchronized boolean currentPlan(String key,Object ticket) {
        return planning.get(key)==ticket;
    }
    static synchronized void endPlan(String key,Object ticket) {
        planning.remove(key,ticket);
    }
    static synchronized boolean hasCloudAlarm(Context c,String key) {
        return db(c).contains(key);
    }
    static synchronized void cloud(Context c,ScheduleRule.Snapshot s) throws Exception {
        String id=s.deviceId()+":"+s.scheduleId();
        JSONArray days=new JSONArray();
        for(String d:s.repeatDays()) days.put(d);
        String data=new JSONArray().put(s.target().toString()).put(s.timezone().getId())
                .put(days).put(s.nextTime().toEpochMilli()).toString();
        if(!db(c).edit().putString(id,data).commit()) throw new IllegalStateException();
        alarm(c,id,s.nextTime().toEpochMilli());
        cancelPlan(c,id);
    }
    static synchronized void cancel(Context c,String device,String id) {
        String k=device+":"+id;
        planning.remove(k);
        db(c).edit().remove(k).apply();
        alarm(c,k,0);
        cancelPlan(c,k);
    }
    private static void cancelPlan(Context c,String id) {
        String key="plan:"+id;
        db(c).edit().remove(key).apply();
        alarm(c,key,0);
    }
    static synchronized void retryPlan(Context c,String pod,String id) {
        String key="plan:"+pod+":"+id;
        long due=System.currentTimeMillis()+300_000;
        db(c).edit().putLong(key,due).apply();
        alarm(c,key,due);
    }
    private static synchronized boolean takePlan(Context c,String key) {
        var prefs=db(c);
        long due=prefs.getLong(key,0);
        if(due>System.currentTimeMillis()) {
            alarm(c,key,due);
            return false;
        }
        prefs.edit().remove(key).apply();
        return true;
    }
    private static void run(Context c,String id) throws Exception {
        ScheduleTransport transport=new ScheduleTransport(c);
        if(id.startsWith(PREFIX) && !id.contains(":")) {
            LocalRow r=take(c,id);
            if(r==null) return;
            if(LegacySchedules.conflicts(c,r.device(),Instant.ofEpochMilli(r.due()))) {
                Telemetry.log(LogEvent.SCHEDULE_LEGACY_CONFLICT,r.device(),id); return;
            }
            transport.putClimateReactEnabled(r.device(),r.on());
            return;
        }
        String[] k=id.split(":",-1);
        if(k.length==3 && "plan".equals(k[0])) {
            if(takePlan(c,id)) new ScheduleExecutor(c,new SchedulePreferences(c)).plan(k[1],k[2]);
            return;
        }
        if(k.length!=2) return;
        SchedulePreferences prefs=new SchedulePreferences(c);
        ScheduleRule rule=prefs.rule(k[0],k[1]);
        if(rule.action()==ScheduleRule.Action.USE_EXISTING) return;
        String raw=db(c).getString(id,null);
        if(raw==null) return;
        JSONArray a=new JSONArray(raw);
        ArrayList<String> days=new ArrayList<>();
        JSONArray saved=a.getJSONArray(2);
        for(int i=0;i<saved.length();i++) days.add(saved.getString(i));
        Instant due=Instant.ofEpochMilli(a.getLong(3));
        if(Instant.now().isBefore(due)) { alarm(c,id,due.toEpochMilli()); return; }
        var planned=new ScheduleRule.Snapshot(k[0],k[1],true,LocalTime.parse(a.getString(0)),
                ZoneId.of(a.getString(1)),days,due);
        try {
            if(!LegacySchedules.conflicts(c,k[0],due))
                new OccurrenceRunner(transport,prefs,Clock.systemUTC()).run(new ScheduleRule.Occurrence(rule,planned));
        } finally {
            // Never retry a PUT. Re-read only to plan the next distinct occurrence.
            new ScheduleExecutor(c,prefs).plan(k[0],k[1]);
        }
    }
    private static final java.util.function.Consumer<Context> PERMISSION_REPAIR=ScheduleAlarms::upgradeAlarms;

    public static void observePermissions(Context owner) {
        AlarmPermissions.observe(owner,PERMISSION_REPAIR);
    }

    // Reapply the current permission mode to future alarms, retaining each
    // trigger and immutable identity. This path never executes commands.
    static void upgradeAlarms(Context c) {
        refreshFuture(c);
        synchronized(ReactAlarm.class) {
            for(JSONObject legacy:ReactAlarm.list(c)) {
                try {
                    if(legacy.getBoolean("active") && legacy.getLong("due")>System.currentTimeMillis())
                        ReactAlarm.arm(c,legacy,false);
                } catch(Exception invalid) {Telemetry.log(LogEvent.SCHEDULE_EDITOR_FAILED);}
            }
        }
    }

    private static synchronized void refreshFuture(Context c) {
        SchedulePreferences saved=new SchedulePreferences(c);
        for(var entry:db(c).getAll().entrySet()) {
            try {
                String key=entry.getKey();
                String[] parts=key.split(":",-1);
                long due;
                if(key.startsWith(PREFIX) && parts.length==1) {
                    LocalRow row=LocalRow.decode((String)entry.getValue());
                    if(!key.equals(row.id()) || !row.enabled()) continue;
                    due=row.due();
                } else if(parts.length==2 && saved.load(parts[0],parts[1])!=ScheduleRule.Action.USE_EXISTING) {
                    due=new JSONArray((String)entry.getValue()).getLong(3);
                } else if(parts.length==3 && "plan".equals(parts[0])
                        && saved.load(parts[1],parts[2])!=ScheduleRule.Action.USE_EXISTING) {
                    due=(Long)entry.getValue();
                } else continue;
                if(due>System.currentTimeMillis()) alarm(c,key,due);
            } catch(Exception invalid) {Telemetry.log(LogEvent.SCHEDULE_EDITOR_FAILED);}
        }
    }
    public static boolean receive(BroadcastReceiver receiver,Context owner,Intent intent) {
        if(intent==null) return false;
        Context c=owner.getApplicationContext();
        String action=intent.getAction();
        boolean ours=FIRE.equals(action);
        if(!ours) {
            if(AlarmManager.ACTION_SCHEDULE_EXACT_ALARM_PERMISSION_STATE_CHANGED.equals(action)) {
                BroadcastReceiver.PendingResult done=receiver.goAsync();
                WORK.execute(()->{
                    try {upgradeAlarms(c);}
                    finally {done.finish();}
                });
                return true;
            }
            if(Intent.ACTION_BOOT_COMPLETED.equals(action)||Intent.ACTION_MY_PACKAGE_REPLACED.equals(action)
                    ||Intent.ACTION_TIME_CHANGED.equals(action)||Intent.ACTION_TIMEZONE_CHANGED.equals(action)) {
                Telemetry.attach(c);
                restore(c,Intent.ACTION_TIME_CHANGED.equals(action)||Intent.ACTION_TIMEZONE_CHANGED.equals(action));
                for(ScheduleRule r:new SchedulePreferences(c).all()) {
                    String id=r.deviceId()+":"+r.scheduleId();
                    try {alarm(c,id,new JSONArray(db(c).getString(id,"")).getLong(3));}
                    catch(Exception ignored) {new ScheduleExecutor(c,new SchedulePreferences(c)).refresh(r.deviceId(),r.scheduleId());}
                }
            }
            return false;
        }
        String id=intent.getIdentifier();
        if(id==null) return true;
        Telemetry.attach(c);
        BroadcastReceiver.PendingResult done=receiver.goAsync();
        PowerManager.WakeLock lock=c.getSystemService(PowerManager.class)
                .newWakeLock(PowerManager.PARTIAL_WAKE_LOCK,"Morphe:ScheduleEditor");
        try { lock.acquire(25000); } catch(SecurityException ignored) {}
        WORK.execute(()->{
            try {run(c,id);}
            catch(Exception failed) {Telemetry.log(LogEvent.SCHEDULE_PUT_FAILED);}
            finally {if(lock.isHeld()) lock.release(); done.finish();}
        });
        return true;
    }
}
