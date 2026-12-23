.class public Lcom/dchoc/idead/tutorial/MultiplayerTutorial;
.super Ljava/lang/Object;


# static fields
.field public static final STATE_SHOW_NEIGHBOR_ICON:I = 0x2

.field public static final STATE_SHOW_NEIGHBOR_INFO:I = 0x0

.field public static final STATE_WIFI_UNAVAILABLE:I = 0x1

.field private static isCompleted:Z

.field private static mState:I

.field private static showNextStep:Z

.field private static smInstance:Lcom/dchoc/idead/tutorial/MultiplayerTutorial;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->isCompleted:Z

    sput-boolean v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->showNextStep:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->mState:I

    return-void
.end method

.method private draw(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    const/16 v0, 0xb

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto :goto_0

    :pswitch_1
    const/16 v0, 0xc

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto :goto_0

    :pswitch_2
    const/16 v0, 0xd

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public static getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->smInstance:Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    invoke-direct {v0}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;-><init>()V

    sput-object v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->smInstance:Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    :cond_0
    sget-object v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->smInstance:Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    return-object v0
.end method


# virtual methods
.method public getState()I
    .locals 1

    sget v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->mState:I

    return v0
.end method

.method public isCompleted()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->isCompleted:Z

    return v0
.end method

.method public logicUpdate(I)V
    .locals 1

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-void

    :pswitch_0
    const/16 v0, 0xb

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto :goto_0

    :pswitch_1
    const/16 v0, 0xc

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto :goto_0

    :pswitch_2
    const/16 v0, 0xd

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public setCompleted(Z)V
    .locals 0

    sput-boolean p1, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->isCompleted:Z

    return-void
.end method

.method public setShowNextStep(Z)V
    .locals 0

    sput-boolean p1, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->showNextStep:Z

    return-void
.end method

.method public setState(I)V
    .locals 0

    sput p1, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->mState:I

    return-void
.end method

.method public showNextStep()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->showNextStep:Z

    return v0
.end method

.method public testTutorial()V
    .locals 1

    const/16 v0, 0xd

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    return-void
.end method
