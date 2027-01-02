package app.sensibo.morphe.schedule;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;
import java.time.Instant;
import java.time.LocalTime;
import java.time.ZoneId;
import java.time.DayOfWeek;
import java.util.Locale;

/** Accept a detail object or exactly one matching entry from a pod-scoped list. */
public final class ScheduleResponse {
    private ScheduleResponse() {}
    public enum Problem { RESULT, ID, OWNER, ENABLED, TARGET, ZONE, DAYS, NEXT }
    public static final class Invalid extends IllegalArgumentException {
        public final Problem problem;
        public Invalid(Problem p) { super(p.name()); problem=p; }
    }

    public static ScheduleRule.Snapshot parse(JSONObject envelope,String device,String id,Instant now)
            throws JSONException {
        Object result=envelope.opt("result");
        if(result instanceof JSONObject obj) {
            if(obj.has("schedule")) result=obj.opt("schedule");
            else if(obj.has("schedules")) result=obj.opt("schedules");
        }
        JSONObject row=null;
        if(result instanceof JSONArray rows) {
            for(int i=0;i<rows.length();i++) {
                JSONObject item=rows.optJSONObject(i);
                if(item==null || !id.equals(item.opt("id"))) continue;
                if(row!=null) throw new Invalid(Problem.ID);
                row=item;
            }
        } else if(result instanceof JSONObject item) row=item;
        else throw new Invalid(Problem.RESULT);
        if(row==null || !id.equals(row.opt("id"))) throw new Invalid(Problem.ID);
        if(!device.equals(row.opt("podUid"))) throw new Invalid(Problem.OWNER);
        if(!(row.opt("isEnabled") instanceof Boolean enabled)) throw new Invalid(Problem.ENABLED);
        if(!(row.opt("targetTimeLocal") instanceof String target)) throw new Invalid(Problem.TARGET);
        try { LocalTime.parse(target); } catch(RuntimeException invalid) {throw new Invalid(Problem.TARGET);}
        if(!(row.opt("timezone") instanceof String zone)) throw new Invalid(Problem.ZONE);
        try { ZoneId.of(zone); } catch(RuntimeException invalid) {throw new Invalid(Problem.ZONE);}
        JSONArray days=row.optJSONArray("recurringDays");
        if(days==null) days=row.optJSONArray("recurOnDaysOfWeek");
        if(days==null || days.length()>7) throw new Invalid(Problem.DAYS);
        var repeat=new java.util.ArrayList<String>();
        for(int i=0;i<days.length();i++) {
            if(!(days.opt(i) instanceof String day)) throw new Invalid(Problem.DAYS);
            try { DayOfWeek.valueOf(day.toUpperCase(Locale.ROOT)); repeat.add(day); }
            catch(RuntimeException invalid) {throw new Invalid(Problem.DAYS);}
        }
        // A disabled row's old timestamp cannot authorize any action.
        if(!enabled) return new ScheduleRule.Snapshot(device,id,false,LocalTime.parse(target),ZoneId.of(zone),
                repeat,null);
        try { return ScheduleRule.Snapshot.parse(device,id,row,now); }
        catch(RuntimeException invalid) {throw new Invalid(Problem.NEXT);}
    }
}
