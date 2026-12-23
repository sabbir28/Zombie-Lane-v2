.class public Ljavax/microedition/m3g/Texture2D;
.super Ljavax/microedition/m3g/Transformable;


# static fields
.field public static final FILTER_BASE_LEVEL:I = 0xd0

.field public static final FILTER_LINEAR:I = 0xd1

.field public static final FILTER_NEAREST:I = 0xd2

.field public static final FUNC_ADD:I = 0xe0

.field public static final FUNC_BLEND:I = 0xe1

.field public static final FUNC_DECAL:I = 0xe2

.field public static final FUNC_MODULATE:I = 0xe3

.field public static final FUNC_REPLACE:I = 0xe4

.field public static final WRAP_CLAMP:I = 0xf0

.field public static final WRAP_REPEAT:I = 0xf1


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Transformable;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/m3g/Image2D;)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Transformable;-><init>()V

    return-void
.end method

.method private static native create(Ljavax/microedition/m3g/Image2D;)I
.end method

.method private native getImageImpl()I
.end method

.method private native setImageImpl(Ljavax/microedition/m3g/Image2D;)V
.end method


# virtual methods
.method public native getBlendColor()I
.end method

.method public native getBlending()I
.end method

.method public getImage()Ljavax/microedition/m3g/Image2D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getWrappingS()I
.end method

.method public native getWrappingT()I
.end method

.method public native setBlendColor(I)V
.end method

.method public native setBlending(I)V
.end method

.method public native setFiltering(II)V
.end method

.method public setImage(Ljavax/microedition/m3g/Image2D;)V
    .locals 0

    return-void
.end method

.method public native setWrapping(II)V
.end method
