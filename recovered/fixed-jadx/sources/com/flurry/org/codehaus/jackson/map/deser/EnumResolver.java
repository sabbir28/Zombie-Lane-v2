package com.flurry.org.codehaus.jackson.map.deser;

import java.lang.Enum;
import java.util.HashMap;

/* JADX INFO: loaded from: classes.dex */
@Deprecated
public final class EnumResolver<T extends Enum<T>> extends com.flurry.org.codehaus.jackson.map.util.EnumResolver<T> {
    private EnumResolver(Class<T> cls, T[] tArr, HashMap<String, T> map) {
        super(cls, tArr, map);
    }
}
