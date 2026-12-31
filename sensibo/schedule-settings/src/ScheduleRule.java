package app.sensibo.morphe.schedule;

import java.time.Instant;
import java.time.LocalTime;
import java.time.LocalDateTime;
import java.time.ZoneOffset;
import java.time.ZoneId;
import java.time.format.DateTimeParseException;
import java.util.List;
import java.util.Locale;
import java.util.Objects;

/** A local, explicit Climate React action attached to an ordinary Sensibo schedule. */
public record ScheduleRule(String deviceId, String scheduleId, Action action) {
    public enum Action { USE_EXISTING, TURN_ON, TURN_OFF }
    private static final long MAX_LATE_SECONDS = 30;

    public ScheduleRule {
        if (!validId(deviceId) || !validId(scheduleId)) {
            throw new IllegalArgumentException("Missing or invalid Sensibo schedule identity");
        }
        Objects.requireNonNull(action);
    }

    private static boolean validId(String id) {
        return id != null && id.matches("[A-Za-z0-9_-]{1,64}");
    }

    /** Stable values read from the public schedule endpoint. */
    public record Snapshot(
            String deviceId, String scheduleId, boolean enabled, LocalTime target, ZoneId timezone,
            List<String> repeatDays, Instant nextTime) {
        public Snapshot {
            if (!validId(deviceId) || !validId(scheduleId)) {
                throw new IllegalArgumentException("Invalid Sensibo schedule identity");
            }
            Objects.requireNonNull(target);
            Objects.requireNonNull(timezone);
            List<String> days = repeatDays.stream().map(day -> day.toLowerCase(Locale.ROOT))
                    .distinct().sorted().collect(java.util.stream.Collectors.toUnmodifiableList());
            for (String day : days) {
                java.time.DayOfWeek.valueOf(day.toUpperCase(Locale.ROOT));
            }
            repeatDays = days;
        }

        boolean stillMatches(Snapshot current) {
            return deviceId.equals(current.deviceId) && scheduleId.equals(current.scheduleId)
                    && current.enabled && target.equals(current.target) && timezone.equals(current.timezone)
                    && repeatDays.equals(current.repeatDays);
        }

        public static Snapshot parse(String deviceId, String scheduleId, org.json.JSONObject result, Instant fetchedAt)
                throws org.json.JSONException {
            if (!deviceId.equals(result.getString("podUid")) || !scheduleId.equals(result.getString("id"))
                    || !(result.get("isEnabled") instanceof Boolean)
                    || !(result.get("targetTimeLocal") instanceof String)
                    || !(result.get("timezone") instanceof String)) {
                throw new IllegalArgumentException("Schedule response does not match the requested identity");
            }
            var values = result.optJSONArray("recurringDays");
            if (values == null) values = result.getJSONArray("recurOnDaysOfWeek");
            LocalTime local = LocalTime.parse(result.getString("targetTimeLocal"));
            ZoneId timezone = ZoneId.of(result.getString("timezone"));
            var repeat = new java.util.ArrayList<String>(values.length());
            for (int i = 0; i < values.length(); i++) {
                if (!(values.get(i) instanceof String day)) {
                    throw new IllegalArgumentException("Invalid weekday");
                }
                repeat.add(day);
            }
            Instant next = null;
            if (!result.isNull("nextTime")) {
                if(!(result.opt("nextTime") instanceof String stamp)) throw new IllegalArgumentException();
                String raw = stamp.replace(' ', 'T');
                try {
                    next = Instant.parse(raw);
                } catch (DateTimeParseException invalid) {
                    // The app also reads an older response form with naive UTC timestamps.
                    // Verify the UTC interpretation against server-relative time before accepting it.
                    if (result.opt("nextTimeSecondsFromNow") instanceof Number relative) {
                        Instant candidate = LocalDateTime.parse(raw).toInstant(ZoneOffset.UTC);
                        long seconds = relative.longValue();
                        if (seconds >= -60 && seconds <= 8 * 86400L
                                && Math.abs(candidate.getEpochSecond() - fetchedAt.getEpochSecond() - seconds) <= 60) {
                            next = candidate;
                        }
                    }
                    if(next==null && result.isNull("nextTimeSecondsFromNow")) {
                        // Older v1 responses may omit the countdown. Require
                        // agreement with the schedule's actual local wall time.
                        Instant utc=LocalDateTime.parse(raw).toInstant(ZoneOffset.UTC);
                        var wall=utc.atZone(timezone);
                        if(wall.toLocalTime().equals(local) && (repeat.isEmpty() || repeat.stream()
                                .anyMatch(d -> d.equalsIgnoreCase(wall.getDayOfWeek().name())))) next=utc;
                    }
                    if (next == null) throw new IllegalArgumentException("Unknown schedule timestamp", invalid);
                }
            }
            return new Snapshot(deviceId, scheduleId, result.getBoolean("isEnabled"),
                    local, timezone, repeat, next);
        }
    }

    public record Occurrence(ScheduleRule rule, Snapshot planned) {
        public Occurrence {
            if (rule.action == Action.USE_EXISTING || !planned.enabled || planned.nextTime == null
                    || !rule.deviceId.equals(planned.deviceId) || !rule.scheduleId.equals(planned.scheduleId)) {
                throw new IllegalArgumentException("Schedule has no confirmed local Climate React occurrence");
            }
        }

        /** Claim the same occurrence only once. The caller must persist the claim before sending. */
        public Boolean desired(Instant now, Snapshot confirmed, ScheduleRule saved, Instant lastClaim) {
            Instant due = planned.nextTime;
            if (!rule.equals(saved) || !planned.stillMatches(confirmed) || now.isBefore(due)
                    || now.isAfter(due.plusSeconds(MAX_LATE_SECONDS))
                    || lastClaim != null && !lastClaim.isBefore(due)
                    || confirmed.nextTime != null && confirmed.nextTime.isBefore(due)) {
                return null;
            }
            return rule.action == Action.TURN_ON;
        }
    }

    public static String toggleJson(boolean enabled) {
        return enabled ? "{\"enabled\":true}" : "{\"enabled\":false}";
    }
}
