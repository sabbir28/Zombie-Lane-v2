.class public Ljavax/microedition/m3g/PolygonMode;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final CULL_BACK:I = 0xa0

.field public static final CULL_FRONT:I = 0xa1

.field public static final CULL_NONE:I = 0xa2

.field public static final SHADE_FLAT:I = 0xa4

.field public static final SHADE_SMOOTH:I = 0xa5

.field public static final WINDING_CCW:I = 0xa8

.field public static final WINDING_CW:I = 0xa9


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
.method public native getCulling()I
.end method

.method public native getShading()I
.end method

.method public native getWinding()I
.end method

.method public native isTwoSidedLightingEnabled()Z
.end method

.method public native setCulling(I)V
.end method

.method public native setLocalCameraLightingEnable(Z)V
.end method

.method public native setPerspectiveCorrectionEnable(Z)V
.end method

.method public native setShading(I)V
.end method

.method public native setTwoSidedLightingEnable(Z)V
.end method

.method public native setWinding(I)V
.end method
