.class public Lcom/dchoc/idead/notifications/LocalNotification;
.super Ljava/lang/Object;


# instance fields
.field private mActivationTime:J

.field private mDescription:Ljava/lang/String;

.field private mID:I


# direct methods
.method public constructor <init>(IJ)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/idead/notifications/LocalNotification;->mID:I

    iput-wide p2, p0, Lcom/dchoc/idead/notifications/LocalNotification;->mActivationTime:J

    return-void
.end method


# virtual methods
.method public getActivationTime()J
    .locals 2

    iget-wide v0, p0, Lcom/dchoc/idead/notifications/LocalNotification;->mActivationTime:J

    return-wide v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/notifications/LocalNotification;->mDescription:Ljava/lang/String;

    return-object v0
.end method

.method public getID()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/notifications/LocalNotification;->mID:I

    return v0
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/notifications/LocalNotification;->mDescription:Ljava/lang/String;

    return-void
.end method
