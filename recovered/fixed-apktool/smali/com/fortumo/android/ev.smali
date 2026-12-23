.class final Lcom/fortumo/android/ev;
.super Landroid/telephony/PhoneStateListener;
.source "SourceFile"


# instance fields
.field public a:Z

.field public b:I


# direct methods
.method synthetic constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/fortumo/android/ev;-><init>(B)V

    return-void
.end method

.method private constructor <init>(B)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/telephony/PhoneStateListener;-><init>()V

    iput-boolean v0, p0, Lcom/fortumo/android/ev;->a:Z

    iput v0, p0, Lcom/fortumo/android/ev;->b:I

    return-void
.end method


# virtual methods
.method public final onServiceStateChanged(Landroid/telephony/ServiceState;)V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/fortumo/android/ev;->a:Z

    invoke-virtual {p1}, Landroid/telephony/ServiceState;->getState()I

    move-result v0

    iput v0, p0, Lcom/fortumo/android/ev;->b:I

    return-void
.end method
