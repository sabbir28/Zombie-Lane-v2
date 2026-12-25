package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.io.parsing.Parser;
import com.flurry.org.apache.avro.io.parsing.SkipParser;
import com.flurry.org.apache.avro.io.parsing.Symbol;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public abstract class ParsingDecoder extends Decoder implements Parser.ActionHandler, SkipParser.SkipHandler {
    protected final SkipParser parser;

    protected abstract void skipFixed() throws IOException;

    protected ParsingDecoder(Symbol root) throws IOException {
        this.parser = new SkipParser(root, this, this);
    }

    @Override // com.flurry.org.apache.avro.io.parsing.SkipParser.SkipHandler
    public void skipAction() throws IOException {
        this.parser.popSymbol();
    }

    @Override // com.flurry.org.apache.avro.io.parsing.SkipParser.SkipHandler
    public void skipTopSymbol() throws IOException {
        Symbol top = this.parser.topSymbol();
        if (top == Symbol.NULL) {
            readNull();
        }
        if (top == Symbol.BOOLEAN) {
            readBoolean();
            return;
        }
        if (top == Symbol.INT) {
            readInt();
            return;
        }
        if (top == Symbol.LONG) {
            readLong();
            return;
        }
        if (top == Symbol.FLOAT) {
            readFloat();
            return;
        }
        if (top == Symbol.DOUBLE) {
            readDouble();
            return;
        }
        if (top == Symbol.STRING) {
            skipString();
            return;
        }
        if (top == Symbol.BYTES) {
            skipBytes();
            return;
        }
        if (top == Symbol.ENUM) {
            readEnum();
            return;
        }
        if (top == Symbol.FIXED) {
            skipFixed();
            return;
        }
        if (top == Symbol.UNION) {
            readIndex();
        } else if (top == Symbol.ARRAY_START) {
            skipArray();
        } else if (top == Symbol.MAP_START) {
            skipMap();
        }
    }
}
