.class public final Lcom/flurry/org/codehaus/jackson/map/ser/ToStringSerializer;
.super Lcom/flurry/org/codehaus/jackson/map/ser/std/ToStringSerializer;
.source "ToStringSerializer.java"


# annotations
.annotation runtime Lcom/flurry/org/codehaus/jackson/map/annotate/JacksonStdImpl;
.end annotation

.annotation runtime Ljava/lang/Deprecated;
.end annotation


# static fields
.field public static final instance:Lcom/flurry/org/codehaus/jackson/map/ser/ToStringSerializer;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/flurry/org/codehaus/jackson/map/ser/ToStringSerializer;

    invoke-direct {v0}, Lcom/flurry/org/codehaus/jackson/map/ser/ToStringSerializer;-><init>()V

    sput-object v0, Lcom/flurry/org/codehaus/jackson/map/ser/ToStringSerializer;->instance:Lcom/flurry/org/codehaus/jackson/map/ser/ToStringSerializer;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/flurry/org/codehaus/jackson/map/ser/std/ToStringSerializer;-><init>()V

    return-void
.end method
