package com.flurry.org.codehaus.jackson.map.util;

import com.dchoc.idead.tuner.Tuner;
import java.util.Date;
import java.util.GregorianCalendar;
import java.util.Locale;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes.dex */
public class ISO8601Utils {
    private static final String GMT_ID = "GMT";
    private static final TimeZone TIMEZONE_GMT = TimeZone.getTimeZone(GMT_ID);

    private static void checkOffset(String str, int i, char c) throws IndexOutOfBoundsException {
        char cCharAt = str.charAt(i);
        if (cCharAt != c) {
            throw new IndexOutOfBoundsException("Expected '" + c + "' character but found '" + cCharAt + "'");
        }
    }

    public static String format(Date date) {
        return format(date, false, TIMEZONE_GMT);
    }

    public static String format(Date date, boolean z) {
        return format(date, z, TIMEZONE_GMT);
    }

    public static String format(Date date, boolean z, TimeZone timeZone) {
        GregorianCalendar gregorianCalendar = new GregorianCalendar(timeZone, Locale.US);
        gregorianCalendar.setTime(date);
        StringBuilder sb = new StringBuilder("yyyy-MM-ddThh:mm:ss".length() + (z ? ".sss".length() : 0) + (timeZone.getRawOffset() == 0 ? "Z".length() : "+hh:mm".length()));
        padInt(sb, gregorianCalendar.get(1), "yyyy".length());
        sb.append('-');
        padInt(sb, gregorianCalendar.get(2) + 1, "MM".length());
        sb.append('-');
        padInt(sb, gregorianCalendar.get(5), "dd".length());
        sb.append('T');
        padInt(sb, gregorianCalendar.get(11), "hh".length());
        sb.append(':');
        padInt(sb, gregorianCalendar.get(12), "mm".length());
        sb.append(':');
        padInt(sb, gregorianCalendar.get(13), "ss".length());
        if (z) {
            sb.append('.');
            padInt(sb, gregorianCalendar.get(14), "sss".length());
        }
        int offset = timeZone.getOffset(gregorianCalendar.getTimeInMillis());
        if (offset != 0) {
            int iAbs = Math.abs((offset / Tuner.MINUTES_TO_MILLISECONDS) / 60);
            int iAbs2 = Math.abs((offset / Tuner.MINUTES_TO_MILLISECONDS) % 60);
            sb.append(offset < 0 ? '-' : '+');
            padInt(sb, iAbs, "hh".length());
            sb.append(':');
            padInt(sb, iAbs2, "mm".length());
        } else {
            sb.append('Z');
        }
        return sb.toString();
    }

    private static void padInt(StringBuilder sb, int i, int i2) {
        String string = Integer.toString(i);
        for (int length = i2 - string.length(); length > 0; length--) {
            sb.append('0');
        }
        sb.append(string);
    }

    public static Date parse(String str) {
        int i;
        String str2;
        int i2 = 0 + 4;
        try {
            int i3 = parseInt(str, 0, i2);
            checkOffset(str, i2, '-');
            int i4 = i2 + 1;
            int i5 = i4 + 2;
            int i6 = parseInt(str, i4, i5);
            checkOffset(str, i5, '-');
            int i7 = i5 + 1;
            int i8 = i7 + 2;
            int i9 = parseInt(str, i7, i8);
            checkOffset(str, i8, 'T');
            int i10 = i8 + 1;
            int i11 = i10 + 2;
            int i12 = parseInt(str, i10, i11);
            checkOffset(str, i11, ':');
            int i13 = i11 + 1;
            int i14 = i13 + 2;
            int i15 = parseInt(str, i13, i14);
            checkOffset(str, i14, ':');
            int i16 = i14 + 1;
            int i17 = i16 + 2;
            int i18 = parseInt(str, i16, i17);
            int i19 = 0;
            if (str.charAt(i17) == '.') {
                checkOffset(str, i17, '.');
                int i20 = i17 + 1;
                i2 = i20 + 3;
                i19 = parseInt(str, i20, i2);
                i = i2;
            } else {
                i = i17;
            }
            try {
                char cCharAt = str.charAt(i);
                if (cCharAt == '+' || cCharAt == '-') {
                    str2 = GMT_ID + str.substring(i);
                } else {
                    if (cCharAt != 'Z') {
                        throw new IndexOutOfBoundsException("Invalid time zone indicator " + cCharAt);
                    }
                    str2 = GMT_ID;
                }
                TimeZone timeZone = TimeZone.getTimeZone(str2);
                if (!timeZone.getID().equals(str2)) {
                    throw new IndexOutOfBoundsException();
                }
                GregorianCalendar gregorianCalendar = new GregorianCalendar(timeZone);
                gregorianCalendar.setLenient(false);
                gregorianCalendar.set(1, i3);
                gregorianCalendar.set(2, i6 - 1);
                gregorianCalendar.set(5, i9);
                gregorianCalendar.set(11, i12);
                gregorianCalendar.set(12, i15);
                gregorianCalendar.set(13, i18);
                gregorianCalendar.set(14, i19);
                return gregorianCalendar.getTime();
            } catch (IllegalArgumentException e) {
                e = e;
                throw new IllegalArgumentException("Failed to parse date " + str, e);
            } catch (IndexOutOfBoundsException e2) {
                e = e2;
                throw new IllegalArgumentException("Failed to parse date " + str, e);
            } catch (NumberFormatException e3) {
                e = e3;
                throw new IllegalArgumentException("Failed to parse date " + str, e);
            }
        } catch (IllegalArgumentException e4) {
            e = e4;
        } catch (IndexOutOfBoundsException e5) {
            e = e5;
        } catch (NumberFormatException e6) {
            e = e6;
        }
    }

    private static int parseInt(String str, int i, int i2) throws NumberFormatException {
        int i3;
        if (i < 0 || i2 > str.length() || i > i2) {
            throw new NumberFormatException(str);
        }
        int i4 = 0;
        if (i < i2) {
            i3 = i + 1;
            int iDigit = Character.digit(str.charAt(i), 10);
            if (iDigit < 0) {
                throw new NumberFormatException("Invalid number: " + str);
            }
            i4 = -iDigit;
        } else {
            i3 = i;
        }
        while (i3 < i2) {
            int i5 = i3 + 1;
            int iDigit2 = Character.digit(str.charAt(i3), 10);
            if (iDigit2 < 0) {
                throw new NumberFormatException("Invalid number: " + str);
            }
            i4 = (i4 * 10) - iDigit2;
            i3 = i5;
        }
        return -i4;
    }
}
