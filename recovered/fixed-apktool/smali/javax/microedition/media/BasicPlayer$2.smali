.class Ljavax/microedition/media/BasicPlayer$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnErrorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ljavax/microedition/media/BasicPlayer;->addListeners()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ljavax/microedition/media/BasicPlayer;


# direct methods
.method constructor <init>(Ljavax/microedition/media/BasicPlayer;)V
    .locals 0

    iput-object p1, p0, Ljavax/microedition/media/BasicPlayer$2;->this$0:Ljavax/microedition/media/BasicPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onError(Landroid/media/MediaPlayer;II)Z
    .locals 1

    if-eqz p1, :cond_0

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer$2;->this$0:Ljavax/microedition/media/BasicPlayer;

    invoke-virtual {v0}, Ljavax/microedition/media/BasicPlayer;->close()V

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
