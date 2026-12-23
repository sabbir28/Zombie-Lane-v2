.class final Lcom/fortumo/android/bo;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field private synthetic a:Ljava/lang/String;

.field private synthetic b:Ljava/lang/String;

.field private synthetic c:Ljava/lang/String;

.field private synthetic d:Ljava/lang/String;

.field private synthetic e:Ljava/lang/String;

.field private synthetic f:Z

.field private synthetic g:I

.field private synthetic h:Lcom/fortumo/android/FortumoService;


# direct methods
.method constructor <init>(Lcom/fortumo/android/FortumoService;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/bo;->h:Lcom/fortumo/android/FortumoService;

    iput-object p2, p0, Lcom/fortumo/android/bo;->a:Ljava/lang/String;

    iput-object p3, p0, Lcom/fortumo/android/bo;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/fortumo/android/bo;->c:Ljava/lang/String;

    iput-object p5, p0, Lcom/fortumo/android/bo;->d:Ljava/lang/String;

    iput-object p6, p0, Lcom/fortumo/android/bo;->e:Ljava/lang/String;

    iput-boolean p7, p0, Lcom/fortumo/android/bo;->f:Z

    iput p8, p0, Lcom/fortumo/android/bo;->g:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    iget-object v0, p0, Lcom/fortumo/android/bo;->h:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/bo;->h:Lcom/fortumo/android/FortumoService;

    invoke-static {v0}, Lcom/fortumo/android/FortumoService;->a(Lcom/fortumo/android/FortumoService;)Lcom/fortumo/android/dm;

    move-result-object v0

    iget-object v1, p0, Lcom/fortumo/android/bo;->a:Ljava/lang/String;

    iget-object v2, p0, Lcom/fortumo/android/bo;->b:Ljava/lang/String;

    iget-object v3, p0, Lcom/fortumo/android/bo;->c:Ljava/lang/String;

    iget-object v4, p0, Lcom/fortumo/android/bo;->d:Ljava/lang/String;

    iget-object v5, p0, Lcom/fortumo/android/bo;->e:Ljava/lang/String;

    iget-boolean v6, p0, Lcom/fortumo/android/bo;->f:Z

    iget v7, p0, Lcom/fortumo/android/bo;->g:I

    invoke-interface/range {v0 .. v7}, Lcom/fortumo/android/dm;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZI)V

    :cond_0
    return-void
.end method
