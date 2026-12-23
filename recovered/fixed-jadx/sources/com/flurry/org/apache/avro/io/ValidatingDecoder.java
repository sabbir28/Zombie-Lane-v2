package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.AvroTypeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.parsing.Parser;
import com.flurry.org.apache.avro.io.parsing.Symbol;
import com.flurry.org.apache.avro.io.parsing.ValidatingGrammarGenerator;
import com.flurry.org.apache.avro.util.Utf8;
import java.io.IOException;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public class ValidatingDecoder extends ParsingDecoder implements Parser.ActionHandler {
    protected Decoder in;

    ValidatingDecoder(Schema schema, Decoder decoder) throws IOException {
        this(getSymbol(schema), decoder);
    }

    ValidatingDecoder(Symbol symbol, Decoder decoder) throws IOException {
        super(symbol);
        configure(decoder);
    }

    private void checkFixed(int i) throws IOException {
        this.parser.advance(Symbol.FIXED);
        Symbol.IntCheckAction intCheckAction = (Symbol.IntCheckAction) this.parser.popSymbol();
        if (i != intCheckAction.size) {
            throw new AvroTypeException("Incorrect length for fixed binary: expected " + intCheckAction.size + " but received " + i + " bytes.");
        }
    }

    private static Symbol getSymbol(Schema schema) {
        if (schema == null) {
            throw new NullPointerException("Schema cannot be null");
        }
        return new ValidatingGrammarGenerator().generate(schema);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long arrayNext() throws IOException {
        this.parser.processTrailingImplicitActions();
        long jArrayNext = this.in.arrayNext();
        if (jArrayNext == 0) {
            this.parser.advance(Symbol.ARRAY_END);
        }
        return jArrayNext;
    }

    public ValidatingDecoder configure(Decoder decoder) throws IOException {
        this.parser.reset();
        this.in = decoder;
        return this;
    }

    public Symbol doAction(Symbol symbol, Symbol symbol2) throws IOException {
        return null;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long mapNext() throws IOException {
        this.parser.processTrailingImplicitActions();
        long jMapNext = this.in.mapNext();
        if (jMapNext == 0) {
            this.parser.advance(Symbol.MAP_END);
        }
        return jMapNext;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long readArrayStart() throws IOException {
        this.parser.advance(Symbol.ARRAY_START);
        long arrayStart = this.in.readArrayStart();
        if (arrayStart == 0) {
            this.parser.advance(Symbol.ARRAY_END);
        }
        return arrayStart;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public boolean readBoolean() throws IOException {
        this.parser.advance(Symbol.BOOLEAN);
        return this.in.readBoolean();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public ByteBuffer readBytes(ByteBuffer byteBuffer) throws IOException {
        this.parser.advance(Symbol.BYTES);
        return this.in.readBytes(byteBuffer);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public double readDouble() throws IOException {
        this.parser.advance(Symbol.DOUBLE);
        return this.in.readDouble();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public int readEnum() throws IOException {
        this.parser.advance(Symbol.ENUM);
        Symbol.IntCheckAction intCheckAction = (Symbol.IntCheckAction) this.parser.popSymbol();
        int i = this.in.readEnum();
        if (i < 0 || i >= intCheckAction.size) {
            throw new AvroTypeException("Enumeration out of range: max is " + intCheckAction.size + " but received " + i);
        }
        return i;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void readFixed(byte[] bArr, int i, int i2) throws IOException {
        checkFixed(i2);
        this.in.readFixed(bArr, i, i2);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public float readFloat() throws IOException {
        this.parser.advance(Symbol.FLOAT);
        return this.in.readFloat();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public int readIndex() throws IOException {
        this.parser.advance(Symbol.UNION);
        Symbol.Alternative alternative = (Symbol.Alternative) this.parser.popSymbol();
        int index = this.in.readIndex();
        this.parser.pushSymbol(alternative.getSymbol(index));
        return index;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public int readInt() throws IOException {
        this.parser.advance(Symbol.INT);
        return this.in.readInt();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long readLong() throws IOException {
        this.parser.advance(Symbol.LONG);
        return this.in.readLong();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long readMapStart() throws IOException {
        this.parser.advance(Symbol.MAP_START);
        long mapStart = this.in.readMapStart();
        if (mapStart == 0) {
            this.parser.advance(Symbol.MAP_END);
        }
        return mapStart;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void readNull() throws IOException {
        this.parser.advance(Symbol.NULL);
        this.in.readNull();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public Utf8 readString(Utf8 utf8) throws IOException {
        this.parser.advance(Symbol.STRING);
        return this.in.readString(utf8);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public String readString() throws IOException {
        this.parser.advance(Symbol.STRING);
        return this.in.readString();
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long skipArray() throws IOException {
        this.parser.advance(Symbol.ARRAY_START);
        long jSkipArray = this.in.skipArray();
        while (jSkipArray != 0) {
            while (true) {
                long j = jSkipArray;
                jSkipArray = j - 1;
                if (j > 0) {
                    this.parser.skipRepeater();
                }
            }
            jSkipArray = this.in.skipArray();
        }
        this.parser.advance(Symbol.ARRAY_END);
        return 0L;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void skipBytes() throws IOException {
        this.parser.advance(Symbol.BYTES);
        this.in.skipBytes();
    }

    @Override // com.flurry.org.apache.avro.io.ParsingDecoder
    protected void skipFixed() throws IOException {
        this.parser.advance(Symbol.FIXED);
        this.in.skipFixed(((Symbol.IntCheckAction) this.parser.popSymbol()).size);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void skipFixed(int i) throws IOException {
        checkFixed(i);
        this.in.skipFixed(i);
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public long skipMap() throws IOException {
        this.parser.advance(Symbol.MAP_START);
        long jSkipMap = this.in.skipMap();
        while (jSkipMap != 0) {
            while (true) {
                long j = jSkipMap;
                jSkipMap = j - 1;
                if (j > 0) {
                    this.parser.skipRepeater();
                }
            }
            jSkipMap = this.in.skipMap();
        }
        this.parser.advance(Symbol.MAP_END);
        return 0L;
    }

    @Override // com.flurry.org.apache.avro.io.Decoder
    public void skipString() throws IOException {
        this.parser.advance(Symbol.STRING);
        this.in.skipString();
    }
}
