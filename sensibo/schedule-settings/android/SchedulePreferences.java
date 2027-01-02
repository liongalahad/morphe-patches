package app.sensibo.morphe.schedule;

import android.content.Context;
import android.content.SharedPreferences;
import java.time.Instant;

/** SharedPreferences instance is process-private and held by one scheduler instance. */
public final class SchedulePreferences implements ScheduleDraft.SavedRules, OccurrenceRunner.State {
    private final SharedPreferences preferences;

    public SchedulePreferences(Context app) {
        preferences = app.getSharedPreferences("morphe_climate_schedule", Context.MODE_PRIVATE);
    }

    @Override public synchronized ScheduleRule.Action load(String device, String schedule) {
        return rule(device, schedule).action();
    }

    @Override public synchronized ScheduleRule rule(String device, String schedule) {
        var base = new ScheduleRule(device, schedule, ScheduleRule.Action.USE_EXISTING);
        String action = preferences.getString(ruleKey(base), null);
        if (action == null) return base;
        try {
            return new ScheduleRule(device, schedule, ScheduleRule.Action.valueOf(action));
        } catch (IllegalArgumentException badRecord) {
            return base;
        }
    }

    @Override public synchronized void save(ScheduleRule rule) {
        SharedPreferences.Editor edit = preferences.edit();
        if (rule.action() == ScheduleRule.Action.USE_EXISTING) {
            edit.remove(ruleKey(rule));
        } else {
            edit.putString(ruleKey(rule), rule.action().name());
        }
        if (!edit.commit()) throw new IllegalStateException("Local schedule action could not be saved");
    }

    public synchronized void delete(String device, String schedule) {
        var rule = new ScheduleRule(device, schedule, ScheduleRule.Action.USE_EXISTING);
        if (!preferences.edit().remove(ruleKey(rule)).remove(claimKey(rule)).commit()) {
            throw new IllegalStateException("Local schedule action could not be cleared");
        }
    }

    @Override public synchronized Instant lastClaim(String device, String schedule) {
        var rule = new ScheduleRule(device, schedule, ScheduleRule.Action.USE_EXISTING);
        long value = preferences.getLong(claimKey(rule), 0);
        return value == 0 ? null : Instant.ofEpochMilli(value);
    }

    @Override public synchronized boolean claim(ScheduleRule expected, Instant when) {
        var prior = lastClaim(expected.deviceId(), expected.scheduleId());
        if (!rule(expected.deviceId(), expected.scheduleId()).equals(expected)
                || prior != null && !prior.isBefore(when)) {
            return false;
        }
        return preferences.edit().putLong(claimKey(expected), when.toEpochMilli()).commit();
    }

    public synchronized java.util.List<ScheduleRule> all() {
        var result = new java.util.ArrayList<ScheduleRule>();
        for (String key : preferences.getAll().keySet()) {
            if (!key.startsWith("rule:")) continue;
            String[] fields = key.split(":", -1);
            if (fields.length != 3) continue;
            try {
                ScheduleRule entry = rule(fields[1], fields[2]);
                if (entry.action() != ScheduleRule.Action.USE_EXISTING) result.add(entry);
            } catch (IllegalArgumentException ignored) {
                // A malformed local entry never becomes an active schedule.
            }
        }
        return result;
    }

    private static String ruleKey(ScheduleRule rule) {
        return "rule:" + rule.deviceId() + ":" + rule.scheduleId();
    }

    private static String claimKey(ScheduleRule rule) {
        return "claim:" + rule.deviceId() + ":" + rule.scheduleId();
    }
}
