.class Lcom/dchoc/AllJoynService$SyncService;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/dchoc/AlljoynSyncInterface;
.implements Lorg/alljoyn/bus/BusObject;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/AllJoynService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "SyncService"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/dchoc/AllJoynService;


# direct methods
.method constructor <init>(Lcom/dchoc/AllJoynService;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/AllJoynService$SyncService;->this$0:Lcom/dchoc/AllJoynService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public sync([B)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/alljoyn/bus/BusException;
        }
    .end annotation

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "Sync empty imlpementation"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method
