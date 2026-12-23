.class public interface abstract Ljavax/microedition/sensor/ChannelInfo;
.super Ljava/lang/Object;


# static fields
.field public static final TYPE_DOUBLE:I = 0x1

.field public static final TYPE_INT:I = 0x2

.field public static final TYPE_OBJECT:I = 0x4


# virtual methods
.method public abstract getAccuracy()F
.end method

.method public abstract getDataType()I
.end method

.method public abstract getMeasurementRanges()[Ljavax/microedition/sensor/MeasurementRange;
.end method

.method public abstract getName()Ljava/lang/String;
.end method

.method public abstract getScale()I
.end method

.method public abstract getUnit()Ljavax/microedition/sensor/Unit;
.end method
