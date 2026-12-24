.class public final Lcom/dchoc/compat/StarterFarming;
.super Ljava/lang/Object;
.source "StarterFarming.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static grantIfDue(Landroid/content/Context;)V
    .locals 4

    :try_start_0
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->isInitialized()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "zombielane_mod"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v2, "starter_farming_v1"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_0

    const/16 v1, 0x1f4

    invoke-static {v1}, Lcom/dchoc/idead/player/PlayerProfile;->addCash(I)V

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->setFullEnergy()V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    const/4 v3, 0x1

    invoke-virtual {v1, v3, v3}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    return-void

    :catch_0
    move-exception v0

    return-void
.end method
