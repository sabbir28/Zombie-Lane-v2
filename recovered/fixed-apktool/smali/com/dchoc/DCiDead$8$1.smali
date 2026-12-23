.class Lcom/dchoc/DCiDead$8$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/dchoc/DCiDead$8;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/dchoc/DCiDead$8;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead$8;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$8$1;->this$1:Lcom/dchoc/DCiDead$8;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    :try_start_0
    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->isWiFiAvailable()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->sessionQuit()V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getRobsPlace()Lcom/dchoc/idead/places/RobsPlace;

    move-result-object v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getRobsPlace()Lcom/dchoc/idead/places/RobsPlace;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/places/RobsPlace;->saveData()V

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    iget-object v0, p0, Lcom/dchoc/DCiDead$8$1;->this$1:Lcom/dchoc/DCiDead$8;

    iget-object v0, v0, Lcom/dchoc/DCiDead$8;->this$0:Lcom/dchoc/DCiDead;

    invoke-virtual {v0}, Lcom/dchoc/DCiDead;->notifyDestroyed()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method
