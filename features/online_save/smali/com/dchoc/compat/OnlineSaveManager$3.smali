.class final Lcom/dchoc/compat/OnlineSaveManager$3;
.super Ljava/lang/Object;
.source "OnlineSaveManager.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field final synthetic val$context:Landroid/content/Context;

.field final synthetic val$passInput:Landroid/widget/EditText;

.field final synthetic val$userInput:Landroid/widget/EditText;


# direct methods
.method constructor <init>(Landroid/content/Context;Landroid/widget/EditText;Landroid/widget/EditText;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/compat/OnlineSaveManager$3;->val$context:Landroid/content/Context;

    iput-object p2, p0, Lcom/dchoc/compat/OnlineSaveManager$3;->val$userInput:Landroid/widget/EditText;

    iput-object p3, p0, Lcom/dchoc/compat/OnlineSaveManager$3;->val$passInput:Landroid/widget/EditText;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 3

    iget-object v0, p0, Lcom/dchoc/compat/OnlineSaveManager$3;->val$userInput:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/compat/OnlineSaveManager$3;->val$passInput:Landroid/widget/EditText;

    invoke-virtual {v1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/compat/OnlineSaveManager$3;->val$context:Landroid/content/Context;

    invoke-static {v2, v0, v1}, Lcom/dchoc/compat/OnlineSaveManager;->performLogin(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
