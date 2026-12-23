.class public Lcom/dchoc/idead/tracking/TrackingParameter;
.super Ljava/lang/Object;


# static fields
.field public static final TYPE_INT:I = 0x0

.field public static final TYPE_STRING:I = 0x1

.field public static final TYPE_VALUE_NOT_SET:I = -0x1


# instance fields
.field private mDataType:I

.field private mIntValue:I

.field private mName:Ljava/lang/String;

.field private mStringValue:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;I)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mDataType:I

    iput-object p1, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mName:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/dchoc/idead/tracking/TrackingParameter;->setValue(I)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mDataType:I

    iput-object p1, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mName:Ljava/lang/String;

    invoke-virtual {p0, p2}, Lcom/dchoc/idead/tracking/TrackingParameter;->setValue(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mDataType:I

    iput-object p1, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mName:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public clear()V
    .locals 1

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mDataType:I

    return-void
.end method

.method public getDataType()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mDataType:I

    return v0
.end method

.method public getIntValue()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mIntValue:I

    return v0
.end method

.method public getName()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public getStringValue()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mStringValue:Ljava/lang/String;

    return-object v0
.end method

.method public setValue(I)V
    .locals 1

    iput p1, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mIntValue:I

    const/4 v0, 0x0

    iput v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mDataType:I

    return-void
.end method

.method public setValue(Ljava/lang/String;)V
    .locals 1

    if-eqz p1, :cond_0

    const-string v0, ""

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    iput-object p1, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mStringValue:Ljava/lang/String;

    const/4 v0, 0x1

    iput v0, p0, Lcom/dchoc/idead/tracking/TrackingParameter;->mDataType:I

    :cond_0
    return-void
.end method
