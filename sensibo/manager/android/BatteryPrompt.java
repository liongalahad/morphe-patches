package app.sensibo.morphe.key;

import android.app.Activity;
import android.app.ActivityManager;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.content.SharedPreferences;
import android.content.res.Configuration;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.os.PowerManager;
import android.provider.Settings;
import android.view.ViewTreeObserver;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.concurrent.atomic.AtomicBoolean;

public final class BatteryPrompt {
    private static final String BATTERY_DECLINED = "unrestricted_declined_v6";
    private static final String EXACT_DECLINED = "exact_alarms_declined_v6";
    private static final String BATTERY_DETAIL = "android.settings.VIEW_ADVANCED_POWER_USAGE_DETAIL";
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static volatile WeakReference<Activity> foreground = new WeakReference<>(null);
    private static AlertDialog visible;
    private static boolean timedActivation;
    private static boolean resumedAfterBattery;
    private static WeakReference<Activity> returningFromBattery = new WeakReference<>(null);
    private static ViewTreeObserver.OnWindowFocusChangeListener focusListener;

    private BatteryPrompt() {}

    public static void start(Activity owner) {
        if (foreground.get() == owner) return;
        foreground = new WeakReference<>(owner);
        focusListener = focused -> {
            if (focused) continueAfterBattery(owner);
        };
        owner.getWindow().getDecorView().getViewTreeObserver().addOnWindowFocusChangeListener(focusListener);
    }

    public static void resume(Activity owner) {
        AlarmPermissions.refresh(owner);
        // A grant ends any earlier Not now choice, even if no feature is enabled here.
        batteryState(owner);
        exactAlarmsAllowed(owner);
        if (returningFromBattery.get() == owner) resumedAfterBattery = true;
        MAIN.post(() -> continueAfterBattery(owner));
    }

    public static void stop(Activity owner) {
        if (owner == null) return;
        if (foreground.get() == owner) {
            foreground.clear();
            owner.getWindow().getDecorView().getViewTreeObserver().removeOnWindowFocusChangeListener(focusListener);
            focusListener = null;
        }
        if (visible != null && visible.getOwnerActivity() == owner) visible.dismiss();
    }

    static void stop() {
        stop(foreground.get());
    }

    public static void activated() {
        forActivation(false).run();
    }

    public static void timedActivated() {
        forActivation(true).run();
    }

    // A verified save can report completion asynchronously. Handle each activation once.
    static Runnable forActivation(boolean timed) {
        WeakReference<Activity> session = foreground;
        AtomicBoolean handled = new AtomicBoolean();
        return () -> {
            if (handled.compareAndSet(false, true)) MAIN.post(() -> offer(session, timed));
        };
    }

    private static void offer(WeakReference<Activity> session, boolean timed) {
        Activity owner = session.get();
        if (session != foreground || owner == null || returningFromBattery.get() == owner) return;
        if (visible != null && visible.getOwnerActivity() == owner) {
            timedActivation |= timed;
            return;
        }
        if (!canShow(owner)) return;
        BatteryState state = batteryState(owner);
        if (state == BatteryState.OPTIMIZED || state == BatteryState.RESTRICTED) {
            if (!preferences(owner).getBoolean(BATTERY_DECLINED, false)) show(owner, true, timed);
        } else if (timed) offerExact(owner, state);
    }

    private static void continueAfterBattery(Activity owner) {
        if (returningFromBattery.get() != owner || !resumedAfterBattery || !canShow(owner)) return;
        returningFromBattery.clear();
        offerExact(owner, batteryState(owner));
    }

    private static void offerExact(Activity owner, BatteryState battery) {
        if (battery == BatteryState.UNRESTRICTED && Boolean.FALSE.equals(exactAlarmsAllowed(owner))
                && !preferences(owner).getBoolean(EXACT_DECLINED, false)) {
            show(owner, false, true);
        }
    }

    private static boolean canShow(Activity owner) {
        return foreground.get() == owner && !owner.isFinishing() && !owner.isDestroyed()
                && owner.hasWindowFocus() && visible == null;
    }

    private static SharedPreferences preferences(Activity owner) {
        return owner.getSharedPreferences("morphe_background_advice", Activity.MODE_PRIVATE);
    }

    private static void clearDecline(Activity owner, String key) {
        SharedPreferences prefs = preferences(owner);
        if (prefs.getBoolean(key, false)) prefs.edit().remove(key).apply();
    }

    enum PermissionIndicator {
        CHECK, CROSS, UNKNOWN;

        static PermissionIndicator forAlarm(Boolean allowed) {
            return allowed == null ? UNKNOWN : allowed ? CHECK : CROSS;
        }
    }

    enum BatteryState {
        UNRESTRICTED("Unrestricted", PermissionIndicator.CHECK),
        OPTIMIZED("Battery optimization on", PermissionIndicator.CROSS),
        RESTRICTED("Background use restricted", PermissionIndicator.CROSS),
        UNAVAILABLE("Status unavailable", PermissionIndicator.UNKNOWN);

