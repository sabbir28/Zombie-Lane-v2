package com.dchoc.opengl;

import java.nio.Buffer;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.DoubleBuffer;
import java.nio.FloatBuffer;
import java.nio.IntBuffer;
import java.nio.ShortBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.Map;
import java.util.WeakHashMap;

/* JADX INFO: loaded from: classes.dex */
public final class BufferUtils {
    private static final boolean trackDirectMemory = false;
    private static final Map<Buffer, Object> trackingHash = Collections.synchronizedMap(new WeakHashMap());
    private static final Object ref = new Object();

    public static Buffer clone(Buffer buffer) {
        if (buffer instanceof FloatBuffer) {
            return clone((FloatBuffer) buffer);
        }
        if (buffer instanceof ShortBuffer) {
            return clone((ShortBuffer) buffer);
        }
        if (buffer instanceof ByteBuffer) {
            return clone((ByteBuffer) buffer);
        }
        if (buffer instanceof IntBuffer) {
            return clone((IntBuffer) buffer);
        }
        if (buffer instanceof DoubleBuffer) {
            return clone((DoubleBuffer) buffer);
        }
        throw new UnsupportedOperationException();
    }

    public static ByteBuffer clone(ByteBuffer byteBuffer) {
        if (byteBuffer == null) {
            return null;
        }
        byteBuffer.rewind();
        ByteBuffer byteBufferCreateByteBuffer = byteBuffer.isDirect() ? createByteBuffer(byteBuffer.limit()) : ByteBuffer.allocate(byteBuffer.limit());
        byteBufferCreateByteBuffer.put(byteBuffer);
        return byteBufferCreateByteBuffer;
    }

    public static DoubleBuffer clone(DoubleBuffer doubleBuffer) {
        if (doubleBuffer == null) {
            return null;
        }
        doubleBuffer.rewind();
        DoubleBuffer doubleBufferCreateDoubleBuffer = doubleBuffer.isDirect() ? createDoubleBuffer(doubleBuffer.limit()) : DoubleBuffer.allocate(doubleBuffer.limit());
        doubleBufferCreateDoubleBuffer.put(doubleBuffer);
        return doubleBufferCreateDoubleBuffer;
    }

    public static FloatBuffer clone(FloatBuffer floatBuffer) {
        if (floatBuffer == null) {
            return null;
        }
        floatBuffer.rewind();
        FloatBuffer floatBufferCreateFloatBuffer = floatBuffer.isDirect() ? createFloatBuffer(floatBuffer.limit()) : FloatBuffer.allocate(floatBuffer.limit());
        floatBufferCreateFloatBuffer.put(floatBuffer);
        return floatBufferCreateFloatBuffer;
    }

    public static IntBuffer clone(IntBuffer intBuffer) {
        if (intBuffer == null) {
            return null;
        }
        intBuffer.rewind();
        IntBuffer intBufferCreateIntBuffer = intBuffer.isDirect() ? createIntBuffer(intBuffer.limit()) : IntBuffer.allocate(intBuffer.limit());
        intBufferCreateIntBuffer.put(intBuffer);
        return intBufferCreateIntBuffer;
    }

    public static ShortBuffer clone(ShortBuffer shortBuffer) {
        if (shortBuffer == null) {
            return null;
        }
        shortBuffer.rewind();
        ShortBuffer shortBufferCreateShortBuffer = shortBuffer.isDirect() ? createShortBuffer(shortBuffer.limit()) : ShortBuffer.allocate(shortBuffer.limit());
        shortBufferCreateShortBuffer.put(shortBuffer);
        return shortBufferCreateShortBuffer;
    }

    public static void copyInternal(FloatBuffer floatBuffer, int i, int i2, int i3) {
        float[] fArr = new float[i3];
        floatBuffer.position(i);
        floatBuffer.get(fArr);
        floatBuffer.position(i2);
        floatBuffer.put(fArr);
    }

