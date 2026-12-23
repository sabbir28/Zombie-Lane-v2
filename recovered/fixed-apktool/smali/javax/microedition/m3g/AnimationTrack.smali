.class public Ljavax/microedition/m3g/AnimationTrack;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final ALPHA:I = 0x100

.field public static final AMBIENT_COLOR:I = 0x101

.field public static final COLOR:I = 0x102

.field public static final CROP:I = 0x103

.field public static final DENSITY:I = 0x104

.field public static final DIFFUSE_COLOR:I = 0x105

.field public static final EMISSIVE_COLOR:I = 0x106

.field public static final FAR_DISTANCE:I = 0x107

.field public static final FIELD_OF_VIEW:I = 0x108

.field public static final INTENSITY:I = 0x109

.field public static final MORPH_WEIGHTS:I = 0x10a

.field public static final NEAR_DISTANCE:I = 0x10b

.field public static final ORIENTATION:I = 0x10c

.field public static final PICKABILITY:I = 0x10d

.field public static final SCALE:I = 0x10e

.field public static final SHININESS:I = 0x10f

.field public static final SPECULAR_COLOR:I = 0x110

.field public static final SPOT_ANGLE:I = 0x111

.field public static final SPOT_EXPONENT:I = 0x112

.field public static final TRANSLATION:I = 0x113

.field public static final VISIBILITY:I = 0x114


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method public constructor <init>(Ljavax/microedition/m3g/KeyframeSequence;I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method private static native create(Ljavax/microedition/m3g/KeyframeSequence;I)I
.end method

.method private native getControllerImpl()I
.end method

.method private native getKeyframeSequenceImpl()I
.end method

.method private native setControllerImpl(Ljavax/microedition/m3g/AnimationController;)V
.end method


# virtual methods
.method public getController()Ljavax/microedition/m3g/AnimationController;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getKeyframeSequence()Ljavax/microedition/m3g/KeyframeSequence;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getTargetProperty()I
.end method

.method public setController(Ljavax/microedition/m3g/AnimationController;)V
    .locals 0

    return-void
.end method
