.class public Lcom/fortumo/android/PaymentRequest;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field a:Z

.field b:Ljava/lang/String;

.field c:Ljava/lang/String;

.field d:Ljava/lang/String;

.field e:D

.field f:Ljava/lang/String;

.field g:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/high16 v0, 0x3ff0000000000000L    # 1.0

    iput-wide v0, p0, Lcom/fortumo/android/PaymentRequest;->e:D

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/PaymentRequest;->a:Z

    return-void
.end method
