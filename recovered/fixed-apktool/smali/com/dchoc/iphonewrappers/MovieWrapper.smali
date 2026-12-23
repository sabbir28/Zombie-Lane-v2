.class public Lcom/dchoc/iphonewrappers/MovieWrapper;
.super Ljava/lang/Object;


# static fields
.field private static smStartTime:J


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static debug(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public static dummyMethod()V
    .locals 0

    return-void
.end method

.method public static isMovieFinished()Z
    .locals 4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/dchoc/iphonewrappers/MovieWrapper;->smStartTime:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x1388

    cmp-long v0, v0, v2

    if-lez v0, :cond_0

    const-string v0, "Movie Finished"

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/MovieWrapper;->debug(Ljava/lang/String;)V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static playMovie(Ljava/lang/String;)V
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Play "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/MovieWrapper;->debug(Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/iphonewrappers/MovieWrapper;->smStartTime:J

    return-void
.end method

.method public static resumeMovie()V
    .locals 1

    const-string v0, "Resume"

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/MovieWrapper;->debug(Ljava/lang/String;)V

    return-void
.end method
