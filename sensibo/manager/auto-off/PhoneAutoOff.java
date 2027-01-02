package app.sensibo.morphe.key;

import android.app.Activity;
import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.content.SharedPreferences;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.SystemClock;
import android.provider.Settings;
import java.util.Arrays;
import java.util.concurrent.Executors;
import java.util.function.Consumer;

public final class PhoneAutoOff extends BroadcastReceiver {
    private static final String CHECK = "app.sensibo.morphe.AUTO_OFF_CHECK";
    private static final int ENABLED = 2048, FAILED = 4096, KEY_REQUIRED = 8192, MINUTES = 2047;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final java.util.concurrent.ExecutorService WORK = Executors.newSingleThreadExecutor();
    private static final Consumer<Context> PERMISSION_REPAIR = PhoneAutoOff::repair;
    private static volatile Context context;
    private static boolean installed;

    public static void attach(Activity activity) {
        // MainActivity calls this from its constructor, before Android
        // attaches the Context. Defer all Context access to the main loop.
        MAIN.post(() -> {
            if (activity.isDestroyed() || activity.isFinishing()) return;
            Context app = activity.getApplicationContext();
            if (app == null) return;
            context = app;
            installWhenReady(0);
            AlarmPermissions.observe(app, PERMISSION_REPAIR);
            AlarmPermissions.refresh(app);
        });
    }

    private static void installWhenReady(int attempt) {
        if (installed) return;
        try {
            System.loadLibrary("morphe_sensibo_auto_off");
            installed = install();
            if (!installed && attempt < 40) MAIN.postDelayed(() -> installWhenReady(attempt + 1), 250);
        } catch (LinkageError | RuntimeException ignored) {
            // The native screen retains its error path when the bridge is unavailable.
        }
    }

    private static native boolean install();

    static boolean validId(String id) {
        return id != null && id.matches("[A-Za-z0-9_-]{1,32}");
    }

    public static int dispatch(String id, int operation, int selection) {
        if (operation == 2 && "Morphe".equals(id)) {
            MorpheSettings.requestShow();
            return 0;
        }
        Context app = context;
        if (app == null || !validId(id)) return operation == 0 ? 0 : FAILED;
        var prefs = prefs(app);
        int duration = prefs.getInt("minutes_" + id, 0);
        int previous = duration > 0 ? (duration | ENABLED) : prefs.getInt("last_" + id, 0);
        if (operation == 0) return previous;
        if (operation != 1) return previous | FAILED;
        int selected = selection & MINUTES;
        int enabled = (selection & ENABLED) != 0 ? selected : 0;
        if (selected > 1439) return previous | FAILED;
        if ((selection & ENABLED) != 0 && !ApiKeyRequirement.require(app)) {
            if (duration > 0 && !configure(app, id, 0, duration)) return previous | FAILED;
            return (previous & MINUTES) | KEY_REQUIRED;
        }
        return configure(app, id, enabled, selected) ? selection : previous | FAILED;
    }

    private static SharedPreferences prefs(Context app) {
        return app.getSharedPreferences("morphe_phone_auto_off", Context.MODE_PRIVATE);
    }

    private static synchronized boolean configure(Context app, String id, int duration, int selected) {
        var prefs = prefs(app);
        int previous = prefs.getInt("minutes_" + id, 0);
        if (duration > 0 && duration == previous) return true;
        var edit = prefs.edit().remove("finished_" + id).remove("skip_due_" + id)
                .remove("check_" + id).remove("check_boot_" + id).remove("check_exact_" + id)
                .remove("run_" + id).remove("seen_" + id);
        if (selected > 0) edit.putInt("last_" + id, selected);
        if (duration == 0) edit.remove("minutes_" + id).remove("saved_" + id);
        else edit.putInt("minutes_" + id, duration).putLong("saved_" + id, System.currentTimeMillis());
        if (!edit.commit()) return false;
        if (duration == 0) app.getSystemService(AlarmManager.class).cancel(alarm(app, id));
        else {
            arm(app, id, SystemClock.elapsedRealtime() + 1_000);
            if (previous == 0) BatteryPrompt.timedActivated();
        }
        return true;
    }

    private static PendingIntent alarm(Context app, String id) {
        var intent = new Intent(app, PhoneAutoOff.class).setAction(CHECK)
                .setData(Uri.fromParts("morphe-auto-off", id, null));
        return PendingIntent.getBroadcast(app, 0, intent, PendingIntent.FLAG_IMMUTABLE);
    }

    private static int bootCount(Context app) {
        return Settings.Global.getInt(app.getContentResolver(), Settings.Global.BOOT_COUNT, -1);
    }

    private static void arm(Context app, String id, long due) {
        var alarms = app.getSystemService(AlarmManager.class);
        var pending = alarm(app, id);
        boolean exact = false;
        try {
            if (alarms.canScheduleExactAlarms()) {
                alarms.setExactAndAllowWhileIdle(AlarmManager.ELAPSED_REALTIME_WAKEUP, due, pending);
                exact = true;
            }
        } catch (SecurityException ignored) {
            // Access can change between the check and scheduling the alarm.
        }
        if (!exact) alarms.setAndAllowWhileIdle(AlarmManager.ELAPSED_REALTIME_WAKEUP, due, pending);
        prefs(app).edit().putLong("check_" + id, due)
                .putInt("check_boot_" + id, bootCount(app))
                .putBoolean("check_exact_" + id, exact).apply();
    }

