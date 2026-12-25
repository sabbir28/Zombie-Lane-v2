package com.flurry.org.apache.avro.io.parsing;

import com.flurry.org.apache.avro.Schema;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class JsonGrammarGenerator extends ValidatingGrammarGenerator {
    @Override // com.flurry.org.apache.avro.io.parsing.ValidatingGrammarGenerator
    public Symbol generate(Schema schema) {
        return Symbol.root(generate(schema, new HashMap()));
    }

    @Override // com.flurry.org.apache.avro.io.parsing.ValidatingGrammarGenerator
    public Symbol generate(Schema sc, Map<ValidatingGrammarGenerator.LitS, Symbol> seen) {
        switch (sc.getType()) {
            case NULL:
            case BOOLEAN:
            case INT:
            case LONG:
            case FLOAT:
            case DOUBLE:
            case STRING:
            case BYTES:
            case FIXED:
            case UNION:
                return super.generate(sc, seen);
            case ENUM:
                return Symbol.seq(new Symbol.EnumLabelsAction(sc.getEnumSymbols()), Symbol.ENUM);
            case ARRAY:
                return Symbol.seq(Symbol.repeat(Symbol.ARRAY_END, Symbol.ITEM_END, generate(sc.getElementType(), seen)), Symbol.ARRAY_START);
            case MAP:
                return Symbol.seq(Symbol.repeat(Symbol.MAP_END, Symbol.ITEM_END, generate(sc.getValueType(), seen), Symbol.MAP_KEY_MARKER, Symbol.STRING), Symbol.MAP_START);
            case RECORD:
                ValidatingGrammarGenerator.LitS wsc = new ValidatingGrammarGenerator.LitS(sc);
                Symbol rresult = seen.get(wsc);
                if (rresult == null) {
                    Symbol[] production = new Symbol[(sc.getFields().size() * 3) + 2];
                    Symbol rresult2 = Symbol.seq(production);
                    seen.put(wsc, rresult2);
                    int n = 0;
                    int i = production.length - 1;
                    production[i] = Symbol.RECORD_START;
                    for (Schema.Field f : sc.getFields()) {
                        int i2 = i - 1;
                        production[i2] = new Symbol.FieldAdjustAction(n, f.name());
                        int i3 = i2 - 1;
                        production[i3] = generate(f.schema(), seen);
                        i = i3 - 1;
                        production[i] = Symbol.FIELD_END;
                        n++;
                    }
                    production[i - 1] = Symbol.RECORD_END;
                    return rresult2;
                }
                return rresult;
            default:
                throw new RuntimeException("Unexpected schema type");
        }
    }
}
