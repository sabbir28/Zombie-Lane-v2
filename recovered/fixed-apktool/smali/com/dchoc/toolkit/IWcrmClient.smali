.class public interface abstract Lcom/dchoc/toolkit/IWcrmClient;
.super Ljava/lang/Object;


# static fields
.field public static final ENVIRONMENT_DEV:I = 0x0

.field public static final ENVIRONMENT_PRODUCTION:I = 0x2

.field public static final ENVIRONMENT_STAGE:I = 0x1


# virtual methods
.method public abstract createNewParams()Lcom/dchoc/toolkit/IWcrmParams;
.end method

.method public abstract initializeWithFbParameters(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
.end method

.method public abstract initializeWithFbUserId(Ljava/lang/String;II)V
.end method

.method public abstract trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/dchoc/toolkit/IWcrmParams;)V
.end method
