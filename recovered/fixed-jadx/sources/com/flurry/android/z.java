package com.flurry.android;

import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes.dex */
final class z {
    private bo a;

    z(bo boVar) {
        this.a = boVar;
    }

    final List<SdkAdLog> a(List<bl> list) {
        CopyOnWriteArrayList copyOnWriteArrayList = new CopyOnWriteArrayList();
        for (bl blVar : list) {
            SdkAdLog sdkAdLog = new SdkAdLog();
            sdkAdLog.a(Long.valueOf(blVar.c()));
            sdkAdLog.a(blVar.b());
            CopyOnWriteArrayList copyOnWriteArrayList2 = new CopyOnWriteArrayList();
            synchronized (blVar) {
                for (at atVar : blVar.d()) {
                    if (atVar.b()) {
                        SdkAdEvent sdkAdEvent = new SdkAdEvent();
                        sdkAdEvent.a(atVar.a());
                        sdkAdEvent.a(Long.valueOf(atVar.c()));
                        Map<String, String> mapD = atVar.d();
                        HashMap map = new HashMap();
                        for (Map.Entry<String, String> entry : mapD.entrySet()) {
                            map.put(entry.getKey(), entry.getValue());
                        }
                        sdkAdEvent.a(map);
                        copyOnWriteArrayList2.add(sdkAdEvent);
                    }
                }
            }
            sdkAdLog.a(copyOnWriteArrayList2);
            copyOnWriteArrayList.add(sdkAdLog);
        }
        this.a.a(list);
        return copyOnWriteArrayList;
    }
}
