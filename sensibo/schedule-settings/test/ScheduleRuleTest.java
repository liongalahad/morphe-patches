package app.sensibo.morphe.schedule;

import java.time.Instant;
import java.time.LocalTime;
import java.time.ZoneId;
import java.util.List;
import org.json.JSONObject;

final class ScheduleRuleTest {
    public static void main(String[] args) throws Exception {
        PendingSavesTest.verify();
        for(var action:ScheduleRule.Action.values()) {
            var labels=EnableConfirmation.labels((16*60+10)<<8|2,action);
            assert labels[1].endsWith("AC Off at 4:10 PM · Tue");
            assert labels[2].equals("Save and enable") && labels[3].equals("Cancel");
            assert !EnableConfirmation.approved(-1,action);
            assert EnableConfirmation.approved(-10-action.ordinal(),action);
            assert EnableConfirmation.labels(128,action)[1].endsWith("AC On at 12:00 AM · Once");
            assert EnableConfirmation.labels(12*60<<8,action)[1].endsWith("AC Off at 12:00 PM · Once");
            assert EnableConfirmation.labels((9*60+5)<<8,action)[1].endsWith("AC Off at 9:05 AM · Once");
        }
        var due = Instant.parse("2026-12-30T12:34:00Z");
        var zone = ZoneId.of("Europe/Paris");
        var time = LocalTime.of(13, 34);
        var on = new ScheduleRule("device1", "schedule1", ScheduleRule.Action.TURN_ON);
        var off = new ScheduleRule("device1", "schedule1", ScheduleRule.Action.TURN_OFF);
        var stock = new ScheduleRule("device1", "schedule1", ScheduleRule.Action.USE_EXISTING);
        var snapshot = snap(true, zone, time, due);
        var current = snap(true, zone, time, due.plusSeconds(86400));
        var onOccurrence = new ScheduleRule.Occurrence(on, snapshot);
        var offOccurrence = new ScheduleRule.Occurrence(off, snapshot);

        assert onOccurrence.desired(due, current, on, null) == Boolean.TRUE;
        assert offOccurrence.desired(due, current, off, null) == Boolean.FALSE;
        assert onOccurrence.desired(due, current, stock, null) == null;
        assert onOccurrence.desired(due, current, off, null) == null;
        assert onOccurrence.desired(due, current, null, null) == null;
        assert onOccurrence.desired(due, current, on, due) == null;
        assert onOccurrence.desired(due.minusSeconds(1), current, on, null) == null;
        assert onOccurrence.desired(due.plusSeconds(31), current, on, null) == null;
        assert onOccurrence.desired(due, snap(false, zone, time, due), on, null) == null;
        assert onOccurrence.desired(due, snap(true, zone, time.plusMinutes(1), due), on, null) == null;
        assert onOccurrence.desired(due, snap(true, zone, time, due.minusSeconds(60)), on, null) == null;

        var payload = new JSONObject().put("id", "schedule1").put("podUid", "device1")
                .put("isEnabled", true).put("targetTimeLocal", "13:34")
                .put("timezone", "Europe/Paris").put("recurOnDaysOfWeek", List.of("wednesday"))
                .put("nextTime", due.toString());
        assert ScheduleRule.Snapshot.parse("device1", "schedule1", payload, due).equals(snapshot);
        try {
            ScheduleRule.Snapshot.parse("device2", "schedule1", payload, due);
            throw new AssertionError("Mismatched device accepted");
        } catch (IllegalArgumentException expected) {
            // Fail closed on schedule association mismatches.
        }

        payload.remove("recurOnDaysOfWeek");
        payload.put("recurringDays", List.of("Wednesday"));
        payload.put("nextTime", "2026-12-30T12:34:00").put("nextTimeSecondsFromNow", 45);
        assert ScheduleRule.Snapshot.parse("device1", "schedule1", payload, due.minusSeconds(45))
                .equals(snapshot);
        try {
            ScheduleRule.Snapshot.parse("device1", "schedule1", payload, due.plusSeconds(120));
            throw new AssertionError("An ambiguous timestamp was accepted");
        } catch (IllegalArgumentException expected) {
            // Fail closed without a matching relative timestamp.
        }

        var envelope=new JSONObject().put("result",new org.json.JSONArray().put(payload));
        assert ScheduleResponse.parse(envelope,"device1","schedule1",due.minusSeconds(45)).equals(snapshot);
        payload.remove("nextTimeSecondsFromNow");
        payload.put("nextTime","2026-12-30 12:34:00");
        assert ScheduleResponse.parse(envelope,"device1","schedule1",due).equals(snapshot);
        payload.put("isEnabled",false).put("nextTime","unused");
        var disabled=ScheduleResponse.parse(envelope,"device1","schedule1",due);
        assert !disabled.enabled() && disabled.nextTime()==null && disabled.repeatDays().equals(snapshot.repeatDays());
        envelope.getJSONArray("result").put(payload);
        try {
            ScheduleResponse.parse(envelope,"device1","schedule1",due);
            throw new AssertionError("Duplicate match accepted");
        } catch(ScheduleResponse.Invalid error) { assert error.problem==ScheduleResponse.Problem.ID; }
        envelope.put("result",new JSONObject().put("schedule",payload));
        payload.put("isEnabled","false");
        try {
            ScheduleResponse.parse(envelope,"device1","schedule1",due);
            throw new AssertionError("Invalid enabled state accepted");
        } catch(ScheduleResponse.Invalid error) { assert error.problem==ScheduleResponse.Problem.ENABLED; }
        payload.put("isEnabled",true).put("nextTime",due.toString());
        assert ScheduleResponse.parse(envelope,"device1","schedule1",due).equals(snapshot);
        var stored = new java.util.ArrayList<ScheduleRule>();
        ScheduleDraft.SavedRules rules = new ScheduleDraft.SavedRules() {
            @Override public ScheduleRule.Action load(String device, String schedule) {
                assert device.equals("device1") && schedule.equals("schedule1");
                return ScheduleRule.Action.TURN_OFF;
            }
            @Override public void save(ScheduleRule rule) { stored.add(rule); }
        };
        var edit = new ScheduleDraft("device1", "schedule1", rules);
        assert edit.checked() && edit.action() == ScheduleRule.Action.TURN_OFF;
        edit.choose(ScheduleRule.Action.USE_EXISTING);
        assert !edit.checked() && stored.isEmpty();
        assert !edit.afterSuccessfulSave("device2", "schedule1", rules);
        assert !edit.afterSuccessfulSave("device1", "different", rules);
        assert edit.afterSuccessfulSave("device1", "schedule1", rules);
        assert stored.get(0).equals(stock);
        var create = new ScheduleDraft("device1", null, rules);
        assert !create.checked();
        create.choose(ScheduleRule.Action.TURN_ON);
        assert !create.afterSuccessfulSave("device1", null, rules);
        assert stored.size() == 1;
        assert create.afterSuccessfulSave("device1", "schedule1", rules);
        assert stored.get(1).equals(on);

        var selected = new java.util.concurrent.atomic.AtomicReference<>(on);
        var claim = new java.util.concurrent.atomic.AtomicReference<Instant>();
        var sent = new java.util.ArrayList<Boolean>();
        var mutateAfterRead = new java.util.concurrent.atomic.AtomicBoolean(false);
        OccurrenceRunner.Transport transport = new OccurrenceRunner.Transport() {
            @Override public ScheduleRule.Snapshot readSchedule(String device, String id) {
                if (mutateAfterRead.get()) selected.set(off);
                return current;
            }
            @Override public void putClimateReactEnabled(String device, boolean enabled) {
                assert device.equals("device1");
                sent.add(enabled);
            }
        };
        OccurrenceRunner.State state = new OccurrenceRunner.State() {
            @Override public ScheduleRule rule(String device, String id) { return selected.get(); }
            @Override public Instant lastClaim(String device, String id) { return claim.get(); }
            @Override public boolean claim(ScheduleRule expected, Instant when) {
                return selected.get().equals(expected) && claim.compareAndSet(null, when);
            }
        };
        var runner = new OccurrenceRunner(transport, state, java.time.Clock.fixed(due, zone));
        mutateAfterRead.set(true);
        assert !runner.run(onOccurrence) && sent.isEmpty() && claim.get() == null;
        mutateAfterRead.set(false);
        selected.set(on);
        assert runner.run(onOccurrence);
        assert !runner.run(onOccurrence) && sent.equals(List.of(true));

        var update = new JSONObject(ScheduleRule.toggleJson(false));
        assert update.length() == 1 && !update.getBoolean("enabled");
        System.out.println("Local schedule decision fixtures passed.");
    }

    private static ScheduleRule.Snapshot snap(boolean enabled, ZoneId zone, LocalTime time, Instant due) {
        return new ScheduleRule.Snapshot("device1", "schedule1", enabled, time, zone, List.of("wednesday"), due);
    }
}
