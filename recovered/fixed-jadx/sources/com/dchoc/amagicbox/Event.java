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

    public String getParams() {
        return this.params;
    }

    public int getTimestamp() {
        return this.timestamp;
    }

    public void setId(int i) {
        this.id = i;
    }

    public void setParams(String str) {
        this.params = str;
    }

    public void setTimestamp(int i) {
        this.timestamp = i;
    }

    public String toString() {
        return "Event [id=" + this.id + ", timestamp=" + this.timestamp + ", params=" + this.params + "]";
    }
}
