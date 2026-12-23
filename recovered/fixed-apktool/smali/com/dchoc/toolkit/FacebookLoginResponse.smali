.class public Lcom/dchoc/toolkit/FacebookLoginResponse;
.super Lcom/dchoc/toolkit/FacebookResponse;


# static fields
.field public static LOGIN_FAILURE:Ljava/lang/String;

.field public static LOGIN_SUCESS:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const-string v0, "login_success"

    sput-object v0, Lcom/dchoc/toolkit/FacebookLoginResponse;->LOGIN_SUCESS:Ljava/lang/String;

    const-string v0, "login_failure"

    sput-object v0, Lcom/dchoc/toolkit/FacebookLoginResponse;->LOGIN_FAILURE:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V
    .locals 0

    invoke-direct {p0, p1, p2}, Lcom/dchoc/toolkit/FacebookResponse;-><init>(Lcom/dchoc/toolkit/FacebookGraphAPIRequest;I)V

    return-void
.end method
