.class Lorg/alljoyn/bus/InterfaceDescription$Property;
.super Ljava/lang/Object;
.source "InterfaceDescription.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/alljoyn/bus/InterfaceDescription;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Property"
.end annotation


# instance fields
.field public get:Ljava/lang/reflect/Method;

.field public name:Ljava/lang/String;

.field public set:Ljava/lang/reflect/Method;

.field public signature:Ljava/lang/String;

.field final synthetic this$0:Lorg/alljoyn/bus/InterfaceDescription;


# direct methods
.method public constructor <init>(Lorg/alljoyn/bus/InterfaceDescription;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lorg/alljoyn/bus/InterfaceDescription$Property;->this$0:Lorg/alljoyn/bus/InterfaceDescription;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lorg/alljoyn/bus/InterfaceDescription$Property;->name:Ljava/lang/String;

    iput-object p3, p0, Lorg/alljoyn/bus/InterfaceDescription$Property;->signature:Ljava/lang/String;

    return-void
.end method
