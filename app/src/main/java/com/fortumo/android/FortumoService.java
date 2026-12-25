package com.fortumo.android;

import android.app.Service;
import android.content.Intent;
import android.os.IBinder;

public class FortumoService extends Service {
    @Override
    public IBinder onBind(Intent intent) {
        return null;
    }
}
