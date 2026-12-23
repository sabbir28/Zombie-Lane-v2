package org.alljoyn.bus.annotation;

import java.lang.annotation.Documented;
import java.lang.annotation.ElementType;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.annotation.Target;

/* JADX INFO: loaded from: classes.dex */
@Target({ElementType.METHOD})
@Documented
@Retention(RetentionPolicy.RUNTIME)
public @interface BusMethod {
    public static final int ANNOTATE_DEPRECATED = 2;
    public static final int ANNOTATE_NO_REPLY = 1;

    int annotation() default 0;

    String name() default "";

    String replySignature() default "";

    String signature() default "";
}
