package app.sensibo.morphe.key;

import android.app.AlarmManager;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.os.Build;
import android.util.Log;
import java.util.HashSet;
import java.util.concurrent.Executors;
import java.util.Set;
import java.util.function.Consumer;

/** Recheck on return even if Android did not deliver a permission broadcast. */
final class AlarmPermissions {
    private static final String BATTERY_CHANGED = "android.os.action.POWER_SAVE_WHITELIST_CHANGED";
    private static final Set<Consumer<Context>> repairs = new HashSet<>();
    private static final java.util.concurrent.ExecutorService WORK = Executors.newSingleThreadExecutor();
    private static boolean listening;

    private AlarmPermissions() {}

    static void observe(Context owner, Consumer<Context> repair) {
        repairs.add(repair);
        if (listening) return;
        Context app = owner.getApplicationContext();
        var receiver = new BroadcastReceiver() {
            @Override public void onReceive(Context context, Intent intent) {
                var done = goAsync();
                refresh(context, done::finish);
            }
        };
        var filter = new IntentFilter(BATTERY_CHANGED);
        // Exact access is also handled by each feature's manifest receiver.
        if (Build.VERSION.SDK_INT >= 33) app.registerReceiver(receiver, filter, Context.RECEIVER_NOT_EXPORTED);
        else app.registerReceiver(receiver, filter);
        listening = true;
    }

    static void refresh(Context owner) {
        refresh(owner, () -> {});
    }

    private static void refresh(Context owner, Runnable finish) {
        Context app = owner.getApplicationContext();
        var snapshot = Set.copyOf(repairs);
        WORK.execute(() -> {
            try {
                for (var repair : snapshot) {
                    try {
                        repair.accept(app);
                    } catch (RuntimeException failed) {
                        Log.w("MorpheAlarms", "Could not refresh one set of phone alarms");
                    }
                }
            } finally {
                finish.run();
            }
        });
    }

    static Boolean exactAlarmsAllowed(Context owner) {
        AlarmManager alarms = owner.getSystemService(AlarmManager.class);
        return alarms == null ? null : alarms.canScheduleExactAlarms();
    }
}
