.class final Lcom/dchoc/compat/Compat$1;
.super Ljava/lang/Object;
.source "Compat.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/compat/Compat$1;->val$context:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/compat/Compat$1;->val$context:Landroid/content/Context;

    invoke-static {v0}, Lcom/dchoc/compat/OnlineSaveManager;->showOnlineMenu(Landroid/content/Context;)V

    return-void
.end method
