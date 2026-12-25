package com.dchoc.amagicbox;

import android.content.Context;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public class EventsQueue {
    private static int maxSize = 30000;
    private int batchSize;
    private DBStore dbStore;
    private int size;

    protected EventsQueue(Context ctx, int batchSize) {
        this.dbStore = DBStore.getInstance(ctx);
        this.batchSize = batchSize;
    }

    protected void enqueue(Event event) {
        if (this.size > maxSize) {
            deleteBatch();
        }
        this.dbStore.insertEvents(event);
    }

    protected List<Event> peekBatch() {
        return this.dbStore.getEvents(this.batchSize);
    }

    protected void deleteBatch() {
        this.dbStore.deleteEvents(this.batchSize);
    }

    protected void deleteAll() {
        this.dbStore.deleteAll();
    }

    protected int size() {
        this.size = this.dbStore.getAllEventsCount();
        return this.size;
    }
}