        final String label;
        final PermissionIndicator indicator;

        BatteryState(String label, PermissionIndicator indicator) {
            this.label = label;
            this.indicator = indicator;
        }
    }

    static BatteryState batteryState(Activity owner) {
        PowerManager power = owner.getSystemService(PowerManager.class);
        ActivityManager activity = owner.getSystemService(ActivityManager.class);
        if (activity != null && activity.isBackgroundRestricted()) return BatteryState.RESTRICTED;
        if (power != null && !power.isIgnoringBatteryOptimizations(owner.getPackageName())) {
            return BatteryState.OPTIMIZED;
        }
        if (power == null || activity == null) return BatteryState.UNAVAILABLE;
        clearDecline(owner, BATTERY_DECLINED);
        return BatteryState.UNRESTRICTED;
    }

    static Boolean exactAlarmsAllowed(Activity owner) {
        Boolean allowed = AlarmPermissions.exactAlarmsAllowed(owner);
        if (Boolean.TRUE.equals(allowed)) clearDecline(owner, EXACT_DECLINED);
        return allowed;
    }

    private static void show(Activity owner, boolean battery, boolean timed) {
        String title = battery ? "App battery usage" : "Allow alarms & reminders?";
        String message = battery
                ? "In App battery usage, switch from Optimised or Restricted to Unrestricted. "
                    + "This helps Sensibo run phone automations while your phone is locked."
                : "Allow alarms & reminders to help this phone run timed automations on time. Without access, they may run late.";
        boolean night = (owner.getResources().getConfiguration().uiMode & Configuration.UI_MODE_NIGHT_MASK)
                == Configuration.UI_MODE_NIGHT_YES;
        int style = night ? android.R.style.Theme_Material_Dialog_Alert
                : android.R.style.Theme_Material_Light_Dialog_Alert;
        AlertDialog.Builder builder = new AlertDialog.Builder(owner, style).setTitle(title).setMessage(message)
                .setNegativeButton("Not now", (ignored, which) -> preferences(owner).edit()
                        .putBoolean(battery ? BATTERY_DECLINED : EXACT_DECLINED, true).apply());
        if (battery) builder.setPositiveButton("Battery settings", (ignored, which) -> {
            if (launchBatterySettings(owner) && timedActivation) {
                returningFromBattery = new WeakReference<>(owner);
                resumedAfterBattery = false;
            }
        });
        else builder.setPositiveButton("Open settings", (ignored, which) -> openAlarmSettings(owner));
        AlertDialog dialog = builder.create();
        dialog.setOwnerActivity(owner);
        dialog.setOnDismissListener(closed -> {
            if (visible == dialog) {
                visible = null;
                timedActivation = false;
            }
        });
        try {
            dialog.show();
        } catch (WindowManager.BadTokenException closing) {
            return;
        }
        visible = dialog;
        timedActivation = timed;
        styleButtons(owner, dialog, night);
    }

    private static void styleButtons(Activity owner, AlertDialog dialog, boolean night) {
        Typeface font = Typeface.createFromAsset(owner.getAssets(),
                "flutter_assets/lib/assets/fonts/Montserrat-SemiBold.ttf");
        for (int position : new int[] {AlertDialog.BUTTON_POSITIVE, AlertDialog.BUTTON_NEGATIVE, AlertDialog.BUTTON_NEUTRAL}) {
            Button button = dialog.getButton(position);
            if (button == null) continue;
            button.setAllCaps(false);
            button.setTextColor(night ? 0xff50ddbf : 0xff007d68);
            button.setTypeface(font);
        }
    }

    static void openBatterySettings(Activity owner) {
        launchBatterySettings(owner);
    }

    private static boolean launchBatterySettings(Activity owner) {
        Uri data = Uri.fromParts("package", owner.getPackageName(), null);
        try {
            owner.startActivity(new Intent(BATTERY_DETAIL, data).setPackage("com.android.settings"));
            return true;
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            String hint = "Open App battery usage, then choose Unrestricted.";
            try {
                owner.startActivity(new Intent(Settings.ACTION_APPLICATION_DETAILS_SETTINGS, data));
                Toast.makeText(owner, hint, Toast.LENGTH_LONG).show();
                return true;
            } catch (ActivityNotFoundException | SecurityException noAppDetails) {
                hint = "In Android Settings, open Apps → Sensibo → App battery usage → Unrestricted.";
            }
            Toast.makeText(owner, hint, Toast.LENGTH_LONG).show();
            return false;
        }
    }

    static void openAlarmSettings(Activity owner) {
        Uri data = Uri.fromParts("package", owner.getPackageName(), null);
        try {
            owner.startActivity(new Intent(Settings.ACTION_REQUEST_SCHEDULE_EXACT_ALARM, data));
        } catch (ActivityNotFoundException | SecurityException unavailable) {
            Toast.makeText(owner, "In Android Settings, open Special app access → Alarms & reminders → Sensibo.",
                    Toast.LENGTH_LONG).show();
        }
    }
}
