.class final Lcom/fortumo/android/di;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/dh;


# direct methods
.method constructor <init>(Lcom/fortumo/android/dh;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/di;->a:Lcom/fortumo/android/dh;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/di;->a:Lcom/fortumo/android/dh;

    invoke-static {v0}, Lcom/fortumo/android/dh;->a(Lcom/fortumo/android/dh;)V

    return-void
.end method
