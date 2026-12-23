package org.alljoyn.bus;

/* JADX INFO: loaded from: classes.dex */
public class Mutable {

    public static class IntegerValue {
        public int value;

        public IntegerValue() {
            this.value = 0;
        }

        public IntegerValue(int i) {
            this.value = i;
        }
    }

    public static class ShortValue {
        public short value;

        public ShortValue() {
            this.value = (short) 0;
        }

        public ShortValue(short s) {
            this.value = s;
        }
    }

    public static class StringValue {
        public String value;

        public StringValue() {
            this.value = "";
        }

        public StringValue(String str) {
            this.value = str;
        }
    }
}
