package com.dchoc.toolkit;

import com.dchoc.imagefont.ImageFont;
import com.tapjoy.TapjoyConstants;
import java.util.Vector;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.Graphics;

/* JADX INFO: loaded from: classes.dex */
public class Debugger {
    public static final boolean ASSERT_ON = false;
    private static final int BUFFER_SIZE = 5;
    private static final int CLEAR_TIME = 10000;
    public static final boolean DEBUG = false;
    private static final int DEBUGGER_TEXT_BACKGROUND_COLOR = 0;
    private static final int DEBUGGER_TEXT_COLOR = 16777215;
    public static final boolean DEBUG_TOOLKIT = false;
    public static final boolean EXCEPTION_ON = false;
    public static final boolean PP_VERBOSE_ON = false;
    public static final boolean PROFILER_ON = false;
    public static final boolean USE_RMS = false;
    public static final boolean VERBOSE_ON = false;
    private static long sm_timer;
    private static String[] sm_buffer = new String[5];
    private static int sm_bufferIndex = 0;
    private static String sm_timerString = "";
    private static String sm_heapUsage = "";
    private static boolean sm_read = false;
    private static long sm_prevTime = 0;
    private static long sm_clearTimer = TapjoyConstants.TIMER_INCREMENT;
    private static Font sm_font = Font.getFont(32, 0, 8);
    private static int sm_heartBeat = 0;

    private static void addToBuffer(String str) {
        sm_buffer[sm_bufferIndex] = str;
        sm_bufferIndex++;
        sm_bufferIndex %= 5;
        sm_clearTimer = TapjoyConstants.TIMER_INCREMENT;
    }

    public static void clear() {
        for (int i = 0; i < sm_buffer.length; i++) {
            sm_buffer[i] = null;
        }
        sm_timerString = "";
        sm_heapUsage = "";
    }

    public static void doAssert(boolean z, String str) {
    }

    public static void doDraw(Graphics graphics) {
        int i = 0;
        long jCurrentTimeMillis = System.currentTimeMillis();
        Font font = graphics.getFont();
        graphics.setFont(sm_font);
        int height = sm_font.getHeight() + 3;
        if (sm_prevTime != 0) {
            sm_clearTimer -= jCurrentTimeMillis - sm_prevTime;
        }
        sm_prevTime = jCurrentTimeMillis;
        if (sm_clearTimer <= 0) {
            clear();
            sm_clearTimer = TapjoyConstants.TIMER_INCREMENT;
        }
        int screenWidth = Toolkit.getScreenWidth() >> 3;
        graphics.setColor(0);
        graphics.fillRect((sm_heartBeat & 7) * screenWidth, 0, screenWidth, 2);
        graphics.setColor(16777215);
        graphics.fillRect(((sm_heartBeat + 1) & 7) * screenWidth, 0, screenWidth, 2);
        sm_heartBeat = (sm_heartBeat + 1) & 7;
        int i2 = sm_bufferIndex > 0 ? sm_bufferIndex - 1 : 4;
        do {
            if (sm_buffer[i2] != null) {
                String[] strArrSplitString = splitString(sm_buffer[i2], sm_font, Toolkit.getScreenWidth());
                int i3 = i;
                for (int i4 = 0; i4 < strArrSplitString.length; i4++) {
                    graphics.setColor(0);
                    graphics.drawString(strArrSplitString[i4], 1, i3 - 1, 20);
                    graphics.drawString(strArrSplitString[i4], 1, i3 + 1, 20);
                    graphics.drawString(strArrSplitString[i4], 0, i3, 20);
                    graphics.drawString(strArrSplitString[i4], 2, i3, 20);
                    graphics.setColor(16777215);
                    graphics.drawString(strArrSplitString[i4], 1, i3, 20);
                    i3 += height;
                }
                i = i3;
            }
            i2--;
            if (i2 < 0) {
                i2 = 4;
            }
        } while (i2 != sm_bufferIndex);
        graphics.setFont(font);
    }

    public static void exceptionCaught(Throwable th, String str) {
    }

    public static void heapUsage() {
    }

    private static String[] splitString(String str, Font font, int i) {
        boolean z;
        int length = str.length();
        Vector vector = new Vector();
        int iIndexOf = 0;
        int i2 = 0;
        while (iIndexOf < length) {
            iIndexOf = str.indexOf(ImageFont.LINE_CHANGE_SYMBOL, i2);
            if (iIndexOf == -1) {
                iIndexOf = length;
            }
            boolean z2 = false;
            while (!z2) {
                int i3 = -1;
                int iStringWidth = 0;
                int i4 = i2;
                while (iStringWidth < i && i4 < iIndexOf) {
                    char cCharAt = str.charAt(i4);
                    iStringWidth += font.stringWidth("" + cCharAt);
                    i4++;
                    if (cCharAt == ' ') {
                        i3 = i4;
                    }
                }
                if (i4 == iIndexOf && iStringWidth <= i) {
                    z = true;
                } else if (i3 != -1) {
                    i4 = i3;
                    z = z2;
                } else {
                    i4--;
                    z = z2;
                }
                vector.addElement(str.substring(i2, i4));
                if (z && i4 < length) {
                    i4 += 2;
                }
                z2 = z;
                i2 = i4;
            }
        }
        String[] strArr = new String[vector.size()];
        for (int i5 = 0; i5 < strArr.length; i5++) {
            strArr[i5] = ((String) vector.elementAt(i5)).trim();
        }
        return strArr;
    }

    public static void startTimer() {
    }

    public static void stopTimer() {
    }

    public static void verbose(String str) {
    }

    public static void verbosePP(String str) {
    }
}
