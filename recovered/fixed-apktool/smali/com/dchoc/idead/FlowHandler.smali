.class public interface abstract Lcom/dchoc/idead/FlowHandler;
.super Ljava/lang/Object;


# static fields
.field public static final BACK_EVENT:I = -0x3

.field public static final DEFAULT_EVENT:I = -0x2

.field public static final NO_EVENT:I = -0x1

.field public static final PROCESS_MENU_BRING_VISIBLE:I = 0x2

.field public static final PROCESS_MENU_BROUGHT_VISIBLE:I = 0x3

.field public static final PROCESS_MENU_CONTENT_ADDED:I = 0x1

.field public static final PROCESS_MENU_NEWLY_CREATED:I = 0x0

.field public static final TRANSITION_LOADING_SCREEN_BETWEEN:I = 0x2

.field public static final TRANSITION_STATE_IN:I = 0x1

.field public static final TRANSITION_STATE_OUT:I


# virtual methods
.method public abstract controllerActivated()V
.end method

.method public abstract doDraw(ILjavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract drawLoadingScreen(I)V
.end method

.method public abstract drawMenu(ILjavax/microedition/lcdui/Graphics;Lcom/dchoc/menuobject/MenuObject;)V
.end method

.method public abstract drawPostLoadingScreenTransition(IIIILjavax/microedition/lcdui/Graphics;)V
.end method

.method public abstract drawPostStateTransition(IIIILjavax/microedition/lcdui/Graphics;Lcom/dchoc/menuobject/MenuObject;)V
.end method

.method public abstract evaluateBranchCondition(I)Z
.end method

.method public abstract eventOccurred(II)V
.end method

.method public abstract getDavinciLoadingPercentage(I)I
.end method

.method public abstract getLoadingScreenTransitionDuration(III)I
.end method

.method public abstract getStateGroupLoadingCount(I)I
.end method

.method public abstract getStateLoadingCount(I)I
.end method

.method public abstract getStateTransitionDuration(III)I
.end method

.method public abstract isChildGroup(II)Z
.end method

.method public abstract isMenuNeeded(I)Z
.end method

.method public abstract keyEventOccurred(III)V
.end method

.method public abstract keyEventOccurred(IIII[C)V
.end method

.method public abstract licenseManagerActivated()V
.end method

.method public abstract loadState(II)V
.end method

.method public abstract loadStateGroup(II)V
.end method

.method public abstract logicUpdate(II)I
.end method

.method public abstract memoryWarning()V
.end method

.method public abstract menuSetInputItem(ILcom/dchoc/menuobject/MenuObject;IILjava/lang/String;Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;II)V
.end method

.method public abstract menuSetItem(ILcom/dchoc/menuobject/MenuObject;IILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;I)V
.end method

.method public abstract menuSetScreen(ILcom/dchoc/menuobject/MenuObject;III)V
.end method

.method public abstract menuSetSize(ILcom/dchoc/menuobject/MenuObject;)V
.end method

.method public abstract menuSetSliderItem(ILcom/dchoc/menuobject/MenuObject;ILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;III)V
.end method

.method public abstract menuSetSoftkey(ILcom/dchoc/menuobject/MenuObject;II)V
.end method

.method public abstract menuSetStyle(ILcom/dchoc/menuobject/MenuObject;I)V
.end method

.method public abstract menuSetSwitchItem(ILcom/dchoc/menuobject/MenuObject;ILjava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;[Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;[Ljavax/microedition/lcdui/Image;I)V
.end method

.method public abstract menuSetTitleBar(ILcom/dchoc/menuobject/MenuObject;Ljava/lang/String;Ljavax/microedition/lcdui/Image;I)V
.end method

.method public abstract menuSetTitleBarDvc(ILcom/dchoc/menuobject/MenuObject;Ljava/lang/String;Lcom/dchoc/spriteobject/SpriteObject;I)V
.end method

.method public abstract pauseGame()V
.end method

.method public abstract pointerEventOccurred(IIII)V
.end method

.method public abstract processMenu(ILcom/dchoc/menuobject/MenuObject;I)V
.end method

.method public abstract processText(III)Ljava/lang/String;
.end method

.method public abstract resumeGame()V
.end method

.method public abstract screenSizeChanged()V
.end method

.method public abstract setLoading(IZ)V
.end method

.method public abstract setLoadingScreenTransition(IZ)V
.end method

.method public abstract setStateTransition(IZ)V
.end method

.method public abstract shouldStoreStateToHistory(I)Z
.end method

.method public abstract switchState(IILcom/dchoc/menuobject/MenuObject;)V
.end method

.method public abstract touchEventOccurred(I[[I[I)V
.end method

.method public abstract unloadState(II)V
.end method

.method public abstract unloadStateGroup(II)V
.end method

.method public abstract updateLoadingScreenTransition(IIII)V
.end method

.method public abstract updateStateTransition(IIIILcom/dchoc/menuobject/MenuObject;)V
.end method
