.class public Lcom/dchoc/DCiDead$AlljoynHandler;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "AlljoynHandler"
.end annotation


# static fields
.field private static smMsgToDraw:Landroid/os/Message;


# instance fields
.field private alertDialog:Landroid/app/AlertDialog;

.field private button:Landroid/widget/Button;

.field private dialog:Landroid/app/Dialog;

.field private editText:Landroid/widget/EditText;

.field private layout:Landroid/widget/LinearLayout;

.field private params:Landroid/widget/LinearLayout$LayoutParams;

.field private textView:Landroid/widget/TextView;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/DCiDead$AlljoynHandler;->smMsgToDraw:Landroid/os/Message;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    return-void
.end method

.method static synthetic access$1100(Lcom/dchoc/DCiDead$AlljoynHandler;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$1300(Lcom/dchoc/DCiDead$AlljoynHandler;)Landroid/app/Dialog;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->dialog:Landroid/app/Dialog;

    return-object v0
.end method

.method public static clearMsgToDraw()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/DCiDead$AlljoynHandler;->smMsgToDraw:Landroid/os/Message;

    return-void
.end method

.method private createPopupWindow(Ljava/lang/String;)V
    .locals 6

    const/16 v5, 0x190

    const/4 v4, 0x0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Start showing pop-up"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "layout_inflater"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    new-instance v1, Landroid/widget/PopupWindow;

    const v2, 0x7f030010

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x50

    invoke-direct {v1, v0, v5, v2}, Landroid/widget/PopupWindow;-><init>(Landroid/view/View;II)V

    invoke-virtual {v1}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v2

    const v0, 0x7f050029

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    const-string v3, "View"

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    new-instance v3, Lcom/dchoc/DCiDead$AlljoynHandler$4;

    invoke-direct {v3, p0, v1}, Lcom/dchoc/DCiDead$AlljoynHandler$4;-><init>(Lcom/dchoc/DCiDead$AlljoynHandler;Landroid/widget/PopupWindow;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f05002a

    invoke-virtual {v2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " is your neighbor"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object v0, Ljavax/microedition/lcdui/Display;->mainLayout:Landroid/widget/RelativeLayout;

    const/16 v2, 0xc8

    invoke-virtual {v1, v0, v4, v2, v5}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "Finish showing pop-up"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method private createTextBox()V
    .locals 9

    const/16 v8, 0x11

    const/16 v7, 0xc8

    const/4 v6, 0x1

    const/4 v5, -0x2

    new-instance v0, Landroid/widget/LinearLayout;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x12c

    invoke-direct {v0, v1, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->params:Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/microedition/midlet/MIDlet;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020041

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    const/16 v1, 0xff

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0xa0

    const/16 v3, 0x258

    const/16 v4, 0x140

    invoke-direct {v1, v7, v2, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    new-instance v1, Landroid/widget/TextView;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->textView:Landroid/widget/TextView;

    new-instance v1, Landroid/widget/EditText;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    new-instance v1, Landroid/widget/Button;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->button:Landroid/widget/Button;

    iget-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    const/16 v2, 0x51

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->params:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->textView:Landroid/widget/TextView;

    const-string v1, "Please enter a name between 4 - 10 chars."

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, v8}, Landroid/widget/TextView;->setGravity(I)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->textView:Landroid/widget/TextView;

    const/high16 v1, 0x41200000    # 10.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->textView:Landroid/widget/TextView;

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v0, Lcom/dchoc/DCiDead$AlljoynHandler$1;

    invoke-direct {v0, p0}, Lcom/dchoc/DCiDead$AlljoynHandler$1;-><init>(Lcom/dchoc/DCiDead$AlljoynHandler;)V

    new-instance v1, Landroid/text/InputFilter$LengthFilter;

    const/16 v2, 0xa

    invoke-direct {v1, v2}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    iget-object v2, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    const/4 v3, 0x2

    new-array v3, v3, [Landroid/text/InputFilter;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    aput-object v1, v3, v6

    invoke-virtual {v2, v3}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    invoke-virtual {v0, v6}, Landroid/widget/EditText;->setMaxLines(I)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    invoke-virtual {v0, v7}, Landroid/widget/EditText;->setMinWidth(I)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    const/16 v1, 0xc9

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setMaxWidth(I)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    invoke-virtual {v0, v8}, Landroid/widget/EditText;->setGravity(I)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    new-instance v1, Lcom/dchoc/DCiDead$AlljoynHandler$2;

    invoke-direct {v1, p0}, Lcom/dchoc/DCiDead$AlljoynHandler$2;-><init>(Lcom/dchoc/DCiDead$AlljoynHandler;)V

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->button:Landroid/widget/Button;

    new-instance v1, Lcom/dchoc/DCiDead$AlljoynHandler$3;

    invoke-direct {v1, p0}, Lcom/dchoc/DCiDead$AlljoynHandler$3;-><init>(Lcom/dchoc/DCiDead$AlljoynHandler;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->button:Landroid/widget/Button;

    const-string v1, "  OK  "

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-virtual {v0}, Ljavax/microedition/midlet/MIDlet;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f020001

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->button:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->editText:Landroid/widget/EditText;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->button:Landroid/widget/Button;

    new-instance v2, Landroid/view/ViewGroup$LayoutParams;

    invoke-direct {v2, v5, v5}, Landroid/view/ViewGroup$LayoutParams;-><init>(II)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private createToast(Ljava/lang/String;)V
    .locals 5

    new-instance v0, Landroid/widget/Toast;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/Toast;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    const/16 v2, 0xc8

    const/16 v3, 0x32

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/Toast;->setGravity(III)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Toast;->setDuration(I)V

    new-instance v1, Landroid/widget/LinearLayout;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    new-instance v2, Landroid/widget/TextView;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " joined as your neighbor"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    const/4 v3, -0x1

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/widget/Toast;->setView(Landroid/view/View;)V

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public static getMsgToDraw()Landroid/os/Message;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead$AlljoynHandler;->smMsgToDraw:Landroid/os/Message;

    return-object v0
.end method

.method public static showFriendOnline(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getNeighborFoldable()Lcom/dchoc/hud/HUDNeighborFoldable;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/dchoc/hud/HUDNeighborFoldable;->setTimer(J)V

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->getState()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDNeighborFoldable;->changeState(I)V

    :cond_1
    invoke-static {p0}, Lcom/dchoc/hud/HUDNeighborFoldable;->setName(Ljava/lang/String;)V

    const-string v1, "is online."

    invoke-static {v1}, Lcom/dchoc/hud/HUDNeighborFoldable;->setText(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->draw()V

    return-void
.end method

.method public static showNeighbourHelp(Ljava/lang/String;Ljava/lang/String;)V
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    :goto_0
    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/isometric/IsometricScene;->getNeighborCharacter()Lcom/dchoc/idead/characters/NeighborCharacter;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/characters/NeighborCharacter;->getProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    const-string v2, ""

    packed-switch v0, :pswitch_data_0

    :goto_1
    :pswitch_0
    const-string v0, " helped you"

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->addLootAction(Lcom/dchoc/idead/player/NeighborProfile;I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    :goto_2
    return-void

    :catch_0
    move-exception v1

    const-string v1, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "DCiDead$showNeighbourHelp actionInt "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :pswitch_1
    const-string v0, " killed zombies"

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricScene;->getZombieIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->addZombieKillAction(Lcom/dchoc/idead/player/NeighborProfile;I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    goto :goto_2

    :pswitch_2
    const-string v0, " repaired fence"

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricScene;->getFenceIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->addFenceAction(Lcom/dchoc/idead/player/NeighborProfile;I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    goto :goto_2

    :pswitch_3
    const-string v0, " cleared rubble"

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->addLootAction(Lcom/dchoc/idead/player/NeighborProfile;I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    goto :goto_2

    :pswitch_4
    const-string v0, " cleared grass"

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricScene;->getLootIndex()I

    move-result v2

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->addLootAction(Lcom/dchoc/idead/player/NeighborProfile;I)V

    invoke-static {}, Lcom/dchoc/idead/isometric/IsometricUtils;->getScene()Lcom/dchoc/idead/isometric/IsometricScene;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x305
        :pswitch_3
        :pswitch_4
        :pswitch_2
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public static showNeighbourSendGift(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 11

    const/4 v5, 0x0

    const/4 v3, 0x1

    const-string v0, "Gift"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DCiDead$showNeighbourSendGift giftId "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " neighborID "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    move v1, v0

    :goto_0
    const-string v0, "Gift"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DCiDead$showNeighbourSendGift giftIdInt "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    move-object v10, v0

    check-cast v10, Lcom/dchoc/windows/WindowSocial;

    invoke-static {v1}, Lcom/dchoc/idead/items/ItemManager;->getGift(I)Lcom/dchoc/idead/items/GiftItem;

    move-result-object v6

    invoke-virtual {v10, p2}, Lcom/dchoc/windows/WindowSocial;->getNeighbor(Ljava/lang/String;)Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    const-string v2, "Gift"

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "DCiDead$showNeighbourSendGift (profile == null) "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    if-nez v1, :cond_2

    move v0, v3

    :goto_1
    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-nez v1, :cond_3

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const-string v1, "Zombie Lane"

    const-string v2, "1000"

    const/16 v4, 0x786

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    move-object v5, v0

    :goto_2
    const-string v0, "Gift"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DCiDead$showNeighbourSendGift profile.getName() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v5}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperatorName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Gift"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "DCiDead$showNeighbourSendGift profile.getName() "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v5}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v7, " OpName "

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v4, " OpID "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Lcom/dchoc/idead/player/NeighborGift;

    sget-wide v7, Lcom/dchoc/DCiDead;->mGiftID:J

    const-wide/16 v0, 0x1

    add-long/2addr v0, v7

    sput-wide v0, Lcom/dchoc/DCiDead;->mGiftID:J

    move v9, v3

    invoke-direct/range {v4 .. v9}, Lcom/dchoc/idead/player/NeighborGift;-><init>(Lcom/dchoc/idead/player/NeighborProfile;Lcom/dchoc/idead/items/GiftItem;JI)V

    invoke-virtual {v10, v4}, Lcom/dchoc/windows/WindowSocial;->addGift(Lcom/dchoc/idead/player/NeighborGift;)V

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getNeighborFoldable()Lcom/dchoc/hud/HUDNeighborFoldable;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/dchoc/hud/HUDNeighborFoldable;->setTimer(J)V

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->getState()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    :cond_0
    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDNeighborFoldable;->changeState(I)V

    :cond_1
    invoke-static {p0}, Lcom/dchoc/hud/HUDNeighborFoldable;->setName(Ljava/lang/String;)V

    const-string v1, " sent a gift"

    invoke-static {v1}, Lcom/dchoc/hud/HUDNeighborFoldable;->setText(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->draw()V

    invoke-static {}, Lcom/dchoc/DCiDead;->saveAllJoynIDs()V

    return-void

    :catch_0
    move-exception v0

    const-string v0, "Gift"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "DCiDead$showNeighbourHelp giftIdInt "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move v1, v5

    goto/16 :goto_0

    :cond_2
    move v0, v5

    goto/16 :goto_1

    :cond_3
    move-object v5, v1

    goto/16 :goto_2
.end method

.method public static showNeighbourVisit(Ljava/lang/String;)V
    .locals 3

    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getNeighborFoldable()Lcom/dchoc/hud/HUDNeighborFoldable;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Lcom/dchoc/hud/HUDNeighborFoldable;->setTimer(J)V

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->getState()I

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->getState()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_1

    :cond_0
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/hud/HUDNeighborFoldable;->changeState(I)V

    :cond_1
    invoke-static {p0}, Lcom/dchoc/hud/HUDNeighborFoldable;->setName(Ljava/lang/String;)V

    const-string v1, " visited you"

    invoke-static {v1}, Lcom/dchoc/hud/HUDNeighborFoldable;->setText(Ljava/lang/String;)V

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDNeighborFoldable;->draw()V

    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 3

    iget v0, p1, Landroid/os/Message;->what:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    invoke-direct {p0}, Lcom/dchoc/DCiDead$AlljoynHandler;->createTextBox()V

    new-instance v0, Landroid/app/Dialog;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const v2, 0x1030011

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->dialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->dialog:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->layout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->dialog:Landroid/app/Dialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$AlljoynHandler;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    goto :goto_0

    :pswitch_1
    new-instance v0, Landroid/os/Message;

    invoke-direct {v0}, Landroid/os/Message;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead$AlljoynHandler;->smMsgToDraw:Landroid/os/Message;

    sget-object v0, Lcom/dchoc/DCiDead$AlljoynHandler;->smMsgToDraw:Landroid/os/Message;

    invoke-virtual {v0, p1}, Landroid/os/Message;->copyFrom(Landroid/os/Message;)V

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "handleMessage: smMsgToDraw what="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_1
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method
