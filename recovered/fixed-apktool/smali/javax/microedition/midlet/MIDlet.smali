.class public abstract Ljavax/microedition/midlet/MIDlet;
.super Landroid/app/Activity;


# static fields
.field private static final ACCELEROMETER_BUFFER_SIZE:I = 0x1

.field private static instance:Ljavax/microedition/midlet/MIDlet;

.field private static isCreated:Z

.field private static mPaused:Z

.field private static pauseable:Z

.field private static pids:Ljava/util/Vector;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Vector",
            "<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static window:Landroid/view/Window;


# instance fields
.field private accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

.field private dataListener:Ljavax/microedition/sensor/DataListener;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Ljava/util/Vector;

    invoke-direct {v0}, Ljava/util/Vector;-><init>()V

    sput-object v0, Ljavax/microedition/midlet/MIDlet;->pids:Ljava/util/Vector;

    const/4 v0, 0x1

    sput-boolean v0, Ljavax/microedition/midlet/MIDlet;->pauseable:Z

    const/4 v0, 0x0

    sput-boolean v0, Ljavax/microedition/midlet/MIDlet;->isCreated:Z

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    iput-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    iput-object v0, p0, Ljavax/microedition/midlet/MIDlet;->dataListener:Ljavax/microedition/sensor/DataListener;

    sput-object p0, Ljavax/microedition/midlet/MIDlet;->instance:Ljavax/microedition/midlet/MIDlet;

    return-void
.end method

.method public static getHeight()I
    .locals 1

    invoke-static {}, Ljavax/microedition/lcdui/DCRenderer;->getSurfaceHeight()I

    move-result v0

    return v0
.end method

.method public static final getMIDletInstance()Ljavax/microedition/midlet/MIDlet;
    .locals 1

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->instance:Ljavax/microedition/midlet/MIDlet;

    return-object v0
.end method

.method public static getWidth()I
    .locals 1

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getWidth()I

    move-result v0

    return v0
.end method

.method public static isPaused()Z
    .locals 1

    sget-boolean v0, Ljavax/microedition/midlet/MIDlet;->mPaused:Z

    return v0
.end method


# virtual methods
.method protected abstract destroyApp(Z)V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation
.end method

.method public final getAppProperty(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final notifyDestroyed()V
    .locals 1

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->pids:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    invoke-virtual {p0}, Ljavax/microedition/midlet/MIDlet;->finish()V

    return-void
.end method

.method public onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 2

    const-string v0, "LCM"

    const-string v1, "MIDlet.onConfigurationChanged"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0, p1}, Landroid/app/Activity;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    const/16 v5, 0x400

    const/4 v4, 0x0

    const/4 v3, 0x1

    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    invoke-static {p0}, Lcom/dchoc/compat/Compat;->onActivityCreate(Landroid/content/Context;)V

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->pids:Ljava/util/Vector;

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/Vector;->add(Ljava/lang/Object;)Z

    sget-boolean v0, Ljavax/microedition/midlet/MIDlet;->isCreated:Z

    if-eqz v0, :cond_1

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->pids:Ljava/util/Vector;

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-le v0, v3, :cond_0

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->pids:Ljava/util/Vector;

    invoke-virtual {v0, v4}, Ljava/util/Vector;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Landroid/os/Process;->killProcess(I)V

    :cond_0
    new-instance v0, Landroid/content/Intent;

    sget-object v1, Ljavax/microedition/midlet/MIDlet;->instance:Ljavax/microedition/midlet/MIDlet;

    sget-object v2, Ljavax/microedition/midlet/MIDlet;->instance:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Ljavax/microedition/midlet/MIDlet;->startActivity(Landroid/content/Intent;)V

    invoke-static {v4}, Ljava/lang/System;->exit(I)V

    :cond_1
    sput-boolean v3, Ljavax/microedition/midlet/MIDlet;->isCreated:Z

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->instance:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {v0}, Ljavax/microedition/midlet/MIDlet;->getWindow()Landroid/view/Window;

    move-result-object v0

    sput-object v0, Ljavax/microedition/midlet/MIDlet;->window:Landroid/view/Window;

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->window:Landroid/view/Window;

    invoke-virtual {v0, v3}, Landroid/view/Window;->requestFeature(I)Z

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->window:Landroid/view/Window;

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    sget-object v0, Ljavax/microedition/midlet/MIDlet;->window:Landroid/view/Window;

    invoke-virtual {v0, v5, v5}, Landroid/view/Window;->setFlags(II)V

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Ljavax/microedition/midlet/MIDlet;->setVolumeControlStream(I)V

    const-string v0, "LCM"

    const-string v1, "MIDlet.onCreate"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "LCM"

    const-string v1, "MIDlet.onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "AJ"

    const-string v1, "MIDLet$onDestroy"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    :try_start_0
    iget-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;
    :try_end_0
    .catch Ljavax/microedition/midlet/MIDletStateChangeException; {:try_start_0 .. :try_end_0} :catch_1

    if-eqz v0, :cond_0

    :try_start_1
    iget-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    invoke-virtual {v0}, Ljavax/microedition/sensor/AccelerometerConnection;->close()V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljavax/microedition/midlet/MIDletStateChangeException; {:try_start_1 .. :try_end_1} :catch_1

    :cond_0
    :goto_0
    const/4 v0, 0x0

    :try_start_2
    sput-boolean v0, Ljavax/microedition/lcdui/DCRenderer;->mGLReady:Z

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ljavax/microedition/midlet/MIDlet;->destroyApp(Z)V

    :goto_1
    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V
    :try_end_2
    .catch Ljavax/microedition/midlet/MIDletStateChangeException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    invoke-virtual {v0}, Ljavax/microedition/midlet/MIDletStateChangeException;->printStackTrace()V

    goto :goto_1
