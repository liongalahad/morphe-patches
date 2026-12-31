package app.sensibo.morphe.key;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Handler;
import android.os.Looper;
import android.view.WindowManager;
import android.widget.Toast;
import java.lang.ref.WeakReference;
import java.util.Arrays;
import java.nio.CharBuffer;

/** Receives only a stock API-key row's explicit selection. */
public final class NativeApiKeys {
    private static final Handler MAIN = new Handler(Looper.getMainLooper());
    private static final Uri ROUTE = Uri.parse("sensibo:///deeplink/api_keys");
    private static WeakReference<Activity> host = new WeakReference<>(null);
    private static AlertDialog confirmation;
    private static final int SHOWN = 3, LEFT = 5, COVERED = 6, UNCOVERED = 7;
    private static KeyPickerFooter footer;
    private static boolean returnToMorphe;
    private static boolean reopenAfterPop;
    private static boolean pickerVisible;
    private static int coveringRoutes;
    private static boolean resumed;
    private static boolean installed;
    private NativeApiKeys() {}

    static void attach(Activity activity) {
        removeFooter();
        pickerVisible = false;
        resumed = false;
        reopenAfterPop = false;
        returnToMorphe = false;
        host = new WeakReference<>(activity);
        MAIN.post(() -> installWhenReady(activity, 0));
    }

    private static void installWhenReady(Activity activity, int attempt) {
        if (installed || host.get() != activity || activity.isDestroyed()) return;
        try {
            System.loadLibrary("morphe_sensibo_api_keys");
            installed = install();
            if (!installed && attempt < 40) {
                MAIN.postDelayed(() -> installWhenReady(activity, attempt + 1), 250);
            }
        } catch (LinkageError ignored) {
            // The native list remains accessible. No key is sent to the clipboard.
        }
    }

    private static native boolean install();

