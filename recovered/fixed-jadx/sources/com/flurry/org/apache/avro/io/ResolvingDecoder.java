package com.flurry.org.apache.avro.io;

import com.flurry.org.apache.avro.AvroTypeException;
import com.flurry.org.apache.avro.Schema;
import com.flurry.org.apache.avro.io.parsing.ResolvingGrammarGenerator;
import com.flurry.org.apache.avro.io.parsing.Symbol;
import java.io.IOException;

/* JADX INFO: loaded from: classes.dex */
public class ResolvingDecoder extends ValidatingDecoder {
    static final /* synthetic */ boolean $assertionsDisabled;
    private Decoder backup;

    static {
        $assertionsDisabled = !ResolvingDecoder.class.desiredAssertionStatus();
    }

    ResolvingDecoder(Schema schema, Schema schema2, Decoder decoder) throws IOException {
        this(resolve(schema, schema2), decoder);
    }

    private ResolvingDecoder(Object obj, Decoder decoder) throws IOException {
        super((Symbol) obj, decoder);
    }

    public static Object resolve(Schema schema, Schema schema2) throws IOException {
        if (schema == null) {
            throw new NullPointerException("writer cannot be null!");
        }
        if (schema2 == null) {
            throw new NullPointerException("reader cannot be null!");
        }
        return new ResolvingGrammarGenerator().generate(schema, schema2);
    }

    @Override // com.flurry.org.apache.avro.io.ValidatingDecoder, com.flurry.org.apache.avro.io.parsing.Parser.ActionHandler
    public Symbol doAction(Symbol symbol, Symbol symbol2) throws IOException {
        if (symbol2 instanceof Symbol.FieldOrderAction) {
            if (symbol == Symbol.FIELD_ACTION) {
                return symbol2;
            }
            return null;
        }
        if (symbol2 instanceof Symbol.ResolvingAction) {
            Symbol.ResolvingAction resolvingAction = (Symbol.ResolvingAction) symbol2;
            if (resolvingAction.reader != symbol) {
                throw new AvroTypeException("Found " + resolvingAction.reader + " while looking for " + symbol);
            }
            return resolvingAction.writer;
        }
        if (symbol2 instanceof Symbol.SkipAction) {
            this.parser.skipSymbol(((Symbol.SkipAction) symbol2).symToSkip);
        } else if (symbol2 instanceof Symbol.WriterUnionAction) {
            this.parser.pushSymbol(((Symbol.Alternative) this.parser.popSymbol()).getSymbol(this.in.readIndex()));
        } else {
            if (symbol2 instanceof Symbol.ErrorAction) {
                throw new AvroTypeException(((Symbol.ErrorAction) symbol2).msg);
            }
            if (symbol2 instanceof Symbol.DefaultStartAction) {
                this.backup = this.in;
                this.in = DecoderFactory.get().binaryDecoder(((Symbol.DefaultStartAction) symbol2).contents, (BinaryDecoder) null);
            } else {
                if (symbol2 != Symbol.DEFAULT_END_ACTION) {
                    throw new AvroTypeException("Unknown action: " + symbol2);
                }
                this.in = this.backup;
            }
        }
        return null;
    }

    public final void drain() throws IOException {
        this.parser.processImplicitActions();
    }

    @Override // com.flurry.org.apache.avro.io.ValidatingDecoder, com.flurry.org.apache.avro.io.Decoder
    public double readDouble() throws IOException {
        Symbol symbolAdvance = this.parser.advance(Symbol.DOUBLE);
        if (symbolAdvance == Symbol.INT) {
            return this.in.readInt();
        }
        if (symbolAdvance == Symbol.LONG) {
            return this.in.readLong();
        }
        if (symbolAdvance == Symbol.FLOAT) {
            return this.in.readFloat();
        }
        if ($assertionsDisabled || symbolAdvance == Symbol.DOUBLE) {
            return this.in.readDouble();
        }
        throw new AssertionError();
    }

