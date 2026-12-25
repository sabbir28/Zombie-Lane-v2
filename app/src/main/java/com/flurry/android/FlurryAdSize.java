package com.flurry.android;

public enum FlurryAdSize {
    BANNER_TOP(1),
    BANNER_BOTTOM(2),
    FULLSCREEN(3);

    private final int value;

    FlurryAdSize(int value) {
        this.value = value;
    }

    public int getValue() {
        return value;
    }
}
