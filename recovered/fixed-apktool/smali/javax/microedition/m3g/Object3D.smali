.class public abstract Ljavax/microedition/m3g/Object3D;
.super Ljava/lang/Object;


# instance fields
.field ii:Z

.field swerveHandle:I

.field uo:Ljava/lang/Object;


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private native addAnimationTrackImpl(Ljavax/microedition/m3g/AnimationTrack;)V
.end method

.method private static duplicateHelper(Ljavax/microedition/m3g/Object3D;Ljavax/microedition/m3g/Object3D;)V
    .locals 0

    return-void
.end method

.method private native duplicateImpl()I
.end method

.method private native findImpl(I)I
.end method

.method private native getAnimationTrackImpl(I)I
.end method

.method private native getReferencesImpl([I)I
.end method


# virtual methods
.method public addAnimationTrack(Ljavax/microedition/m3g/AnimationTrack;)V
    .locals 0

    return-void
.end method

.method public final native animate(I)I
.end method

.method public final duplicate()Ljavax/microedition/m3g/Object3D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public find(I)Ljavax/microedition/m3g/Object3D;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public getAnimationTrack(I)Ljavax/microedition/m3g/AnimationTrack;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getAnimationTrackCount()I
.end method

.method public getReferences([Ljavax/microedition/m3g/Object3D;)I
    .locals 1

    const/4 v0, -0x1

    return v0
.end method

.method public native getUserID()I
.end method

.method public getUserObject()Ljava/lang/Object;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method native getUserParameterID(I)I
.end method

.method native getUserParameterValue(I[B)I
.end method

.method public native removeAnimationTrack(Ljavax/microedition/m3g/AnimationTrack;)V
.end method

.method native removeUserParameters()V
.end method

.method public native setUserID(I)V
.end method

.method public setUserObject(Ljava/lang/Object;)V
    .locals 0

    return-void
.end method
