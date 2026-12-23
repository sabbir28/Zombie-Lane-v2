.class public interface abstract Lcom/dchoc/toolkit/IMenu;
.super Ljava/lang/Object;


# static fields
.field public static final ALIGNMENT_HCENTER:I = 0x1

.field public static final ALIGNMENT_LEFT:I = 0x0

.field public static final ALIGNMENT_TOP:I = 0x0

.field public static final ALIGNMENT_VCENTER:I = 0x2

.field public static final EVENT_ITEM:I = 0x1

.field public static final EVENT_SOFTKEY:I = 0x0

.field public static final INPUT_TYPE_EMAIL:I = 0x4

.field public static final INPUT_TYPE_LOCALIZED_TEXT:I = 0x4

.field public static final INPUT_TYPE_LONG_TEXT:I = 0x1

.field public static final INPUT_TYPE_NUMBER:I = 0x3

.field public static final INPUT_TYPE_PHONE_NUMBER:I = 0x2

.field public static final INPUT_TYPE_SHORT_TEXT:I = 0x0

.field public static final INPUT_TYPE_TEXT:I = 0x1

.field public static final INPUT_TYPE_USERNAME:I = 0x0

.field public static final ITEM_TYPE_EMPTY:I = -0x1

.field public static final ITEM_TYPE_IMAGE:I = 0x1

.field public static final ITEM_TYPE_SELECTION:I = 0x0

.field public static final ITEM_TYPE_TEXT:I = 0x1

.field public static final NO_PAGING:I = -0x1

.field public static final NO_SOFTKEY:I = -0x1

.field public static final SCREEN_TYPE_MENU_SCREEN:I = 0x0

.field public static final SCREEN_TYPE_TEXT_BOX:I = 0x2

.field public static final SCREEN_TYPE_TEXT_SCREEN:I = 0x1

.field public static final SOFTKEY_MIDDLE:I = 0x2

.field public static final SOFTKEY_NEGATIVE:I = 0x1

.field public static final SOFTKEY_POSITIVE:I


# virtual methods
.method public abstract destroyItem(I)V
.end method

.method public abstract doDraw(Ljavax/microedition/lcdui/Graphics;II)V
.end method

.method public abstract drawLoadingScreen(Ljavax/microedition/lcdui/Graphics;[Ljava/lang/String;I)V
.end method

.method public abstract getItemIntValue(I)I
.end method

.method public abstract getItemStringValue(I)Ljava/lang/String;
.end method

.method public abstract getSelectedItem()I
.end method

.method public abstract keyEventOccurred(II)V
.end method

.method public abstract logicUpdate(I)[I
.end method

.method public abstract pointerEventOccurred(III)V
.end method

.method public abstract releaseScreen()V
.end method

.method public abstract setInputItem(IILjava/lang/String;Ljava/lang/String;[Ljavax/microedition/lcdui/Image;II)V
.end method

.method public abstract setItem(IILjava/lang/String;[Ljavax/microedition/lcdui/Image;I)V
.end method

.method public abstract setScreen(III)V
.end method

.method public abstract setSelectedItem(I)V
.end method

.method public abstract setSize(II)V
.end method

.method public abstract setSoftkey(II)V
.end method

.method public abstract setTitleBar(Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V
.end method

.method public abstract setVisible()V
.end method
