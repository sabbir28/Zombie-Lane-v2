.class public Ljavax/microedition/lcdui/Display;
.super Ljava/lang/Object;


# static fields
.field private static displayable:Ljavax/microedition/lcdui/Displayable;

.field private static instance:Ljavax/microedition/lcdui/Display;

.field public static mainLayout:Landroid/widget/RelativeLayout;

.field private static theMidlet:Ljavax/microedition/midlet/MIDlet;


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;
    .locals 2

    sput-object p0, Ljavax/microedition/lcdui/Display;->theMidlet:Ljavax/microedition/midlet/MIDlet;

    new-instance v0, Landroid/widget/RelativeLayout;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    sput-object v0, Ljavax/microedition/lcdui/Display;->mainLayout:Landroid/widget/RelativeLayout;

    invoke-static {}, Ljavax/microedition/lcdui/Display;->getInstance()Ljavax/microedition/lcdui/Display;

    move-result-object v0

    return-object v0
.end method

.method private static getInstance()Ljavax/microedition/lcdui/Display;
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Display;->instance:Ljavax/microedition/lcdui/Display;

    if-nez v0, :cond_0

    new-instance v0, Ljavax/microedition/lcdui/Display;

    invoke-direct {v0}, Ljavax/microedition/lcdui/Display;-><init>()V

    sput-object v0, Ljavax/microedition/lcdui/Display;->instance:Ljavax/microedition/lcdui/Display;

    :cond_0
    sget-object v0, Ljavax/microedition/lcdui/Display;->instance:Ljavax/microedition/lcdui/Display;

    return-object v0
.end method


# virtual methods
.method public callSerially(Ljava/lang/Runnable;)V
    .locals 0

    return-void
.end method

.method public getCurrent()Ljavax/microedition/lcdui/Displayable;
    .locals 1

    sget-object v0, Ljavax/microedition/lcdui/Display;->displayable:Ljavax/microedition/lcdui/Displayable;

    return-object v0
.end method

.method public setCurrent(Ljavax/microedition/lcdui/Displayable;)V
    .locals 2

    sget-object v0, Ljavax/microedition/lcdui/Display;->theMidlet:Ljavax/microedition/midlet/MIDlet;

    invoke-virtual {p1, v0}, Ljavax/microedition/lcdui/Displayable;->setView(Ljavax/microedition/midlet/MIDlet;)V

    sget-object v0, Ljavax/microedition/lcdui/Display;->mainLayout:Landroid/widget/RelativeLayout;

    sget-object v1, Ljavax/microedition/lcdui/Displayable;->view:Ljavax/microedition/lcdui/DCSurfaceView;

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;)V

    sget-object v0, Ljavax/microedition/lcdui/Display;->theMidlet:Ljavax/microedition/midlet/MIDlet;

    sget-object v1, Ljavax/microedition/lcdui/Display;->mainLayout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->setContentView(Landroid/view/View;)V

    sput-object p1, Ljavax/microedition/lcdui/Display;->displayable:Ljavax/microedition/lcdui/Displayable;

    return-void
.end method

.method public setCurrent(Ljavax/microedition/lcdui/List;)V
    .locals 0

    return-void
.end method

.method public vibrate(I)Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method
