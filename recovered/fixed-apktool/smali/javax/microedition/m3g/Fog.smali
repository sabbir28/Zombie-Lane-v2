.class public Ljavax/microedition/m3g/Fog;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final EXPONENTIAL:I = 0x50

.field public static final LINEAR:I = 0x51


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method private static native create()I
.end method


# virtual methods
.method public native getColor()I
.end method

.method public native getDensity()F
.end method

.method public native getFarDistance()F
.end method

.method public native getMode()I
.end method

.method public native getNearDistance()F
.end method

.method public native setColor(I)V
.end method

.method public native setDensity(F)V
.end method

.method public native setLinear(FF)V
.end method

.method public native setMode(I)V
.end method
