package com.dchoc.toolkit;

import android.content.Context;
import android.util.Log;
import java.io.ByteArrayOutputStream;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;

/**
 * Modern Android internal-storage helper replacing J2ME RecordStore in Toolkit.
 */
final class AndroidStorage {
    private AndroidStorage() {
    }

    static byte[] readRecord(String name) {
        Context ctx = DChocMIDlet.getInstance();
        if (ctx == null || name == null) {
            return null;
        }
        try (FileInputStream fis = ctx.openFileInput(name);
             ByteArrayOutputStream out = new ByteArrayOutputStream()) {
            byte[] buffer = new byte[4096];
            int read;
            while ((read = fis.read(buffer)) != -1) {
                out.write(buffer, 0, read);
            }
            return out.toByteArray();
        } catch (IOException e) {
            Log.e("ZombieLine", "Failed to read record: " + name, e);
            return null;
        }
    }

    static void writeRecord(String name, byte[] data) {
        Context ctx = DChocMIDlet.getInstance();
        if (ctx == null || name == null) {
            return;
        }
        ctx.deleteFile(name);
        if (data != null) {
            try (FileOutputStream fos = ctx.openFileOutput(name, Context.MODE_PRIVATE)) {
                fos.write(data);
            } catch (IOException e) {
                Log.e("ZombieLine", "Failed to write record: " + name, e);
            }
        }
    }
}
