package com.dchoc.parser;

/* JADX INFO: loaded from: classes.dex */
public interface IParserHandler {
    void endDocument(IParser iParser);

    void endElement(IParser iParser, String str);

    void readAttribute(IParser iParser, String str, String str2, int i, int i2);

    void readText(IParser iParser, String str, int i, int i2);

    void startDocument(IParser iParser);

    void startElement(IParser iParser, String str);
}
