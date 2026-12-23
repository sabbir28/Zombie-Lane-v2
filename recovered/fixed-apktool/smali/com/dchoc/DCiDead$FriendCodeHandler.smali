.class public Lcom/dchoc/DCiDead$FriendCodeHandler;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/dchoc/DCiDead;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "FriendCodeHandler"
.end annotation


# instance fields
.field private buttonHeight:I

.field private buttonWidth:I

.field private dialog:Landroid/app/Dialog;

.field private doneButton:Landroid/widget/Button;

.field private height:I

.field private layout:Landroid/widget/RelativeLayout;

.field private text1:Landroid/widget/EditText;

.field private text2:Landroid/widget/EditText;

.field private text3:Landroid/widget/EditText;

.field private width:I

.field private xPos:I

.field private yPos:I


# direct methods
.method public constructor <init>()V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0}, Landroid/os/Handler;-><init>()V

    iput v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->xPos:I

    iput v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->yPos:I

    iput v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->width:I

    iput v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->height:I

    iput v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->buttonWidth:I

    iput v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->buttonHeight:I

    return-void
.end method

.method static synthetic access$1400(Lcom/dchoc/DCiDead$FriendCodeHandler;)Landroid/widget/EditText;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    return-object v0
.end method

.method static synthetic access$1500(Lcom/dchoc/DCiDead$FriendCodeHandler;)Landroid/app/Dialog;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->dialog:Landroid/app/Dialog;

    return-object v0
.end method


# virtual methods
.method public enterFriendCode()V
    .locals 10

    const/4 v9, 0x2

    const/4 v8, 0x1

    const/high16 v7, 0x41800000    # 16.0f

    new-instance v0, Landroid/widget/RelativeLayout;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->layout:Landroid/widget/RelativeLayout;

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->width:I

    iget v2, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->height:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->xPos:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->yPos:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-virtual {v1}, Ljavax/microedition/midlet/MIDlet;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f020041

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/16 v2, 0xff

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setAlpha(I)V

    new-instance v2, Landroid/graphics/Rect;

    const/16 v3, 0xc8

    const/16 v4, 0xa0

    const/16 v5, 0x258

    const/16 v6, 0x140

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->layout:Landroid/widget/RelativeLayout;

    const/16 v2, 0x33

    invoke-virtual {v1, v2}, Landroid/widget/RelativeLayout;->setGravity(I)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->layout:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, v0}, Landroid/widget/RelativeLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Lcom/dchoc/DCiDead$FriendCodeHandler$1;

    invoke-direct {v1, p0}, Lcom/dchoc/DCiDead$FriendCodeHandler$1;-><init>(Lcom/dchoc/DCiDead$FriendCodeHandler;)V

    new-instance v2, Landroid/text/InputFilter$LengthFilter;

    const/16 v3, 0x9

    invoke-direct {v2, v3}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    new-instance v3, Landroid/widget/EditText;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    iput-object v3, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    iget-object v3, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    invoke-virtual {v3, v9}, Landroid/widget/EditText;->setInputType(I)V

    iget-object v3, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    new-array v4, v9, [Landroid/text/InputFilter;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    aput-object v2, v4, v8

    invoke-virtual {v3, v4}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    invoke-virtual {v1, v8}, Landroid/widget/EditText;->setMaxLines(I)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    const/16 v2, 0x1e

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMinWidth(I)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    const/16 v2, 0x1f

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setMaxWidth(I)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    const/16 v2, 0x11

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setGravity(I)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    invoke-virtual {v1, v7}, Landroid/widget/EditText;->setTextSize(F)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    new-instance v2, Lcom/dchoc/DCiDead$FriendCodeHandler$2;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$FriendCodeHandler$2;-><init>(Lcom/dchoc/DCiDead$FriendCodeHandler;)V

    invoke-virtual {v1, v2}, Landroid/widget/EditText;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    new-instance v1, Landroid/widget/Button;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->doneButton:Landroid/widget/Button;

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->doneButton:Landroid/widget/Button;

    const-string v2, "Add"

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->doneButton:Landroid/widget/Button;

    invoke-virtual {v1, v7}, Landroid/widget/Button;->setTextSize(F)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->doneButton:Landroid/widget/Button;

    new-instance v2, Lcom/dchoc/DCiDead$FriendCodeHandler$3;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$FriendCodeHandler$3;-><init>(Lcom/dchoc/DCiDead$FriendCodeHandler;)V

    invoke-virtual {v1, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->layout:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->text1:Landroid/widget/EditText;

    invoke-virtual {v1, v2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    iget v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->buttonWidth:I

    iget v2, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->buttonHeight:I

    invoke-direct {v0, v1, v2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    iget v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->xPos:I

    add-int/lit16 v1, v1, 0xc8

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    iget v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->yPos:I

    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->layout:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->doneButton:Landroid/widget/Button;

    invoke-virtual {v1, v2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public handleMessage(Landroid/os/Message;)V
    .locals 4

    const/4 v3, 0x1

    invoke-virtual {p0}, Lcom/dchoc/DCiDead$FriendCodeHandler;->enterFriendCode()V

    new-instance v0, Landroid/app/Dialog;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const v2, 0x1030011

    invoke-direct {v0, v1, v2}, Landroid/app/Dialog;-><init>(Landroid/content/Context;I)V

    iput-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->dialog:Landroid/app/Dialog;

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->dialog:Landroid/app/Dialog;

    iget-object v1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->layout:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v1}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    iget-object v0, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->dialog:Landroid/app/Dialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    return-void
.end method

.method public setButtonSize(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->buttonWidth:I

    iput p2, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->buttonHeight:I

    return-void
.end method

.method public setPosition(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->xPos:I

    iput p2, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->yPos:I

    return-void
.end method

.method public setSize(II)V
    .locals 0

    iput p1, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->width:I

    iput p2, p0, Lcom/dchoc/DCiDead$FriendCodeHandler;->height:I

    return-void
.end method
