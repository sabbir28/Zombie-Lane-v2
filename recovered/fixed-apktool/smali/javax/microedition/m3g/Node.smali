.class public abstract Ljavax/microedition/m3g/Node;
.super Ljavax/microedition/m3g/Transformable;


# static fields
.field public static final NONE:I = 0x90

.field public static final ORIGIN:I = 0x91

.field public static final X_AXIS:I = 0x92

.field public static final Y_AXIS:I = 0x93

.field public static final Z_AXIS:I = 0x94


# direct methods
.method constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Transformable;-><init>()V

    return-void
.end method

.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Transformable;-><init>()V

    return-void
.end method

.method private native getParentImpl()I
.end method

.method private native setAlignmentImpl(Ljavax/microedition/m3g/Node;ILjavax/microedition/m3g/Node;I)V
.end method


# virtual methods
.method public final native align(Ljavax/microedition/m3g/Node;)V
.end method

.method public native getAlphaFactor()F
.end method

.method public getParent()Ljavax/microedition/m3g/Node;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public native getScope()I
.end method

.method public native getTransformTo(Ljavax/microedition/m3g/Node;Ljavax/microedition/m3g/Transform;)Z
.end method

.method public native isPickingEnabled()Z
.end method

.method public native isRenderingEnabled()Z
.end method

.method public setAlignment(Ljavax/microedition/m3g/Node;ILjavax/microedition/m3g/Node;I)V
    .locals 0

    return-void
.end method

.method public native setAlphaFactor(F)V
.end method

.method public native setPickingEnable(Z)V
.end method

.method public native setRenderingEnable(Z)V
.end method

.method public native setScope(I)V
.end method
