package app.sensibo.morphe.key;

import android.content.Context;
import android.content.SharedPreferences;
import android.util.Base64;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.security.NoSuchAlgorithmException;
import java.util.Arrays;

/** Identifies the local credential without retaining its plaintext or changing its file format. */
final class ActiveKey {
    private static final String PREFS = "morphe-key-display-name";
    private static byte[] fingerprint;
    private static String recordId;
    private static String name;
    private static String masked = "";
    private static String status = "No key selected";

    private ActiveKey() {}

    static synchronized String refresh(Context context) {
        CredentialStore store = new CredentialStore(context);
        SharedPreferences names = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE);
        if (!store.isSet()) {
            reset("No key selected");
            if (names.contains("record")) names.edit().clear().apply();
            return status;
        }
        byte[] key = null;
        try {
            byte[] record = store.encryptedRecord();
            String id = Base64.encodeToString(hash(record), Base64.NO_WRAP);
            if (!id.equals(recordId)) {
                key = store.decryptRecord(record);
                fingerprint = hash(key);
                masked = mask(key);
                name = id.equals(names.getString("record", null))
                        ? safeName(names.getString("name", ""), key) : "";
                recordId = id;
                status = display();
            }
        } catch (Exception unavailable) {
            reset("Saved key unavailable");
        } finally {
            if (key != null) Arrays.fill(key, (byte) 0);
        }
        return status;
    }

    // Called by the stock list while building a row, or after a successful save.
    // Only the matching row can provide or update the active display name.
    static synchronized boolean match(Context context, byte[] key, String rowName) {
        if (fingerprint == null || !MessageDigest.isEqual(fingerprint, hash(key))) return false;
        String label = safeName(rowName, key);
        if (!label.equals(name)) {
            name = label;
            status = display();
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE).edit()
                    .putString("record", recordId).putString("name", name).apply();
        }
        return true;
    }

    private static void reset(String message) {
        fingerprint = null;
        recordId = null;
        name = "";
        masked = "";
        status = message;
    }

    private static String display() {
        return "In use: " + (name.isEmpty() ? masked : name);
    }

    static String mask(byte[] key) {
        if (key.length < 8) return "••••";
        return "••••" + new String(key, key.length - 4, 4, StandardCharsets.US_ASCII);
    }

    static String safeName(String raw, byte[] key) {
        if (raw == null) return "";
        StringBuilder label = new StringBuilder();
        raw.codePoints().filter(cp -> !Character.isISOControl(cp) && Character.getType(cp) != Character.FORMAT)
                .forEach(label::appendCodePoint);
        String text = label.toString().trim();
        // An account can use the key itself as a label. Never display it as a name.
        for (int i = 0; i + key.length <= text.length(); i++) {
            int j = 0;
            while (j < key.length && text.charAt(i + j) == (key[j] & 255)) j++;
            if (j == key.length) return "";
        }
        int length = text.codePointCount(0, text.length());
        return length <= 128 ? text : text.substring(0, text.offsetByCodePoints(0, 127)) + "…";
    }

    private static byte[] hash(byte[] value) {
        try {
            return MessageDigest.getInstance("SHA-256").digest(value);
        } catch (NoSuchAlgorithmException impossible) {
            throw new AssertionError(impossible);
        }
    }
}
