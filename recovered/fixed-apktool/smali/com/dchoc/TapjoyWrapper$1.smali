.class Lcom/dchoc/TapjoyWrapper$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/TapjoyWrapper;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/TapjoyWrapper;


# direct methods
.method constructor <init>(Lcom/dchoc/TapjoyWrapper;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/TapjoyWrapper$1;->this$0:Lcom/dchoc/TapjoyWrapper;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/TapjoyWrapper$1;->this$0:Lcom/dchoc/TapjoyWrapper;

    invoke-static {v0}, Lcom/dchoc/TapjoyWrapper;->access$000(Lcom/dchoc/TapjoyWrapper;)V

    return-void
.end method
