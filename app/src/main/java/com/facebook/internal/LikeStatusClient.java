package com.facebook.internal;

import android.content.Context;
import android.os.Bundle;

/* JADX INFO: loaded from: classes.dex */
final class LikeStatusClient extends PlatformServiceClient {
    private String objectId;

    LikeStatusClient(Context context, String str, String str2) {
        super(context, 65542, 65543, NativeProtocol.PROTOCOL_VERSION_20141001, str);
        this.objectId = str2;
    }

    @Override // com.facebook.internal.PlatformServiceClient
    protected void populateRequestBundle(Bundle bundle) {
        bundle.putString(NativeProtocol.EXTRA_OBJECT_ID, this.objectId);
    }
}
