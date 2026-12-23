package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.AvroRuntimeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.generic.GenericDatumReader;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class BinaryData {
    private static final ThreadLocal<Decoders> DECODERS = new ThreadLocal<Decoders>() { // from class: com.flurry.org.apache.avro.io.BinaryData.1
        /* JADX INFO: Access modifiers changed from: protected */
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.lang.ThreadLocal
        public Decoders initialValue() {
            return new Decoders();
        }
    };
    private static final ThreadLocal<HashData> HASH_DATA = new ThreadLocal<HashData>() { // from class: com.flurry.org.apache.avro.io.BinaryData.2
        /* JADX INFO: Access modifiers changed from: protected */
        /* JADX WARN: Can't rename method to resolve collision */
        @Override // java.lang.ThreadLocal
        public HashData initialValue() {
            return new HashData();
        }
    };

    private static class Decoders {
        private final BinaryDecoder d1 = new BinaryDecoder(new byte[0], 0, 0);
        private final BinaryDecoder d2 = new BinaryDecoder(new byte[0], 0, 0);
        private final BinaryDecoder.BufferAccessor b1 = this.d1.getBufferAccessor();
        private final BinaryDecoder.BufferAccessor b2 = this.d2.getBufferAccessor();

        public void set(byte[] bArr, int i, int i2, byte[] bArr2, int i3, int i4) {
            this.d1.configure(bArr, i, i2);
            this.d2.configure(bArr2, i3, i4);
        }
    }

    private static class HashData {
        private final BinaryDecoder decoder = new BinaryDecoder(new byte[0], 0, 0);
        private final BinaryDecoder.BufferAccessor bytes = this.decoder.getBufferAccessor();

        public void set(byte[] bArr, int i, int i2) {
            this.decoder.configure(bArr, i, i2);
        }
    }

    private BinaryData() {
    }

    private static int compare(Decoders decoders, Schema schema) throws IOException {
        BinaryDecoder binaryDecoder = decoders.d1;
        BinaryDecoder binaryDecoder2 = decoders.d2;
        switch (schema.getType()) {
            case RECORD:
                for (Schema.Field field : schema.getFields()) {
                    if (field.order() == Schema.Field.Order.IGNORE) {
                        GenericDatumReader.skip(field.schema(), binaryDecoder);
                        GenericDatumReader.skip(field.schema(), binaryDecoder2);
                    } else {
                        int iCompare = compare(decoders, field.schema());
                        if (iCompare != 0) {
                            if (field.order() == Schema.Field.Order.DESCENDING) {
                                iCompare = -iCompare;
                            }
                            return iCompare;
                        }
                    }
                }
                return 0;
            case ENUM:
            case INT:
                int i = binaryDecoder.readInt();
                int i2 = binaryDecoder2.readInt();
                if (i == i2) {
                    return 0;
                }
                return i > i2 ? 1 : -1;
            case LONG:
                long j = binaryDecoder.readLong();
                long j2 = binaryDecoder2.readLong();
                if (j == j2) {
                    return 0;
                }
                return j > j2 ? 1 : -1;
            case ARRAY:
                long j3 = 0;
                long j4 = 0;
                long j5 = 0;
                long j6 = 0;
                long j7 = 0;
                while (true) {
                    if (j4 == 0) {
                        j4 = binaryDecoder.readLong();
                        if (j4 < 0) {
                            j4 = -j4;
                            binaryDecoder.readLong();
                        }
                        j6 += j4;
                    }
                    if (j5 == 0) {
                        j5 = binaryDecoder2.readLong();
                        if (j5 < 0) {
                            j5 = -j5;
                            binaryDecoder2.readLong();
                        }
                        j7 += j5;
                    }
                    if (j4 != 0 && j5 != 0) {
                        long jMin = Math.min(j6, j7);
                        while (j3 < jMin) {
                            int iCompare2 = compare(decoders, schema.getElementType());
                            if (iCompare2 != 0) {
                                return iCompare2;
                            }
                            j3++;
                            j4--;
                            j5--;
                        }
                    }
                }
                if (j6 == j7) {
                    return 0;
                }
                return j6 > j7 ? 1 : -1;
            case MAP:
                throw new AvroRuntimeException("Can't compare maps!");
            case UNION:
                int i3 = binaryDecoder.readInt();
                int i4 = binaryDecoder2.readInt();
                return i3 == i4 ? compare(decoders, schema.getTypes().get(i3)) : i3 - i4;
            case FIXED:
                int fixedSize = schema.getFixedSize();
                int iCompareBytes = compareBytes(decoders.b1.getBuf(), decoders.b1.getPos(), fixedSize, decoders.b2.getBuf(), decoders.b2.getPos(), fixedSize);
                decoders.d1.skipFixed(fixedSize);
                decoders.d2.skipFixed(fixedSize);
                return iCompareBytes;
            case STRING:
            case BYTES:
                int i5 = binaryDecoder.readInt();
                int i6 = binaryDecoder2.readInt();
                int iCompareBytes2 = compareBytes(decoders.b1.getBuf(), decoders.b1.getPos(), i5, decoders.b2.getBuf(), decoders.b2.getPos(), i6);
                decoders.d1.skipFixed(i5);
                decoders.d2.skipFixed(i6);
                return iCompareBytes2;
            case FLOAT:
                float f = binaryDecoder.readFloat();
                float f2 = binaryDecoder2.readFloat();
                if (f == f2) {
                    return 0;
                }
                return f > f2 ? 1 : -1;
            case DOUBLE:
                double d = binaryDecoder.readDouble();
                double d2 = binaryDecoder2.readDouble();
                if (d == d2) {
                    return 0;
                }
                return d > d2 ? 1 : -1;
            case BOOLEAN:
                boolean z = binaryDecoder.readBoolean();
                if (z == binaryDecoder2.readBoolean()) {
                    return 0;
                }
                return z ? 1 : -1;
            case NULL:
                return 0;
            default:
                throw new AvroRuntimeException("Unexpected schema to compare!");
        }
    }

    public static int compare(byte[] bArr, int i, int i2, byte[] bArr2, int i3, int i4, Schema schema) {
        Decoders decoders = DECODERS.get();
        decoders.set(bArr, i, i2, bArr2, i3, i4);
        try {
            return compare(decoders, schema);
        } catch (IOException e) {
            throw new AvroRuntimeException(e);
        }
    }

    public static int compare(byte[] bArr, int i, byte[] bArr2, int i2, Schema schema) {
        return compare(bArr, i, bArr.length - i, bArr2, i2, bArr2.length - i2, schema);
    }

    public static int compareBytes(byte[] bArr, int i, int i2, byte[] bArr2, int i3, int i4) {
        int i5 = i + i2;
        int i6 = i3 + i4;
        int i7 = i;
        for (int i8 = i3; i7 < i5 && i8 < i6; i8++) {
            int i9 = bArr[i7] & 255;
            int i10 = bArr2[i8] & 255;
            if (i9 != i10) {
                return i9 - i10;
            }
            i7++;
        }
        return i2 - i4;
    }

    public static int encodeBoolean(boolean z, byte[] bArr, int i) {
        bArr[i] = z ? (byte) 1 : (byte) 0;
        return 1;
    }

    public static int encodeDouble(double d, byte[] bArr, int i) {
        long jDoubleToRawLongBits = Double.doubleToRawLongBits(d);
        int i2 = (int) (jDoubleToRawLongBits & (-1));
        int i3 = (int) ((jDoubleToRawLongBits >>> 32) & (-1));
        bArr[i] = (byte) (i2 & 255);
        bArr[i + 4] = (byte) (i3 & 255);
        bArr[i + 5] = (byte) ((i3 >>> 8) & 255);
        bArr[i + 1] = (byte) ((i2 >>> 8) & 255);
        bArr[i + 2] = (byte) ((i2 >>> 16) & 255);
        bArr[i + 6] = (byte) ((i3 >>> 16) & 255);
        bArr[i + 7] = (byte) ((i3 >>> 24) & 255);
        bArr[i + 3] = (byte) ((i2 >>> 24) & 255);
        return 8;
    }

    public static int encodeFloat(float f, byte[] bArr, int i) {
        int iFloatToRawIntBits = Float.floatToRawIntBits(f);
        bArr[i] = (byte) (iFloatToRawIntBits & 255);
        bArr[i + 1] = (byte) ((iFloatToRawIntBits >>> 8) & 255);
        bArr[i + 2] = (byte) ((iFloatToRawIntBits >>> 16) & 255);
        int i2 = 1 + 1 + 1 + 1;
        bArr[i + 3] = (byte) ((iFloatToRawIntBits >>> 24) & 255);
        return 4;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0047 A[PHI: r0 r5
      0x0047: PHI (r0v2 int) = (r0v1 int), (r0v3 int) binds: [B:5:0x0018, B:9:0x0032] A[DONT_GENERATE, DONT_INLINE]
      0x0047: PHI (r5v4 int) = (r5v3 int), (r5v6 int) binds: [B:5:0x0018, B:9:0x0032] A[DONT_GENERATE, DONT_INLINE]] */
    public static int encodeInt(int i, byte[] bArr, int i2) {
        int i3 = (i << 1) ^ (i >> 31);
        if ((i3 & (-128)) != 0) {
            int i4 = i2 + 1;
            bArr[i2] = (byte) ((i3 | 128) & 255);
            i3 >>>= 7;
            if (i3 > 127) {
                i2 = i4 + 1;
                bArr[i4] = (byte) ((i3 | 128) & 255);
                i3 >>>= 7;
                if (i3 > 127) {
                    i4 = i2 + 1;
                    bArr[i2] = (byte) ((i3 | 128) & 255);
                    i3 >>>= 7;
                    if (i3 > 127) {
                        i2 = i4 + 1;
                        bArr[i4] = (byte) ((i3 | 128) & 255);
                        i3 >>>= 7;
                    } else {
                        i2 = i4;
                    }
                }
            } else {
                i2 = i4;
            }
        }
        bArr[i2] = (byte) i3;
        return (i2 + 1) - i2;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x00cb A[PHI: r0 r6
      0x00cb: PHI (r0v2 int) = (r0v1 int), (r0v3 int), (r0v4 int), (r0v5 int) binds: [B:5:0x0025, B:9:0x004d, B:13:0x0075, B:17:0x009d] A[DONT_GENERATE, DONT_INLINE]
      0x00cb: PHI (r6v4 long) = (r6v3 long), (r6v6 long), (r6v8 long), (r6v10 long) binds: [B:5:0x0025, B:9:0x004d, B:13:0x0075, B:17:0x009d] A[DONT_GENERATE, DONT_INLINE]] */
    public static int encodeLong(long j, byte[] bArr, int i) {
        long j2 = (j << 1) ^ (j >> 63);
        if (((-128) & j2) != 0) {
            int i2 = i + 1;
            bArr[i] = (byte) ((128 | j2) & 255);
            j2 >>>= 7;
            if (j2 > 127) {
                i = i2 + 1;
                bArr[i2] = (byte) ((128 | j2) & 255);
                j2 >>>= 7;
                if (j2 > 127) {
                    i2 = i + 1;
                    bArr[i] = (byte) ((128 | j2) & 255);
                    j2 >>>= 7;
                    if (j2 > 127) {
                        i = i2 + 1;
                        bArr[i2] = (byte) ((128 | j2) & 255);
                        j2 >>>= 7;
                        if (j2 > 127) {
                            i2 = i + 1;
                            bArr[i] = (byte) ((128 | j2) & 255);
                            j2 >>>= 7;
                            if (j2 > 127) {
                                i = i2 + 1;
                                bArr[i2] = (byte) ((128 | j2) & 255);
                                j2 >>>= 7;
                                if (j2 > 127) {
                                    i2 = i + 1;
                                    bArr[i] = (byte) ((128 | j2) & 255);
                                    j2 >>>= 7;
                                    if (j2 > 127) {
                                        i = i2 + 1;
                                        bArr[i2] = (byte) ((128 | j2) & 255);
                                        j2 >>>= 7;
                                        if (j2 > 127) {
                                            bArr[i] = (byte) ((128 | j2) & 255);
                                            j2 >>>= 7;
                                            i++;
                                        }
                                    } else {
                                        i = i2;
                                    }
                                }
                            } else {
                                i = i2;
                            }
                        }
                    } else {
                        i = i2;
                    }
                }
            } else {
                i = i2;
            }
        }
        bArr[i] = (byte) j2;
        return (i + 1) - i;
    }

    private static int hashBytes(int i, HashData hashData, int i2, boolean z) throws IOException {
        int i3 = i;
        byte[] buf = hashData.bytes.getBuf();
        int pos = hashData.bytes.getPos();
        int i4 = pos + i2;
        if (z) {
            for (int i5 = i4 - 1; i5 >= pos; i5--) {
                i3 = (i3 * 31) + buf[i5];
            }
        } else {
            for (int i6 = pos; i6 < i4; i6++) {
                i3 = (i3 * 31) + buf[i6];
            }
        }
        hashData.decoder.skipFixed(i2);
        return i3;
    }

    private static int hashCode(HashData hashData, Schema schema) throws IOException {
        BinaryDecoder binaryDecoder = hashData.decoder;
        switch (schema.getType()) {
            case RECORD:
                int iHashCode = 1;
                for (Schema.Field field : schema.getFields()) {
                    if (field.order() == Schema.Field.Order.IGNORE) {
                        GenericDatumReader.skip(field.schema(), binaryDecoder);
                    } else {
                        iHashCode = (iHashCode * 31) + hashCode(hashData, field.schema());
                    }
                }
                return iHashCode;
            case ENUM:
            case INT:
                return binaryDecoder.readInt();
            case LONG:
                long j = binaryDecoder.readLong();
                return (int) ((j >>> 32) ^ j);
            case ARRAY:
                Schema elementType = schema.getElementType();
                int iHashCode2 = 1;
                for (long arrayStart = binaryDecoder.readArrayStart(); arrayStart != 0; arrayStart = binaryDecoder.arrayNext()) {
                    for (long j2 = 0; j2 < arrayStart; j2++) {
                        iHashCode2 = (iHashCode2 * 31) + hashCode(hashData, elementType);
                    }
                }
                return iHashCode2;
            case MAP:
                throw new AvroRuntimeException("Can't hashCode maps!");
            case UNION:
                return hashCode(hashData, schema.getTypes().get(binaryDecoder.readInt()));
            case FIXED:
                return hashBytes(1, hashData, schema.getFixedSize(), false);
            case STRING:
                return hashBytes(0, hashData, binaryDecoder.readInt(), false);
            case BYTES:
                return hashBytes(1, hashData, binaryDecoder.readInt(), true);
            case FLOAT:
                return Float.floatToIntBits(binaryDecoder.readFloat());
            case DOUBLE:
                long jDoubleToLongBits = Double.doubleToLongBits(binaryDecoder.readDouble());
                return (int) ((jDoubleToLongBits >>> 32) ^ jDoubleToLongBits);
            case BOOLEAN:
                return binaryDecoder.readBoolean() ? 1231 : 1237;
            case NULL:
                return 0;
            default:
                throw new AvroRuntimeException("Unexpected schema to hashCode!");
        }
    }

    public static int hashCode(byte[] bArr, int i, int i2, Schema schema) {
        HashData hashData = HASH_DATA.get();
        hashData.set(bArr, i, i2);
        try {
            return hashCode(hashData, schema);
        } catch (IOException e) {
            throw new AvroRuntimeException(e);
        }
    }

    public static int skipLong(byte[] bArr, int i) {
        int i2 = i + 1;
        byte b = bArr[i];
        while ((b & 128) != 0) {
            b = bArr[i2];
            i2++;
        }
        return i2;
    }
}
