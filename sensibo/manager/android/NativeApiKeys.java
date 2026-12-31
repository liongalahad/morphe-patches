package app.sensibo.morphe.key;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ActivityNotFoundException;
import android.content.Intent;
import android.net.Uri;
import android.os.Build;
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
    private enum BackState { NONE, OPENING, PICKER, RETURNING, RETIRING }
    private static volatile BackState backState = BackState.NONE;
    private static MorpheRoot parent;
    private static boolean mounted, completed, reenter;
    private static volatile boolean reopenAfterPop;
    private static boolean pickerVisible;
    private static int coveringRoutes;
    private static boolean resumed;
    private static boolean installed;
    private NativeApiKeys() {}

    static void attach(Activity activity) {
        if (Build.VERSION.SDK_INT >= 33) PickerGesture.unregister();
        removeFooter();
        pickerVisible = false;
        resumed = false;
        reopenAfterPop = false;
        backState = BackState.NONE;
        parent = null;
        mounted = completed = reenter = false;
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
            .addFlags(Intent.FLAG_ACTIVITY_REORDER_TO_FRONT | Intent.FLAG_ACTIVITY_SINGLE_TOP);
        try {
            owner.startActivity(intent);
        } catch (ActivityNotFoundException | SecurityException failed) {
            toast(owner, "Could not open Sensibo API keys.");
        }
    }

    static void requestSelection(AlertDialog source) {
        Activity owner = host.get();
        if (owner == null) return;
        MAIN.post(() -> {
            if (!resumed || host.get() != owner || owner.isFinishing() || owner.isDestroyed()
                    || confirmation != null || (source != null ? !source.isShowing() : !owner.hasWindowFocus())) return;
            AlertDialog dialog = KeyDialog.create(owner, "API key required",
                    "Select a Sensibo API key to use this setting. If no keys are available, tap + to create one, then select it.",
                    "Open API key settings", () -> {
                        if (source == null || !MorpheRoot.enterFromDialog(owner, source)) open(owner);
                    }, true);
            dialog.setOnDismissListener(ignored -> {
                if (confirmation == dialog) confirmation = null;
            });
            try {
                dialog.show();
                confirmation = dialog;
            } catch (WindowManager.BadTokenException closing) {
                // The initiating page closed before the prompt was shown.
            }
        });
    }

    static void enter(MorpheRoot root) {
        if (backState == BackState.RETIRING || backState == BackState.RETURNING) {
            reenter = true;
            return;
        }
        if (backState != BackState.NONE || !installed) return;
        parent = root;
        mounted = completed = false;
        backState = BackState.OPENING;
        try {
            root.dispatch(new Intent(Intent.ACTION_VIEW, ROUTE));
        } catch (ReflectiveOperationException | RuntimeException failed) {
            backState = BackState.NONE;
            parent = null;
            toast(root.owner,"Could not open Sensibo API keys.");
        }
    }

    static boolean canCloseParent(MorpheRoot root) {
        if(root!=parent || backState==BackState.NONE)return true;
        reenter=false;
        return false;
    }

    private static void revealWhenReady() {
        if (backState!=BackState.OPENING || !mounted || !completed) return;
        MorpheRoot root=parent;
        root.afterPickerFrame(() -> {
            if (parent!=root || backState!=BackState.OPENING) return;
            backState=BackState.PICKER;
            updateFooter(root.owner);
            root.hide();
        });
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
            if (Build.VERSION.SDK_INT >= 33) PickerGesture.unregister();
            removeFooter();
        }
        if (confirmation != null && confirmation.getOwnerActivity() == activity) confirmation.dismiss();
    }

    // Called synchronously before NavigatorState.pop can mutate its history.
    // Pass through dialog Back and stock external entries. A second pop retires
    // the hidden route without leaving a reverse animation to play on resume.
    private static int beforePickerPop() {
        if (reopenAfterPop || backState==BackState.NONE || backState==BackState.OPENING) return 0;
        if (backState==BackState.RETIRING) return 2;
        if (backState==BackState.RETURNING) return 1;
        MorpheRoot root=parent;
        if (root==null || root.owner.isFinishing() || root.owner.isDestroyed()) return 0;
        backState=BackState.RETURNING;
        MAIN.post(()->{
            if(parent!=root || backState!=BackState.RETURNING)return;
            root.show();
            root.afterDraw(()->{
                if(parent!=root || backState!=BackState.RETURNING)return;
                backState=BackState.RETIRING;
                root.owner.onBackPressed();
            });
        });
        return 1;
    }

    // The picker mounts and unmounts independently of its route name. A modal
    // covers it temporarily. Disposal updates footer state only.
    private static void routeChanged(int event) {
        Activity owner = host.get();
        if (owner != null) MAIN.post(() -> {
            if (host.get() != owner || owner.isFinishing() || owner.isDestroyed()) return;
            if (event==9) {
                completed=true;
                revealWhenReady();
                return;
            }
            if(event==SHOWN)mounted=true;
            if(event==LEFT)mounted=false;
            if (event == SHOWN || event == LEFT) coveringRoutes = 0;
            else if (event == COVERED) coveringRoutes++;
            else if (event == UNCOVERED && coveringRoutes > 0) coveringRoutes--;
            pickerVisible = mounted && coveringRoutes == 0;
            revealWhenReady();
            updateFooter(owner);
            if (event != LEFT) return;
            if (reopenAfterPop) {
                reopenAfterPop = false;
                open(owner);
            } else {
                backState = BackState.NONE;
                MorpheRoot previous=parent;
                parent=null;
                if(reenter && previous!=null){
                    reenter=false;
                    enter(previous);
                }
            }
        });
    }

    // Flutter's predictive Back callback can paint its underlying route while
    // the finger is still moving. Claim just the managed picker gesture at the
    // window, leaving modal routes, dismissals and external entries to Flutter.
    private static final class PickerGesture {
        private static Activity registered;
        private static android.window.OnBackInvokedCallback callback;

        static void update(Activity owner, boolean needed) {
            if (registered == owner && needed) return;
            unregister();
            if (!needed) return;
            callback = () -> {
                if (beforePickerPop() == 0) owner.onBackPressed();
            };
            owner.getOnBackInvokedDispatcher().registerOnBackInvokedCallback(
                    android.window.OnBackInvokedDispatcher.PRIORITY_OVERLAY, callback);
            registered = owner;
        }

        static void unregister() {
            if (registered == null) return;
            registered.getOnBackInvokedDispatcher().unregisterOnBackInvokedCallback(callback);
            registered = null;
            callback = null;
        }
    }

    private static void updateFooter(Activity owner) {
        if (Build.VERSION.SDK_INT >= 33) PickerGesture.update(owner,
                resumed && pickerVisible && backState == BackState.PICKER);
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
