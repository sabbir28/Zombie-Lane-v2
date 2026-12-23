.class public abstract Lcom/dchoc/toolkit/BaseDialogListener;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/facebook/android/Facebook$DialogListener;


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCancel()V
    .locals 0

    return-void
.end method

.method public onError(Lcom/facebook/android/DialogError;)V
    .locals 0

    invoke-virtual {p1}, Lcom/facebook/android/DialogError;->printStackTrace()V

    return-void
.end method

.method public onFacebookError(Lcom/facebook/android/FacebookError;)V
    .locals 0

    invoke-virtual {p1}, Lcom/facebook/android/FacebookError;->printStackTrace()V

    return-void
.end method
