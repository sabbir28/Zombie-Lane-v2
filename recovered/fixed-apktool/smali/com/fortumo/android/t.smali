.class final Lcom/fortumo/android/t;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Lcom/fortumo/android/m;


# direct methods
.method constructor <init>(Lcom/fortumo/android/m;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/t;->a:Lcom/fortumo/android/m;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/t;->a:Lcom/fortumo/android/m;

    iget-object v0, v0, Lcom/fortumo/android/m;->a:Lcom/fortumo/android/d;

    invoke-static {v0}, Lcom/fortumo/android/d;->d(Lcom/fortumo/android/d;)V

    return-void
.end method
