.class Ljavax/microedition/media/BasicPlayer$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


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

    iput-object p1, p0, Ljavax/microedition/media/BasicPlayer$1;->this$0:Ljavax/microedition/media/BasicPlayer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 2

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V

    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer$1;->this$0:Ljavax/microedition/media/BasicPlayer;

    const/16 v1, 0x12c

    invoke-static {v0, v1}, Ljavax/microedition/media/BasicPlayer;->access$002(Ljavax/microedition/media/BasicPlayer;I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    iget-object v0, p0, Ljavax/microedition/media/BasicPlayer$1;->this$0:Ljavax/microedition/media/BasicPlayer;

    invoke-virtual {v0}, Ljavax/microedition/media/BasicPlayer;->close()V

    goto :goto_0
.end method
