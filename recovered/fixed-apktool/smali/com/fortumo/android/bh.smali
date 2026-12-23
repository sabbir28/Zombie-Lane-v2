.class final Lcom/fortumo/android/bh;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field private synthetic a:Lcom/fortumo/android/FortumoActivity;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoActivity;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bh;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/bh;->a:Lcom/fortumo/android/FortumoActivity;

    const/16 v1, 0xd

    invoke-virtual {v0, v1}, Lcom/fortumo/android/FortumoActivity;->dismissDialog(I)V

    const-string v0, "Offers declined"

    invoke-static {v0}, Lcom/fortumo/android/aa;->a(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/fortumo/android/bh;->a:Lcom/fortumo/android/FortumoActivity;

    invoke-virtual {v0}, Lcom/fortumo/android/FortumoActivity;->finish()V

    return-void
.end method
