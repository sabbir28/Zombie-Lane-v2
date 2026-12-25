package com.fortumo.android;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.InputStream;

/* JADX INFO: loaded from: classes.dex */
public final class bv extends SQLiteOpenHelper {
    protected bv(Context context) {
        super(context, "fortumo.db", (SQLiteDatabase.CursorFactory) null, 5);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onCreate(SQLiteDatabase sQLiteDatabase) {
        onUpgrade(sQLiteDatabase, 0, 5);
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i, int i2) {
        if (i > i2) {
            for (int i3 = i; i3 > i2; i3--) {
                try {
                    a(sQLiteDatabase, String.format("/fortumo_res/scripts/from-%03d-to-%03d.sql", Integer.valueOf(i3), Integer.valueOf(i3 - 1)));
                } catch (Exception e) {
                    eo.b("Unexpected SQLException while database downgrading from " + i + " to " + i2, e);
                }
            }
            return;
        }
        for (int i4 = i + 1; i4 <= i2; i4++) {
            try {
                a(sQLiteDatabase, String.format("/fortumo_res/scripts/%03d.sql", Integer.valueOf(i4)));
            } catch (Exception e2) {
                eo.b("Unexpected exception while database upgrading from " + i + " to " + i2, e2);
            }
        }
    }

    private void a(SQLiteDatabase sQLiteDatabase, String str) throws IOException {
        InputStream resourceAsStream = getClass().getResourceAsStream(str);
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream(512);
        while (true) {
            int i = resourceAsStream.read();
            if (i != -1) {
                if (((char) i) == ';') {
                    sQLiteDatabase.execSQL(byteArrayOutputStream.toString("utf-8"));
                    byteArrayOutputStream.reset();
                } else {
                    byteArrayOutputStream.write(i);
                }
            } else {
                resourceAsStream.close();
                return;
            }
        }
    }
}
