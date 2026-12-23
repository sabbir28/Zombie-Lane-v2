.class public Ljavax/microedition/m3g/Light;
.super Ljavax/microedition/m3g/Node;


# static fields
.field public static final AMBIENT:I = 0x80

.field public static final DIRECTIONAL:I = 0x81

.field public static final OMNI:I = 0x82

.field public static final SPOT:I = 0x83


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Node;-><init>()V

    return-void
.end method

.method private static native create()I
.end method


# virtual methods
.method public native getColor()I
.end method

.method public native getConstantAttenuation()F
.end method

.method public native getIntensity()F
.end method

.method public native getLinearAttenuation()F
.end method

.method public native getMode()I
.end method

.method public native getQuadraticAttenuation()F
.end method

.method public native getSpotAngle()F
.end method

.method public native getSpotExponent()F
.end method

.method public native setAttenuation(FFF)V
.end method

.method public native setColor(I)V
.end method

.method public native setIntensity(F)V
.end method

.method public native setMode(I)V
.end method

.method public native setSpotAngle(F)V
.end method

.method public native setSpotExponent(F)V
.end method
