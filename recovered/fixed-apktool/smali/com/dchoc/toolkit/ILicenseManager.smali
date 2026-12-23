.class public interface abstract Lcom/dchoc/toolkit/ILicenseManager;
.super Ljava/lang/Object;


# static fields
.field public static final APP_START:I = 0x2

.field public static final ENTER_FROM_MENU:I = 0x4

.field public static final GAME_END:I = 0x5

.field public static final GAME_PAUSE:I = 0x6

.field public static final GAME_RESUME:I = 0x7

.field public static final GAME_START:I = 0x3

.field public static final ITEM_POSITION_BOTTOM:I = 0x1

.field public static final ITEM_POSITION_TOP:I = 0x0

.field public static final STATE_FREE_TRIAL_MODE:I = 0x4

.field public static final STATE_LICENSE_INVALID:I = 0x3

.field public static final STATE_LICENSE_VALID:I = 0x2

.field public static final STATE_NOT_FINISHED:I


# virtual methods
.method public abstract doDraw(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract endDemo()V
.end method

.method public abstract getLicenseManagerMenuItemLabel()Ljava/lang/String;
.end method

.method public abstract getLicenseManagerMenuItemPosition()I
.end method

.method public abstract getLicenseMode()I
.end method

.method public abstract initMenus()V
.end method

.method public abstract keyEventOccurred(II)V
.end method

.method public abstract logicUpdate(I)I
.end method

.method public abstract pointerEventOccurred(III)V
.end method

.method public abstract setState(I)Z
.end method

.method public abstract updateTimer(I)V
.end method
