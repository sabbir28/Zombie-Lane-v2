.class public interface abstract Lcom/dchoc/toolkit/IController;
.super Ljava/lang/Object;


# static fields
.field public static final ACCELEROMETER_EVENT_SWEEP_X:I = 0x7d0

.field public static final ACCELEROMETER_EVENT_SWEEP_Y:I = 0x7d1

.field public static final ACCELEROMETER_EVENT_SWEEP_Z:I = 0x7d2

.field public static final CONTROLLER_BUTTON_1:I = 0x0

.field public static final CONTROLLER_BUTTON_2:I = 0x1

.field public static final CONTROLLER_BUTTON_3:I = 0x2

.field public static final CONTROLLER_BUTTON_4:I = 0x3

.field public static final CONTROLLER_DIRECTIONAL_1:I = 0x4

.field public static final CONTROLLER_DIRECTIONAL_2:I = 0x5

.field public static final CONTROLLER_EVENT_ACTION_1:I = -0x3ec

.field public static final CONTROLLER_EVENT_ACTION_2:I = -0x3ed

.field public static final CONTROLLER_EVENT_ACTION_3:I = -0x3ee

.field public static final CONTROLLER_EVENT_ACTION_4:I = -0x3ef

.field public static final CONTROLLER_EVENT_DOWN:I = -0x3e9

.field public static final CONTROLLER_EVENT_LEFT:I = -0x3ea

.field public static final CONTROLLER_EVENT_RIGHT:I = -0x3eb

.field public static final CONTROLLER_EVENT_UP:I = -0x3e8

.field public static final STATE_ENTER_ACTIVATE_FROM_MENU:I = 0x3

.field public static final STATE_ENTER_APP_START:I = 0x2

.field public static final STATE_ENTER_DISABLE_CONTROLLER:I = 0x5

.field public static final STATE_ENTER_ENABLE_CONTROLLER:I = 0x4

.field public static final STATE_RETURN_FINISHED:I = 0x1

.field public static final STATE_RETURN_NOT_FINISHED:I


# virtual methods
.method public abstract doDraw(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract getControllerAboutText()Ljava/lang/String;
.end method

.method public abstract getControllerMenuItemLabel()Ljava/lang/String;
.end method

.method public abstract initMenus()V
.end method

.method public abstract isControllerEnabled()Z
.end method

.method public abstract isControllerSupported()Z
.end method

.method public abstract keyEventOccurred(II)V
.end method

.method public abstract logicUpdate(I)I
.end method

.method public abstract pointerEventOccurred(III)V
.end method

.method public abstract setState(I)Z
.end method