    public static void copyInternalVector2(FloatBuffer floatBuffer, int i, int i2) {
        copyInternal(floatBuffer, i * 2, i2 * 2, 2);
    }

    public static void copyInternalVector3(FloatBuffer floatBuffer, int i, int i2) {
        copyInternal(floatBuffer, i * 3, i2 * 3, 3);
    }

    public static ByteBuffer createByteBuffer(int i) {
        ByteBuffer byteBufferOrder = ByteBuffer.allocateDirect(i).order(ByteOrder.nativeOrder());
        byteBufferOrder.clear();
        return byteBufferOrder;
    }

    public static ByteBuffer createByteBuffer(String str) {
        byte[] bytes = str.getBytes();
        ByteBuffer byteBufferCreateByteBuffer = createByteBuffer(bytes.length);
        byteBufferCreateByteBuffer.put(bytes);
        byteBufferCreateByteBuffer.flip();
        return byteBufferCreateByteBuffer;
    }

    public static ByteBuffer createByteBuffer(ByteBuffer byteBuffer, int i) {
        if (byteBuffer == null || byteBuffer.limit() != i) {
            return createByteBuffer(i);
        }
        byteBuffer.rewind();
        return byteBuffer;
    }

    public static ByteBuffer createByteBuffer(byte... bArr) {
        ByteBuffer byteBufferCreateByteBuffer = createByteBuffer(bArr.length);
        byteBufferCreateByteBuffer.put(bArr);
        byteBufferCreateByteBuffer.flip();
        return byteBufferCreateByteBuffer;
    }

    public static DoubleBuffer createDoubleBuffer(int i) {
        DoubleBuffer doubleBufferAsDoubleBuffer = ByteBuffer.allocateDirect(i * 8).order(ByteOrder.nativeOrder()).asDoubleBuffer();
        doubleBufferAsDoubleBuffer.clear();
        return doubleBufferAsDoubleBuffer;
    }

    public static DoubleBuffer createDoubleBuffer(DoubleBuffer doubleBuffer, int i) {
        if (doubleBuffer == null || doubleBuffer.limit() != i) {
            return createDoubleBuffer(i);
        }
        doubleBuffer.rewind();
        return doubleBuffer;
    }

    public static FloatBuffer createFloatBuffer(int i) {
        FloatBuffer floatBufferAsFloatBuffer = ByteBuffer.allocateDirect(i * 4).order(ByteOrder.nativeOrder()).asFloatBuffer();
        floatBufferAsFloatBuffer.clear();
        return floatBufferAsFloatBuffer;
    }

    public static FloatBuffer createFloatBuffer(float... fArr) {
        if (fArr == null) {
            return null;
        }
        FloatBuffer floatBufferCreateFloatBuffer = createFloatBuffer(fArr.length);
        floatBufferCreateFloatBuffer.clear();
        floatBufferCreateFloatBuffer.put(fArr);
        floatBufferCreateFloatBuffer.flip();
        return floatBufferCreateFloatBuffer;
    }

    public static IntBuffer createIntBuffer(int i) {
        IntBuffer intBufferAsIntBuffer = ByteBuffer.allocateDirect(i * 4).order(ByteOrder.nativeOrder()).asIntBuffer();
        intBufferAsIntBuffer.clear();
        return intBufferAsIntBuffer;
    }

    public static IntBuffer createIntBuffer(IntBuffer intBuffer, int i) {
        if (intBuffer == null || intBuffer.limit() != i) {
            return createIntBuffer(i);
        }
        intBuffer.rewind();
        return intBuffer;
    }

    public static IntBuffer createIntBuffer(int... iArr) {
        if (iArr == null) {
            return null;
        }
        IntBuffer intBufferCreateIntBuffer = createIntBuffer(iArr.length);
        intBufferCreateIntBuffer.clear();
        intBufferCreateIntBuffer.put(iArr);
        intBufferCreateIntBuffer.flip();
        return intBufferCreateIntBuffer;
    }