    static void open(Activity owner) {
        Intent intent = new Intent(Intent.ACTION_VIEW, ROUTE)
            .setClassName(owner, "com.sensibo.app.MainActivity")
            .addFlags(Intent.FLAG_ACTIVITY_CLEAR_TOP | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        try {
            owner.startActivity(intent);
            if (owner instanceof MorpheSettings) returnToMorphe = true;
        } catch (ActivityNotFoundException | SecurityException failed) {
            toast(owner, "Could not open Sensibo API keys.");
        }
    }

    public static void resume(Activity activity) {
        if (host.get() == activity) {
            resumed = true;
            ActiveKey.refresh(activity);
            updateFooter(activity);
        }
        if (!installed && host.get() == activity) installWhenReady(activity, 40);
    }

    public static void stop(Activity activity) {
        if (host.get() == activity) {
            resumed = false;
            removeFooter();
        }
        if (confirmation != null && confirmation.getOwnerActivity() == activity) confirmation.dismiss();
    }

    // The picker mounts and unmounts independently of its route name. A modal
    // covers it temporarily. Only disposal returns to the originating
    // settings screen.
    private static void routeChanged(int event) {
        Activity owner = host.get();
        if (owner != null) MAIN.post(() -> {
            if (host.get() != owner || owner.isFinishing() || owner.isDestroyed()) return;
            if (event == SHOWN || event == LEFT) coveringRoutes = 0;
            else if (event == COVERED) coveringRoutes++;
            else if (event == UNCOVERED && coveringRoutes > 0) coveringRoutes--;
            pickerVisible = event != LEFT && coveringRoutes == 0;
            updateFooter(owner);
            if (event != LEFT) return;
            if (reopenAfterPop) {
                reopenAfterPop = false;
                open(owner);
            } else if (returnToMorphe) {
                returnToMorphe = false;
                MorpheSettings.open(owner, "Morphe");
            }
        });
    }

    private static void updateFooter(Activity owner) {
        if (resumed && pickerVisible && new CredentialStore(owner).isSet()) {
            if (footer == null) footer = KeyPickerFooter.show(owner, () -> clear(owner, () -> {
                ActiveKey.refresh(owner);
                updateFooter(owner);
                refreshPicker(owner);
            }));
        } else {
            removeFooter();
        }
    }

    private static void removeFooter() {
        if (footer != null) {
            footer.remove();
            footer = null;
        }
    }

    private static void refreshPicker(Activity owner) {
        MAIN.post(() -> {
            if (host.get() != owner || owner.isFinishing() || owner.isDestroyed() || !pickerVisible) return;
            reopenAfterPop = true;
            owner.onBackPressed();
        });
    }

    static boolean valid(byte[] key) {
        if (key.length == 0 || key.length > 512) return false;
        for (byte value : key) if (value < 33 || value > 126) return false;
        return true;
    }

    private static boolean matches(byte[] key, String name) {
        try {
            Activity owner = host.get();
            return owner != null && valid(key) && ActiveKey.match(owner, key, name);
        } finally {
            Arrays.fill(key, (byte) 0);
        }
    }

    private static void offer(byte[] key, boolean reveal, String name) {
        if (!valid(key) || !MAIN.post(() -> present(key, reveal, name))) Arrays.fill(key, (byte) 0);
    }

    private static void present(byte[] key, boolean reveal, String name) {
        Activity owner = host.get();
        if (owner == null || owner.isFinishing() || owner.isDestroyed() || !owner.hasWindowFocus()
                || confirmation != null) {
            Arrays.fill(key, (byte) 0);
            return;
        }
        AlertDialog dialog;
        char[] visible = new char[reveal ? key.length : 0];
        if (reveal) {
            for (int i = 0; i < key.length; i++) visible[i] = (char) key[i];
            Arrays.fill(key, (byte) 0);
            dialog = KeyDialog.create(owner, "Sensibo API key", CharBuffer.wrap(visible), "Hide", null, false);
        } else {
            dialog = KeyDialog.create(owner, "Use this Sensibo API key?",
                "Save the selected key for Morphe automations on this device.", "Use key", () -> {
                    try {
                        new CredentialStore(owner).save(key);
                        ActiveKey.refresh(owner);
                        ActiveKey.match(owner, key, name);
                        refreshPicker(owner);
                        toast(owner, "Sensibo API key saved.");
                    } catch (Exception failed) {
                        toast(owner, "Could not securely store the key.");
                    } finally {
                        Arrays.fill(key, (byte) 0);
                    }
                }, true);
        }
        dialog.setOnDismissListener(ignored -> {
            Arrays.fill(key, (byte) 0);
            Arrays.fill(visible, (char) 0);
            if (confirmation == dialog) confirmation = null;
        });
        try {
            if (dialog.getWindow() == null) {
                Arrays.fill(key, (byte) 0);
                Arrays.fill(visible, (char) 0);
                return;
            }
            dialog.getWindow().addFlags(WindowManager.LayoutParams.FLAG_SECURE);
            dialog.show();
            confirmation = dialog;
        } catch (WindowManager.BadTokenException closed) {
            Arrays.fill(key, (byte) 0);
            Arrays.fill(visible, (char) 0);
        }
    }

    static void clear(Activity owner, Runnable refresh) {
        if (confirmation != null) return;
        AlertDialog dialog = KeyDialog.create(owner, "Clear the saved Sensibo API key?",
            "This removes the key from Morphe on this device.", "Clear", () -> {
                try {
                    new CredentialStore(owner).clear();
                    refresh.run();
                    toast(owner, "Saved key cleared.");
                } catch (Exception failed) {
                    toast(owner, "Could not clear the saved key.");
                }
            }, true);
        dialog.setOnDismissListener(ignored -> {
            if (confirmation == dialog) confirmation = null;
        });
        try {
            dialog.show();
            confirmation = dialog;
        } catch (WindowManager.BadTokenException closed) {
            // The picker was closed before its confirmation could be displayed.
        }
    }

    private static void toast(Activity owner, String message) {
        Toast.makeText(owner, message, Toast.LENGTH_SHORT).show();
    }
}
