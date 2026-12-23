.class final Lcom/fortumo/android/ay;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/ay;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/ay;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-static {v0, p2}, Lcom/fortumo/android/FortumoActivity;->a(Lcom/fortumo/android/FortumoActivity;I)I

    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    iget-object v0, p0, Lcom/fortumo/android/ay;->a:Lcom/fortumo/android/FortumoActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->showDialog(I)V

    return-void
.end method