.end method

.method protected onPause()V
    .locals 3

    const-string v0, "LCM"

    const-string v1, "MIDlet.onPause"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x1

    sput-boolean v0, Ljavax/microedition/midlet/MIDlet;->mPaused:Z

    sget-boolean v0, Ljavax/microedition/midlet/MIDlet;->pauseable:Z

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->pauseMidlet(Z)V

    const-string v0, "AJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "MIDLet$onPause GameEngine.loading "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lcom/dchoc/idead/GameEngine;->loading:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " GameEngine.reloading "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-boolean v2, Lcom/dchoc/idead/GameEngine;->reloading:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->loading:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->reloading:Z

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x0

    sput-boolean v0, Ljavax/microedition/lcdui/DCRenderer;->mGLReady:Z

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smUnloadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->clear()V

    :try_start_0
    invoke-virtual {p0}, Ljavax/microedition/midlet/MIDlet;->notifyDestroyed()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_0
    iget-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    if-eqz v0, :cond_2

    iget-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    invoke-virtual {v0}, Ljavax/microedition/sensor/AccelerometerConnection;->getDataListener()Ljavax/microedition/sensor/DataListener;

    move-result-object v0

    iput-object v0, p0, Ljavax/microedition/midlet/MIDlet;->dataListener:Ljavax/microedition/sensor/DataListener;

    iget-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    invoke-virtual {v0}, Ljavax/microedition/sensor/AccelerometerConnection;->removeDataListener()V

    :cond_2
    invoke-super {p0}, Landroid/app/Activity;->onPause()V

    return-void

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_0
.end method

.method protected onResume()V
    .locals 3

    const-string v0, "LCM"

    const-string v1, "MIDlet.onResume"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    sput-boolean v0, Ljavax/microedition/midlet/MIDlet;->mPaused:Z

    :try_start_0
    sget-boolean v0, Ljavax/microedition/midlet/MIDlet;->pauseable:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Ljavax/microedition/midlet/MIDlet;->startApp()V
    :try_end_0
    .catch Ljavax/microedition/midlet/MIDletStateChangeException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    iget-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    if-eqz v0, :cond_1

    iget-object v0, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    iget-object v1, p0, Ljavax/microedition/midlet/MIDlet;->dataListener:Ljavax/microedition/sensor/DataListener;

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/sensor/AccelerometerConnection;->setDataListener(Ljavax/microedition/sensor/DataListener;I)V

    :cond_1
    invoke-super {p0}, Landroid/app/Activity;->onResume()V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method protected abstract pauseApp()V
.end method

.method public final platformRequest(Ljava/lang/String;)Z
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/io/ConnectionNotFoundException;
        }
    .end annotation

    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Ljavax/microedition/midlet/MIDlet;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 v0, 0x0

    return v0

    :catch_0
    move-exception v0

    new-instance v0, Ljavax/microedition/io/ConnectionNotFoundException;

    invoke-direct {v0}, Ljavax/microedition/io/ConnectionNotFoundException;-><init>()V

    throw v0
.end method

.method public setAccelerometerConnection(Ljavax/microedition/sensor/AccelerometerConnection;)V
    .locals 0

    iput-object p1, p0, Ljavax/microedition/midlet/MIDlet;->accelerometerConnection:Ljavax/microedition/sensor/AccelerometerConnection;

    return-void
.end method

.method public setPauseable(Z)V
    .locals 0

    sput-boolean p1, Ljavax/microedition/midlet/MIDlet;->pauseable:Z

    return-void
.end method

.method protected abstract startApp()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation
.end method
