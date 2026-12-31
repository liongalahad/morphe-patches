package app.sensibo.morphe.key;

import android.content.Context;
import java.time.Instant;
import java.time.ZoneId;
import org.json.JSONException;
import org.json.JSONObject;

/** Kept separate from the stock-backed schedule rules because these have no stock schedule ID. */
final class LegacySchedules {
    private LegacySchedules() {}

    static boolean conflicts(Context context, String device, Instant due) {
        var rules = context.getSharedPreferences("local_react_rules", Context.MODE_PRIVATE).getAll();
        ZoneId timezone = ZoneId.systemDefault();
        for (Object value : rules.values()) {
            if (!(value instanceof String)) continue;
            try {
                if (PhoneScheduleWindow.matches(new JSONObject((String) value), device, due, timezone)) return true;
            } catch (JSONException | IllegalArgumentException invalid) {
                // Ignore a malformed independent phone rule.
            }
        }
        return false;
    }
}
