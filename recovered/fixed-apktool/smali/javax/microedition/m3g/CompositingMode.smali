.class public Ljavax/microedition/m3g/CompositingMode;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final ALPHA:I = 0x40

.field public static final ALPHA_ADD:I = 0x41

.field public static final MODULATE:I = 0x42

.field public static final MODULATE_X2:I = 0x43

.field public static final REPLACE:I = 0x44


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
.method public native getAlphaThreshold()F
.end method

.method public native getBlending()I
.end method

.method public native getDepthOffsetFactor()F
.end method

.method public native getDepthOffsetUnits()F
.end method

.method public native isAlphaWriteEnabled()Z
.end method

.method public native isColorWriteEnabled()Z
.end method

.method public native isDepthTestEnabled()Z
.end method

.method public native isDepthWriteEnabled()Z
.end method

.method public native setAlphaThreshold(F)V
.end method

.method public native setAlphaWriteEnable(Z)V
.end method

.method public native setBlending(I)V
.end method

.method public native setColorWriteEnable(Z)V
.end method

.method public native setDepthOffset(FF)V
.end method

.method public native setDepthTestEnable(Z)V
.end method

.method public native setDepthWriteEnable(Z)V
.end method
