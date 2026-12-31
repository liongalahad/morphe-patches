package app.sensibo.morphe.key;

import java.time.Instant;
import java.time.format.DateTimeParseException;
import java.util.TreeMap;
import java.util.function.BooleanSupplier;
import java.util.function.LongSupplier;
import org.json.JSONArray;
import org.json.JSONObject;

final class AutoOffCycle {
    static final long MINUTE = 60_000L;
    static final long MAX_DELAY = 30 * MINUTE;

    record Observation(long since, long newest) {}

    // Carry the original run start across a sliding history window only
    // when it overlaps the previous, verified on state.
    static Observation observe(JSONArray history, long now, Observation previous) {
        TreeMap<Long, Boolean> timeline = new TreeMap<>();
        for (int i = 0; i < history.length(); i++) {
            JSONObject row = history.optJSONObject(i);
            if (row == null) return new Observation(0, 0);
            if (Boolean.FALSE.equals(row.opt("success")) || !row.isNull("error")
                    || !row.isNull("failureReason")) continue;
            String status = row.isNull("status") ? "" : row.optString("status", "");
            if (!status.isEmpty() && !status.equalsIgnoreCase("success") && !status.equalsIgnoreCase("ok")) {
                return new Observation(0, 0);
            }
            long stamp = timestamp(row);
            JSONObject state = row.optJSONObject("acState");
            Object on = state == null ? null : state.opt("on");
            if (stamp <= 0 || stamp > now + 5_000 || !(on instanceof Boolean)) return new Observation(0, 0);
            Boolean prior = timeline.putIfAbsent(stamp, (Boolean) on);
            if (prior != null && !prior.equals(on)) return new Observation(0, 0);
        }
        if (timeline.isEmpty()) return new Observation(0, 0);
        long started = 0;
        long lastOff = 0;
        for (var entry : timeline.descendingMap().entrySet()) {
            if (!entry.getValue()) {
                lastOff = entry.getKey();
                break;
            }
            started = entry.getKey();
        }
        if (started > 0 && previous.since() > lastOff && previous.newest() >= started
                && Boolean.TRUE.equals(timeline.get(previous.newest()))) {
            started = Math.min(started, previous.since());
        }
        return new Observation(started, timeline.lastKey());
    }

    static long due(long started, long savedAt, int duration, long now) {
        if (started <= 0 || savedAt <= 0 || now < savedAt || duration < 1 || duration > 1439) return 0;
        return Math.max(started, savedAt) + duration * MINUTE;
    }

    static boolean shouldStop(long due, long now) {
        return due > 0 && now >= due && now - due <= MAX_DELAY;
    }

    interface Commands {
        JSONArray history() throws Exception;
        void disableClimateReact() throws Exception;
        void powerOff() throws Exception;
    }

    static boolean shutdown(Commands api, Observation run, long due, LongSupplier now,
            BooleanSupplier authorized) throws Exception {
        if (!authorized.getAsBoolean() || !shouldStop(due, now.getAsLong())) return false;
        api.disableClimateReact();
        // Confirm the AC has not stopped or started a new cycle while the
        // Climate React request was in flight.
        if (!authorized.getAsBoolean() || observe(api.history(), now.getAsLong(), run).since() != run.since()
                || !shouldStop(due, now.getAsLong()) || !authorized.getAsBoolean()) return false;
        api.powerOff();
        return true;
    }

    private static long timestamp(JSONObject row) {
        for (String field : new String[] {"time", "created", "timestamp"}) {
            Object value = row.opt(field);
            if (value instanceof JSONObject) value = ((JSONObject) value).opt("time");
            if (value instanceof Number) {
                long stamp = ((Number) value).longValue();
                return stamp >= 1_000_000_000_000L ? stamp : stamp * 1000L;
            }
            if (value instanceof String) {
                try {
                    return Instant.parse((String) value).toEpochMilli();
                } catch (DateTimeParseException ignored) {
                    // Try the next known timestamp field.
                }
            }
        }
        return 0;
    }
}