    private static synchronized void repair(Context app) {
        var prefs = prefs(app);
        long now = SystemClock.elapsedRealtime();
        int boot = bootCount(app);
        boolean exact = Boolean.TRUE.equals(AlarmPermissions.exactAlarmsAllowed(app));
        for (String key : prefs.getAll().keySet()) {
            if (!key.startsWith("minutes_")) continue;
            String id = key.substring(8);
            int duration = prefs.getInt(key, 0);
            if (!validId(id) || duration < 1 || duration > 1439) continue;
            long due = prefs.getLong("check_" + id, 0);
            if (due > now && prefs.getInt("check_boot_" + id, -1) == boot) {
                arm(app, id, due);
            } else if (due == 0 || prefs.getInt("check_boot_" + id, -1) != boot
                    || (!exact && prefs.getBoolean("check_exact_" + id, false))
                    || now - due > 60 * AutoOffCycle.MINUTE) {
                // A missing check resumes at the ordinary poll cadence. Do not
                // use permission repair to run an Auto Off deadline in the past.
                prefs.edit().putLong("skip_due_" + id, System.currentTimeMillis()).apply();
                arm(app, id, now + Math.min(5, duration) * AutoOffCycle.MINUTE);
            }
        }
    }

    private static synchronized boolean current(SharedPreferences prefs, String id, int duration, long savedAt) {
        return duration > 0 && prefs.getInt("minutes_" + id, 0) == duration
                && prefs.getLong("saved_" + id, 0) == savedAt;
    }

    private static synchronized void rearm(Context app, String id, int duration, long savedAt, long delay) {
        if (current(prefs(app), id, duration, savedAt)) arm(app, id, SystemClock.elapsedRealtime() + delay);
    }

    @Override public void onReceive(Context context, Intent intent) {
        Context app = context.getApplicationContext();
        PendingResult pending = goAsync();
        WORK.execute(() -> {
            try {
                if (CHECK.equals(intent.getAction())) {
                    Uri data = intent.getData();
                    String id = data == null ? null : data.getSchemeSpecificPart();
                    if (validId(id)) reconcile(app, id);
                } else {
                    repair(app);
                }
            } finally {
                pending.finish();
            }
        });
    }

    private static void reconcile(Context app, String id) {
        var prefs = prefs(app);
        int duration = prefs.getInt("minutes_" + id, 0);
        if (duration <= 0 || SystemClock.elapsedRealtime() < prefs.getLong("check_" + id, 0)) return;
        long savedAt = prefs.getLong("saved_" + id, 0);
        long poll = Math.min(5, duration) * AutoOffCycle.MINUTE;
        byte[] key = null;
        try {
            var credentials = new CredentialStore(app);
            if (!credentials.isSet()) {
                synchronized (PhoneAutoOff.class) {
                    if (!current(prefs, id, duration, savedAt)) return;
                    prefs.edit().putLong("saved_" + id, System.currentTimeMillis()).apply();
                    arm(app, id, SystemClock.elapsedRealtime() + 15 * AutoOffCycle.MINUTE);
                }
                return;
            }
            key = credentials.read();
            var api = new AutoOffApi(id, key);
            var history = api.history();
            long now = System.currentTimeMillis();
            var previous = new AutoOffCycle.Observation(
                    prefs.getLong("run_" + id, 0), prefs.getLong("seen_" + id, 0));
            var run = AutoOffCycle.observe(history, now, previous);
            long due = AutoOffCycle.due(run.since(), savedAt, duration, now);
            synchronized (PhoneAutoOff.class) {
                if (!current(prefs, id, duration, savedAt)) return;
                if (run.newest() > 0 && !previous.equals(run)) {
                    prefs.edit().putLong("run_" + id, run.since()).putLong("seen_" + id, run.newest()).commit();
                }
                arm(app, id, SystemClock.elapsedRealtime() + (due > now ? Math.min(poll, due - now) : poll));
            }
            long finished = prefs.getLong("finished_" + id, 0);
            if (!AutoOffCycle.shouldStop(due, now) || run.since() <= finished
                    || due <= prefs.getLong("skip_due_" + id, 0)) return;
            if (AutoOffCycle.shutdown(api, run, due, System::currentTimeMillis, () ->
                    credentials.isSet() && current(prefs, id, duration, savedAt))) {
                synchronized (PhoneAutoOff.class) {
                    if (current(prefs, id, duration, savedAt)) {
                        prefs.edit().putLong("finished_" + id, System.currentTimeMillis()).commit();
                    }
                }
            }
        } catch (Exception ignored) {
            rearm(app, id, duration, savedAt, Math.max(AutoOffCycle.MINUTE, poll));
        } finally {
            if (key != null) Arrays.fill(key, (byte) 0);
        }
    }

}
