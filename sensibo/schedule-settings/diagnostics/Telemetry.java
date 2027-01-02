package app.sensibo.morphe.key;

import android.app.Activity;
import android.content.ContentValues;
import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.os.Handler;
import android.os.Looper;
import android.widget.LinearLayout;
import java.nio.charset.StandardCharsets;
import java.security.GeneralSecurityException;
import java.security.SecureRandom;
import java.time.Instant;
import java.util.concurrent.ArrayBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import java.util.function.Consumer;
import javax.crypto.Mac;
import javax.crypto.spec.SecretKeySpec;

/** Bounded diagnostics. No caller can append arbitrary text to the store. */
public final class Telemetry {
    private static final int MAX_EVENTS = 500;
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final ThreadPoolExecutor QUEUE = new ThreadPoolExecutor(
            1, 1, 0, TimeUnit.MILLISECONDS, new ArrayBlockingQueue<>(128), r -> {
                Thread worker = new Thread(r, "MorpheLogs");
                worker.setDaemon(true);
                return worker;
            }, new ThreadPoolExecutor.AbortPolicy());
    private static volatile Context context;
    private static SQLiteDatabase database;
    private static Mac mac;
    private static LogEvent lastRoute;

    private Telemetry() {}

    public static void appStart(Activity owner) {
        AlarmPrompt.start(owner);
        attach(owner);
        log(LogEvent.APP_START);
    }

    public static void attach(Context owner) {
        if (context == null) context = owner.getApplicationContext();
    }

    public static void appStop() {
        AlarmPrompt.stop();
        log(LogEvent.APP_STOP);
    }

    public static synchronized void route(Boolean isSettings, boolean isSchedule) {
        if (isSettings == null) return;
        LogEvent next = isSchedule ? LogEvent.ROUTE_SCHEDULE
                : isSettings ? LogEvent.ROUTE_SETTINGS : LogEvent.ROUTE_OTHER;
        if (next == lastRoute) return;
        lastRoute = next;
        log(next);
    }

    public static void showLog(Activity activity) {
        attach(activity);
        LogPage.show(activity);
    }

    public static void addMorpheRow(Activity activity, LinearLayout page) {
        log(LogEvent.MORPHE_OPEN);
        LogPage.addRow(activity, page);
    }

    public static void keyEditor(Activity owner) {
        attach(owner);
        log(LogEvent.KEY_OPEN);
        keyPresence(new CredentialStore(owner).isSet());
    }
    public static void keySaved() { log(LogEvent.KEY_SET); }
    public static void keyCleared() { log(LogEvent.KEY_CLEARED); }
    public static void keyPresence(boolean present) { log(present ? LogEvent.KEY_PRESENT : LogEvent.KEY_ABSENT); }

    public static void legacyNote(String message) {
        LogEvent event = LogEvent.powerMessage(message);
        if (event != null) log(event);
    }

    public static void legacyDevice(String id, String message) {
        LogEvent event = LogEvent.powerMessage(message);
        if (event != null) log(event, id, null);
    }
    public static void legacyAlarm(Context owner) {
        attach(owner);
        log(LogEvent.LEGACY_SCHEDULE_ALARM);
    }

    public static void legacyArm() { log(LogEvent.LEGACY_SCHEDULE_SAVED); }

    public static void powerRefresh() { log(LogEvent.POWER_REFRESH); }
    public static void powerHistory(String id) { log(LogEvent.POWER_HISTORY, id, null); }
    public static void powerToggle(String id) { log(LogEvent.POWER_PUT, id, null); }

    public static void powerToggleRequested(boolean enabled) {
        log(enabled ? LogEvent.POWER_PUT_ON : LogEvent.POWER_PUT_OFF);
    }

    public static void powerOpt(String id, int operation) {
        if (operation == 1 || operation == 2) {
            log(operation == 1 ? LogEvent.POWER_OPT_OFF : LogEvent.POWER_OPT_ON, id, null);
        }
    }

    static void log(LogEvent event) { log(event, null, null); }

