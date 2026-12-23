.class public Ljavax/microedition/m3g/Material;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final AMBIENT:I = 0x400

.field public static final DIFFUSE:I = 0x800

.field public static final EMISSIVE:I = 0x1000

.field public static final SPECULAR:I = 0x2000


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
.method public native getColor(I)I
.end method

.method public native getShininess()F
.end method

.method public native isVertexColorTrackingEnabled()Z
.end method

.method public native setColor(II)V
.end method

.method public native setShininess(F)V
.end method

.method public native setVertexColorTrackingEnable(Z)V
.end method
