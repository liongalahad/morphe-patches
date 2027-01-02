package app.sensibo.morphe.key;

import android.app.AlertDialog;
import android.content.Context;

/** Foreground activation gate. Reads and background work never display a prompt. */
final class ApiKeyRequirement {
    private ApiKeyRequirement() {}

    static boolean hasSelected(Context context) {
        return new CredentialStore(context).isSet();
    }

    static boolean require(Context context) {
        return require(context, null);
    }

    static boolean require(Context context, AlertDialog source) {
        if (hasSelected(context)) return true;
        NativeApiKeys.requestSelection(source);
        return false;
    }

}
