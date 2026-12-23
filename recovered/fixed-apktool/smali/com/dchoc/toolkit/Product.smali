.class public Lcom/dchoc/toolkit/Product;
.super Ljava/lang/Object;


# static fields
.field public static final PRICE_MULTIPLIER:I = 0x3e8


# instance fields
.field private dchocId:I

.field private description:Ljava/lang/String;

.field private icon:Lcom/dchoc/toolkit/DChocImage;

.field private iconRID:I

.field private price:I

.field private priceString:Ljava/lang/String;

.field private thirdPartyId:Ljava/lang/String;

.field private title:Ljava/lang/String;

.field private type:B


# direct methods
.method public constructor <init>(ILjava/lang/String;BLjava/lang/String;Ljava/lang/String;Lcom/dchoc/toolkit/DChocImage;IILjava/lang/String;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcom/dchoc/toolkit/Product;->dchocId:I

    iput-object p2, p0, Lcom/dchoc/toolkit/Product;->thirdPartyId:Ljava/lang/String;

    iput-object p4, p0, Lcom/dchoc/toolkit/Product;->title:Ljava/lang/String;

    iput-object p5, p0, Lcom/dchoc/toolkit/Product;->description:Ljava/lang/String;

    iput-object p6, p0, Lcom/dchoc/toolkit/Product;->icon:Lcom/dchoc/toolkit/DChocImage;

    iput p7, p0, Lcom/dchoc/toolkit/Product;->iconRID:I

    iput p8, p0, Lcom/dchoc/toolkit/Product;->price:I

    iput-object p9, p0, Lcom/dchoc/toolkit/Product;->priceString:Ljava/lang/String;

    iput-byte p3, p0, Lcom/dchoc/toolkit/Product;->type:B

    return-void
.end method


# virtual methods
.method public getDchocId()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/Product;->dchocId:I

    return v0
.end method

.method public getDescription()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/Product;->description:Ljava/lang/String;

    return-object v0
.end method

.method public getIcon()Lcom/dchoc/toolkit/DChocImage;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/Product;->icon:Lcom/dchoc/toolkit/DChocImage;

    return-object v0
.end method

.method public getIconRid()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/Product;->iconRID:I

    return v0
.end method

.method public getPrice()I
    .locals 1

    iget v0, p0, Lcom/dchoc/toolkit/Product;->price:I

    return v0
.end method

.method public getPriceInBigDecimal(I)Ljava/math/BigDecimal;
    .locals 5

    const-string v0, "AJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Product#getPriceInBigDecimal price "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Ljava/math/BigDecimal;

    invoke-direct {v0, p1}, Ljava/math/BigDecimal;-><init>(I)V

    rem-int/lit16 v0, p1, 0x3e8

    div-int/lit8 v0, v0, 0xa

    div-int/lit16 v1, p1, 0x3e8

    new-instance v2, Ljava/math/BigDecimal;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "."

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/math/BigDecimal;-><init>(Ljava/lang/String;)V

    return-object v2
.end method

.method public getPriceString()Ljava/lang/String;
    .locals 4

    iget v0, p0, Lcom/dchoc/toolkit/Product;->price:I

    rem-int/lit16 v0, v0, 0x3e8

    div-int/lit8 v0, v0, 0xa

    iget v1, p0, Lcom/dchoc/toolkit/Product;->price:I

    div-int/lit16 v1, v1, 0x3e8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "$"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getThirdPartyId()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/Product;->thirdPartyId:Ljava/lang/String;

    return-object v0
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/toolkit/Product;->title:Ljava/lang/String;

    return-object v0
.end method

.method public getType()B
    .locals 1

    iget-byte v0, p0, Lcom/dchoc/toolkit/Product;->type:B

    return v0
.end method

.method public setDescription(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/Product;->description:Ljava/lang/String;

    return-void
.end method

.method public setIcon(Lcom/dchoc/toolkit/DChocImage;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/Product;->icon:Lcom/dchoc/toolkit/DChocImage;

    return-void
.end method

.method public setPrice(I)V
    .locals 0

    iput p1, p0, Lcom/dchoc/toolkit/Product;->price:I

    return-void
.end method

.method public setPriceString(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/Product;->priceString:Ljava/lang/String;

    return-void
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/toolkit/Product;->title:Ljava/lang/String;

    return-void
.end method
