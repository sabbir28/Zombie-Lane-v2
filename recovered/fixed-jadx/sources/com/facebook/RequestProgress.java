package com.facebook;

import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
class RequestProgress {
    private final Handler callbackHandler;
    private long lastReportedProgress;
    private long maxProgress;
    private long progress;
    private final Request request;
    private final long threshold = Settings.getOnProgressThreshold();

    RequestProgress(Handler handler, Request request) {
        this.request = request;
        this.callbackHandler = handler;
    }

    void addProgress(long j) {
        this.progress += j;
        if (this.progress >= this.lastReportedProgress + this.threshold || this.progress >= this.maxProgress) {
            reportProgress();
        }
    }

    void addToMax(long j) {
        this.maxProgress += j;
    }

    long getMaxProgress() {
        return this.maxProgress;
    }

    long getProgress() {
        return this.progress;
    }

    void reportProgress() {
        if (this.progress > this.lastReportedProgress) {
            Request.Callback callback = this.request.getCallback();
            if (this.maxProgress <= 0 || !(callback instanceof Request.OnProgressCallback)) {
                return;
            }
            final long j = this.progress;
            final long j2 = this.maxProgress;
            final Request.OnProgressCallback onProgressCallback = (Request.OnProgressCallback) callback;
            if (this.callbackHandler == null) {
                onProgressCallback.onProgress(j, j2);
            } else {
                this.callbackHandler.post(new Runnable() { // from class: com.facebook.RequestProgress.1
                    @Override // java.lang.Runnable
                    public void run() {
                        onProgressCallback.onProgress(j, j2);
                    }
                });
            }
            this.lastReportedProgress = this.progress;
        }
    }
}
