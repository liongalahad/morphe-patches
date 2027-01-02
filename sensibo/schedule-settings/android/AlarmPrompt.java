package app.sensibo.morphe.key;

import android.app.Activity;

/** Optional, post-save advice. No location or schedule data is needed. */
final class AlarmPrompt {
    private AlarmPrompt() {}

    static void start(Activity owner) {
        BatteryPrompt.start(owner);
    }

    static void stop() {
        BatteryPrompt.stop();
    }

    static Runnable forActivation() {
        return BatteryPrompt.forActivation(true);
    }
}
