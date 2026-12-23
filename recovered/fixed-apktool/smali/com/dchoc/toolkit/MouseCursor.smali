.class public Lcom/dchoc/toolkit/MouseCursor;
.super Ljava/lang/Object;


# instance fields
.field private cursorImage:Lcom/dchoc/toolkit/DChocImage;

.field private hotSpotX:I

.field private hotSpotY:I


# direct methods
.method public constructor <init>(Lcom/dchoc/toolkit/DChocImage;II)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/dchoc/toolkit/MouseCursor;->cursorImage:Lcom/dchoc/toolkit/DChocImage;

    iput p2, p0, Lcom/dchoc/toolkit/MouseCursor;->hotSpotX:I

    iput p3, p0, Lcom/dchoc/toolkit/MouseCursor;->hotSpotY:I

    return-void
.end method


# virtual methods
.method public getHotSpotX()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/MouseCursor;->hotSpotX:I

    return v0
.end method

.method public getHotSpotY()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/MouseCursor;->hotSpotY:I

    return v0
.end method

.method public getImage()Lcom/dchoc/toolkit/DChocImage;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/MouseCursor;->cursorImage:Lcom/dchoc/toolkit/DChocImage;

    return-object v0
.end method
