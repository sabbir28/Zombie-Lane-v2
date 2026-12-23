.class public final Lcom/fortumo/android/cb;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/io/Serializable;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/lang/String;

.field private c:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Z)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/fortumo/android/cb;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/fortumo/android/cb;->b:Ljava/lang/String;

    iput-boolean p3, p0, Lcom/fortumo/android/cb;->c:Z

    return-void
.end method


# virtual methods
.method protected final a()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cb;->a:Ljava/lang/String;

    return-object v0
.end method

.method protected final a(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cb;->b:Ljava/lang/String;

    return-void
.end method

.method protected final b()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/fortumo/android/cb;->b:Ljava/lang/String;

    return-object v0
.end method

.method protected final c()Z
    .locals 1

    iget-boolean v0, p0, Lcom/fortumo/android/cb;->c:Z

    return v0
.end method
