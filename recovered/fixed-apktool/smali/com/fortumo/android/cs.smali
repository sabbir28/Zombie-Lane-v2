.class final Lcom/fortumo/android/cs;
.super Landroid/webkit/WebViewClient;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/fortumo/android/cr;


# direct methods
.method constructor <init>(Lcom/fortumo/android/cr;)V
    .locals 0

    iput-object p1, p0, Lcom/fortumo/android/cs;->a:Lcom/fortumo/android/cr;

    invoke-direct {p0}, Landroid/webkit/WebViewClient;-><init>()V

    return-void
.end method


# virtual methods
.method public final shouldOverrideUrlLoading(Landroid/webkit/WebView;Ljava/lang/String;)Z
    .locals 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Url: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    const-string v0, "fortumo:"

    invoke-virtual {p2, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/cs;->a:Lcom/fortumo/android/cr;

    invoke-static {v0}, Lcom/fortumo/android/cr;->a(Lcom/fortumo/android/cr;)Lcom/fortumo/android/cl;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/fortumo/android/cs;->a:Lcom/fortumo/android/cr;

    invoke-static {v0}, Lcom/fortumo/android/cr;->a(Lcom/fortumo/android/cr;)Lcom/fortumo/android/cl;

    move-result-object v0

    invoke-interface {v0, p2}, Lcom/fortumo/android/cl;->a(Ljava/lang/String;)V

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
