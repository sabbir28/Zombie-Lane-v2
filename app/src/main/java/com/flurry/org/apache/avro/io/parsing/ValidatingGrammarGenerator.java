package com.flurry.org.apache.avro.io.parsing;

import com.flurry.org.apache.avro.Schema;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class ValidatingGrammarGenerator {
    public Symbol generate(Schema schema) {
        return Symbol.root(generate(schema, new HashMap()));
    }

    public Symbol generate(Schema sc, Map<LitS, Symbol> seen) {
        switch (sc.getType()) {
            case NULL:
                return Symbol.NULL;
            case BOOLEAN:
                return Symbol.BOOLEAN;
            case INT:
                return Symbol.INT;
            case LONG:
                return Symbol.LONG;
            case FLOAT:
                return Symbol.FLOAT;
            case DOUBLE:
                return Symbol.DOUBLE;
            case STRING:
                return Symbol.STRING;
            case BYTES:
                return Symbol.BYTES;
            case FIXED:
                return Symbol.seq(new Symbol.IntCheckAction(sc.getFixedSize()), Symbol.FIXED);
            case ENUM:
                return Symbol.seq(new Symbol.IntCheckAction(sc.getEnumSymbols().size()), Symbol.ENUM);
            case ARRAY:
                return Symbol.seq(Symbol.repeat(Symbol.ARRAY_END, generate(sc.getElementType(), seen)), Symbol.ARRAY_START);
            case MAP:
                return Symbol.seq(Symbol.repeat(Symbol.MAP_END, generate(sc.getValueType(), seen), Symbol.STRING), Symbol.MAP_START);
            case RECORD:
                LitS wsc = new LitS(sc);
                Symbol rresult = seen.get(wsc);
                if (rresult == null) {
                    Symbol[] production = new Symbol[sc.getFields().size()];
                    Symbol rresult2 = Symbol.seq(production);
                    seen.put(wsc, rresult2);
                    int i = production.length;
                    for (Schema.Field f : sc.getFields()) {
                        i--;
                        production[i] = generate(f.schema(), seen);
                    }
                    return rresult2;
                }
                return rresult;
            case UNION:
                List<Schema> subs = sc.getTypes();
                Symbol[] symbols = new Symbol[subs.size()];
                String[] labels = new String[subs.size()];
                int i2 = 0;
                for (Schema b : sc.getTypes()) {
                    symbols[i2] = generate(b, seen);
                    labels[i2] = b.getFullName();
                    i2++;
                }
                return Symbol.seq(Symbol.alt(symbols, labels), Symbol.UNION);
            default:
                throw new RuntimeException("Unexpected schema type");
        }
    }

    static class LitS {
        public final Schema actual;

        public LitS(Schema actual) {
            this.actual = actual;
        }

        public boolean equals(Object o) {
            return (o instanceof LitS) && this.actual == ((LitS) o).actual;
        }

        public int hashCode() {
            return this.actual.hashCode();
        }
    }
}
