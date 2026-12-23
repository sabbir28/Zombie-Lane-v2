.class final Lcom/fortumo/android/s;
.super Ljava/util/LinkedHashMap;
.source "SourceFile"


# instance fields
.field private synthetic a:Lcom/fortumo/android/h;


# direct methods
.method constructor <init>(Lcom/fortumo/android/h;I)V
    .locals 2

    iput-object p1, p0, Lcom/fortumo/android/s;->a:Lcom/fortumo/android/h;

    const/high16 v0, 0x3f400000    # 0.75f

    const/4 v1, 0x1

    invoke-direct {p0, p2, v0, v1}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    return-void
.end method


# virtual methods
.method protected final removeEldestEntry(Ljava/util/Map$Entry;)Z
    .locals 2

    invoke-virtual {p0}, Lcom/fortumo/android/s;->size()I

    move-result v0

    iget-object v1, p0, Lcom/fortumo/android/s;->a:Lcom/fortumo/android/h;

    invoke-static {v1}, Lcom/fortumo/android/h;->a(Lcom/fortumo/android/h;)I

    move-result v1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
