.class public abstract Lcom/dchoc/toolkit/DChocMIDlet;
.super Ljavax/microedition/midlet/MIDlet;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final APP_EVENT_ACTIVATE_CONTROLLER:I = 0x7

.field public static final APP_EVENT_ACTIVATE_LICENSE_MANAGER:I = 0x5

.field public static final APP_EVENT_EXIT:I = 0x3

.field public static final APP_EVENT_MEMORY_WARNING:I = 0x8

.field public static final APP_EVENT_MOUSE_ENTERED:I = 0x5

.field public static final APP_EVENT_MOUSE_EXITED:I = 0x6

.field public static final APP_EVENT_PAUSE:I = 0x0

.field public static final APP_EVENT_RESUME:I = 0x1

.field public static final APP_EVENT_SCREEN_SIZE_CHANGED:I = 0x4

.field public static final APP_EVENT_START:I = 0x2

.field private static final DELTA_AVG_FRAME_COUNT:I = 0x8

.field private static final DELTA_AVG_FRAME_COUNT_SHIFT:I = 0x3

.field private static final GAME_ACTION_ID_NONE:I = -0x64

.field public static final GESTURE_FIXED_POINT_ACCURACY:I = 0xa

.field public static final GESTURE_INDEX_MULTI_DRAG_DELTA_X:I = 0x0

.field public static final GESTURE_INDEX_MULTI_DRAG_DELTA_Y:I = 0x1

.field public static final GESTURE_INDEX_ROTATION:I = 0x3

.field public static final GESTURE_INDEX_SCALE:I = 0x2

.field private static final INITIAL_DELTA_TIME:I = 0x0

.field public static final LETTERBOX_BOTTOM:I = 0x1

.field public static final LETTERBOX_LEFT:I = 0x2

.field public static final LETTERBOX_RIGHT:I = 0x3

.field public static final LETTERBOX_TOP:I = 0x0

.field private static final MAX_DELTA_TIME:I = 0x1f4

.field public static final TOUCH_EVENT_DRAGGED:I = 0x2

.field public static final TOUCH_EVENT_PRESSED:I = 0x0

.field public static final TOUCH_EVENT_RELEASED:I = 0x1

.field public static final TOUCH_INDEX_EVENT:I = 0x2

.field public static final TOUCH_INDEX_ID:I = 0x3

.field public static final TOUCH_INDEX_X:I = 0x0

.field public static final TOUCH_INDEX_Y:I = 0x1

.field private static fps:I

.field private static sm_disclaimerScreenActive:Z

.field private static sm_disclaimerScreenTimer:I

.field private static sm_disclaimerSkipPressed:Z

.field private static sm_disclaimerTimerDisabled:Z

.field private static sm_instance:Lcom/dchoc/toolkit/DChocMIDlet;

.field private static sm_mainLoop:Ljava/lang/Thread;

.field private static sm_skipLoop:Z

.field private static sm_skipManualPause:Z

.field private static sm_skipTimer:Z


# instance fields
.field private isCallInterrupted:Z

.field private m_appPaused:Z

.field protected m_appStarted:Z

.field private m_beingDestroyed:Z

.field private m_callSeriallyCalled:Z

.field private m_cumulativeDeltaTime:I

.field private m_currentDeltaTimeTableIndex:I

