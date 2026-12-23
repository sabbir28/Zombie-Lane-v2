.class public Ljavax/microedition/m3g/KeyframeSequence;
.super Ljavax/microedition/m3g/Object3D;


# static fields
.field public static final CONSTANT:I = 0xc0

.field public static final LINEAR:I = 0xb0

.field public static final LOOP:I = 0xc1

.field public static final SLERP:I = 0xb1

.field public static final SPLINE:I = 0xb2

.field public static final SQUAD:I = 0xb3

.field public static final STEP:I = 0xb4


# direct methods
.method constructor <init>(I)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method public constructor <init>(III)V
    .locals 0

    invoke-direct {p0}, Ljavax/microedition/m3g/Object3D;-><init>()V

    return-void
.end method

.method private static native create(III)I
.end method


# virtual methods
.method public native getDuration()I
.end method

.method public native getRepeatMode()I
.end method

.method public native setDuration(I)V
.end method

.method public native setKeyframe(II[F)V
.end method

.method public native setRepeatMode(I)V
.end method

.method public native setValidRange(II)V
.end method
