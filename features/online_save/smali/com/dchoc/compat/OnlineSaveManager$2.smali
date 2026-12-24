.class final Lcom/dchoc/compat/OnlineSaveManager$2;
.super Ljava/lang/Object;
.source "OnlineSaveManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/compat/OnlineSaveManager$2;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    if-nez p2, :cond_0

    iget-object v0, p0, Lcom/dchoc/compat/OnlineSaveManager$2;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/dchoc/compat/OnlineSaveManager;->showLoginDialog(Landroid/content/Context;)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    if-ne p2, v0, :cond_1

    iget-object v0, p0, Lcom/dchoc/compat/OnlineSaveManager$2;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/dchoc/compat/OnlineSaveManager;->uploadSave(Landroid/content/Context;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x2

    if-ne p2, v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/compat/OnlineSaveManager$2;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/dchoc/compat/OnlineSaveManager;->downloadSave(Landroid/content/Context;)V

    :cond_2
    :goto_0
    return-void
.end method
