package com.dchoc.idead.touch;

import com.facebook.internal.AnalyticsEvents;

/* JADX INFO: loaded from: classes.dex */
public class TouchEvent {
    public static final int ID_UNKNOWN = -1;
    public static final int TYPE_DRAGGED = 1;
    public static final int TYPE_GESTURE = 4;
    public static final int TYPE_HOLD = 5;
    public static final int TYPE_NONE = -1;
    public static final int TYPE_PRESSED = 0;
    public static final int TYPE_RELEASED = 2;
    public static final int TYPE_TAPPED = 3;
    private boolean mConsumed;
    private int mDeltaX;
    private int mDeltaY;
    private int mId;
    private int mInitialX;
    private int mInitialY;
    private int mType;
    private int mX;
    private int mY;

    public TouchEvent() {
        init(-1, -1, -1, -1, -1, -1, true);
    }

    public TouchEvent(int x, int y, int initialX, int initialY, int type, int id) {
        init(x, y, initialX, initialY, type, id, false);
    }

    public void assign(TouchEvent other) {
        init(other.mX, other.mY, other.mInitialX, other.mInitialY, other.mType, other.mId, other.mConsumed);
    }

    public void calculateDelta(int originX, int originY) {
        this.mDeltaX = this.mX - originX;
        this.mDeltaY = this.mY - originY;
    }

    public int getDeltaX() {
        return this.mDeltaX;
    }

    public int getDeltaY() {
        return this.mDeltaY;
    }

    public int getId() {
        return this.mId;
    }

    public int getInitialX() {
        return this.mInitialX;
    }

    public int getInitialY() {
        return this.mInitialY;
    }

    public int getType() {
        return this.mType;
    }

    public int getX() {
        return this.mX;
    }

    public int getY() {
        return this.mY;
    }

    public void init(int x, int y, int initialX, int initialY, int type, int id, boolean consumed) {
        this.mX = x;
        this.mY = y;
        this.mInitialX = initialX;
        this.mInitialY = initialY;
        this.mType = type;
        this.mConsumed = consumed;
        calculateDelta(this.mInitialX, this.mInitialY);
    }

    public boolean isConsumed() {
        return this.mConsumed;
    }

    public void setConsumed(boolean consumed) {
        this.mConsumed = consumed;
    }

    public void setDelta(int deltaX, int deltaY) {
        this.mDeltaX = deltaX;
        this.mDeltaY = deltaY;
    }

    public void setPosition(int x, int y) {
        this.mX = x;
        this.mY = y;
    }

    public void setType(int type) {
        this.mType = type;
    }

    public String toString() {
        String typeName;
        switch (this.mType) {
            case TYPE_PRESSED:
                typeName = "Pressed";
                break;
            case TYPE_DRAGGED:
                typeName = "Dragged";
                break;
            case TYPE_RELEASED:
                typeName = "Released";
                break;
            case TYPE_TAPPED:
                typeName = "Tapped";
                break;
            default:
                typeName = AnalyticsEvents.PARAMETER_DIALOG_OUTCOME_VALUE_UNKNOWN;
                break;
        }
        return "Type: " + typeName
                + " Position: " + this.mX + " " + this.mY
                + " Initial: " + this.mInitialX + " " + this.mInitialY
                + " Delta: " + this.mDeltaX + " " + this.mDeltaY
                + " Id: " + this.mId;
    }
}
