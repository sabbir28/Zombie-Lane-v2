package com.flurry.org.codehaus.jackson.node;

import com.flurry.org.codehaus.jackson.Base64Variant;
import com.flurry.org.codehaus.jackson.Base64Variants;
import com.flurry.org.codehaus.jackson.JsonGenerator;
import com.flurry.org.codehaus.jackson.JsonLocation;
import com.flurry.org.codehaus.jackson.JsonParseException;
import com.flurry.org.codehaus.jackson.JsonToken;
import com.flurry.org.codehaus.jackson.io.NumberInput;
import com.flurry.org.codehaus.jackson.map.SerializerProvider;
import com.flurry.org.codehaus.jackson.util.ByteArrayBuilder;
import com.flurry.org.codehaus.jackson.util.CharTypes;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public final class TextNode extends ValueNode {
    static final TextNode EMPTY_STRING_NODE = new TextNode("");
    static final int INT_SPACE = 32;
    final String _value;

    public TextNode(String str) {
        this._value = str;
    }

    protected static void appendQuoted(StringBuilder sb, String str) {
        sb.append('\"');
        CharTypes.appendQuoted(sb, str);
        sb.append('\"');
    }

    public static TextNode valueOf(String str) {
        if (str == null) {
            return null;
        }
        return str.length() == 0 ? EMPTY_STRING_NODE : new TextNode(str);
    }

    protected void _reportBase64EOF() throws JsonParseException {
        throw new JsonParseException("Unexpected end-of-String when base64 content", JsonLocation.NA);
    }

    protected void _reportInvalidBase64(Base64Variant base64Variant, char c, int i) throws JsonParseException {
        _reportInvalidBase64(base64Variant, c, i, null);
    }

    protected void _reportInvalidBase64(Base64Variant base64Variant, char c, int i, String str) throws JsonParseException {
        String str2;
        if (c <= ' ') {
            str2 = "Illegal white space character (code 0x" + Integer.toHexString(c) + ") as character #" + (i + 1) + " of 4-char base64 unit: can only used between units";
        } else if (base64Variant.usesPaddingChar(c)) {
            str2 = "Unexpected padding character ('" + base64Variant.getPaddingChar() + "') as character #" + (i + 1) + " of 4-char base64 unit: padding only legal as 3rd or 4th character";
        } else {
            str2 = (!Character.isDefined(c) || Character.isISOControl(c)) ? "Illegal character (code 0x" + Integer.toHexString(c) + ") in base64 content" : "Illegal character '" + c + "' (code 0x" + Integer.toHexString(c) + ") in base64 content";
        }
        if (str != null) {
            str2 = str2 + ": " + str;
        }
        throw new JsonParseException(str2, JsonLocation.NA);
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public boolean asBoolean(boolean z) {
        if (this._value == null || !"true".equals(this._value.trim())) {
            return z;
        }
        return true;
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public double asDouble(double d) {
        return NumberInput.parseAsDouble(this._value, d);
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public int asInt(int i) {
        return NumberInput.parseAsInt(this._value, i);
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public long asLong(long j) {
        return NumberInput.parseAsLong(this._value, j);
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public String asText() {
        return this._value;
    }

    @Override // com.flurry.org.codehaus.jackson.node.ValueNode, com.flurry.org.codehaus.jackson.node.BaseJsonNode, com.flurry.org.codehaus.jackson.JsonNode
    public JsonToken asToken() {
        return JsonToken.VALUE_STRING;
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public boolean equals(Object obj) {
        if (obj == this) {
            return true;
        }
        if (obj == null || obj.getClass() != getClass()) {
            return false;
        }
        return ((TextNode) obj)._value.equals(this._value);
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public byte[] getBinaryValue() throws IOException {
        return getBinaryValue(Base64Variants.getDefaultVariant());
    }

    /* JADX WARN: Code duplicated, block: B:29:0x0067  */
    /* JADX WARN: Code duplicated, block: B:31:0x006d  */
    /* JADX WARN: Code duplicated, block: B:34:0x007c  */
    /* JADX WARN: Code duplicated, block: B:38:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:41:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:45:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:52:0x00a3 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:53:0x0065 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x00af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:55:0x00d2 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:56:0x00c6 A[SYNTHETIC] */
    public byte[] getBinaryValue(Base64Variant base64Variant) throws IOException {
        int i;
        char cCharAt;
        int i2;
        char cCharAt2;
        int iDecodeBase64Char;
        char cCharAt3;
        int i3;
        char cCharAt4;
        int iDecodeBase64Char2;
        ByteArrayBuilder byteArrayBuilder = new ByteArrayBuilder(100);
        String str = this._value;
        int i4 = 0;
        int length = str.length();
        loop0: while (i4 < length) {
            while (true) {
                i = i4 + 1;
                cCharAt = str.charAt(i4);
                if (i >= length) {
                    break loop0;
                }
                if (cCharAt > ' ') {
                    break;
                }
                i4 = i;
            }
            int iDecodeBase64Char3 = base64Variant.decodeBase64Char(cCharAt);
            if (iDecodeBase64Char3 < 0) {
                _reportInvalidBase64(base64Variant, cCharAt, 0);
            }
            if (i >= length) {
                _reportBase64EOF();
            }
            int i5 = i + 1;
            char cCharAt5 = str.charAt(i);
            int iDecodeBase64Char4 = base64Variant.decodeBase64Char(cCharAt5);
            if (iDecodeBase64Char4 < 0) {
                _reportInvalidBase64(base64Variant, cCharAt5, 1);
            }
            int i6 = (iDecodeBase64Char3 << 6) | iDecodeBase64Char4;
            if (i5 < length) {
                i2 = i5 + 1;
                cCharAt2 = str.charAt(i5);
                iDecodeBase64Char = base64Variant.decodeBase64Char(cCharAt2);
                if (iDecodeBase64Char < 0) {
                    if (iDecodeBase64Char != -2) {
                        _reportInvalidBase64(base64Variant, cCharAt2, 2);
                    }
                    if (i2 >= length) {
                        _reportBase64EOF();
                    }
                    i4 = i2 + 1;
                    cCharAt3 = str.charAt(i2);
                    if (!base64Variant.usesPaddingChar(cCharAt3)) {
                        _reportInvalidBase64(base64Variant, cCharAt3, 3, "expected padding character '" + base64Variant.getPaddingChar() + "'");
                    }
                    byteArrayBuilder.append(i6 >> 4);
                } else {
                    i3 = (i6 << 6) | iDecodeBase64Char;
                    if (i2 >= length) {
                        if (!base64Variant.usesPadding()) {
                            byteArrayBuilder.appendTwoBytes(i3 >> 2);
                            break;
                        }
                        _reportBase64EOF();
                    }
                    i4 = i2 + 1;
                    cCharAt4 = str.charAt(i2);
                    iDecodeBase64Char2 = base64Variant.decodeBase64Char(cCharAt4);
                    if (iDecodeBase64Char2 < 0) {
                        if (iDecodeBase64Char2 != -2) {
                            _reportInvalidBase64(base64Variant, cCharAt4, 3);
                        }
                        byteArrayBuilder.appendTwoBytes(i3 >> 2);
                    } else {
                        byteArrayBuilder.appendThreeBytes((i3 << 6) | iDecodeBase64Char2);
                    }
                }
            } else {
                if (!base64Variant.usesPadding()) {
                    byteArrayBuilder.append(i6 >> 4);
                    break;
                }
                _reportBase64EOF();
                i2 = i5 + 1;
                cCharAt2 = str.charAt(i5);
                iDecodeBase64Char = base64Variant.decodeBase64Char(cCharAt2);
                if (iDecodeBase64Char < 0) {
                    if (iDecodeBase64Char != -2) {
                        _reportInvalidBase64(base64Variant, cCharAt2, 2);
                    }
                    if (i2 >= length) {
                        _reportBase64EOF();
                    }
                    i4 = i2 + 1;
                    cCharAt3 = str.charAt(i2);
                    if (!base64Variant.usesPaddingChar(cCharAt3)) {
                        _reportInvalidBase64(base64Variant, cCharAt3, 3, "expected padding character '" + base64Variant.getPaddingChar() + "'");
                    }
                    byteArrayBuilder.append(i6 >> 4);
                } else {
                    i3 = (i6 << 6) | iDecodeBase64Char;
                    if (i2 >= length) {
                        if (!base64Variant.usesPadding()) {
                            byteArrayBuilder.appendTwoBytes(i3 >> 2);
                            break;
                        }
                        _reportBase64EOF();
                    }
                    i4 = i2 + 1;
                    cCharAt4 = str.charAt(i2);
                    iDecodeBase64Char2 = base64Variant.decodeBase64Char(cCharAt4);
                    if (iDecodeBase64Char2 < 0) {
                        if (iDecodeBase64Char2 != -2) {
                            _reportInvalidBase64(base64Variant, cCharAt4, 3);
                        }
                        byteArrayBuilder.appendTwoBytes(i3 >> 2);
                    } else {
                        byteArrayBuilder.appendThreeBytes((i3 << 6) | iDecodeBase64Char2);
                    }
                }
            }
        }
        return byteArrayBuilder.toByteArray();
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public String getTextValue() {
        return this._value;
    }

    public int hashCode() {
        return this._value.hashCode();
    }

    @Override // com.flurry.org.codehaus.jackson.JsonNode
    public boolean isTextual() {
        return true;
    }

    @Override // com.flurry.org.codehaus.jackson.node.BaseJsonNode, com.flurry.org.codehaus.jackson.map.JsonSerializable
    public final void serialize(JsonGenerator jsonGenerator, SerializerProvider serializerProvider) throws IOException {
        if (this._value == null) {
            jsonGenerator.writeNull();
        } else {
            jsonGenerator.writeString(this._value);
        }
    }

    @Override // com.flurry.org.codehaus.jackson.node.ValueNode, com.flurry.org.codehaus.jackson.JsonNode
    public String toString() {
        int length = this._value.length();
        StringBuilder sb = new StringBuilder(length + 2 + (length >> 4));
        appendQuoted(sb, this._value);
        return sb.toString();
    }
}
