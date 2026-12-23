.class public Lcom/dchoc/toolkit/AndroidVirtualKeypad;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/toolkit/IVirtualKeypad;


# static fields
.field private static sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;


# instance fields
.field private iView:Landroid/view/View;

.field private visible:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getUsedVirtualKeypad()Lcom/dchoc/toolkit/IVirtualKeypad;
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;

    invoke-direct {v0}, Lcom/dchoc/toolkit/AndroidVirtualKeypad;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    sget-object v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    check-cast v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->setView(Ljavax/microedition/lcdui/IDCView;)V

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    return-object v0
.end method


# virtual methods
.method public getHeight()I
    .locals 3

    const/16 v2, 0xb4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_0

    :cond_0
    return v2
.end method

.method public getWidth()I
    .locals 2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_0

    const/16 v0, 0x1e0

    :goto_0
    return v0

    :cond_0
    const/16 v0, 0x140

    goto :goto_0
.end method

.method public getX()I
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public getY()I
    .locals 2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    if-le v0, v1, :cond_0

    const/16 v0, 0x8c

    :goto_0
    return v0

    :cond_0
    const/16 v0, 0x12c

    goto :goto_0
.end method

.method public isVisible()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->visible:Z

    return v0
.end method

.method public setView(Ljavax/microedition/lcdui/IDCView;)V
    .locals 0

    check-cast p1, Landroid/view/View;

    iput-object p1, p0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->iView:Landroid/view/View;

    return-void
.end method

.method public setVisible(Z)V
    .locals 3

    const/4 v2, 0x0

    iput-boolean p1, p0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->visible:Z

    if-eqz p1, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->iView:Landroid/view/View;

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    const-string v1, "input_method"

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/inputmethod/InputMethodManager;

    iget-object v1, p0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->iView:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    goto :goto_0
.end method
