package com.dchoc.amagicbox;

import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class CRMSession {
    private int appFriends;
    private int appNeighbors;
    private int friends;
    Map<Constants.EventParameter, String> params;

    public CRMSession(int friends, int appFriends, int appNeighbours, Map<Constants.EventParameter, String> params) {
        this.friends = friends < 0 ? 0 : friends;
        this.appFriends = appFriends < 0 ? 0 : appFriends;
        this.appNeighbors = this.appNeighbors >= 0 ? this.appNeighbors : 0;
        this.params = params;
    }

    public int getFriends() {
        return this.friends;
    }

    public int getAppFriends() {
        return this.appFriends;
    }

    public int getAppNeighbors() {
        return this.appNeighbors;
    }

    public Map<Constants.EventParameter, String> getParams() {
        return this.params;
    }

    public String toString() {
        return "CRMSession [friends=" + this.friends + ", appFriends=" + this.appFriends + ", appNeighbors=" + this.appNeighbors + ", params=" + this.params + "]";
    }
}
