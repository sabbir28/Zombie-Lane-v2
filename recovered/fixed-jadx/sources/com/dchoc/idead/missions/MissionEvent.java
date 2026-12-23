package com.dchoc.idead.missions;

import com.dchoc.idead.events.EventManager;
import com.dchoc.idead.events.TimedEvent;
import com.dchoc.toolkit.DChocByteArray;
import com.dchoc.toolkit.ToolkitHelpers;
import java.io.EOFException;

/* JADX INFO: loaded from: classes.dex */
public class MissionEvent {
    private int mDelay;
    private int[] mEventParamters;
    private int mEventType;
    private int mMissionID = -1;
    private int mMissionType = -1;

    public MissionEvent(DChocByteArray dChocByteArray, boolean z) throws EOFException {
        loadData(dChocByteArray, z);
    }

    public void execute(Mission mission) {
        EventManager.addEvent(new TimedEvent(this.mDelay, this.mEventType, this.mEventParamters, mission));
    }

    public int getMissionID() {
        return this.mMissionID;
    }

    public int getMissionType() {
        return this.mMissionType;
    }

    protected void loadData(DChocByteArray dChocByteArray, boolean z) throws EOFException {
        if (z) {
            this.mMissionType = dChocByteArray.readInt();
        } else {
            this.mMissionID = dChocByteArray.readInt();
        }
        this.mEventType = dChocByteArray.readInt();
        this.mEventParamters = ToolkitHelpers.readIntArray(dChocByteArray);
        this.mDelay = dChocByteArray.readInt();
        if (z) {
            return;
        }
        dChocByteArray.readBoolean();
    }
}
