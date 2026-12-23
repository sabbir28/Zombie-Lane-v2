package com.flurry.org.apache.avro.io.parsing;

import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class SkipParser extends Parser {
    static final /* synthetic */ boolean $assertionsDisabled;
    private final SkipHandler skipHandler;

    public interface SkipHandler {
        void skipAction() throws IOException;

        void skipTopSymbol() throws IOException;
    }

    static {
        $assertionsDisabled = !SkipParser.class.desiredAssertionStatus();
    }

    public SkipParser(Symbol symbol, Parser.ActionHandler actionHandler, SkipHandler skipHandler) throws IOException {
        super(symbol, actionHandler);
        this.skipHandler = skipHandler;
    }

    public final void skipRepeater() throws IOException {
        int i = this.pos;
        Symbol[] symbolArr = this.stack;
        int i2 = this.pos - 1;
        this.pos = i2;
        Symbol symbol = symbolArr[i2];
        if (!$assertionsDisabled && symbol.kind != Symbol.Kind.REPEATER) {
            throw new AssertionError();
        }
        pushProduction(symbol);
        skipTo(i);
    }

    public final void skipSymbol(Symbol symbol) throws IOException {
        int i = this.pos;
        pushSymbol(symbol);
        skipTo(i);
    }

    public final void skipTo(int i) throws IOException {
        while (i < this.pos) {
            Symbol symbol = this.stack[this.pos - 1];
            if (symbol.kind == Symbol.Kind.TERMINAL) {
                this.skipHandler.skipTopSymbol();
            } else if (symbol.kind == Symbol.Kind.IMPLICIT_ACTION || symbol.kind == Symbol.Kind.EXPLICIT_ACTION) {
                this.skipHandler.skipAction();
            } else {
                this.pos--;
                pushProduction(symbol);
            }
        }
    }
}
