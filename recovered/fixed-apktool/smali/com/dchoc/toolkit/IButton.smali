.class public interface abstract Lcom/dchoc/toolkit/IButton;
.super Ljava/lang/Object;


# static fields
.field public static final ALIGNMENT_BOTTOM:I = 0x20

.field public static final ALIGNMENT_CENTER:I = 0x43

.field public static final ALIGNMENT_HCENTER:I = 0x1

.field public static final ALIGNMENT_LEFT:I = 0x4

.field public static final ALIGNMENT_RIGHT:I = 0x8

.field public static final ALIGNMENT_TOP:I = 0x10

.field public static final ALIGNMENT_VCENTER:I = 0x42

.field public static final BUTTON_DISPATCH_EVENT:I = 0x6

.field public static final BUTTON_HIGHLIGHTED:I = 0x1

.field public static final BUTTON_IDLE:I = 0x0

.field public static final BUTTON_LOCKED_HIGHLIGHTED:I = 0x4

.field public static final BUTTON_LOCKED_IDLE:I = 0x3

.field public static final BUTTON_LOCKED_SELECTED:I = 0x5

.field public static final BUTTON_SELECTED:I = 0x2

.field public static final EVENT_DATA_EVENT_ID:I = 0x0

.field public static final EVENT_DATA_EVENT_TYPE:I = 0x1

.field public static final SHRINK_TO_FIT:I = -0x1

.field public static final STATE_NONE:I = -0x1


# virtual methods
.method public abstract destroy()V
.end method

.method public abstract doDraw(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract getHeight()I
.end method

.method public abstract getPivotX()I
.end method

.method public abstract getPivotY()I
.end method

.method public abstract getWidth()I
.end method

.method public abstract getX()I
.end method

.method public abstract getY()I
.end method

.method public abstract logicUpdate(I)[I
.end method

.method public abstract pointerEventOccurred(III)Z
.end method

.method public abstract resetState()V
.end method

.method public abstract setPosition(II)V
.end method

.method public abstract setSize(II)V
.end method
