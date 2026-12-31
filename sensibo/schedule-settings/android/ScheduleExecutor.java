package app.sensibo.morphe.key;

import android.content.Context;
import app.sensibo.morphe.schedule.*;
import java.time.*;

final class ScheduleExecutor {
    private final Context context;
    private final SchedulePreferences settings;
    ScheduleExecutor(Context c,SchedulePreferences saved) { context=c; settings=saved; }
    void refresh(String device,String id) {
        ScheduleAlarms.WORK.execute(()->plan(device,id));
    }
    void activate(String device,String id) {
        Runnable prompt=AlarmPrompt.forActivation();
        ScheduleAlarms.WORK.execute(()->plan(device,id,prompt));
    }
    void plan(String device,String id) {
        plan(device,id,null);
    }
    private void plan(String device,String id,Runnable prompt) {
        ScheduleRule rule=settings.rule(device,id);
        if(rule.action()==ScheduleRule.Action.USE_EXISTING) {
            ScheduleAlarms.cancel(context,device,id); return;
        }
        String key=device+":"+id;
        Object ticket=ScheduleAlarms.beginPlan(key);
        try {
            var snapshot=new ScheduleTransport(context).readSchedule(device,id);
            Instant now=Instant.now(),due=snapshot.nextTime();
            synchronized(ScheduleAlarms.class) {
                if(!ScheduleAlarms.currentPlan(key,ticket) || !rule.equals(settings.rule(device,id))) return;
                if(!snapshot.enabled() || due==null) {
                    ScheduleAlarms.cancel(context,device,id);
                    Telemetry.log(LogEvent.SCHEDULE_INACTIVE,device,id); return;
                }
                if(!due.isAfter(now) || due.isAfter(now.plus(Duration.ofDays(8)))) {
                    Telemetry.log(LogEvent.SCHEDULE_OUT_OF_RANGE,device,id);
                    ScheduleAlarms.retryPlan(context,device,id); return;
                }
                boolean newlyArmed=prompt!=null && !ScheduleAlarms.hasCloudAlarm(context,key);
                ScheduleAlarms.cloud(context,snapshot);
                Telemetry.log(LogEvent.SCHEDULE_WAIT,device,id);
                if(newlyArmed) prompt.run();
            }
        } catch(Exception ignored) {
            synchronized(ScheduleAlarms.class) {
                if(!ScheduleAlarms.currentPlan(key,ticket) || !rule.equals(settings.rule(device,id))) return;
                Telemetry.log(LogEvent.SCHEDULE_LOOKUP_FAILED,device,id);
                ScheduleAlarms.retryPlan(context,device,id);
            }
        } finally {
            ScheduleAlarms.endPlan(key,ticket);
        }
    }
}
