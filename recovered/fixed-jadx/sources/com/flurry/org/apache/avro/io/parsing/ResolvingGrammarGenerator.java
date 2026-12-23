package com.flurry.org.apache.avro.io.parsing;

import com.flurry.org.apache.avro.AvroTypeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.BinaryEncoder;
import com.flurry.org.apache.avro.io.Encoder;
import com.flurry.org.apache.avro.io.EncoderFactory;
import com.flurry.org.codehaus.jackson.JsonNode;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.util.HashMap;
import java.util.Iterator;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ResolvingGrammarGenerator extends ValidatingGrammarGenerator {
    private static /* synthetic */ int[] $SWITCH_TABLE$org$apache$avro$Schema$Type;
    private static EncoderFactory factory = new EncoderFactory().configureBufferSize(32);

    /* JADX INFO: renamed from: com.flurry.org.apache.avro.io.parsing.ResolvingGrammarGenerator$1, reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$org$apache$avro$Schema$Type = new int[Schema.Type.values().length];

        static {
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.NULL.ordinal()] = 1;
            } catch (NoSuchFieldError e) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.BOOLEAN.ordinal()] = 2;
            } catch (NoSuchFieldError e2) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.INT.ordinal()] = 3;
            } catch (NoSuchFieldError e3) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.LONG.ordinal()] = 4;
            } catch (NoSuchFieldError e4) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.FLOAT.ordinal()] = 5;
            } catch (NoSuchFieldError e5) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.DOUBLE.ordinal()] = 6;
            } catch (NoSuchFieldError e6) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.STRING.ordinal()] = 7;
            } catch (NoSuchFieldError e7) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.BYTES.ordinal()] = 8;
            } catch (NoSuchFieldError e8) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.FIXED.ordinal()] = 9;
            } catch (NoSuchFieldError e9) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.ENUM.ordinal()] = 10;
            } catch (NoSuchFieldError e10) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.ARRAY.ordinal()] = 11;
            } catch (NoSuchFieldError e11) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.MAP.ordinal()] = 12;
            } catch (NoSuchFieldError e12) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.RECORD.ordinal()] = 13;
            } catch (NoSuchFieldError e13) {
            }
            try {
                $SwitchMap$org$apache$avro$Schema$Type[Schema.Type.UNION.ordinal()] = 14;
            } catch (NoSuchFieldError e14) {
            }
        }
    }

    static class LitS2 extends ValidatingGrammarGenerator.LitS {
        public Schema expected;

        public LitS2(Schema schema, Schema schema2) {
            super(schema);
            this.expected = schema2;
        }

        @Override // com.flurry.org.apache.avro.io.parsing.ValidatingGrammarGenerator.LitS
        public boolean equals(Object obj) {
            if (!(obj instanceof LitS2)) {
                return false;
            }
            LitS2 litS2 = (LitS2) obj;
            return this.actual == litS2.actual && this.expected == litS2.expected;
        }

        @Override // com.flurry.org.apache.avro.io.parsing.ValidatingGrammarGenerator.LitS
        public int hashCode() {
            return super.hashCode() + this.expected.hashCode();
        }
    }

    static /* synthetic */ int[] $SWITCH_TABLE$org$apache$avro$Schema$Type() {
        int[] iArr = $SWITCH_TABLE$org$apache$avro$Schema$Type;
        if (iArr == null) {
            iArr = new int[Schema.Type.values().length];
            try {
                iArr[Schema.Type.ARRAY.ordinal()] = 3;
            } catch (NoSuchFieldError e) {
            }
            try {
                iArr[Schema.Type.BOOLEAN.ordinal()] = 13;
            } catch (NoSuchFieldError e2) {
            }
            try {
                iArr[Schema.Type.BYTES.ordinal()] = 8;
            } catch (NoSuchFieldError e3) {
            }
            try {
                iArr[Schema.Type.DOUBLE.ordinal()] = 12;
            } catch (NoSuchFieldError e4) {
            }
            try {
                iArr[Schema.Type.ENUM.ordinal()] = 2;
            } catch (NoSuchFieldError e5) {
            }
            try {
                iArr[Schema.Type.FIXED.ordinal()] = 6;
            } catch (NoSuchFieldError e6) {
            }
            try {
                iArr[Schema.Type.FLOAT.ordinal()] = 11;
            } catch (NoSuchFieldError e7) {
            }
            try {
                iArr[Schema.Type.INT.ordinal()] = 9;
            } catch (NoSuchFieldError e8) {
            }
            try {
                iArr[Schema.Type.LONG.ordinal()] = 10;
            } catch (NoSuchFieldError e9) {
            }
            try {
                iArr[Schema.Type.MAP.ordinal()] = 4;
            } catch (NoSuchFieldError e10) {
            }
            try {
                iArr[Schema.Type.NULL.ordinal()] = 14;
            } catch (NoSuchFieldError e11) {
            }
            try {
                iArr[Schema.Type.RECORD.ordinal()] = 1;
            } catch (NoSuchFieldError e12) {
            }
            try {
                iArr[Schema.Type.STRING.ordinal()] = 7;
            } catch (NoSuchFieldError e13) {
            }
            try {
                iArr[Schema.Type.UNION.ordinal()] = 5;
            } catch (NoSuchFieldError e14) {
            }
            $SWITCH_TABLE$org$apache$avro$Schema$Type = iArr;
        }
        return iArr;
    }

    private static int bestBranch(Schema schema, Schema schema2) {
        Schema.Type type = schema2.getType();
        int i = 0;
        for (Schema schema3 : schema.getTypes()) {
            if (type == schema3.getType()) {
                if (type != Schema.Type.RECORD && type != Schema.Type.ENUM && type != Schema.Type.FIXED) {
                    return i;
                }
                String fullName = schema2.getFullName();
                String fullName2 = schema3.getFullName();
                if ((fullName != null && fullName.equals(fullName2)) || (fullName == fullName2 && type == Schema.Type.RECORD)) {
                    return i;
                }
            }
            i++;
        }
        int i2 = 0;
        for (Schema schema4 : schema.getTypes()) {
            switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[type.ordinal()]) {
                case 9:
                    switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[schema4.getType().ordinal()]) {
                        case 10:
                        case 12:
                            return i2;
                    }
                case 10:
                case 11:
                    switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[schema4.getType().ordinal()]) {
                        case 12:
                            return i2;
                    }
            }
            i2++;
        }
        return -1;
    }

    public static void encode(Encoder encoder, Schema schema, JsonNode jsonNode) throws IOException {
        switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[schema.getType().ordinal()]) {
            case 1:
                for (Schema.Field field : schema.getFields()) {
                    String strName = field.name();
                    JsonNode jsonNodeDefaultValue = jsonNode.get(strName);
                    if (jsonNodeDefaultValue == null) {
                        jsonNodeDefaultValue = field.defaultValue();
                    }
                    if (jsonNodeDefaultValue == null) {
                        throw new AvroTypeException("No default value for: " + strName);
                    }
                    encode(encoder, field.schema(), jsonNodeDefaultValue);
                }
                return;
            case 2:
                encoder.writeEnum(schema.getEnumOrdinal(jsonNode.getTextValue()));
                return;
            case 3:
                encoder.writeArrayStart();
                encoder.setItemCount(jsonNode.size());
                Schema elementType = schema.getElementType();
                for (JsonNode jsonNode2 : jsonNode) {
                    encoder.startItem();
                    encode(encoder, elementType, jsonNode2);
                }
                encoder.writeArrayEnd();
                return;
            case 4:
                encoder.writeMapStart();
                encoder.setItemCount(jsonNode.size());
                Schema valueType = schema.getValueType();
                Iterator<String> fieldNames = jsonNode.getFieldNames();
                while (fieldNames.hasNext()) {
                    encoder.startItem();
                    String next = fieldNames.next();
                    encoder.writeString(next);
                    encode(encoder, valueType, jsonNode.get(next));
                }
                encoder.writeMapEnd();
                return;
            case 5:
                encoder.writeIndex(0);
                encode(encoder, schema.getTypes().get(0), jsonNode);
                return;
            case 6:
                if (!jsonNode.isTextual()) {
                    throw new AvroTypeException("Non-string default value for fixed: " + jsonNode);
                }
                byte[] bytes = jsonNode.getTextValue().getBytes("ISO-8859-1");
                if (bytes.length != schema.getFixedSize()) {
                    byte[] bArr = new byte[schema.getFixedSize()];
                    System.arraycopy(bytes, 0, bArr, 0, schema.getFixedSize() > bytes.length ? bytes.length : schema.getFixedSize());
                    bytes = bArr;
                }
                encoder.writeFixed(bytes);
                return;
            case 7:
                if (!jsonNode.isTextual()) {
                    throw new AvroTypeException("Non-string default value for string: " + jsonNode);
                }
                encoder.writeString(jsonNode.getTextValue());
                return;
            case 8:
                if (!jsonNode.isTextual()) {
                    throw new AvroTypeException("Non-string default value for bytes: " + jsonNode);
                }
                encoder.writeBytes(jsonNode.getTextValue().getBytes("ISO-8859-1"));
                return;
            case 9:
                if (!jsonNode.isNumber()) {
                    throw new AvroTypeException("Non-numeric default value for int: " + jsonNode);
                }
                encoder.writeInt(jsonNode.getIntValue());
                return;
            case 10:
                if (!jsonNode.isNumber()) {
                    throw new AvroTypeException("Non-numeric default value for long: " + jsonNode);
                }
                encoder.writeLong(jsonNode.getLongValue());
                return;
            case 11:
                if (!jsonNode.isNumber()) {
                    throw new AvroTypeException("Non-numeric default value for float: " + jsonNode);
                }
                encoder.writeFloat((float) jsonNode.getDoubleValue());
                return;
            case 12:
                if (!jsonNode.isNumber()) {
                    throw new AvroTypeException("Non-numeric default value for double: " + jsonNode);
                }
                encoder.writeDouble(jsonNode.getDoubleValue());
                return;
            case 13:
                if (!jsonNode.isBoolean()) {
                    throw new AvroTypeException("Non-boolean default for boolean: " + jsonNode);
                }
                encoder.writeBoolean(jsonNode.getBooleanValue());
                return;
            case 14:
                if (!jsonNode.isNull()) {
                    throw new AvroTypeException("Non-null default value for null type: " + jsonNode);
                }
                encoder.writeNull();
                return;
            default:
                return;
        }
    }

    private static byte[] getBinary(Schema schema, JsonNode jsonNode) throws IOException {
        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
        BinaryEncoder binaryEncoder = factory.binaryEncoder(byteArrayOutputStream, null);
        encode(binaryEncoder, schema, jsonNode);
        binaryEncoder.flush();
        return byteArrayOutputStream.toByteArray();
    }

    private static Symbol mkEnumAdjust(List<String> list, List<String> list2) {
        Object[] objArr = new Object[list.size()];
        for (int i = 0; i < objArr.length; i++) {
            int iIndexOf = list2.indexOf(list.get(i));
            objArr[i] = iIndexOf == -1 ? "No match for " + list.get(i) : new Integer(iIndexOf);
        }
        return new Symbol.EnumAdjustAction(list2.size(), objArr);
    }

    private Symbol resolveRecords(Schema schema, Schema schema2, Map<ValidatingGrammarGenerator.LitS, Symbol> map) throws IOException {
        LitS2 litS2 = new LitS2(schema, schema2);
        Symbol symbolSeq = map.get(litS2);
        if (symbolSeq == null) {
            List<Schema.Field> fields = schema.getFields();
            List<Schema.Field> fields2 = schema2.getFields();
            Schema.Field[] fieldArr = new Schema.Field[fields2.size()];
            int i = 0;
            int size = fields.size() + 1;
            Iterator<Schema.Field> it = fields.iterator();
            while (it.hasNext()) {
                Schema.Field field = schema2.getField(it.next().name());
                if (field != null) {
                    fieldArr[i] = field;
                    i++;
                }
            }
            for (Schema.Field field2 : fields2) {
                if (schema.getField(field2.name()) == null) {
                    if (field2.defaultValue() == null) {
                        Symbol symbolError = Symbol.error("Found " + schema.toString(true) + ", expecting " + schema2.toString(true));
                        map.put(litS2, symbolError);
                        return symbolError;
                    }
                    fieldArr[i] = field2;
                    size += 3;
                    i++;
                }
            }
            Symbol[] symbolArr = new Symbol[size];
            int i2 = size - 1;
            symbolArr[i2] = new Symbol.FieldOrderAction(fieldArr);
            symbolSeq = Symbol.seq(symbolArr);
            map.put(litS2, symbolSeq);
            for (Schema.Field field3 : fields) {
                Schema.Field field4 = schema2.getField(field3.name());
                if (field4 == null) {
                    i2--;
                    symbolArr[i2] = new Symbol.SkipAction(generate(field3.schema(), field3.schema(), map));
                } else {
                    i2--;
                    symbolArr[i2] = generate(field3.schema(), field4.schema(), map);
                }
            }
            for (Schema.Field field5 : fields2) {
                if (schema.getField(field5.name()) == null) {
                    int i3 = i2 - 1;
                    symbolArr[i3] = new Symbol.DefaultStartAction(getBinary(field5.schema(), field5.defaultValue()));
                    int i4 = i3 - 1;
                    symbolArr[i4] = generate(field5.schema(), field5.schema(), map);
                    i2 = i4 - 1;
                    symbolArr[i2] = Symbol.DEFAULT_END_ACTION;
                }
            }
        }
        return symbolSeq;
    }

    private Symbol resolveUnion(Schema schema, Schema schema2, Map<ValidatingGrammarGenerator.LitS, Symbol> map) throws IOException {
        List<Schema> types = schema.getTypes();
        int size = types.size();
        Symbol[] symbolArr = new Symbol[size];
        String[] strArr = new String[size];
        int i = 0;
        for (Schema schema3 : types) {
            symbolArr[i] = generate(schema3, schema2, map);
            strArr[i] = schema3.getFullName();
            i++;
        }
        return Symbol.seq(Symbol.alt(symbolArr, strArr), new Symbol.WriterUnionAction());
    }

    public final Symbol generate(Schema schema, Schema schema2) throws IOException {
        return Symbol.root(generate(schema, schema2, new HashMap()));
    }

    public Symbol generate(Schema schema, Schema schema2, Map<ValidatingGrammarGenerator.LitS, Symbol> map) throws IOException {
        Schema.Type type = schema.getType();
        Schema.Type type2 = schema2.getType();
        if (type == type2) {
            switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[type.ordinal()]) {
                case 1:
                    return resolveRecords(schema, schema2, map);
                case 2:
                    if (schema.getFullName() == null || schema.getFullName().equals(schema2.getFullName())) {
                        return Symbol.seq(mkEnumAdjust(schema.getEnumSymbols(), schema2.getEnumSymbols()), Symbol.ENUM);
                    }
                    break;
                case 3:
                    return Symbol.seq(Symbol.repeat(Symbol.ARRAY_END, generate(schema.getElementType(), schema2.getElementType(), map)), Symbol.ARRAY_START);
                case 4:
                    return Symbol.seq(Symbol.repeat(Symbol.MAP_END, generate(schema.getValueType(), schema2.getValueType(), map), Symbol.STRING), Symbol.MAP_START);
                case 5:
                    return resolveUnion(schema, schema2, map);
                case 6:
                    if (schema.getFullName().equals(schema2.getFullName()) && schema.getFixedSize() == schema2.getFixedSize()) {
                        return Symbol.seq(new Symbol.IntCheckAction(schema.getFixedSize()), Symbol.FIXED);
                    }
                    break;
                case 7:
                    return Symbol.STRING;
                case 8:
                    return Symbol.BYTES;
                case 9:
                    return Symbol.INT;
                case 10:
                    return Symbol.LONG;
                case 11:
                    return Symbol.FLOAT;
                case 12:
                    return Symbol.DOUBLE;
                case 13:
                    return Symbol.BOOLEAN;
                case 14:
                    return Symbol.NULL;
                default:
                    throw new AvroTypeException("Unkown type for schema: " + type);
            }
        } else {
            if (type == Schema.Type.UNION) {
                return resolveUnion(schema, schema2, map);
            }
            switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[type2.ordinal()]) {
                case 1:
                case 2:
                case 3:
                case 4:
                case 7:
                case 8:
                case 9:
                case 13:
                case 14:
                    break;
                case 5:
                    int iBestBranch = bestBranch(schema2, schema);
                    if (iBestBranch >= 0) {
                        return Symbol.seq(new Symbol.UnionAdjustAction(iBestBranch, generate(schema, schema2.getTypes().get(iBestBranch), map)), Symbol.UNION);
                    }
                    break;
                case 6:
                default:
                    throw new RuntimeException("Unexpected schema type: " + type2);
                case 10:
                    switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[type.ordinal()]) {
                        case 9:
                            return Symbol.resolve(super.generate(schema, map), Symbol.LONG);
                    }
                case 11:
                    switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[type.ordinal()]) {
                        case 9:
                        case 10:
                            return Symbol.resolve(super.generate(schema, map), Symbol.FLOAT);
                    }
                case 12:
                    switch ($SWITCH_TABLE$org$apache$avro$Schema$Type()[type.ordinal()]) {
                        case 9:
                        case 10:
                        case 11:
                            return Symbol.resolve(super.generate(schema, map), Symbol.DOUBLE);
                    }
            }
        }
        return Symbol.error("Found " + schema.toString(true) + ", expecting " + schema2.toString(true));
    }
}
