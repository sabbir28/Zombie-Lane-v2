package com.dchoc.idead.notifications;

import android.app.Notification;
import android.app.NotificationManager;
import android.app.PendingIntent;
import android.content.BroadcastReceiver;
import android.content.Context;
import android.content.Intent;
import android.os.Build;
import android.os.Bundle;
import com.dchoc.DCiDead;
import com.dchoc.R;
import com.dchoc.compat.Compat;

/* JADX INFO: loaded from: classes.dex */
public class LocalNotificationReceiver extends BroadcastReceiver {
    @Override // android.content.BroadcastReceiver
    public void onReceive(Context context, Intent intent) {
        Notification.Builder builder;
        try {
            Bundle extras = intent.getExtras();
            if (extras != null) {
                int i = extras.getInt("ID");
                String string = extras.getString("Title");
                String string2 = extras.getString("Description");
                Intent intent2 = new Intent(context, (Class<?>) DCiDead.class);
                intent2.setFlags(603979776);
                PendingIntent activity = Compat.getActivity(context, i, intent2, Build.VERSION.SDK_INT >= 23 ? 201326592 : 134217728);
                if (Build.VERSION.SDK_INT >= 26) {
                    Compat.ensureNotificationChannel(context);
                    builder = new Notification.Builder(context, Compat.CHANNEL_ID);
                } else {
                    builder = new Notification.Builder(context);
                }
                builder.setSmallIcon(R.drawable.icon);
                builder.setTicker("Zombie Lane");
                builder.setContentTitle(string);
                builder.setContentText(string2);
                builder.setContentIntent(activity);
                builder.setAutoCancel(true);
                builder.setDefaults(-1);
                ((NotificationManager) context.getSystemService("notification")).notify(i, builder.build());
            }
        } catch (Throwable th) {
        }
    }
}
