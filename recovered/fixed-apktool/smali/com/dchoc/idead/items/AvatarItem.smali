.class public Lcom/dchoc/idead/items/AvatarItem;
.super Lcom/dchoc/idead/items/Item;


# static fields
.field public static final DRAWING_ORDER:[I

.field public static final DRAW_LEGS_BEFORE:I = 0x84a

.field public static final DRAW_TORSO_BEFORE:I = 0x849

.field public static final GENDER_DOG:I = 0x2b

.field public static final GENDER_FEMALE:I = 0x782

.field public static final GENDER_INVALID:I = -0x1

.field public static final GENDER_MALE:I = 0x781

.field public static final SUBTYPES_COUNT:I = 0xd

.field public static final SUBTYPE_BREED:I = 0x84f

.field public static final SUBTYPE_COLLAR:I = 0x84d

.field public static final SUBTYPE_COSTUME:I = 0x844

.field public static final SUBTYPE_FACE:I = 0x846

.field public static final SUBTYPE_HAIR:I = 0x845

.field public static final SUBTYPE_HAT:I = 0x847

.field public static final SUBTYPE_HEAD:I = 0x850

.field public static final SUBTYPE_INVALID:I = -0x1

.field public static final SUBTYPE_JACKET:I = 0x843

.field public static final SUBTYPE_PANTS:I = 0x84a

.field public static final SUBTYPE_SHIRT:I = 0x849

.field public static final SUBTYPE_SHOES:I = 0x848

.field public static final SUBTYPE_SKINTONE:I = 0x84b

.field public static final SUBTYPE_SPECIALS:I = 0x84c


# instance fields
.field protected mAvailableForPurchase:Z

.field protected mColorModification:I

.field protected mColorModification2:I

.field protected mGender:I

.field private mGroup:I

.field protected mRequiredLevel:I


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/16 v0, 0xc

    new-array v0, v0, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/items/AvatarItem;->DRAWING_ORDER:[I

    return-void

    :array_0
    .array-data 4
        0x850
        0x84f
        0x84d
        0x84a
        0x848
        0x849
        0x843
        0x846
        0x845
        0x847
        0x844
        0x84c
    .end array-data
.end method

.method protected constructor <init>(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    const v1, -0x7f7f80

    invoke-direct {p0}, Lcom/dchoc/idead/items/Item;-><init>()V

    const/16 v0, 0x777

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mType:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mAvailableForPurchase:Z

    iput v1, p0, Lcom/dchoc/idead/items/AvatarItem;->mColorModification:I

    iput v1, p0, Lcom/dchoc/idead/items/AvatarItem;->mColorModification2:I

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mGroup:I

    invoke-virtual {p0, p1}, Lcom/dchoc/idead/items/AvatarItem;->loadData(Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method


# virtual methods
.method public getColorModification()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mColorModification:I

    return v0
.end method

.method public getColorModification2()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mColorModification2:I

    return v0
.end method

.method public getGender()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mGender:I

    return v0
.end method

.method public getGroup()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mGroup:I

    return v0
.end method

.method public getRequiredLevel()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mRequiredLevel:I

    return v0
.end method

.method public isAvailableForPurchase()Z
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mAvailableForPurchase:Z

    return v0
.end method

.method protected loadData(Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/EOFException;
        }
    .end annotation

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mID:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mTitle:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mDescription:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mSubType:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mGender:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mRequiredLevel:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mPrice:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mCurrency:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    move-result v0

    iput-boolean v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mAvailableForPurchase:Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readBoolean()Z

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mIconAnimationID:I

    const/4 v0, 0x1

    invoke-static {p1, v0}, Lcom/dchoc/toolkit/ToolkitHelpers;->readResourceIDs(Lcom/dchoc/toolkit/DChocByteArray;Z)[I

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mAnimationIDs:[I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mColorModification:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mColorModification2:I

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->readInt()I

    move-result v0

    iput v0, p0, Lcom/dchoc/idead/items/AvatarItem;->mGroup:I

    return-void
.end method
