.class final Lcom/fortumo/android/ao;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnCancelListener;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ao;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCancel(Landroid/content/DialogInterface;)V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/ao;->a:Lcom/fortumo/android/FortumoActivity;

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lcom/fortumo/android/FortumoActivity;->b(Lcom/fortumo/android/FortumoActivity;Z)V

    const-string v0, "Payment canceled"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    return-void
.end method