    @Override // com.flurry.org.apache.avro.io.ValidatingDecoder, com.flurry.org.apache.avro.io.Decoder
    public int readEnum() throws IOException {
        this.parser.advance(Symbol.ENUM);
        Symbol.EnumAdjustAction enumAdjustAction = (Symbol.EnumAdjustAction) this.parser.popSymbol();
        Object obj = enumAdjustAction.adjustments[this.in.readEnum()];
        if (obj instanceof Integer) {
            return ((Integer) obj).intValue();
        }
        throw new AvroTypeException((String) obj);
    }

    public final Schema.Field[] readFieldOrder() throws IOException {
        return ((Symbol.FieldOrderAction) this.parser.advance(Symbol.FIELD_ACTION)).fields;
    }

    @Override // com.flurry.org.apache.avro.io.ValidatingDecoder, com.flurry.org.apache.avro.io.Decoder
    public float readFloat() throws IOException {
        Symbol symbolAdvance = this.parser.advance(Symbol.FLOAT);
        if (symbolAdvance == Symbol.INT) {
            return this.in.readInt();
        }
        if (symbolAdvance == Symbol.LONG) {
            return this.in.readLong();
        }
        if ($assertionsDisabled || symbolAdvance == Symbol.FLOAT) {
            return this.in.readFloat();
        }
        throw new AssertionError();
    }

    @Override // com.flurry.org.apache.avro.io.ValidatingDecoder, com.flurry.org.apache.avro.io.Decoder
    public int readIndex() throws IOException {
        this.parser.advance(Symbol.UNION);
        Symbol.UnionAdjustAction unionAdjustAction = (Symbol.UnionAdjustAction) this.parser.popSymbol();
        this.parser.pushSymbol(unionAdjustAction.symToParse);
        return unionAdjustAction.rindex;
    }

    @Override // com.flurry.org.apache.avro.io.ValidatingDecoder, com.flurry.org.apache.avro.io.Decoder
    public long readLong() throws IOException {
        Symbol symbolAdvance = this.parser.advance(Symbol.LONG);
        if (symbolAdvance == Symbol.INT) {
            return this.in.readInt();
        }
        if (symbolAdvance == Symbol.DOUBLE) {
            return (long) this.in.readDouble();
        }
        if ($assertionsDisabled || symbolAdvance == Symbol.LONG) {
            return this.in.readLong();
        }
        throw new AssertionError();
    }

    @Override // com.flurry.org.apache.avro.io.ParsingDecoder, com.flurry.org.apache.avro.io.parsing.SkipParser.SkipHandler
    public void skipAction() throws IOException {
        Symbol symbolPopSymbol = this.parser.popSymbol();
        if (symbolPopSymbol instanceof Symbol.ResolvingAction) {
            this.parser.pushSymbol(((Symbol.ResolvingAction) symbolPopSymbol).writer);
            return;
        }
        if (symbolPopSymbol instanceof Symbol.SkipAction) {
            this.parser.pushSymbol(((Symbol.SkipAction) symbolPopSymbol).symToSkip);
            return;
        }
        if (symbolPopSymbol instanceof Symbol.WriterUnionAction) {
            this.parser.pushSymbol(((Symbol.Alternative) this.parser.popSymbol()).getSymbol(this.in.readIndex()));
        } else {
            if (symbolPopSymbol instanceof Symbol.ErrorAction) {
                throw new AvroTypeException(((Symbol.ErrorAction) symbolPopSymbol).msg);
            }
            if (symbolPopSymbol instanceof Symbol.DefaultStartAction) {
                this.backup = this.in;
                this.in = DecoderFactory.get().binaryDecoder(((Symbol.DefaultStartAction) symbolPopSymbol).contents, (BinaryDecoder) null);
            } else if (symbolPopSymbol == Symbol.DEFAULT_END_ACTION) {
                this.in = this.backup;
            }
        }
    }
}
