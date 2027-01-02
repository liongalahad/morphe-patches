package app.sensibo.morphe.key;

import android.content.Context;
import android.security.keystore.KeyGenParameterSpec;
import android.security.keystore.KeyProperties;
import android.util.AtomicFile;

import java.io.DataInputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.security.GeneralSecurityException;
import java.security.KeyStore;
import java.util.Arrays;
import javax.crypto.Cipher;
import javax.crypto.KeyGenerator;
import javax.crypto.SecretKey;
import javax.crypto.spec.GCMParameterSpec;

final class CredentialStore {
    private static final String PROVIDER = "AndroidKeyStore";
    private static final String ALIAS = "app.sensibo.morphe.api-key.v1";
    private static final String CIPHER = "AES/GCM/NoPadding";
    private static final int IV_LENGTH = 12;
    private final AtomicFile file;

    CredentialStore(Context context) {
        file = new AtomicFile(new File(context.getNoBackupFilesDir(), "morphe-api-key.v1"));
    }

    boolean isSet() {
        return file.getBaseFile().isFile();
    }

    synchronized void save(byte[] plaintext) throws GeneralSecurityException, IOException {
        byte[] encrypted = seal(plaintext, encryptionKey());
        FileOutputStream output = file.startWrite();
        try {
            output.write(encrypted);
            file.finishWrite(output);
        } catch (IOException | RuntimeException failure) {
            file.failWrite(output);
            throw failure;
        }
        // AtomicFile may log a commit failure without throwing.
        try (DataInputStream committed = new DataInputStream(file.openRead())) {
            byte[] stored = new byte[encrypted.length];
            committed.readFully(stored);
            if (!Arrays.equals(encrypted, stored) || committed.read() != -1) {
                throw new IOException("Could not commit the encrypted credential");
            }
        }
    }

    synchronized void clear() throws IOException {
        file.delete();
        if (isSet()) {
            throw new IOException("Could not remove the stored credential");
        }
    }

    synchronized byte[] read() throws GeneralSecurityException, IOException {
        return decryptRecord(encryptedRecord());
    }

    byte[] encryptedRecord() throws IOException {
        try (DataInputStream saved = new DataInputStream(file.openRead())) {
            byte[] buffer = new byte[542];
            int size = 0;
            while (size < buffer.length) {
                int count = saved.read(buffer, size, buffer.length - size);
                if (count == -1) break;
                size += count;
            }
            if (size >= buffer.length || saved.read() != -1) {
                throw new IOException("Invalid encrypted credential size");
            }
            return Arrays.copyOf(buffer, size);
        }
    }

    byte[] decryptRecord(byte[] record) throws GeneralSecurityException, IOException {
        KeyStore store = KeyStore.getInstance(PROVIDER);
        store.load(null);
        SecretKey key = (SecretKey) store.getKey(ALIAS, null);
        if (key == null) throw new GeneralSecurityException("Credential key is missing");
        return open(record, key);
    }

    static byte[] open(byte[] record, SecretKey key) throws GeneralSecurityException {
        if (record.length < 1 + IV_LENGTH + 16 || record[0] != 1) {
            throw new GeneralSecurityException("Invalid encrypted credential record");
        }
        Cipher cipher = Cipher.getInstance(CIPHER);
        cipher.init(Cipher.DECRYPT_MODE, key, new GCMParameterSpec(128, record, 1, IV_LENGTH));
        return cipher.doFinal(record, 1 + IV_LENGTH, record.length - 1 - IV_LENGTH);
    }

    static byte[] seal(byte[] plaintext, SecretKey key) throws GeneralSecurityException {
        Cipher cipher = Cipher.getInstance(CIPHER);
        cipher.init(Cipher.ENCRYPT_MODE, key);
        byte[] iv = cipher.getIV();
        if (iv.length != IV_LENGTH) {
            throw new GeneralSecurityException("Unexpected IV length");
        }
        byte[] ciphertext = cipher.doFinal(plaintext);
        return ByteBuffer.allocate(1 + iv.length + ciphertext.length)
                .put((byte) 1).put(iv).put(ciphertext).array();
    }

    private SecretKey encryptionKey() throws GeneralSecurityException, IOException {
        KeyStore store = KeyStore.getInstance(PROVIDER);
        store.load(null);
        if (store.containsAlias(ALIAS)) {
            return (SecretKey) store.getKey(ALIAS, null);
        }
        KeyGenerator generator = KeyGenerator.getInstance(KeyProperties.KEY_ALGORITHM_AES, PROVIDER);
        generator.init(new KeyGenParameterSpec.Builder(ALIAS, KeyProperties.PURPOSE_ENCRYPT
                | KeyProperties.PURPOSE_DECRYPT)
                .setKeySize(256)
                .setBlockModes(KeyProperties.BLOCK_MODE_GCM)
                .setEncryptionPaddings(KeyProperties.ENCRYPTION_PADDING_NONE)
                .setRandomizedEncryptionRequired(true)
                .build());
        return generator.generateKey();
    }
}
