package app.sensibo.morphe.schedule;

import java.time.*;
import java.util.Locale;
import org.json.*;

/** A phone-owned schedule. No AC state or cloud schedule identifier is stored here. */
public record LocalRow(String device, String id, String name, int minute, int days,
                       boolean on, boolean enabled, String zone, long due) {
    public LocalRow {
        new ScheduleRule(device, id, ScheduleRule.Action.USE_EXISTING);
        if (!id.matches("mr_[0-9a-f]{24}") || name == null || name.length()>256 ||
                minute<0 || minute>=1440 || days<0 || days>127 || due<=0)
            throw new IllegalArgumentException("Invalid phone schedule");
        ZoneId.of(zone);
    }
    public static long next(int minute, int days, String zone, Instant after) {
        ZoneId z = ZoneId.of(zone);
        LocalDate today = after.atZone(z).toLocalDate();
        for(int i=0;i<=7;i++) {
            LocalDate date = today.plusDays(i);
            if (days != 0 && (days & (1 << (date.getDayOfWeek().getValue()-1)))==0) continue;
            Instant when = date.atTime(minute/60,minute%60).atZone(z).toInstant();
            if (when.isAfter(after)) return when.toEpochMilli();
        }
        throw new IllegalArgumentException("Invalid recurrence");
    }
    public boolean matchesEditor(String draftName,int draftMinute,int draftDays) {
        return name.equals(draftName==null?"":draftName) && minute==draftMinute && days==draftDays;
    }
    public LocalRow enabled(boolean active, Instant now) {
        return new LocalRow(device,id,name,minute,days,on,active,zone,
                active ? next(minute,days,zone,now) : due);
    }
    public LocalRow afterFire(Instant now) { return enabled(days!=0,now); }
    public String[] fields() {
        return new String[]{id,name,String.format(Locale.ROOT,"%02d:%02d",minute/60,minute%60),
                Integer.toString(days),zone, enabled?"1":"0",on?"1":"0"};
    }
    public String encode() throws JSONException {
        return new JSONArray().put(device).put(id).put(name).put(minute).put(days)
                .put(on).put(enabled).put(zone).put(due).toString();
    }
    public static LocalRow decode(String raw) throws JSONException {
        JSONArray a = new JSONArray(raw);
        return new LocalRow(a.getString(0),a.getString(1),a.getString(2),a.getInt(3),a.getInt(4),
                a.getBoolean(5),a.getBoolean(6),a.getString(7),a.getLong(8));
    }
}