    static void log(LogEvent event, String device, String schedule) {
        if (context == null) return;
        long time = System.currentTimeMillis();
        submit(() -> {
            SQLiteDatabase db = database();
            ContentValues row = new ContentValues();
            row.put("time", time);
            row.put("event", event.name());
            if (device != null) row.put("device", reference("device", device));
            if (schedule != null) row.put("schedule", reference("schedule", schedule));
            db.beginTransaction();
            try {
                db.insertOrThrow("event", null, row);
                db.execSQL("DELETE FROM event WHERE seq NOT IN (SELECT seq FROM event ORDER BY seq DESC LIMIT "
                        + MAX_EVENTS + ")");
                db.setTransactionSuccessful();
            } finally {
                db.endTransaction();
            }
        }, null);
    }

    static void read(Consumer<String> callback) {
        submit(() -> readOnWorker(callback), () -> callback.accept(null));
    }

    static void clear(Consumer<String> callback) {
        submit(() -> {
            database().delete("event", null, null);
            readOnWorker(callback);
        }, () -> callback.accept(null));
    }

    private static void readOnWorker(Consumer<String> callback) {
        StringBuilder text = new StringBuilder();
        var clock=java.time.format.DateTimeFormatter.ofPattern("yyyy-MM-dd h:mm:ss.SSS a",java.util.Locale.US)
                .withZone(java.time.ZoneId.systemDefault());
        try (var items = database().query("event", new String[] {"time", "event", "device", "schedule"},
                null, null, null, null, "seq ASC")) {
            while (items.moveToNext()) {
                LogEvent event;
                try {
                    event = LogEvent.valueOf(items.getString(1));
                } catch (IllegalArgumentException invalid) {
                    continue;
                }
                text.append(clock.format(Instant.ofEpochMilli(items.getLong(0))).toLowerCase(java.util.Locale.US)).append("  ").append(event.label);
                if (validReference(items.getString(2))) text.append(" · device ").append(items.getString(2));
                if (validReference(items.getString(3))) text.append(" · schedule ").append(items.getString(3));
                text.append('\n');
            }
        }
        MAIN.post(() -> callback.accept(text.toString()));
    }

    private static boolean validReference(String value) {
        return value != null && value.matches("[a-f0-9]{10}");
    }

    private static void submit(Runnable task, Runnable failure) {
        try {
            QUEUE.execute(() -> {
                try {
                    task.run();
                } catch (RuntimeException problem) {
                    if (failure != null) MAIN.post(failure);
                }
            });
        } catch (java.util.concurrent.RejectedExecutionException busy) {
            if (failure != null) MAIN.post(failure);
        }
    }

    private static SQLiteDatabase database() {
        if (database == null) {
            database = SQLiteDatabase.openOrCreateDatabase(
                    new java.io.File(context.getNoBackupFilesDir(), "morphe-diagnostics.db"), null);
            database.execSQL("CREATE TABLE IF NOT EXISTS event (seq INTEGER PRIMARY KEY, time INTEGER NOT NULL, "
                    + "event TEXT NOT NULL, device TEXT, schedule TEXT)");
            database.execSQL("CREATE TABLE IF NOT EXISTS configuration (name TEXT PRIMARY KEY, value BLOB NOT NULL)");
        }
        return database;
    }

    private static String reference(String category, String value) {
        if (!value.matches("[A-Za-z0-9_-]{1,64}")) return null;
        try {
            if (mac == null) {
                mac = Mac.getInstance("HmacSHA256");
                mac.init(new SecretKeySpec(referenceKey(), "HmacSHA256"));
            }
            byte[] digest = mac.doFinal((category + ":" + value).getBytes(StandardCharsets.US_ASCII));
            char[] hex = "0123456789abcdef".toCharArray();
            StringBuilder alias = new StringBuilder(10);
            for (int i = 0; i < 5; i++) {
                alias.append(hex[(digest[i] >>> 4) & 15]).append(hex[digest[i] & 15]);
            }
            return alias.toString();
        } catch (GeneralSecurityException ignored) {
            return null;
        }
    }

    private static byte[] referenceKey() {
        try (var keys = database().query("configuration", new String[] {"value"}, "name=?",
                new String[] {"reference"}, null, null, null)) {
            if (keys.moveToFirst()) return keys.getBlob(0);
        }
        byte[] salt = new byte[32];
        new SecureRandom().nextBytes(salt);
        ContentValues row = new ContentValues();
        row.put("name", "reference");
        row.put("value", salt);
        database().insertOrThrow("configuration", null, row);
        return salt;
    }
}
