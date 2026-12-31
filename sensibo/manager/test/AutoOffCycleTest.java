package app.sensibo.morphe.key;

import org.json.JSONArray;
import org.json.JSONObject;

public final class AutoOffCycleTest {
    private static final long MIN = AutoOffCycle.MINUTE;
    private static final long BASE = 1_800_000_000_000L;

    private static JSONObject state(int minute, boolean on) throws Exception {
        return new JSONObject().put("time", new JSONObject().put("time", BASE + minute * MIN))
                .put("acState", new JSONObject().put("on", on));
    }

    private static long start(JSONObject... states) {
        var history = new JSONArray();
        for (var state : states) history.put(state);
        return AutoOffCycle.observe(history, BASE + 20 * MIN, new AutoOffCycle.Observation(0, 0)).since();
    }

    private static final class Transport implements AutoOffCycle.Commands {
        final java.util.ArrayList<String> calls = new java.util.ArrayList<>();
        JSONArray result;
        boolean failure;

        Transport(JSONObject... states) {
            result = new JSONArray();
            for (var state : states) result.put(state);
        }
        public JSONArray history() { calls.add("history"); return result; }
        public void disableClimateReact() throws java.io.IOException {
            calls.add("climate-off");
            if (failure) throw new java.io.IOException("fixture");
        }
        public void powerOff() { calls.add("power-off"); }
    }

    public static void main(String[] args) throws Exception {
        assert start(state(0, false), state(3, true), state(4, true)) == BASE + 3 * MIN;
        assert start(state(4, true), state(3, true), state(0, false)) == BASE + 3 * MIN;
        assert start(state(0, false), state(3, true), state(4, false)) == 0;
        assert start(state(0, false), state(3, true), state(4, false), state(5, true)) == BASE + 5 * MIN;
        assert start(state(3, true), state(3, false)) == 0;
        assert start(state(1, true), state(25, false)) == 0;
        assert start(state(0, false), state(1, true), state(8, false).put("success", false)) == BASE + MIN;
        assert start(state(1, true), new JSONObject()) == 0;
        assert start(state(1, true), state(8, false).put("status", "failed")) == 0;
        assert AutoOffCycle.due(BASE + 8 * MIN, BASE + MIN, 5, BASE + 20 * MIN) == BASE + 13 * MIN;
        assert AutoOffCycle.due(BASE + MIN, BASE + 8 * MIN, 5, BASE + 20 * MIN) == BASE + 13 * MIN;
        assert AutoOffCycle.due(BASE + MIN, BASE + 8 * MIN, 5, BASE) == 0;
        assert AutoOffCycle.due(0, BASE + 8 * MIN, 5, BASE + 20 * MIN) == 0;
        assert !AutoOffCycle.shouldStop(BASE + MIN, BASE);
        assert AutoOffCycle.shouldStop(BASE + MIN, BASE + MIN);
        assert !AutoOffCycle.shouldStop(BASE + MIN, BASE + 60 * MIN);
        var window = new JSONArray().put(state(5, true)).put(state(6, true));
        var previous = new AutoOffCycle.Observation(BASE + MIN, BASE + 5 * MIN);
        assert AutoOffCycle.observe(window, BASE + 7 * MIN, previous).since() == BASE + MIN;
        window.put(state(7, false)).put(state(8, true));
        assert AutoOffCycle.observe(window, BASE + 9 * MIN, previous).since() == BASE + 8 * MIN;
        window = new JSONArray().put(state(9, true)).put(state(10, true));
        assert AutoOffCycle.observe(window, BASE + 11 * MIN, previous).since() == BASE + 9 * MIN;
        var run = new AutoOffCycle.Observation(BASE + MIN, BASE + MIN);
        long due = BASE + 5 * MIN;
        Transport target = new Transport(state(1, true), state(2, true));
        assert AutoOffCycle.shutdown(target, run, due, () -> due, () -> true);
        assert target.calls.equals(java.util.List.of("climate-off", "history", "power-off"));
        target = new Transport(state(1, true), state(2, false), state(3, true));
        assert !AutoOffCycle.shutdown(target, run, due, () -> due, () -> true);
        assert target.calls.equals(java.util.List.of("climate-off", "history"));
        target = new Transport(state(1, true));
        target.failure = true;
        try {
            AutoOffCycle.shutdown(target, run, due, () -> due, () -> true);
            throw new AssertionError("Expected the fixture failure");
        } catch (java.io.IOException expected) {
            assert target.calls.equals(java.util.List.of("climate-off"));
        }
        target.calls.clear();
        assert !AutoOffCycle.shutdown(target, run, due, () -> due, () -> false);
        assert target.calls.isEmpty();
        System.out.println("Auto Off timeline, reset, cancellation, stale alarm and clock fixtures passed.");
    }
}
