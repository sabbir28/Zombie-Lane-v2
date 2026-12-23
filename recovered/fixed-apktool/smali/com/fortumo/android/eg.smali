.class final Lcom/fortumo/android/eg;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/ez;

.field private synthetic b:Lcom/fortumo/android/ef;


# direct methods
.method constructor <init>(Lcom/fortumo/android/ef;Lcom/fortumo/android/ez;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/eg;->b:Lcom/fortumo/android/ef;

    iput-object p2, p0, Lcom/fortumo/android/eg;->a:Lcom/fortumo/android/ez;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    iget-object v0, p0, Lcom/fortumo/android/eg;->b:Lcom/fortumo/android/ef;

    iget-object v0, v0, Lcom/fortumo/android/ef;->a:Lcom/fortumo/android/ee;

    iget-object v1, p0, Lcom/fortumo/android/eg;->a:Lcom/fortumo/android/ez;

    invoke-virtual {v0, v1}, Lcom/fortumo/android/ee;->b(Lcom/fortumo/android/ez;)V

    return-void
.end method
