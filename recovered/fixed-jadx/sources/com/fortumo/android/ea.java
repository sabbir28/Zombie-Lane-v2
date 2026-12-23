package com.fortumo.android;

import android.database.sqlite.SQLiteDatabase;

/* JADX INFO: loaded from: classes.dex */
final class ea extends Thread {
    private final df a;
    private final SQLiteDatabase b;

    public ea(df dfVar, SQLiteDatabase sQLiteDatabase) {
        this.a = dfVar;
        this.b = sQLiteDatabase;
    }

    @Override // java.lang.Thread, java.lang.Runnable
    public final void run() {
        synchronized (this.a) {
            this.a.b(this.b);
        }
    }
}
