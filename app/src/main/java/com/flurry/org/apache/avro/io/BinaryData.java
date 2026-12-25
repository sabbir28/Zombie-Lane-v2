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

    private BinaryData() {
    }

    private static class Decoders {
        private final BinaryDecoder d1 = new BinaryDecoder(new byte[0], 0, 0);
        private final BinaryDecoder d2 = new BinaryDecoder(new byte[0], 0, 0);
        private final BinaryDecoder.BufferAccessor b1 = this.d1.getBufferAccessor();
        private final BinaryDecoder.BufferAccessor b2 = this.d2.getBufferAccessor();

        public void set(byte[] data1, int off1, int len1, byte[] data2, int off2, int len2) {
            this.d1.configure(data1, off1, len1);
            this.d2.configure(data2, off2, len2);
        }
    }

    public static int compare(byte[] b1, int s1, byte[] b2, int s2, Schema schema) {
        return compare(b1, s1, b1.length - s1, b2, s2, b2.length - s2, schema);
    }

    public static int compare(byte[] b1, int s1, int l1, byte[] b2, int s2, int l2, Schema schema) {
        Decoders decoders = DECODERS.get();
        decoders.set(b1, s1, l1, b2, s2, l2);
        try {
            return compare(decoders, schema);
        } catch (IOException e) {
            throw new AvroRuntimeException(e);
        }
    }

    private static int compare(Decoders d, Schema schema) throws IOException {
        Decoder d1 = d.d1;
        Decoder d2 = d.d2;
        switch (schema.getType()) {
            case RECORD:
                for (Schema.Field field : schema.getFields()) {
                    if (field.order() == Schema.Field.Order.IGNORE) {
                        GenericDatumReader.skip(field.schema(), d1);
                        GenericDatumReader.skip(field.schema(), d2);
                    } else {
                        int c = compare(d, field.schema());
                        if (c != 0) {
                            if (field.order() == Schema.Field.Order.DESCENDING) {
                                c = -c;
                            }
                            return c;
                        }
                    }
                }
                return 0;
            case ENUM:
            case INT:
                int i1 = d1.readInt();
                int i2 = d2.readInt();
                if (i1 == i2) {
                    return 0;
                }
                return i1 > i2 ? 1 : -1;
            case LONG:
                long l1 = d1.readLong();
                long l2 = d2.readLong();
                if (l1 == l2) {
                    return 0;
                }
                return l1 > l2 ? 1 : -1;
            case ARRAY:
                long i = 0;
                long r1 = 0;
                long r2 = 0;
                long l3 = 0;
                long l4 = 0;
                while (true) {
                    if (r1 == 0) {
                        r1 = d1.readLong();
                        if (r1 < 0) {
                            r1 = -r1;
                            d1.readLong();
                        }
                        l3 += r1;
                    }
                    if (r2 == 0) {
                        r2 = d2.readLong();
                        if (r2 < 0) {
                            r2 = -r2;
                            d2.readLong();
                        }
                        l4 += r2;
                    }
                    if (r1 != 0 && r2 != 0) {
                        long l = Math.min(l3, l4);
                        while (i < l) {
                            int c2 = compare(d, schema.getElementType());
                            if (c2 != 0) {
                                return c2;
                            }
                            i++;
                            r1--;
                            r2--;
                        }
                    }
                }
                if (l3 == l4) {
                    return 0;
                }
                return l3 > l4 ? 1 : -1;
            case MAP:
                throw new AvroRuntimeException("Can't compare maps!");
            case UNION:
                int i3 = d1.readInt();
                int i4 = d2.readInt();
                if (i3 == i4) {
                    return compare(d, schema.getTypes().get(i3));
                }
                return i3 - i4;
            case FIXED:
                int size = schema.getFixedSize();
                int c3 = compareBytes(d.b1.getBuf(), d.b1.getPos(), size, d.b2.getBuf(), d.b2.getPos(), size);
                d.d1.skipFixed(size);
                d.d2.skipFixed(size);
                return c3;
            case STRING:
            case BYTES:
                int l5 = d1.readInt();
                int l6 = d2.readInt();
                int c4 = compareBytes(d.b1.getBuf(), d.b1.getPos(), l5, d.b2.getBuf(), d.b2.getPos(), l6);
                d.d1.skipFixed(l5);
                d.d2.skipFixed(l6);
                return c4;
            case FLOAT:
                float f1 = d1.readFloat();
                float f2 = d2.readFloat();
                if (f1 == f2) {
                    return 0;
                }
                return f1 > f2 ? 1 : -1;
            case DOUBLE:
                double f3 = d1.readDouble();
                double f4 = d2.readDouble();
                if (f3 == f4) {
                    return 0;
                }
                return f3 > f4 ? 1 : -1;
            case BOOLEAN:
                boolean b1 = d1.readBoolean();
                boolean b2 = d2.readBoolean();
                if (b1 == b2) {
                    return 0;
                }
                return b1 ? 1 : -1;
            case NULL:
                return 0;
            default:
                throw new AvroRuntimeException("Unexpected schema to compare!");
        }
    }

    public static int compareBytes(byte[] b1, int s1, int l1, byte[] b2, int s2, int l2) {
        int end1 = s1 + l1;
        int end2 = s2 + l2;
        int i = s1;
        for (int j = s2; i < end1 && j < end2; j++) {
            int a = b1[i] & 255;
            int b = b2[j] & 255;
            if (a == b) {
                i++;
            } else {
                return a - b;
            }
        }
        return l1 - l2;
    }

    private static class HashData {
        private final BinaryDecoder decoder = new BinaryDecoder(new byte[0], 0, 0);
        private final BinaryDecoder.BufferAccessor bytes = this.decoder.getBufferAccessor();

        public void set(byte[] bytes, int start, int len) {
            this.decoder.configure(bytes, start, len);
        }
    }

    public static int hashCode(byte[] bytes, int start, int length, Schema schema) {
        HashData data = HASH_DATA.get();
        data.set(bytes, start, length);
        try {
            return hashCode(data, schema);
        } catch (IOException e) {
            throw new AvroRuntimeException(e);
        }
    }

    private static int hashCode(HashData data, Schema schema) throws IOException {
        Decoder decoder = data.decoder;
        switch (schema.getType()) {
            case RECORD:
                int hashCode = 1;
                for (Schema.Field field : schema.getFields()) {
                    if (field.order() == Schema.Field.Order.IGNORE) {
                        GenericDatumReader.skip(field.schema(), decoder);
                    } else {
                        hashCode = (hashCode * 31) + hashCode(data, field.schema());
                    }
                }
                return hashCode;
            case ENUM:
            case INT:
                int hashCode2 = decoder.readInt();
                return hashCode2;
            case LONG:
                long l = decoder.readLong();
                return (int) ((l >>> 32) ^ l);
            case ARRAY:
                Schema elementType = schema.getElementType();
                int hashCode3 = 1;
                for (long l2 = decoder.readArrayStart(); l2 != 0; l2 = decoder.arrayNext()) {
                    for (long i = 0; i < l2; i++) {
                        hashCode3 = (hashCode3 * 31) + hashCode(data, elementType);
                    }
                }
                return hashCode3;
            case MAP:
                throw new AvroRuntimeException("Can't hashCode maps!");
            case UNION:
                return hashCode(data, schema.getTypes().get(decoder.readInt()));
            case FIXED:
                return hashBytes(1, data, schema.getFixedSize(), false);
            case STRING:
                return hashBytes(0, data, decoder.readInt(), false);
            case BYTES:
                return hashBytes(1, data, decoder.readInt(), true);
            case FLOAT:
                return Float.floatToIntBits(decoder.readFloat());
            case DOUBLE:
                long l3 = Double.doubleToLongBits(decoder.readDouble());
                return (int) ((l3 >>> 32) ^ l3);
            case BOOLEAN:
                return decoder.readBoolean() ? 1231 : 1237;
            case NULL:
                return 0;
            default:
                throw new AvroRuntimeException("Unexpected schema to hashCode!");
        }
    }

    private static int hashBytes(int init, HashData data, int len, boolean rev) throws IOException {
        int hashCode = init;
        byte[] bytes = data.bytes.getBuf();
        int start = data.bytes.getPos();
        int end = start + len;
        if (rev) {
            for (int i = end - 1; i >= start; i--) {
                hashCode = (hashCode * 31) + bytes[i];
            }
        } else {
            for (int i2 = start; i2 < end; i2++) {
                hashCode = (hashCode * 31) + bytes[i2];
            }
        }
        data.decoder.skipFixed(len);
        return hashCode;
    }

    public static int skipLong(byte[] bytes, int start) {
        int i = start + 1;
        int b = bytes[start];
        while ((b & 128) != 0) {
            b = bytes[i];
            i++;
        }
        return i;
    }

    public static int encodeBoolean(boolean b, byte[] buf, int pos) {
        buf[pos] = b ? (byte) 1 : (byte) 0;
        return 1;
    }

    /* JADX WARN: Code duplicated, block: B:13:0x0047 A[PHI: r0 r5
  0x0047: PHI (r0v2 'pos' int) = (r0v1 'pos' int), (r0v3 'pos' int) binds: [B:5:0x0018, B:9:0x0032] A[DONT_GENERATE, DONT_INLINE]
  0x0047: PHI (r5v4 'n' int) = (r5v3 'n' int), (r5v6 'n' int) binds: [B:5:0x0018, B:9:0x0032] A[DONT_GENERATE, DONT_INLINE]] */
    public static int encodeInt(int n, byte[] buf, int pos) {
        int n2 = (n << 1) ^ (n >> 31);
        if ((n2 & (-128)) != 0) {
            int pos2 = pos + 1;
            buf[pos] = (byte) ((n2 | 128) & 255);
            n2 >>>= 7;
            if (n2 > 127) {
                pos = pos2 + 1;
                buf[pos2] = (byte) ((n2 | 128) & 255);
                n2 >>>= 7;
                if (n2 > 127) {
                    pos2 = pos + 1;
                    buf[pos] = (byte) ((n2 | 128) & 255);
                    n2 >>>= 7;
                    if (n2 > 127) {
                        pos = pos2 + 1;
                        buf[pos2] = (byte) ((n2 | 128) & 255);
                        n2 >>>= 7;
                    } else {
                        pos = pos2;
                    }
                }
            } else {
                pos = pos2;
            }
        }
        buf[pos] = (byte) n2;
        return (pos + 1) - pos;
    }

    /* JADX WARN: Code duplicated, block: B:23:0x00cb A[PHI: r0 r6
  0x00cb: PHI (r0v2 'pos' int) = (r0v1 'pos' int), (r0v3 'pos' int), (r0v4 'pos' int), (r0v5 'pos' int) binds: [B:5:0x0025, B:9:0x004d, B:13:0x0075, B:17:0x009d] A[DONT_GENERATE, DONT_INLINE]
  0x00cb: PHI (r6v4 'n' long) = (r6v3 'n' long), (r6v6 'n' long), (r6v8 'n' long), (r6v10 'n' long) binds: [B:5:0x0025, B:9:0x004d, B:13:0x0075, B:17:0x009d] A[DONT_GENERATE, DONT_INLINE]] */
    public static int encodeLong(long n, byte[] buf, int pos) {
        long n2 = (n << 1) ^ (n >> 63);
        if (((-128) & n2) != 0) {
            int pos2 = pos + 1;
            buf[pos] = (byte) ((128 | n2) & 255);
            n2 >>>= 7;
            if (n2 > 127) {
                pos = pos2 + 1;
                buf[pos2] = (byte) ((128 | n2) & 255);
                n2 >>>= 7;
                if (n2 > 127) {
                    pos2 = pos + 1;
                    buf[pos] = (byte) ((128 | n2) & 255);
                    n2 >>>= 7;
                    if (n2 > 127) {
                        pos = pos2 + 1;
                        buf[pos2] = (byte) ((128 | n2) & 255);
                        n2 >>>= 7;
                        if (n2 > 127) {
                            pos2 = pos + 1;
                            buf[pos] = (byte) ((128 | n2) & 255);
                            n2 >>>= 7;
                            if (n2 > 127) {
                                pos = pos2 + 1;
                                buf[pos2] = (byte) ((128 | n2) & 255);
                                n2 >>>= 7;
                                if (n2 > 127) {
                                    pos2 = pos + 1;
                                    buf[pos] = (byte) ((128 | n2) & 255);
                                    n2 >>>= 7;
                                    if (n2 > 127) {
                                        pos = pos2 + 1;
                                        buf[pos2] = (byte) ((128 | n2) & 255);
                                        n2 >>>= 7;
                                        if (n2 > 127) {
                                            buf[pos] = (byte) ((128 | n2) & 255);
                                            n2 >>>= 7;
                                            pos++;
                                        }
                                    } else {
                                        pos = pos2;
                                    }
                                }
                            } else {
                                pos = pos2;
                            }
                        }
                    } else {
                        pos = pos2;
                    }
                }
            } else {
                pos = pos2;
            }
        }
        buf[pos] = (byte) n2;
        return (pos + 1) - pos;
    }

    public static int encodeFloat(float f, byte[] buf, int pos) {
        int bits = Float.floatToRawIntBits(f);
        buf[pos] = (byte) (bits & 255);
        int len = 1 + 1;
        buf[pos + 1] = (byte) ((bits >>> 8) & 255);
        buf[pos + 2] = (byte) ((bits >>> 16) & 255);
        int i = len + 1 + 1;
        buf[pos + 3] = (byte) ((bits >>> 24) & 255);
        return 4;
    }

    public static int encodeDouble(double d, byte[] buf, int pos) {
        long bits = Double.doubleToRawLongBits(d);
        int first = (int) (bits & (-1));
        int second = (int) ((bits >>> 32) & (-1));
        buf[pos] = (byte) (first & 255);
        buf[pos + 4] = (byte) (second & 255);
        buf[pos + 5] = (byte) ((second >>> 8) & 255);
        buf[pos + 1] = (byte) ((first >>> 8) & 255);
        buf[pos + 2] = (byte) ((first >>> 16) & 255);
        buf[pos + 6] = (byte) ((second >>> 16) & 255);
        buf[pos + 7] = (byte) ((second >>> 24) & 255);
        buf[pos + 3] = (byte) ((first >>> 24) & 255);
        return 8;
    }
}
