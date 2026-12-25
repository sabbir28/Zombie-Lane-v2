package com.dchoc.amagicbox;

import java.io.Serializable;

/* JADX INFO: loaded from: classes.dex */
public class Event implements Serializable {
    private static final long serialVersionUID = 1;
    private int id;
    private String params;
    private int timestamp;

    public int getId() {
        return this.id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getTimestamp() {
        return this.timestamp;
    }

    public void setTimestamp(int timestamp) {
        this.timestamp = timestamp;
    }

    public String getParams() {
        return this.params;
    }

    public void setParams(String params) {
        this.params = params;
    }

    public String toString() {
        return "Event [id=" + this.id + ", timestamp=" + this.timestamp + ", params=" + this.params + "]";
    }
}