.field private m_deltaTimeTable:[I

.field protected m_exitApplication:Z

.field private m_initialized:Z

.field private m_previousTime:J

.field private m_resumeApplication:Z

.field private m_skipLogicUpdate:Z


# direct methods
.method protected constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljavax/microedition/midlet/MIDlet;-><init>()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->isCallInterrupted:Z

    sput-object p0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_instance:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->create(Lcom/dchoc/toolkit/DChocMIDlet;)V

    return-void
.end method

.method public static enableDisclaimerTimer(Z)V
    .locals 1

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_disclaimerTimerDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getFPS()I
    .locals 1

    sget v0, Lcom/dchoc/toolkit/DChocMIDlet;->fps:I

    return v0
.end method

.method public static getInstance()Lcom/dchoc/toolkit/DChocMIDlet;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_instance:Lcom/dchoc/toolkit/DChocMIDlet;

    return-object v0
.end method

.method public static isDisclaimerScreenActive()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_disclaimerScreenActive:Z

    return v0
.end method

.method public static openBrowser(Ljava/lang/String;)Z
    .locals 4

    const/4 v1, 0x0

    const/4 v0, 0x1

    :try_start_0
    sget-object v2, Lcom/dchoc/toolkit/DChocMIDlet;->sm_instance:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v2, p0}, Lcom/dchoc/toolkit/DChocMIDlet;->platformRequest(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    sget-object v2, Lcom/dchoc/toolkit/DChocMIDlet;->sm_instance:Lcom/dchoc/toolkit/DChocMIDlet;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/dchoc/toolkit/DChocMIDlet;->destroyApp(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return v0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_0
.end method

.method public static setCurrent(Ljavax/microedition/lcdui/Displayable;)V
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_instance:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-static {v0}, Ljavax/microedition/lcdui/Display;->getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljavax/microedition/lcdui/Display;->setCurrent(Ljavax/microedition/lcdui/Displayable;)V

    return-void
.end method

.method public static skipDisclaimer()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_disclaimerSkipPressed:Z

    return-void
.end method

.method public static skipLoop()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_skipLoop:Z

    return-void
.end method

.method public static skipManualPause()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_skipManualPause:Z

    return-void
.end method

.method public static skipTimer()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_skipTimer:Z

    return-void
.end method


# virtual methods
.method public abstract appEventOccurred(I)V
.end method

.method protected checkManualPause()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    sget-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_skipManualPause:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocMIDlet;->getRealDeltaTime()I

    move-result v0

    const/16 v1, 0x7d0

    if-le v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->pauseMusic()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-virtual {p0, v2}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    invoke-virtual {p0, v3}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    :cond_0
    sput-boolean v2, Lcom/dchoc/toolkit/DChocMIDlet;->sm_skipManualPause:Z

    return-void
.end method

.method public controllerEventOccurred(IIIII)V
    .locals 0

    invoke-static {p2, p3, p4, p5}, Lcom/dchoc/toolkit/Toolkit;->translateControllerEventToKeyEvent(IIII)V

    return-void
.end method

.method protected destroyApp(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation

    const-string v0, "AJ"

    const-string v1, "DChocMIDlet$destroyApp"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    iput-boolean p1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_beingDestroyed:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_exitApplication:Z

    if-eqz p1, :cond_0

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    :try_start_0
    sget-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_mainLoop:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_mainLoop:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->join()V

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_mainLoop:Ljava/lang/Thread;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public abstract doDraw(Ljavax/microedition/lcdui/Graphics;)V
.end method

.method public doPostDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 0

    return-void
.end method

.method public drawCustomSoftkeyArea(Ljavax/microedition/lcdui/Graphics;IIII)V
    .locals 0

    return-void
.end method

.method public drawLetterBox(Ljavax/microedition/lcdui/Graphics;III)V
    .locals 0

    return-void
.end method

.method public drawMouseCursor(Ljavax/microedition/lcdui/Graphics;II)V
    .locals 0

    return-void
.end method

.method public exitApplication()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_exitApplication:Z

    return-void
.end method

.method public getApplicationID()Ljava/lang/String;
    .locals 1

    const-string v0, "4"

    return-object v0
.end method

.method public getApplicationName()Ljava/lang/String;
    .locals 1

    const/16 v0, 0x9a7

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getNewMenuObject()Lcom/dchoc/toolkit/IMenu;
    .locals 1

    new-instance v0, Lcom/dchoc/menuobject/MenuObject;

    invoke-direct {v0}, Lcom/dchoc/menuobject/MenuObject;-><init>()V

    return-object v0
.end method

.method public getRealDeltaTime()I
    .locals 2

    iget v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_currentDeltaTimeTableIndex:I

    add-int/lit8 v0, v0, -0x1

    if-gez v0, :cond_0

    const/4 v0, 0x7

    :cond_0
    iget-object v1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_deltaTimeTable:[I

    aget v0, v1, v0

    return v0
.end method

.method public iRegGetConfiguration()I
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public iRegNotifyRegistrationEvent(ZZ)V
    .locals 0

    return-void
.end method

.method public iRegWillShowPopup()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isExitApplication()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_exitApplication:Z

    return v0
.end method

.method public abstract keyEventOccurred(II)V
.end method

.method public keyEventOccurred(III[C)V
    .locals 0

    return-void
.end method

.method public abstract logicUpdate(I)V
.end method

.method public mapControllerEventToGameAction(I)I
    .locals 1

    packed-switch p1, :pswitch_data_0

    const/16 v0, -0x64

    :goto_0
    return v0

    :pswitch_0
    const/16 v0, 0x9

    goto :goto_0

    :pswitch_1
    const/16 v0, 0xf

    goto :goto_0

    :pswitch_2
    const/16 v0, 0xb

    goto :goto_0

    :pswitch_3
    const/16 v0, 0xd

    goto :goto_0

    :pswitch_4
    const/16 v0, 0xc

    goto :goto_0

    :pswitch_5
    const/16 v0, 0x11

    goto :goto_0

    :pswitch_6
    const/16 v0, 0x12

    goto :goto_0

    :pswitch_7
    const/4 v0, 0x7

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch -0x3ef
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public pauseApp()V
    .locals 3

    const/4 v2, 0x0

    const-string v0, "JR"

    const-string v1, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v1, ">> DChocMIDlet.pauseApp()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v1, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "AJ"

    const-string v1, "DChocMIDlet$pauseApp"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appPaused:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    invoke-virtual {p0, v2}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appPaused:Z

    :cond_0
    return-void
.end method

.method public abstract pointerEventOccurred(III)V
.end method

.method public resetTimer()V
    .locals 4

    const/4 v1, 0x0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iput-wide v2, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_previousTime:J

    iput v1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_currentDeltaTimeTableIndex:I

    move v0, v1

    :goto_0
    const/16 v2, 0x8

    if-ge v0, v2, :cond_0

    iget-object v2, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_deltaTimeTable:[I

    aput v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    iput v1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_cumulativeDeltaTime:I

    return-void
.end method

.method public resume()V
    .locals 0

    return-void
.end method

.method public run()V
    .locals 2

    :cond_0
    :try_start_0
    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->isCallInterrupted:Z

    if-nez v0, :cond_9

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_initialized:Z

    if-nez v0, :cond_1

    const/16 v0, 0x8

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_deltaTimeTable:[I

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocMIDlet;->resetTimer()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->initialize()V

    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_initialized:Z

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_resumeApplication:Z

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    const/4 v0, 0x1

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appPaused:Z

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_resumeApplication:Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->doRepaint()V

    :cond_2
    sget-boolean v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_disclaimerScreenActive:Z

    if-eqz v0, :cond_3

    :cond_3
    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appPaused:Z

    if-nez v0, :cond_6

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_exitApplication:Z

    if-nez v0, :cond_6

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_okToPaint:Z

    if-eqz v0, :cond_4

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    if-eqz v0, :cond_5

    :cond_4
    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocMIDlet;->updateTimer()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->processBufferedKeyEvent()V

    iget-boolean v1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_skipLogicUpdate:Z

    if-eqz v1, :cond_8

    :cond_5
    :goto_0
    const/4 v0, 0x2

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->doRepaint()V

    :cond_6
    const-wide/16 v0, 0x1

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :goto_1
    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_exitApplication:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_exitApplication:Z

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_beingDestroyed:Z

    if-nez v0, :cond_a

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocMIDlet;->notifyDestroyed()V

    :cond_7
    :goto_2
    return-void

    :cond_8
    :try_start_1
    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/DChocMIDlet;->logicUpdate(I)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_1

    :catchall_0
    move-exception v0

    throw v0

    :cond_9
    :try_start_3
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    :cond_a
    invoke-virtual {p0}, Lcom/dchoc/toolkit/DChocMIDlet;->notifyDestroyed()V

    goto :goto_2
.end method

.method public setAppPaused()V
    .locals 2

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appPaused:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-virtual {p0, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->appEventOccurred(I)V

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appPaused:Z

    :cond_0
    return-void
.end method

.method protected setCallInterrupted(Z)V
    .locals 0

    return-void
.end method

.method public setExitApplication()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_exitApplication:Z

    return-void
.end method

.method public skipLogicUpdate(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_skipLogicUpdate:Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->pauseMusic()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    return-void
.end method

.method public start()V
    .locals 0

    return-void
.end method

.method protected startApp()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation

    const/4 v2, 0x1

    const-string v0, "JR"

    const-string v1, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v1, ">> DChocMIDlet.startApp()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v1, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appStarted:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appPaused:Z

    if-eqz v0, :cond_1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_previousTime:J

    iput-boolean v2, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_resumeApplication:Z

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->setVisible(Z)V

    sput-boolean v2, Lcom/dchoc/DCiDead;->smDisableDrawing:Z

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appStarted:Z

    if-nez v0, :cond_0

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->setVisible(Z)V

    sget-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_mainLoop:Ljava/lang/Thread;

    if-nez v0, :cond_2

    new-instance v0, Ljava/lang/Thread;

    invoke-direct {v0, p0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    sput-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_mainLoop:Ljava/lang/Thread;

    sget-object v0, Lcom/dchoc/toolkit/DChocMIDlet;->sm_mainLoop:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_2
    iput-boolean v2, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_appStarted:Z

    goto :goto_0
.end method

.method public touchEventOccurred([[I[I)V
    .locals 0

    return-void
.end method

.method protected updateTimer()I
    .locals 5

    const/16 v4, 0x1f4

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_previousTime:J

    sub-long v2, v0, v2

    long-to-int v2, v2

    iput-wide v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_previousTime:J

    iget v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_cumulativeDeltaTime:I

    iget-object v1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_deltaTimeTable:[I

    iget v3, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_currentDeltaTimeTableIndex:I

    aget v1, v1, v3

    invoke-static {v1, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_cumulativeDeltaTime:I

    iget v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_cumulativeDeltaTime:I

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_cumulativeDeltaTime:I

    iget-object v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_deltaTimeTable:[I

    iget v1, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_currentDeltaTimeTableIndex:I

    aput v2, v0, v1

    iget v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_currentDeltaTimeTableIndex:I

    add-int/lit8 v0, v0, 0x1

    and-int/lit8 v0, v0, 0x7

    iput v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_currentDeltaTimeTableIndex:I

    iget v0, p0, Lcom/dchoc/toolkit/DChocMIDlet;->m_cumulativeDeltaTime:I

    shr-int/lit8 v0, v0, 0x3

    return v0
.end method
