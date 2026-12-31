package app.sensibo.morphe.schedule;

import java.io.IOException;
import java.time.Clock;
import java.time.Instant;
import org.json.JSONException;

/** Runs only a preplanned, confirmed local occurrence. Transport owns API authentication. */
public final class OccurrenceRunner {
    public interface Transport {
        ScheduleRule.Snapshot readSchedule(String deviceId, String scheduleId) throws IOException, JSONException;
        void putClimateReactEnabled(String deviceId, boolean enabled) throws IOException, JSONException;
    }

    public interface State {
        ScheduleRule rule(String deviceId, String scheduleId);
        Instant lastClaim(String deviceId, String scheduleId);
        /** Atomically record the occurrence only if the saved rule still matches and the claim is new. */
        boolean claim(ScheduleRule expected, Instant when);
    }

    private final Transport api;
    private final State state;
    private final Clock clock;

    public OccurrenceRunner(Transport api, State state, Clock clock) {
        this.api = api;
        this.state = state;
        this.clock = clock;
    }

    public boolean run(ScheduleRule.Occurrence occurrence) throws IOException, JSONException {
        ScheduleRule rule = occurrence.rule();
        String device = rule.deviceId();
        String id = rule.scheduleId();
        if (!rule.equals(state.rule(device, id))) return false;
        ScheduleRule.Snapshot current = api.readSchedule(device, id);
        if (current == null) return false;
        Boolean wanted = occurrence.desired(clock.instant(), current, state.rule(device, id),
                state.lastClaim(device, id));
        if (wanted == null || !state.claim(rule, occurrence.planned().nextTime())) return false;
        api.putClimateReactEnabled(device, wanted);
        return true;
    }
}
