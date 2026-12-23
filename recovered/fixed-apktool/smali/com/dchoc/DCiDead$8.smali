.class Lcom/dchoc/DCiDead$8;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/DCiDead;


# direct methods
.method constructor <init>(Lcom/dchoc/DCiDead;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/DCiDead$8;->this$0:Lcom/dchoc/DCiDead;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lcom/dchoc/DCiDead$8;->this$0:Lcom/dchoc/DCiDead;

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Zombie Lane Reboot"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Do you really want to exit the game?"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const-string v1, "Yes"

    new-instance v2, Lcom/dchoc/DCiDead$8$1;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$8$1;-><init>(Lcom/dchoc/DCiDead$8;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const-string v1, "No"

    new-instance v2, Lcom/dchoc/DCiDead$8$2;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$8$2;-><init>(Lcom/dchoc/DCiDead$8;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_0
.end method
