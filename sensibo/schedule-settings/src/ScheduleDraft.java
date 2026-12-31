package app.sensibo.morphe.schedule;

import java.util.Objects;

/** Keeps unsaved checkbox changes independent of Sensibo's schedule request. */
public final class ScheduleDraft {
    public interface SavedRules {
        ScheduleRule.Action load(String deviceId, String scheduleId);
        void save(ScheduleRule rule);
    }

    private final String deviceId;
    private final String originalId;
    private ScheduleRule.Action action;

    public ScheduleDraft(String deviceId, String originalId, SavedRules saved) {
        // Validate the device independently in create mode.
        new ScheduleRule(deviceId, originalId == null ? "new" : originalId, ScheduleRule.Action.USE_EXISTING);
        this.deviceId = deviceId;
        this.originalId = originalId;
        this.action = originalId == null ? ScheduleRule.Action.USE_EXISTING
                : Objects.requireNonNull(saved.load(deviceId, originalId));
    }

    public ScheduleRule.Action action() {
        return action;
    }

    public boolean checked() {
        return action != ScheduleRule.Action.USE_EXISTING;
    }

    public void choose(ScheduleRule.Action value) {
        action = Objects.requireNonNull(value);
    }

    public boolean afterSuccessfulSave(String responseDeviceId, String responseScheduleId, SavedRules saved) {
        if (!deviceId.equals(responseDeviceId)
                || originalId != null && !originalId.equals(responseScheduleId)
                || responseScheduleId == null) {
            return false;
        }
        ScheduleRule rule = new ScheduleRule(deviceId, responseScheduleId, action);
        saved.save(rule);
        return true;
    }
}