    public static ShortBuffer createShortBuffer(int i) {
        ShortBuffer shortBufferAsShortBuffer = ByteBuffer.allocateDirect(i * 2).order(ByteOrder.nativeOrder()).asShortBuffer();
        shortBufferAsShortBuffer.clear();
        return shortBufferAsShortBuffer;
    }

    public static ShortBuffer createShortBuffer(ShortBuffer shortBuffer, int i) {
        if (shortBuffer == null || shortBuffer.limit() != i) {
            return createShortBuffer(i);
        }
        shortBuffer.rewind();
        return shortBuffer;
    }

    public static ShortBuffer createShortBuffer(short... sArr) {
        if (sArr == null) {
            return null;
        }
        ShortBuffer shortBufferCreateShortBuffer = createShortBuffer(sArr.length);
        shortBufferCreateShortBuffer.clear();
        shortBufferCreateShortBuffer.put(sArr);
        shortBufferCreateShortBuffer.flip();
        return shortBufferCreateShortBuffer;
    }

    public static FloatBuffer createVector2Buffer(int i) {
        return createFloatBuffer(i * 2);
    }

    public static FloatBuffer createVector2Buffer(FloatBuffer floatBuffer, int i) {
        if (floatBuffer == null || floatBuffer.limit() != i * 2) {
            return createFloatBuffer(i * 2);
        }
        floatBuffer.rewind();
        return floatBuffer;
    }

    public static FloatBuffer createVector3Buffer(int i) {
        return createFloatBuffer(i * 3);
    }

    public static FloatBuffer createVector3Buffer(FloatBuffer floatBuffer, int i) {
        if (floatBuffer == null || floatBuffer.limit() != i * 3) {
            return createFloatBuffer(i * 3);
        }
        floatBuffer.rewind();
        return floatBuffer;
    }

    public static ByteBuffer ensureLargeEnough(ByteBuffer byteBuffer, int i) {
        if (byteBuffer != null && byteBuffer.remaining() >= i) {
            return byteBuffer;
        }
        int iPosition = byteBuffer != null ? byteBuffer.position() : 0;
        ByteBuffer byteBufferCreateByteBuffer = createByteBuffer(iPosition + i);
        if (byteBuffer != null) {
            byteBuffer.rewind();
            byteBufferCreateByteBuffer.put(byteBuffer);
            byteBufferCreateByteBuffer.position(iPosition);
        }
        return byteBufferCreateByteBuffer;
    }

    public static FloatBuffer ensureLargeEnough(FloatBuffer floatBuffer, int i) {
        if (floatBuffer != null && floatBuffer.remaining() >= i) {
            return floatBuffer;
        }
        int iPosition = floatBuffer != null ? floatBuffer.position() : 0;
        FloatBuffer floatBufferCreateFloatBuffer = createFloatBuffer(iPosition + i);
        if (floatBuffer != null) {
            floatBuffer.rewind();
            floatBufferCreateFloatBuffer.put(floatBuffer);
            floatBufferCreateFloatBuffer.position(iPosition);
        }
        return floatBufferCreateFloatBuffer;
    }

    public static ShortBuffer ensureLargeEnough(ShortBuffer shortBuffer, int i) {
        if (shortBuffer != null && shortBuffer.remaining() >= i) {
            return shortBuffer;
        }
        int iPosition = shortBuffer != null ? shortBuffer.position() : 0;
        ShortBuffer shortBufferCreateShortBuffer = createShortBuffer(iPosition + i);
        if (shortBuffer != null) {
            shortBuffer.rewind();
            shortBufferCreateShortBuffer.put(shortBuffer);
            shortBufferCreateShortBuffer.position(iPosition);
        }
        return shortBufferCreateShortBuffer;
    }

    public static float[] getFloatArray(FloatBuffer floatBuffer) {
        if (floatBuffer == null) {
            return null;
        }
        floatBuffer.clear();
        float[] fArr = new float[floatBuffer.limit()];
        for (int i = 0; i < fArr.length; i++) {
            fArr[i] = floatBuffer.get();
        }
        return fArr;
    }

