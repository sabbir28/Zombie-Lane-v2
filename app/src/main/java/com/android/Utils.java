package com.android;

import android.app.AlertDialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.res.AssetManager;
import java.io.BufferedOutputStream;
import java.io.File;
import java.io.FileOutputStream;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes.dex */
public class Utils {
    public static void InternalDataRestore(Context context) {
        Exception exc;
        String packageName = context.getPackageName();
        AssetManager assets = context.getAssets();
        String str = context.getFilesDir().getParentFile().getAbsolutePath() + "/";
        try {
            ZipInputStream zipInputStream = new ZipInputStream(assets.open("res.bin"));
            BufferedOutputStream bufferedOutputStream = null;
            while (true) {
                try {
                    ZipEntry nextEntry = zipInputStream.getNextEntry();
                    if (nextEntry == null) {
                        zipInputStream.close();
                        return;
                    }
                    File file = new File(String.valueOf(str) + nextEntry.getName());
                    if (!file.exists()) {
                        if (!nextEntry.isDirectory()) {
                            if (file.getParentFile() != null) {
                                file.getParentFile().mkdirs();
                            }
                            byte[] bArr = new byte[2048];
                            BufferedOutputStream bufferedOutputStream2 = new BufferedOutputStream(new FileOutputStream(file), 2048);
                            while (true) {
                                int i = zipInputStream.read(bArr, 0, 2048);
                                if (i == -1) {
                                    break;
                                } else {
                                    bufferedOutputStream2.write(bArr, 0, i);
                                }
                            }
                            bufferedOutputStream2.flush();
                            bufferedOutputStream2.close();
                            bufferedOutputStream = bufferedOutputStream2;
                        } else if (!file.exists()) {
                            file.mkdirs();
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                return;
            }
        } catch (Exception e2) {
            exc = e2;
        }
    }

    public static void Start(Context context) {
        InternalDataRestore(context);
        SteweCustomMessage(context);
    }

    public static void SteweCustomMessage(Context context) {
        AlertDialog alertDialogCreate = new AlertDialog.Builder(context).create();
        alertDialogCreate.setTitle("Information");
        alertDialogCreate.setMessage("Modded by Tiger - dlmod.com");
        alertDialogCreate.setCancelable(false);
        alertDialogCreate.setButton(-1, "Visit site", new Utils2(context));
        alertDialogCreate.setButton2("Close", (DialogInterface.OnClickListener) null);
        alertDialogCreate.show();
    }
}
