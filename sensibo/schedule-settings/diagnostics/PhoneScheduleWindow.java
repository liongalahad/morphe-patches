package app.sensibo.morphe.key;

import java.time.Instant;
import java.time.ZoneId;
import org.json.JSONObject;

final class PhoneScheduleWindow {
    private PhoneScheduleWindow() {}

    static boolean matches(JSONObject rule, String device, Instant due, ZoneId timezone) {
        if (!device.equals(rule.optString("id"))) return false;
        int days = rule.optInt("days", -1);
        if (days == 0) {
            long legacy = rule.optLong("due", -1);
            // A claimed one-off alarm is already marked inactive. The old alarm's
            // occurrence still takes precedence within this minute.
            return legacy > 0 && legacy / 60_000 == due.toEpochMilli() / 60_000;
        }
        if (days < 1 || days > 127 || !rule.optBoolean("active")) return false;
        var locally = due.atZone(timezone);
        int weekday = 1 << (locally.getDayOfWeek().getValue() - 1);
        int minute = locally.getHour() * 60 + locally.getMinute();
        return (days & weekday) != 0 && minute == rule.optInt("minute", -1);
    }
}
