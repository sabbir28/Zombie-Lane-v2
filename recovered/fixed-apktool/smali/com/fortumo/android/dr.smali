.class final Lcom/fortumo/android/dr;
.super Ljava/lang/Thread;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/fortumo/android/dq;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dq;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/dr;->a:Lcom/fortumo/android/dq;

    invoke-direct {p0}, Ljava/lang/Thread;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/dr;->a:Lcom/fortumo/android/dq;

    iget-object v0, v0, Lcom/fortumo/android/dq;->a:Lcom/fortumo/android/dk;

    invoke-virtual {v0}, Lcom/fortumo/android/dk;->b()V

    return-void
.end method