    public static int[] getIntArray(IntBuffer intBuffer) {
        if (intBuffer == null) {
            return null;
        }
        intBuffer.clear();
        int[] iArr = new int[intBuffer.limit()];
        for (int i = 0; i < iArr.length; i++) {
            iArr[i] = intBuffer.get();
        }
        return iArr;
    }

    public static void printCurrentDirectMemory(StringBuilder sb) {
        int iCapacity;
        int iCapacity2;
        int iCapacity3;
        int iCapacity4;
        int iCapacity5;
        int i;
        int i2;
        int i3;
        int i4;
        long jCapacity;
        int i5;
        long j = 0;
        ArrayList arrayList = new ArrayList(trackingHash.keySet());
        int i6 = 0;
        int i7 = 0;
        int i8 = 0;
        int i9 = 0;
        int i10 = 0;
        int i11 = 0;
        int i12 = 0;
        int i13 = 0;
        int i14 = 0;
        int i15 = 0;
        Iterator it = arrayList.iterator();
        while (true) {
            int i16 = i14;
            iCapacity = i15;
            int i17 = i13;
            iCapacity2 = i16;
            int i18 = i12;
            iCapacity3 = i17;
            int i19 = i11;
            iCapacity4 = i18;
            int i20 = i10;
            iCapacity5 = i19;
            int i21 = i9;
            i = i20;
            int i22 = i8;
            i2 = i21;
            int i23 = i7;
            i3 = i22;
            int i24 = i6;
            i4 = i23;
            jCapacity = j;
            i5 = i24;
            if (!it.hasNext()) {
                break;
            }
            Buffer buffer = (Buffer) it.next();
            if (buffer instanceof ByteBuffer) {
                jCapacity += (long) buffer.capacity();
                iCapacity4 += buffer.capacity();
                i4++;
            } else if (buffer instanceof FloatBuffer) {
                jCapacity += (long) (buffer.capacity() * 4);
                iCapacity5 += buffer.capacity() * 4;
                i5++;
            } else if (buffer instanceof IntBuffer) {
                jCapacity += (long) (buffer.capacity() * 4);
                iCapacity3 += buffer.capacity() * 4;
                i3++;
            } else if (buffer instanceof ShortBuffer) {
                jCapacity += (long) (buffer.capacity() * 2);
                iCapacity2 += buffer.capacity() * 2;
                i2++;
            } else if (buffer instanceof DoubleBuffer) {
                jCapacity += (long) (buffer.capacity() * 8);
                iCapacity += buffer.capacity() * 8;
                i++;
            }
            i15 = iCapacity;
            i14 = iCapacity2;
            i13 = iCapacity3;
            i12 = iCapacity4;
            i11 = iCapacity5;
            i10 = i;
            i9 = i2;
            i8 = i3;
            i7 = i4;
            i6 = i5;
            j = jCapacity;
        }
        long jFreeMemory = Runtime.getRuntime().totalMemory() - Runtime.getRuntime().freeMemory();
        boolean z = sb == null;
        if (sb == null) {
            sb = new StringBuilder();
        }
        sb.append("Existing buffers: ").append(arrayList.size()).append("\n");
        sb.append("(b: ").append(i4).append("  f: ").append(i5).append("  i: ").append(i3).append("  s: ").append(i2).append("  d: ").append(i).append(")").append("\n");
        sb.append("Total   heap memory held: ").append(jFreeMemory / 1024).append("kb\n");
        sb.append("Total direct memory held: ").append(jCapacity / 1024).append("kb\n");
        sb.append("(b: ").append(iCapacity4 / 1024).append("kb  f: ").append(iCapacity5 / 1024).append("kb  i: ").append(iCapacity3 / 1024).append("kb  s: ").append(iCapacity2 / 1024).append("kb  d: ").append(iCapacity / 1024).append("kb)").append("\n");
        if (z) {
        }
    }
}
