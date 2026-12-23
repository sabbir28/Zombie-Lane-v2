.class public Lcom/dchoc/idead/GameEngine;
.super Ljava/lang/Object;


# static fields
.field private static final BACKUP_NUMBER_OF_VERSIONS:I = 0x3

.field private static final INTRO_TRANSITION_COLOR:I = 0x0

.field private static final INTRO_TRANSITION_TIME:I = 0xbb8

.field public static final LOADING_COUNT:I = 0x64

.field static final SAVE_GAME_STATE_INSTEAD_AS_DEBUG_BACKUP:I = 0x1

.field static final SAVE_GAME_STATE_NORMALLY:I = 0x0

.field static final SAVE_GAME_STATE_WITH_BACKUP_V1:I = 0x2

.field static final SAVE_GAME_STATE_WITH_BACKUP_V2:I = 0x3

.field static final SAVE_GAME_STATE_WITH_BACKUP_V3:I = 0x4

.field public static final STATE_AZL237_NO_BACKUP_FOUND:I = 0x8

.field public static final STATE_AZL237_RESTORED_RESTART:I = 0xb

.field public static final STATE_AZL237_RESTORING_SCENE:I = 0xa

.field public static final STATE_FATAL_ERROR_SCR:I = 0x6

.field public static final STATE_HOME:I = 0x2

.field public static final STATE_INTRO:I = 0x5

.field public static final STATE_LOAD_GAME:I = 0x0

.field public static final STATE_LOAD_HOME:I = 0x1

.field public static final STATE_LOAD_NEIGHBOR:I = 0x3

.field public static final STATE_NEIGHBOR:I = 0x4

.field public static currentState:I

.field public static loading:Z

.field private static mCreateTimerTask:Z

.field private static openRateMeWindow:Z

.field public static openSaleWindow:Z

.field public static reloading:Z

.field private static saleWindowShown:Z

.field private static showNeighboursPopup:Z

.field private static showOfflinePopUp:Z

.field public static smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

.field private static smActiveTexturesArrayIndex:I

.field public static smAutoSaveTrackingTS:J

.field private static smHomeSceneValiditationTS:J

.field private static smInstance:Lcom/dchoc/idead/GameEngine;

.field private static smLoadAfterPause:Z

.field private static smReloadLoadingBarTexture:Z

.field private static smReloadLoadingScreenTexture:Z

.field private static smSaveFileBackupCounter:I

.field static smSceneAndMissionSavingEnabled:Z

.field public static textureLoading:Z


# instance fields
.field RESET_RMS_FIELD:[B

.field RESET_RMS_MISSIONS:[B

.field private alljoynTask:Ljava/util/TimerTask;

.field private alljoynTimer:Ljava/util/Timer;

.field private mConnectGameCenter:Z

.field private mCreateNewSession:Z

.field private mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

.field private mFPS:I

.field private mFPSTimeElapsed:I

.field private mFacebook:Lcom/dchoc/idead/social/SocialFacebook;

.field private mGame:Lcom/dchoc/idead/Game;

.field private mGameCenter:Lcom/dchoc/idead/social/SocialGameCenter;

.field private mGetAccountInformation:Z

.field private mGetAccountInformationServlet:Lcom/dchoc/idead/servlets/GetAccountInformation;

.field private mGetTimers:Z

.field private mGetTimersServlet:Lcom/dchoc/idead/servlets/GetTimers;

.field private mIntroTransitionTimer:I

.field private mLoadErrorButtonOk:Lcom/dchoc/spriteobject/SpriteObject;

.field private mLoadErrorButtonOkHeight:I

.field private mLoadErrorButtonOkWidth:I

.field private mLoadErrorButtonOkX:I

.field private mLoadErrorButtonOkY:I

.field private mLoadErrorWoodenBackground:Lcom/dchoc/spriteobject/SpriteObject;

.field private mLoadingStep:I

.field private mLoadingStepMax:I

.field private mMemoryTimer:I

.field private mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

.field private mRetryTimer:I

.field private mRobsPlace:Lcom/dchoc/idead/places/RobsPlace;

.field private mRunGarbageCollection:Z

.field private mSaveGameState:Z

.field mScene:Lcom/dchoc/idead/isometric/IsometricScene;

.field private mSceneNotificationsCreated:Z

.field private mSessionID:Ljava/lang/String;

.field private mSetOption:Z

.field private mSetOptionServlet:Lcom/dchoc/idead/servlets/SetOption;

.field private mState:I

.field private mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

.field private mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

.field private mTriggerAZL237Confirmation:Z

.field private mTwitter:Lcom/dchoc/idead/social/SocialTwitter;

.field private mUpdatePaymentManager:Z

.field private mVersion:Ljava/lang/String;

.field private mVisitNeighbor:Lcom/dchoc/idead/servlets/VisitNeighbor;

.field private oneTime:Z

.field private savingInProgress:Z


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v3, 0x1

    const/4 v2, 0x0

    const-wide/16 v0, 0x0

    sput-wide v0, Lcom/dchoc/idead/GameEngine;->smAutoSaveTrackingTS:J

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->openRateMeWindow:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->openSaleWindow:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->saleWindowShown:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->reloading:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    sput v2, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->mCreateTimerTask:Z

    sput-boolean v3, Lcom/dchoc/idead/GameEngine;->showOfflinePopUp:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->showNeighboursPopup:Z

    sput v2, Lcom/dchoc/idead/GameEngine;->smSaveFileBackupCounter:I

    sput-boolean v3, Lcom/dchoc/idead/GameEngine;->smSceneAndMissionSavingEnabled:Z

    return-void
.end method

.method public constructor <init>(Lcom/dchoc/idead/Game;)V
    .locals 3

    const/4 v2, 0x0

    const/4 v1, 0x0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorWoodenBackground:Lcom/dchoc/spriteobject/SpriteObject;

    iput-object v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOk:Lcom/dchoc/spriteobject/SpriteObject;

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mTriggerAZL237Confirmation:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->oneTime:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->savingInProgress:Z

    const/16 v0, 0x1d99

    new-array v0, v0, [B

    fill-array-data v0, :array_0

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->RESET_RMS_FIELD:[B

    const/16 v0, 0x828

    new-array v0, v0, [B

    fill-array-data v0, :array_1

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->RESET_RMS_MISSIONS:[B

    iput-object p1, p0, Lcom/dchoc/idead/GameEngine;->mGame:Lcom/dchoc/idead/Game;

    sput-object p0, Lcom/dchoc/idead/GameEngine;->smInstance:Lcom/dchoc/idead/GameEngine;

    new-instance v0, Lcom/dchoc/idead/touch/TouchManager;

    invoke-direct {v0}, Lcom/dchoc/idead/touch/TouchManager;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    new-instance v0, Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/isometric/IsometricScene;-><init>(Lcom/dchoc/idead/GameEngine;)V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-static {}, Lcom/dchoc/idead/Transform;->init()V

    invoke-static {}, Lcom/dchoc/idead/servlets/ServletsManager;->init()V

    invoke-static {}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->init()V

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mSceneNotificationsCreated:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mSaveGameState:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformation:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mGetTimers:Z

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mConnectGameCenter:Z

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mRetryTimer:I

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mMemoryTimer:I

    iput-object v2, p0, Lcom/dchoc/idead/GameEngine;->mSessionID:Ljava/lang/String;

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mRunGarbageCollection:Z

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSession:Z

    new-instance v0, Lcom/dchoc/idead/servlets/VisitNeighbor;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/VisitNeighbor;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mVisitNeighbor:Lcom/dchoc/idead/servlets/VisitNeighbor;

    new-instance v0, Lcom/dchoc/idead/servlets/GetAccountInformation;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformationServlet:Lcom/dchoc/idead/servlets/GetAccountInformation;

    new-instance v0, Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    new-instance v0, Lcom/dchoc/idead/servlets/SetOption;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/SetOption;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mSetOptionServlet:Lcom/dchoc/idead/servlets/SetOption;

    new-instance v0, Lcom/dchoc/idead/servlets/GetTimers;

    invoke-direct {v0}, Lcom/dchoc/idead/servlets/GetTimers;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetTimersServlet:Lcom/dchoc/idead/servlets/GetTimers;

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    new-instance v0, Lcom/dchoc/idead/tracking/VisitingEvent;

    invoke-direct {v0}, Lcom/dchoc/idead/tracking/VisitingEvent;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    return-void

    nop

    :array_0
    .array-data 1
        0x0t
        0x6t
        0x31t
        0x5ft
        0x30t
        0x5ft
        0x31t
        0x36t
        0x0t
        0x0t
        0x2t
        0x3t
        0x0t
        0x0t
        -0x1t
        -0x1t
        -0x1t
        -0x1t
        0x0t
        0x0t
        0x8t
        0x8t
        0xat
        0xat
        0xct
        0xat
        0xct
        0xct
        0xat
        0xct
        0xct
        0xct
        0xat
        0xat
        0xct
        0xct
        0xct
        0xct
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xct
        0xat
        0xat
        0xct
        0xct
        0xct
        0xct
        0xct
        0xat
        0xct
        0xct
        0xct
        0xct
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xct
        0xct
        0xat
        0xat
        0xat
        0xat
        0xct
        0xct
        0xat
        0xct
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xct
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xct
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xct
        0xct
        0xct
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xct
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xat
        0xat
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xct
        0xct
        0xct
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0xat
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x7t
        0x1at
        0x1at
        0x1at
        0x1at
        0x1at
        0x1at
        0x1at
        0x1at
        0x1at
        0x1at
        0x0t
        -0x6dt
        0x0t
        -0x6ct
        0x0t
        0x0t
        0x3t
        -0x6bt
        0x1bt
        0x16t
        0x3t
        0x5t
        0x0t
        -0x6dt
        0x0t
        -0x69t
        0x0t
        0x0t
        -0x1t
        -0x1t
        0x20t
        0x1et
        0x3t
        0x10t
        0x3t
        0x45t
        0x7t
        -0x7ft
        0x0t
        0x1t
        -0x1t
        -0x1t
        0x15t
        0x16t
        0x0t
        0x0t
        0x0t
        0xft
        0x0t
        0x32t
        0x3t
        0x24t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x1et
        0xet
        0x1t
        0x0t
        0x3t
        0x24t
        0x0t
        0x32t
        0x3t
        0x24t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x1at
        0x30t
        0x1t
        0x1t
        0x7t
        -0x2at
        0x3t
        0x24t
        0x0t
        0x32t
        0x7t
        0x53t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x28t
        0x1ct
        0x1t
        0x0t
        0x7t
        0x53t
        0x0t
        0x32t
        0x7t
        0x5at
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x24t
        0xbt
        0x1t
        0x1t
        0x7t
        -0x6t
        0x7t
        0x5at
        0x0t
        0x32t
        0x3t
        0x24t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x27t
        0x20t
        0x1t
        0x1t
        0x7t
        -0x12t
        0x3t
        0x24t
        0x0t
        0x32t
        0x7t
        0x67t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0xet
        0x15t
        0x1t
        0x0t
        0x7t
        0x67t
        0x0t
        0x32t
        0x7t
        0x53t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x0t
        0x3t
        0x1t
        0x1t
        0x7t
        -0x34t
        0x7t
        0x53t
        0x0t
        0x32t
        0x7t
        0x64t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x0t
        0x2dt
        0x2t
        0x1t
        0x7t
        -0x13t
        0x7t
        0x64t
        0x0t
        0x32t
        0x7t
        0x5at
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x13t
        0x2ft
        0x1t
        0x1t
        0x7t
        -0x32t
        0x7t
        0x5at
        0x0t
        0x32t
        0x7t
        0x64t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x14t
        0x7t
        0x2t
        0x0t
        0x7t
        0x64t
        0x0t
        0x32t
        0x7t
        0x67t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x1ct
        0x2et
        0x2t
        0x0t
        0x7t
        0x67t
        0x0t
        0x32t
        0x7t
        0x50t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x1at
        0x10t
        0x1t
        0x1t
        0x7t
        -0x7t
        0x7t
        0x50t
        0x0t
        0x32t
        0x7t
        0x50t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x2et
        0x1t
        0x2t
        0x1t
        0x7t
        -0x29t
        0x7t
        0x50t
        0x0t
        0x32t
        0x7t
        0x53t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x13t
        0x5t
        0x1t
        0x1t
        0x7t
        -0x9t
        0x7t
        0x53t
        0x0t
        0x32t
        0x7t
        0x5at
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x29t
        0x3t
        0x1t
        0x1t
        0x7t
        -0x6t
        0x7t
        0x5at
        0x0t
        0x32t
        0x7t
        0x5at
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x9t
        0x1bt
        0x1t
        0x1t
        0x7t
        -0x2et
        0x7t
        0x5at
        0x0t
        0x32t
        0x3t
        0x24t
        0x0t
        0x2t
        -0x1t
        -0x1t
        0x10t
        0x2ct
        0x1t
        0x0t
        0x3t
        0x24t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x5t
        0x1ct
        0x4t
        0x17t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x5t
        0x1bt
        0x4t
        0x24t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x3t
        0x4ct
        0x2ft
        0xat
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        0x4dt
        0x20t
        0x31t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x3t
        0x4ft
        0x1ft
        0x9t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        0x50t
        0x26t
        0x25t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        0x51t
        0x27t
        0x1bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        0x52t
        0x1ft
        0xbt
        0x2t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        0x53t
        0x9t
        0x2ft
        0x2t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x5t
        0x0t
        0x1t
        0x0t
        0x3t
        0x4et
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        0x55t
        0x2bt
        0x2dt
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x9t
        0x0t
        0x3t
        0x3t
        0x56t
        0x22t
        0x3t
        0x5t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        0x57t
        0x8t
        0x2bt
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        0x58t
        0x24t
        0x5t
        0x5t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        0x59t
        0x1dt
        0x5t
        0x5t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x3t
        0x5at
        0x2ct
        0x20t
        0x5t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xbt
        0x0t
        0x3t
        0x3t
        0x5bt
        0xbt
        0x7t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        0x5ct
        0x30t
        0x4t
        0x5t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x1dt
        0x0t
        0x3t
        0x3t
        0x5dt
        0x26t
        0x2ct
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x3t
        0x5et
        0x19t
        0x2bt
        0x3t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        0x5ft
        0x12t
        0x4t
        0x4t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        0x60t
        0x10t
        0x3t
        0x4t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x3t
        0x0t
        0x3t
        0x3t
        0x61t
        0x22t
        0x7t
        0x2t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x1dt
        0x0t
        0x3t
        0x3t
        0x62t
        0x2dt
        0x6t
        0x4t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x3t
        0x63t
        0x1et
        0x3t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x9t
        0x0t
        0x3t
        0x3t
        0x64t
        0xft
        0x2dt
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        0x65t
        0xdt
        0x1dt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        0x66t
        0x9t
        0x2dt
        0x5t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x3t
        0x67t
        0xbt
        0x1dt
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x1dt
        0x0t
        0x3t
        0x3t
        0x68t
        0x2at
        0x6t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x3t
        0x0t
        0x3t
        0x3t
        0x69t
        0xet
        0x16t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xbt
        0x0t
        0x3t
        0x3t
        0x6at
        0x28t
        0x25t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xft
        0x0t
        0x3t
        0x3t
        0x6bt
        0x17t
        0x2dt
        0x1t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x3t
        0x0t
        0x3t
        0x3t
        0x6ct
        0x1dt
        0x30t
        0x5t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x1dt
        0x0t
        0x3t
        0x3t
        0x6dt
        0x10t
        0x12t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x11t
        0x0t
        0x3t
        0x3t
        0x6et
        0xft
        0x8t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x5t
        0x19t
        0x2t
        0x23t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        0x70t
        0x2et
        0x2ft
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        0x71t
        0xbt
        0x2dt
        0x3t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xft
        0x0t
        0x3t
        0x3t
        0x72t
        0x9t
        0x12t
        0x2t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x3t
        0x73t
        0x2ct
        0x2t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x1dt
        0x0t
        0x3t
        0x3t
        0x74t
        0xdt
        0x2ft
        0x3t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x8t
        0x9t
        0x1t
        0x0t
        0x0t
        -0x46t
        0x0t
        0x32t
        0x1t
        0xbt
        0x0t
        0x3t
        0x3t
        0x76t
        0x28t
        0x23t
        0x3t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x2bt
        0x14t
        0x1t
        0x0t
        0x3t
        0x4et
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        0x78t
        0x19t
        0x14t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x27t
        0x3t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        0x7at
        0xdt
        0x2dt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x9t
        0x0t
        0x3t
        0x3t
        0x7bt
        0x2et
        0x2bt
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x2ct
        0x23t
        0x1t
        0x0t
        0x1t
        -0x68t
        0x0t
        0x32t
        0x1t
        0xbt
        0x0t
        0x3t
        0x3t
        0x7dt
        0x17t
        0x2ft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x3t
        0x0t
        0x3t
        0x3t
        0x7et
        0xbt
        0x30t
        0x2t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x1ft
        0x6t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x3t
        -0x80t
        0x28t
        0x21t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x11t
        0x0t
        0x3t
        0x3t
        -0x7ft
        0xdt
        0x30t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        -0x7et
        0x22t
        0x5t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        -0x7dt
        0x12t
        0x24t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x25t
        0x2dt
        0x1t
        0x0t
        0x0t
        -0x48t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x7bt
        0x15t
        0x5t
        0x3t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        -0x7at
        0x2et
        0x2dt
        0x5t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0xat
        0x10t
        0x1t
        0x0t
        0x0t
        -0x48t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x78t
        0x1bt
        0x2et
        0x5t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        -0x77t
        0x2ft
        0x26t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x76t
        0x30t
        0x26t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x75t
        0x16t
        0x1t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x74t
        0x26t
        0x1dt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x0t
        -0x2t
        0xet
        0x14t
        0x4t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        -0x73t
        0x2ct
        0x2bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x72t
        0x22t
        0x16t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x71t
        0x8t
        0x3t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x70t
        0x29t
        0x6t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x6ft
        0x18t
        0xbt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x6et
        0x1ct
        0x1t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x6dt
        0x2bt
        0x1t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x7t
        -0x45t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x1ct
        0xbt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x6at
        0x30t
        0x2ft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x69t
        0x17t
        0x3t
        0x3t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x68t
        0x2ct
        0x11t
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x67t
        0x2at
        0x23t
        0x2t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        -0x66t
        0xft
        0x2ft
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x3t
        -0x65t
        0x2et
        0x21t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        -0x64t
        0x2at
        0x2bt
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x8t
        0x7t
        0x5t
        0x0t
        0x0t
        -0x1at
        0x0t
        0x32t
        0x1t
        0x3t
        0x0t
        0x3t
        0x3t
        -0x62t
        0x2at
        0x26t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x3t
        -0x61t
        0x28t
        0x2bt
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        -0x60t
        0x27t
        0x23t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x3t
        -0x5ft
        0x21t
        0x2at
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x3t
        -0x5et
        0x2at
        0x21t
        0x3t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        -0x5dt
        0x16t
        0x3t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x3t
        -0x5ct
        0x2dt
        0x1bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x3t
        -0x5bt
        0x18t
        0x13t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        -0x5at
        0x1dt
        0x7t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x3t
        -0x59t
        0x9t
        0x9t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x58t
        0x20t
        0x2ft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x11t
        0x0t
        0x3t
        0x3t
        -0x57t
        0x19t
        0x31t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xft
        0x0t
        0x3t
        0x3t
        -0x56t
        0x12t
        0x6t
        0x5t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xft
        0x0t
        0x3t
        0x3t
        -0x55t
        0x2at
        0x4t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0xet
        0x31t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x3t
        -0x53t
        0x2dt
        0xft
        0x1t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x52t
        0x26t
        0x5t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        -0x51t
        0x14t
        0x2bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x3t
        -0x50t
        0x2et
        0x27t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x3t
        -0x4ft
        0x2at
        0x11t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x4et
        0x14t
        0x3t
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x4dt
        0x26t
        0x27t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x4ct
        0x2bt
        0xft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x4bt
        0x24t
        0x27t
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x4at
        0x18t
        0x9t
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x49t
        0x19t
        0x2dt
        0x3t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x48t
        0x17t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x23t
        0x31t
        0x1t
        0x0t
        0x3t
        0x4et
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x46t
        0x14t
        0x7t
        0x2t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        -0x45t
        0x2bt
        0x1bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x44t
        0x2at
        0x1et
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x43t
        0x6t
        0x1at
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x41t
        0x6t
        0xat
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0xct
        0x1t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x3t
        -0x3ft
        0x0t
        0x2t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x3dt
        0x0t
        0x2at
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x3bt
        0x6t
        0x14t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x3at
        0x6t
        0x1et
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x39t
        0x6t
        0x4t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x38t
        0x0t
        0x24t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x3t
        -0x37t
        0x0t
        0x26t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x36t
        0x0t
        0x28t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x35t
        0x0t
        0xet
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x33t
        0x0t
        0x3t
        0x3t
        -0x34t
        0x4t
        0x11t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x33t
        0x0t
        0x3t
        0x3t
        -0x32t
        0x2t
        0x1ct
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x2ct
        0x16t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x3t
        -0x2ft
        0x4t
        0x1ft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x3t
        -0x2et
        0x4t
        0x2t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x3t
        -0x2dt
        0x4t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x3t
        -0x2bt
        0x2t
        0x9t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x3t
        -0x29t
        0x2t
        0x19t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x3t
        -0x28t
        0x2t
        0x2bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x3t
        -0x27t
        0x2t
        0x7t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x3t
        -0x26t
        0x2t
        0x21t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x3t
        -0x25t
        0x2t
        0x27t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x24t
        0x0t
        0x18t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x23t
        0x0t
        0x12t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x22t
        0x0t
        0x20t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x21t
        0x0t
        0x1at
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x20t
        0x0t
        0x2et
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x1ft
        0x6t
        0x8t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x1et
        0x6t
        0x16t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x19t
        0x24t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x1ct
        0x6t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x3t
        -0x1bt
        0x0t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x3t
        -0x1at
        0x6t
        0x6t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x33t
        0x0t
        0x3t
        0x3t
        -0x19t
        0x2t
        0x5t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x3t
        -0x18t
        0x4t
        0x28t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x3t
        -0x17t
        0x2t
        0x2ft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x16t
        0x2ct
        0x27t
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x15t
        0x8t
        0x19t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        0x3t
        -0x14t
        0x30t
        0x2t
        0x1t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x13t
        0x1et
        0x7t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x3t
        -0x12t
        0xft
        0x26t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x1ft
        0x4t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x1t
        0x62t
        0x30t
        0x8t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x3t
        -0x10t
        0x2ct
        0x1et
        0x1t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0xft
        0x31t
        0xbt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x3t
        -0xet
        0x2et
        0x25t
        0x4t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x3t
        -0xdt
        0x27t
        0x13t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0xct
        0x14t
        0x12t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0xbt
        0x30t
        0x31t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0xat
        0x31t
        0x13t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x3t
        -0x9t
        0x2et
        0xdt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x2ct
        0x5t
        0x1t
        0x0t
        0x0t
        -0x46t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        -0x7t
        0x2at
        0x2t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        -0x6t
        0x29t
        0x17t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x3t
        -0x5t
        0x27t
        0xft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        -0x4t
        0x29t
        0xft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        0x3t
        -0x3t
        0x2et
        0x9t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x16t
        0x0t
        0x3t
        0x3t
        -0x2t
        0xft
        0x31t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0xct
        0x2bt
        0x1t
        0x0t
        0x0t
        -0x46t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x4t
        0x0t
        0x19t
        0x2ft
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x9t
        0x0t
        0x3t
        0x4t
        0x1t
        0x1dt
        0x2ct
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x4t
        0x2t
        0x17t
        0x1ct
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x14t
        0x20t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x4t
        0x16t
        0x8t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x6t
        0x10t
        0x5t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x7t
        0x3t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        0x8t
        0x1at
        0x12t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x2bt
        0x27t
        0x1t
        0x0t
        0x0t
        -0x48t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x4t
        0xat
        0x23t
        0x12t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x1ft
        0x2et
        0x5t
        0x1t
        0x7t
        -0x21t
        0x0t
        -0x20t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0xct
        0x12t
        0x2t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0xdt
        0xat
        0x4t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0xet
        0x20t
        0x7t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x11t
        0x4t
        0x1t
        0x0t
        0x0t
        -0x48t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x4t
        0x1bt
        0x1t
        0x0t
        0x3t
        0x4et
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x11t
        0x1et
        0x29t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x12t
        0x8t
        0x15t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x13t
        0x5t
        0x29t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x14t
        0x5t
        0x1bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x15t
        0x3t
        0x3t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x16t
        0x25t
        0x31t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x29t
        0x2ct
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x18t
        0x8t
        0x4t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x19t
        0x2bt
        0xbt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x4t
        0x1at
        0x1dt
        0x2ft
        0x4t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xft
        0x0t
        0x3t
        0x4t
        0x1bt
        0xbt
        0x12t
        0x5t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x4t
        0x1ct
        0xct
        0x3t
        0x5t
        0x1t
        0x7t
        -0x1bt
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xbt
        0x0t
        0x3t
        0x4t
        0x1dt
        0x9t
        0x31t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x1et
        0x10t
        0x29t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x1ft
        0x29t
        0x4t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        -0x24t
        0x2t
        0x17t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x21t
        0x16t
        0x2et
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x14t
        0x29t
        0x1t
        0x0t
        0x0t
        -0x46t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x23t
        0xat
        0x2bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x24t
        0x2et
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x25t
        0x2ft
        0x3t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x26t
        0x1dt
        0x2t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        0x27t
        0x27t
        0x2t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        0x28t
        0x2t
        0x2t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x29t
        0x4t
        0xat
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x2at
        0x4t
        0x22t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x4t
        0x2bt
        0x4t
        0x1at
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x4t
        0x2ct
        0x2t
        0xbt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x4t
        0x2dt
        0x4t
        0x2et
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x4t
        0x2et
        0x4t
        0x6t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        0x2ft
        0x4t
        0xct
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        0x30t
        0x4t
        0x1dt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x31t
        0x4t
        0x2bt
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x32t
        0x4t
        0x15t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x33t
        0x4t
        0xet
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x34t
        0x2t
        0x29t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x35t
        0x2t
        0x2dt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x36t
        0x2t
        0x30t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x37t
        0x2t
        0x11t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        0x38t
        0x4t
        0x4t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        0x39t
        0x4t
        0x30t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        0x3at
        0x2t
        0x13t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x3bt
        0x4t
        0x8t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        0x3ct
        0x2t
        0x1ft
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x30t
        0x0t
        0x3t
        0x4t
        0x3dt
        0x4t
        0x26t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        0x3et
        0x0t
        0x8t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        0x3ft
        0x0t
        0xct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        0x40t
        0x6t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        0x41t
        0x0t
        0x14t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        0x42t
        0x0t
        0x4t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        0x43t
        0x0t
        0x16t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        0x44t
        0x6t
        0x1ct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        0x45t
        0x6t
        0x22t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        0x46t
        0x0t
        0x1ct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        0x47t
        0x6t
        0x26t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        0x48t
        0x0t
        0xat
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        0x49t
        0x0t
        0x10t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        0x4at
        0x0t
        0x1et
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        0x4bt
        0x0t
        0x22t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        0x4ct
        0x0t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        0x4dt
        0x6t
        0x2at
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        0x4et
        0x6t
        0x20t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        -0x75t
        0x0t
        0x6t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        -0x74t
        0x6t
        0xct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3ct
        0x0t
        0x3t
        0x4t
        -0x73t
        0x6t
        0xet
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        -0x72t
        0x6t
        0x10t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        -0x71t
        0x6t
        0x2t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x42t
        0x0t
        0x3t
        0x4t
        -0x70t
        0x6t
        0x28t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        -0x6ft
        0x6t
        0x2ct
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        -0x6et
        0x6t
        0x24t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        -0x6dt
        0x6t
        0x2et
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x3et
        0x0t
        0x3t
        0x4t
        -0x6ct
        0x0t
        0x2ct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x6bt
        0x11t
        0x2dt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x6at
        0x4t
        0x20t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x69t
        0x2t
        0xct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x68t
        0x20t
        0x28t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x67t
        0x9t
        0x1t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x21t
        0x6t
        0x1t
        0x0t
        0x4t
        0x5t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x65t
        0x27t
        0x29t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x7t
        -0x45t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x2ct
        0x29t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        0x4et
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x9t
        0x1et
        0x1t
        0x0t
        0x3t
        0x4et
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x62t
        0x30t
        0x2bt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x61t
        0x8t
        0xft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x4t
        -0x60t
        0x1et
        0x26t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x4t
        -0x5ft
        0x20t
        0x2ct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x4t
        -0x5et
        0x9t
        0x1ct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        0x4t
        -0x5dt
        0x13t
        0x2dt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        -0x5ct
        0x1bt
        0x21t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        -0x5bt
        0x13t
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        -0x5at
        0x18t
        0x6t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2ct
        0x0t
        0x3t
        0x4t
        -0x23t
        0x2t
        0x25t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        -0x58t
        0x1ct
        0x28t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        -0x57t
        0x1at
        0xdt
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        -0x56t
        0x13t
        0x19t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        0x4t
        -0x55t
        0x1ct
        0x8t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x54t
        0x1bt
        0x31t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x53t
        0xbt
        0x30t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x52t
        0x2ct
        0x13t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x51t
        0x4t
        0x18t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x4t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x50t
        0x3t
        0xft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1dt
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x24t
        0x2ct
        0x5t
        0x0t
        0x0t
        -0x1dt
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x4t
        -0x4et
        0x9t
        0x17t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x1at
        0x0t
        0x3t
        0x4t
        -0x4dt
        0x1bt
        0x30t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x9t
        0x0t
        0x3t
        0x4t
        -0x4ct
        0x2et
        0x2t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x9t
        0x0t
        0x3t
        0x4t
        -0x4bt
        0x24t
        0x3t
        0x4t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x5t
        0x0t
        0x3t
        0x4t
        -0x4at
        0x10t
        0x14t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x2t
        0x2at
        0x20t
        0x3t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x14t
        0x0t
        0x3t
        0x4t
        -0x49t
        0xet
        0x3t
        0x4t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x14t
        0x0t
        0x3t
        0x4t
        -0x48t
        0x2ct
        0x25t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xbt
        0x0t
        0x3t
        0x4t
        -0x47t
        0xct
        0x14t
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xbt
        0x0t
        0x3t
        0x4t
        -0x46t
        0xat
        0x14t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x1dt
        0x0t
        0x3t
        0x4t
        -0x45t
        0xet
        0x5t
        0x5t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x1dt
        0x0t
        0x3t
        0x4t
        -0x44t
        0xbt
        0x5t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x3t
        0x0t
        0x3t
        0x4t
        -0x43t
        0x11t
        0x8t
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xft
        0x0t
        0x3t
        0x4t
        -0x42t
        0x2ct
        0x22t
        0x2t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0xft
        0x0t
        0x3t
        0x4t
        -0x41t
        0x20t
        0x5t
        0x3t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x11t
        0x0t
        0x3t
        0x4t
        -0x40t
        0xbt
        0x2ft
        0x5t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x11t
        0x0t
        0x3t
        0x4t
        -0x3ft
        0xdt
        0x8t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        0x11t
        0x0t
        0x3t
        0x4t
        -0x3et
        0x2ft
        0x6t
        0x4t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x4t
        -0x3dt
        0x2dt
        0x8t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x4t
        -0x3ct
        0x12t
        0xat
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x4t
        -0x3bt
        0x11t
        0x1ct
        0x2t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x4t
        -0x3at
        0x2ct
        0x4t
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x20t
        0x0t
        0x3t
        0x4t
        -0x39t
        0xet
        0x12t
        0x1t
        0x1t
        0x7t
        -0x21t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x38t
        0x2ft
        0x1ct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x37t
        0x22t
        0x31t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x36t
        0x2ft
        0x7t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x35t
        0x22t
        0x2et
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x34t
        0x2ft
        0x13t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x33t
        0x30t
        0xft
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x48t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x1ft
        0x31t
        0x1t
        0x0t
        0x0t
        -0x48t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x31t
        0x14t
        0x31t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x30t
        0x16t
        0x18t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x2ft
        0x30t
        0x20t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x2et
        0x2ft
        0x10t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x46t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0x11t
        0x15t
        0x1t
        0x0t
        0x0t
        -0x46t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x2ct
        0x13t
        0x1ct
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x2bt
        0x19t
        0x5t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x2at
        0x30t
        0x12t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x29t
        0x24t
        0x7t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x1t
        -0x68t
        0x0t
        0x3t
        0x4t
        -0x28t
        0x1ct
        0x2at
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x0t
        -0x16t
        0x0t
        0x3t
        -0x1t
        -0x1t
        0xct
        0x26t
        0x5t
        0x0t
        0x0t
        -0x16t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        -0x26t
        0x2t
        0x15t
        0x1t
        0x0t
        -0x1t
        -0x1t
        0x0t
        0x32t
        0x3t
        -0x2at
        0x0t
        0x3t
        0x4t
        -0x25t
        0x2t
        0xet
        0x2t
        0x0t
        -0x1t
        -0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x4ft
        0x1at
        0x7t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x41t
        0x30t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x53t
        0xct
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x54t
        0x8t
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x55t
        0x15t
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x56t
        0x12t
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x57t
        0x14t
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x58t
        0xft
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x59t
        0xbt
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x5at
        0x11t
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x5bt
        0x16t
        0xbt
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x5ct
        0xat
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x5dt
        0x1at
        0x1t
        0x3t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x5et
        0x31t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x5ft
        0x1at
        0xbt
        0x2t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x60t
        0x1at
        0x9t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x61t
        0x1at
        0xat
        0x3t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x62t
        0x19t
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x63t
        0x1at
        0x2t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x64t
        0x1at
        0x4t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x65t
        0x2ct
        0xdt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x66t
        0x2ft
        0xdt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x40t
        0x18t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x68t
        0x22t
        0x29t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x69t
        0x2bt
        0xdt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x6at
        0x1bt
        0xbt
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x6bt
        0x8t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x6ct
        0x30t
        0xdt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x6dt
        0x2dt
        0xdt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x6et
        0x31t
        0xdt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x6ft
        0x30t
        0x1et
        0x3t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x70t
        0x31t
        0x1et
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x71t
        0x2ft
        0x1et
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x72t
        0x23t
        0x29t
        0x2t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x73t
        0x2bt
        0x29t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x74t
        0x28t
        0x1et
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x75t
        0x29t
        0x1et
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x76t
        0x28t
        0x3t
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x77t
        0x1at
        0x3t
        0x2t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x78t
        0x2ft
        0x29t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x79t
        0x2at
        0x29t
        0x3t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x7at
        0x28t
        0x2t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x7bt
        0x28t
        0x4t
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x7ct
        0x28t
        0x29t
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x7dt
        0x2et
        0x29t
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x7et
        0x1dt
        0xbt
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        0x7ft
        0x28t
        0x1t
        0x3t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x3ft
        0x1ft
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x7ft
        0x1at
        0x8t
        0x3t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x7et
        0x29t
        0x29t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x7dt
        0x1at
        0x6t
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x7ct
        0x11t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x7bt
        0x13t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x7at
        0x10t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x79t
        0x12t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x3et
        0x17t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x77t
        0x9t
        0xbt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x4t
        -0x76t
        0x2et
        0x1et
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x22t
        0x18t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x20t
        0x1bt
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x1ft
        0x24t
        0x1ct
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x1et
        0x1et
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x1dt
        0x15t
        0x16t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x1ct
        0x15t
        0x14t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x1bt
        0x1at
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x1at
        0x15t
        0x1dt
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x19t
        0x17t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x18t
        0x24t
        0x1t
        0x4t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x17t
        0x15t
        0x11t
        0x4t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x16t
        0x15t
        0x1ct
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x15t
        0x21t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x14t
        0x15t
        0x12t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x13t
        0x24t
        0x1bt
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x12t
        0x1bt
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x11t
        0x19t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x10t
        0x22t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0xft
        0x1ft
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0xet
        0x15t
        0x18t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0xdt
        0x18t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0xct
        0x16t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0xbt
        0x24t
        0x17t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0xat
        0x16t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x9t
        0x15t
        0x17t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x8t
        0x24t
        0x18t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x7t
        0x17t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x6t
        0x15t
        0x1bt
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x5t
        0x1at
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x4t
        0x1et
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x3t
        0x22t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x2t
        0x1ct
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x4t
        -0x1t
        0x15t
        0x19t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x0t
        0x15t
        0x1at
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x1t
        0x24t
        0x19t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x2t
        0x19t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x3t
        0x24t
        0x1at
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x4t
        0x24t
        0x16t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x5t
        0x1ct
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x6t
        0x1ft
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x7t
        0x24t
        0x1dt
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x8t
        0x24t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x9t
        0x1dt
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0xat
        0x24t
        0x15t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0xbt
        0x23t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0xct
        0x24t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0xdt
        0x20t
        0x11t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0xet
        0x21t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0xft
        0x1dt
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x10t
        0x24t
        0x13t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x11t
        0x24t
        0x14t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x12t
        0x24t
        0x12t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x13t
        0x15t
        0x15t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x14t
        0x20t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x15t
        0x24t
        0x1et
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x16t
        0x23t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x17t
        0x15t
        0x13t
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x18t
        0x15t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        -0x21t
        0x0t
        0x5t
        0x5t
        0x1at
        0x15t
        0x1et
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x1dt
        0x11t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x1et
        0xdt
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x1ft
        0xct
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x20t
        0xet
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x21t
        0xbt
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x22t
        0xat
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x23t
        0x9t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x24t
        0x8t
        0x1ft
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x25t
        0x9t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x26t
        0xat
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x27t
        0xbt
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x28t
        0xct
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x29t
        0xdt
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x2at
        0xet
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x2bt
        0xft
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x2ct
        0x12t
        0x29t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x2dt
        0x13t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x2et
        0x21t
        0x31t
        0x3t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x2ft
        0x15t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x30t
        0x16t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x31t
        0x21t
        0x2bt
        0x2t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x32t
        0x21t
        0x29t
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x33t
        0x16t
        0x2at
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x34t
        0x20t
        0x29t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x35t
        0x21t
        0x30t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x36t
        0x16t
        0x2ct
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x37t
        0x16t
        0x2dt
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x38t
        0x21t
        0x2et
        0x2t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x39t
        0x16t
        0x30t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x3at
        0x21t
        0x2dt
        0x1t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x3bt
        0x16t
        0x31t
        0x5t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x3ct
        0x16t
        0x31t
        0x4t
        0x4t
        0x50t
        0x4t
        0x51t
        0x0t
        0x5t
        0x5t
        0x3dt
        0x21t
        0x2ct
        0x5t
        0x6t
        0x2ft
        0x7t
        -0x6dt
        0x0t
        0x6t
        -0x1t
        -0x1t
        0xbt
        0xct
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1dt
        0x56t
        -0x19t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6dt
        0x0t
        0x6t
        -0x1t
        -0x1t
        0xdt
        0xct
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1dt
        0x5dt
        -0x6ct
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6dt
        0x0t
        0x6t
        -0x1t
        -0x1t
        0xft
        0xct
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1dt
        0x62t
        -0x5ct
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6dt
        0x0t
        0x6t
        -0x1t
        -0x1t
        0x11t
        0xct
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1dt
        0x69t
        -0x20t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6dt
        0x0t
        0x6t
        -0x1t
        -0x1t
        0x13t
        0xct
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1dt
        0x75t
        -0x22t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6ct
        0x0t
        0x6t
        -0x1t
        -0x1t
        0x1et
        0x1et
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1dt
        -0x55t
        -0xdt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6ct
        0x0t
        0x6t
        -0x1t
        -0x1t
        0x16t
        0x1et
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1et
        0x1t
        -0x59t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6ct
        0x0t
        0x6t
        -0x1t
        -0x1t
        0x1ct
        0x1et
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1et
        0x44t
        -0x21t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6ct
        0x0t
        0x6t
        -0x1t
        -0x1t
        0x18t
        0x1et
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1et
        -0x80t
        -0x1bt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x2ft
        0x7t
        -0x6ct
        0x0t
        0x6t
        -0x1t
        -0x1t
        0x1at
        0x1et
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1et
        -0x5et
        0x7dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2at
        -0x15t
        -0x2bt
        -0x3at
    .end array-data

    nop

    :array_1
    .array-data 1
        0x0t
        0x6t
        0x31t
        0x5ft
        0x30t
        0x5ft
        0x31t
        0x36t
        0x0t
        -0x60t
        0x8t
        -0x13t
        0x3t
        0x1t
        0x1t
        0x1t
        0x9t
        -0x55t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0x11t
        0x3t
        0x1t
        0x1t
        0x1t
        0x9t
        -0x53t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0xft
        0x3t
        0x1t
        0x1t
        0x1t
        0x9t
        -0x52t
        0x0t
        0x0t
        0x0t
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0xet
        0x3t
        0x1t
        0x1t
        0x1t
        0x9t
        -0x51t
        0x0t
        0x0t
        0x0t
        0xet
        0x9t
        -0x4ft
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x1t
        0x3t
        0x1t
        0x1t
        0x1t
        0x9t
        -0x4dt
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0xdt
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x4bt
        0x0t
        0x0t
        0x0t
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0xbt
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x4at
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0x9t
        0x0t
        0x0t
        0x3t
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x46t
        0x0t
        0x0t
        0x0t
        0x2bt
        0x9t
        -0x44t
        0x0t
        0x0t
        0x0t
        0x5t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x2t
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x49t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x4t
        0x3t
        0x1t
        0x1t
        0x1t
        0x9t
        -0x48t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x5t
        0x2t
        0x0t
        0x0t
        0x0t
        0xat
        0x1ft
        0x0t
        0x0t
        0x0t
        0x2t
        0xat
        0x20t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x7t
        -0x68t
        0x2t
        0x0t
        0x0t
        0x0t
        0x9t
        -0x40t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        -0x3ft
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0x7t
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x42t
        0x0t
        0x0t
        0x0t
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        -0x6t
        0x0t
        0x8t
        -0x4t
        0x0t
        0x8t
        -0x2t
        0x0t
        0x8t
        -0x1t
        0x0t
        0x9t
        0x0t
        0x0t
        0x9t
        0x1t
        0x0t
        0x9t
        0x3t
        0x0t
        0x9t
        0x4t
        0x0t
        0x9t
        0x6t
        0x0t
        0x9t
        0x7t
        0x3t
        0x0t
        0x1t
        0x1t
        0xat
        0x15t
        0x0t
        0x0t
        0x0t
        0x12t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6t
        0x3t
        0x0t
        0x1t
        0x1t
        0xat
        0x17t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x8t
        0x3t
        0x0t
        0x1t
        0x1t
        0x0t
        0x0t
        0x1t
        0x37t
        0xft
        0x1dt
        -0x18t
        0x7ft
        0x9t
        -0x18t
        0x0t
        0x0t
        0x0t
        0x28t
        0x0t
        0x0t
        0x1t
        0x37t
        0xft
        0x29t
        -0x13t
        -0x17t
        0x9t
        0xbt
        0x3t
        0x1t
        0x1t
        0x1t
        0xat
        0x18t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0xct
        0x3t
        0x1t
        0x1t
        0x1t
        0xat
        0x19t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        0x11t
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x16t
        0x0t
        0x0t
        0x0t
        0x4t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x7t
        -0x5et
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x19t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0xdt
        0x1t
        0x1t
        0x0t
        0x0t
        0x9t
        -0x2dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0xet
        0x3t
        0x0t
        0x1t
        0x1t
        0x9t
        -0x2bt
        0x0t
        0x0t
        0x0t
        0x1t
        0x9t
        -0x29t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0xft
        0x0t
        0x9t
        0x10t
        0x0t
        0x0t
        0x2at
        0x0t
        0x9t
        0x11t
        0x0t
        0x9t
        0x12t
        0x0t
        0x9t
        0x13t
        0x0t
        0x9t
        0x14t
        0x0t
        0x9t
        0x15t
        0x0t
        0x7t
        -0x5dt
        0x0t
        0x0t
        0x2ct
        0x0t
        0x9t
        0x16t
        0x0t
        0x9t
        0x17t
        0x0t
        0x9t
        0x18t
        0x0t
        0x9t
        0x19t
        0x0t
        0x9t
        0x1at
        0x0t
        0x9t
        0x1bt
        0x0t
        0x9t
        0x1ct
        0x0t
        0x9t
        0x1dt
        0x0t
        0x9t
        0x1et
        0x0t
        0x9t
        0x1ft
        0x0t
        0x9t
        0x20t
        0x0t
        0x9t
        0x21t
        0x0t
        0x9t
        0x22t
        0x0t
        0x9t
        0x23t
        0x0t
        0x9t
        0x24t
        0x0t
        0x9t
        0x25t
        0x2t
        0x0t
        0x0t
        0x0t
        0xat
        0x1dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x26t
        0x0t
        0x9t
        0x27t
        0x0t
        0x9t
        0x28t
        0x0t
        0x9t
        0x5t
        0x0t
        0x9t
        0x29t
        0x0t
        0x9t
        0x2at
        0x3t
        0x0t
        0x1t
        0x1t
        0xat
        -0x7ct
        0x0t
        0x0t
        0x0t
        0x5t
        0x1t
        0xat
        -0x7bt
        0x0t
        0x0t
        0x0t
        0x5t
        0x1t
        0xat
        -0x7at
        0x0t
        0x0t
        0x0t
        0x5t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x2bt
        0x0t
        0x9t
        0x2ct
        0x0t
        0x9t
        0x2t
        0x0t
        0x8t
        -0x8t
        0x0t
        0x9t
        0x2dt
        0x0t
        0x9t
        0x2et
        0x0t
        0x9t
        0x2ft
        0x0t
        0x7t
        -0x5ct
        0x0t
        0x9t
        0x30t
        0x0t
        0x9t
        0x31t
        0x0t
        0x8t
        -0x5t
        0x0t
        0x8t
        -0x3t
        0x0t
        0x9t
        0x32t
        0x0t
        0x9t
        0x33t
        0x0t
        0x9t
        0x34t
        0x0t
        0x3t
        -0x2at
        0x0t
        0x9t
        0x35t
        0x0t
        0x9t
        0x36t
        0x0t
        0x9t
        0x37t
        0x0t
        0x9t
        0x38t
        0x0t
        0x7t
        -0x5bt
        0x0t
        0x7t
        -0x1ft
        0x0t
        0x9t
        0x39t
        0x0t
        0x9t
        0x3at
        0x0t
        0x9t
        0x3bt
        0x0t
        0x9t
        0x3ct
        0x0t
        0x9t
        0x3dt
        0x0t
        0x9t
        0x3et
        0x0t
        0x9t
        0x3ft
        0x0t
        0x9t
        0x40t
        0x0t
        0x9t
        0x41t
        0x0t
        0x9t
        0x42t
        0x0t
        0x9t
        0x43t
        0x0t
        0x9t
        0x44t
        0x0t
        0x9t
        0x45t
        0x0t
        0x9t
        0x46t
        0x0t
        0x9t
        0x47t
        0x0t
        0x9t
        0x48t
        0x0t
        0x9t
        0x49t
        0x0t
        0x9t
        0x4at
        0x0t
        0x9t
        0x4bt
        0x0t
        0x9t
        0x4ct
        0x0t
        0x9t
        0x4dt
        0x0t
        0x9t
        0x4et
        0x0t
        0x9t
        0x4ft
        0x0t
        0x9t
        0x50t
        0x0t
        0x9t
        0x51t
        0x0t
        0x9t
        0x52t
        0x0t
        0x9t
        0x53t
        0x0t
        0x9t
        0x54t
        0x0t
        0x9t
        0x55t
        0x0t
        0x9t
        0x56t
        0x0t
        0x9t
        0x57t
        0x0t
        0x9t
        0x58t
        0x0t
        0x9t
        0x59t
        0x0t
        0x9t
        0x5at
        0x0t
        0x9t
        0x5bt
        0x0t
        0x9t
        0x5ct
        0x0t
        0x9t
        0x5dt
        0x0t
        0x7t
        -0x40t
        0x3t
        0x0t
        0x1t
        0x1t
        0xat
        0x6bt
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0xat
        0x6ct
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0xat
        0x6dt
        0x0t
        0x0t
        0x0t
        0x1t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x7t
        -0x3et
        0x0t
        0x9t
        0x5et
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x71t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x60t
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x71t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x61t
        0x3t
        0x1t
        0x1t
        0x1t
        0xat
        -0x56t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x62t
        0x3t
        0x1t
        0x1t
        0x1t
        0xat
        -0x6ft
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x63t
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x6et
        0x0t
        0x0t
        0x0t
        0x14t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x64t
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x6dt
        0x0t
        0x0t
        0x0t
        0x14t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x65t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x6ct
        0x0t
        0x0t
        0x0t
        0x7t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x66t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x6bt
        0x0t
        0x0t
        0x0t
        0x4t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x67t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x6at
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x68t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x69t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x69t
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x68t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x6at
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x67t
        0x0t
        0x0t
        0x0t
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x6bt
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x65t
        0x0t
        0x0t
        0x0t
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x6ct
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x64t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x6dt
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x63t
        0x0t
        0x0t
        0x0t
        0x14t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x6et
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x62t
        0x0t
        0x0t
        0x0t
        0x14t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x6ft
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x61t
        0x0t
        0x0t
        0x0t
        0x14t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x70t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x60t
        0x0t
        0x0t
        0x0t
        0x2t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x71t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x5ft
        0x0t
        0x0t
        0x0t
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x72t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x5et
        0x0t
        0x0t
        0x0t
        0x2t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x73t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x5dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x74t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x5ct
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x75t
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x5bt
        0x0t
        0x0t
        0x0t
        0x4t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x76t
        0x2t
        0x1t
        0x0t
        0x0t
        0xat
        -0x5at
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x77t
        0x3t
        0x1t
        0x1t
        0x1t
        0xat
        -0x59t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x78t
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x58t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x79t
        0x3t
        0x0t
        0x1t
        0x0t
        0xat
        -0x57t
        0x0t
        0x0t
        0x0t
        0x2t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        0x7at
        0x3t
        0x1t
        0x1t
        0x1t
        0xat
        -0x54t
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0xbt
        0x3bt
        0x2t
        0x1t
        0x0t
        0x0t
        0xbt
        0x44t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0xbt
        0x3ct
        0x2t
        0x1t
        0x0t
        0x0t
        0xbt
        0x46t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0xbt
        0x3dt
        0x3t
        0x1t
        0x1t
        0x1t
        0xbt
        0x48t
        0x0t
        0x0t
        0x0t
        0x2t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0xbt
        0x3et
        0x3t
        0x1t
        0x1t
        0x1t
        0xbt
        0x4at
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0xbt
        0x3ft
        0x3t
        0x1t
        0x1t
        0x1t
        0xbt
        0x4ct
        0x0t
        0x0t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0xbt
        -0x63t
        0x0t
        0xbt
        -0x54t
        0x3t
        0x1t
        0x1t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x8t
        0x0t
        0x43t
        0x0t
        0x0t
        0x4dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x51t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x52t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x53t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x44t
        0x0t
        0x0t
        0x54t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x56t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x57t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x58t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x45t
        0x0t
        0x0t
        0x59t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x5bt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x5ct
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x5dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x46t
        0x0t
        0x0t
        0x5et
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x60t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x61t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x62t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x47t
        0x0t
        0x0t
        0x63t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x66t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x67t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x68t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x48t
        0x0t
        0x0t
        0x69t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6ct
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x6et
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x49t
        0x0t
        0x0t
        0x6ft
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x72t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x73t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x74t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x4ct
        0x0t
        0x0t
        0x7ft
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x7et
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x7dt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        -0x7ct
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x54t
        0x0t
        0x0t
        0x0t
        0x10t
        0xat
        -0x2et
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x64t
        -0x67t
        0xat
        -0x2ct
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x64t
        0x55t
        0xat
        -0x2bt
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x63t
        -0x22t
        0xat
        -0x2at
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1at
        -0x31t
        0x50t
        0xat
        -0x29t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x11t
        -0x5at
        -0xbt
        0xbt
        -0x58t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x63t
        -0x50t
        0x0t
        -0x54t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1at
        -0x32t
        -0x49t
        0x0t
        -0x53t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1at
        -0x32t
        0x44t
        0x0t
        -0x52t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1at
        -0x32t
        0x5t
        0xat
        -0x27t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x63t
        0x1ft
        0xat
        -0x26t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x60t
        -0x80t
        0xat
        -0x25t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x5et
        0x4ft
        0xat
        -0x1bt
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x5ct
        -0x4ft
        0xat
        -0x1at
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x5ct
        -0x7dt
        0xat
        -0x19t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x5ct
        0x47t
        0xat
        -0x18t
        0x0t
        0x0t
        0x1t
        0x37t
        0x2bt
        0x1ft
        0x5bt
        0x22t
        0x0t
        0x17t
        0x9t
        -0x4at
        0x0t
        0x0t
        0x0t
        0x1t
        0x9t
        -0x46t
        0x0t
        0x0t
        0x0t
        0x2bt
        0x9t
        -0x44t
        0x0t
        0x0t
        0x0t
        0x5t
        0x9t
        -0x3bt
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        -0x2bt
        0x0t
        0x0t
        0x0t
        0x1t
        0x9t
        -0x29t
        0x0t
        0x0t
        0x0t
        0x1t
        0x9t
        -0x24t
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        -0x21t
        0x0t
        0x0t
        0x0t
        0x1t
        0x9t
        -0x19t
        0x0t
        0x0t
        0x0t
        0x1t
        0x9t
        -0x14t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        -0xat
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        -0x9t
        0x0t
        0x0t
        0x0t
        0x0t
        0x9t
        -0x5t
        0x0t
        0x0t
        0x0t
        0x0t
        0xat
        0x3t
        0x0t
        0x0t
        0x0t
        0x0t
        0xat
        0x15t
        0x0t
        0x0t
        0x0t
        0x12t
        0xat
        0x17t
        0x0t
        0x0t
        0x0t
        0x1t
        0xat
        0x19t
        0x0t
        0x0t
        0x0t
        0x1t
        0xat
        0x1ft
        0x0t
        0x0t
        0x0t
        0x2t
        0xat
        0x37t
        0x0t
        0x0t
        0x0t
        0x0t
        0xat
        0x38t
        0x0t
        0x0t
        0x0t
        0x0t
        0xat
        0x42t
        0x0t
        0x0t
        0x0t
        0x0t
        0xat
        0x4dt
        0x0t
        0x0t
        0x0t
        0xat
        0x0t
        0xat
        0x4et
        0x0t
        0x0t
        0x0t
        0x0t
        0x0t
    .end array-data
.end method

.method private createFarmingNotifications(Lcom/dchoc/idead/objects/FarmingObject;)V
    .locals 9

    const-wide/32 v7, 0x493e0

    const/4 v6, 0x2

    const/4 v5, 0x1

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FarmingObject;->getItem()Lcom/dchoc/idead/items/Item;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/items/FarmingItem;

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canGrow()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FarmingObject;->getTimestamp()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getGrowingTime()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-static {v5, v1, v2, v7, v8}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->isTriggereable(IJJ)Z

    move-result v3

    if-eqz v3, :cond_0

    const/16 v3, 0x9ae

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v5, v3, v1, v2}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    :cond_0
    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->canWither()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FarmingObject;->isGrowing()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FarmingObject;->isWithered()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p1}, Lcom/dchoc/idead/objects/FarmingObject;->getTimestamp()J

    move-result-wide v1

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getGrowingTime()I

    move-result v3

    int-to-long v3, v3

    add-long/2addr v1, v3

    invoke-virtual {v0}, Lcom/dchoc/idead/items/FarmingItem;->getWitherTime()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    div-int/lit8 v0, v0, 0x5

    int-to-long v3, v0

    add-long v0, v1, v3

    invoke-static {v6, v0, v1, v7, v8}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->isTriggereable(IJJ)Z

    move-result v2

    if-eqz v2, :cond_1

    const/16 v2, 0x9af

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2, v0, v1}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    :cond_1
    return-void
.end method

.method private createMissionNotifications(Lcom/dchoc/idead/missions/Mission;)V
    .locals 7

    const/4 v6, 0x3

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->hasDuration()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getAcceptanceTime()J

    move-result-wide v0

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getDuration()J

    move-result-wide v2

    const-wide/16 v4, 0x3

    mul-long/2addr v2, v4

    const-wide/16 v4, 0x5

    div-long/2addr v2, v4

    add-long/2addr v0, v2

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getObjectiveUpdatedTime()J

    move-result-wide v2

    cmp-long v2, v2, v0

    if-lez v2, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getObjectiveUpdatedTime()J

    move-result-wide v0

    const-wide/32 v2, 0x36ee80

    add-long/2addr v0, v2

    :cond_0
    const-wide/16 v2, 0x0

    invoke-static {v6, v0, v1, v2, v3}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->isTriggereable(IJJ)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, ""

    aput-object v4, v2, v3

    const/16 v3, 0x9b4

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v6, v2, v0, v1}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-virtual {p1}, Lcom/dchoc/idead/missions/Mission;->getID()I

    move-result v0

    const/16 v1, 0x811

    if-ne v0, v1, :cond_1

    const/4 v0, 0x7

    const/16 v1, 0x9c8

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v2

    const-wide/32 v4, 0xa4cb800

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    goto :goto_0
.end method

.method private createTimerTask()V
    .locals 6

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/idead/GameEngine;->mCreateTimerTask:Z

    new-instance v0, Lcom/dchoc/idead/GameEngine$1;

    invoke-direct {v0, p0}, Lcom/dchoc/idead/GameEngine$1;-><init>(Lcom/dchoc/idead/GameEngine;)V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->alljoynTask:Ljava/util/TimerTask;

    new-instance v0, Ljava/util/Timer;

    invoke-direct {v0}, Ljava/util/Timer;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->alljoynTimer:Ljava/util/Timer;

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->alljoynTimer:Ljava/util/Timer;

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->alljoynTask:Ljava/util/TimerTask;

    const-wide/16 v2, 0x7d0

    const-wide/16 v4, 0x1388

    invoke-virtual/range {v0 .. v5}, Ljava/util/Timer;->scheduleAtFixedRate(Ljava/util/TimerTask;JJ)V

    return-void
.end method

.method private drawIntroTransition()V
    .locals 7

    const v2, 0x453b8000    # 3000.0f

    const/high16 v6, 0x3f800000    # 1.0f

    const/4 v5, 0x0

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    if-lez v0, :cond_0

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    int-to-float v0, v0

    mul-float/2addr v0, v6

    iget v1, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    int-to-float v1, v1

    mul-float/2addr v0, v1

    div-float/2addr v0, v2

    div-float v1, v0, v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_1

    const/16 v0, 0x21c

    :goto_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    mul-int/2addr v2, v0

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_2

    const/16 v0, 0x3c0

    :goto_1
    div-int v0, v2, v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    sub-int/2addr v2, v0

    shr-int/lit8 v2, v2, 0x1

    add-int v3, v2, v0

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-static {v5, v5, v1, v2}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    add-int v4, v2, v0

    invoke-static {v5, v3, v1, v4}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    invoke-static {v5, v2, v1, v0}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {v6}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    :cond_0
    return-void

    :cond_1
    const/16 v0, 0x10e

    goto :goto_0

    :cond_2
    const/16 v0, 0x1e0

    goto :goto_1
.end method

.method public static getInstance()Lcom/dchoc/idead/GameEngine;
    .locals 1

    sget-object v0, Lcom/dchoc/idead/GameEngine;->smInstance:Lcom/dchoc/idead/GameEngine;

    return-object v0
.end method

.method private saveGameState(Z)V
    .locals 4

    const/4 v1, 0x3

    const/4 v0, 0x2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sput-wide v2, Lcom/dchoc/idead/GameEngine;->smAutoSaveTrackingTS:J

    sget v2, Lcom/dchoc/idead/GameEngine;->smSaveFileBackupCounter:I

    packed-switch v2, :pswitch_data_0

    :goto_0
    :pswitch_0
    invoke-direct {p0, p1, v0}, Lcom/dchoc/idead/GameEngine;->saveGameStateCommon(ZI)V

    sget v0, Lcom/dchoc/idead/GameEngine;->smSaveFileBackupCounter:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/idead/GameEngine;->smSaveFileBackupCounter:I

    sget v0, Lcom/dchoc/idead/GameEngine;->smSaveFileBackupCounter:I

    if-lt v0, v1, :cond_0

    const/4 v0, 0x0

    sput v0, Lcom/dchoc/idead/GameEngine;->smSaveFileBackupCounter:I

    :cond_0
    return-void

    :pswitch_1
    move v0, v1

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x4

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method private saveGameStateCommon(ZI)V
    .locals 10

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    iput v2, p0, Lcom/dchoc/idead/GameEngine;->mMemoryTimer:I

    :try_start_0
    const-string v5, "RMS_PROFILE"

    const-string v4, "RMS_GAMEFIELD"

    const-string v3, "RMS_MISSIONS"

    packed-switch p2, :pswitch_data_0

    move v9, v1

    move-object v1, v5

    move-object v5, v4

    move-object v4, v3

    move v3, v9

    :goto_1
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :try_start_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->save()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v6

    if-eqz v6, :cond_3

    if-eqz v3, :cond_2

    const-string v7, "RMS_PROFILE"

    const/4 v8, 0x0

    invoke-static {v7, v6, v8}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    :cond_2
    if-eqz v2, :cond_3

    const/4 v7, 0x0

    invoke-static {v1, v6, v7}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    :cond_3
    iget v1, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v7, 0x2

    if-ne v1, v7, :cond_8

    invoke-static {}, Lcom/dchoc/idead/isometric/SceneLoader;->saveCurrent()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->save()Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v1, :cond_7

    if-eqz v0, :cond_7

    sget-boolean v7, Lcom/dchoc/idead/GameEngine;->smSceneAndMissionSavingEnabled:Z

    if-eqz v7, :cond_7

    if-eqz v3, :cond_4

    const-string v7, "RMS_GAMEFIELD"

    const/4 v8, 0x0

    invoke-static {v7, v1, v8}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    :cond_4
    if-eqz v2, :cond_5

    const/4 v7, 0x0

    invoke-static {v5, v1, v7}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    :cond_5
    if-eqz v3, :cond_6

    const-string v3, "RMS_MISSIONS"

    const/4 v5, 0x0

    invoke-static {v3, v0, v5}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    :cond_6
    if-eqz v2, :cond_7

    const/4 v2, 0x0

    invoke-static {v4, v0, v2}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    :cond_7
    :goto_2
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p1, :cond_0

    :try_start_2
    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->isConnected()Z

    move-result v2

    if-eqz v2, :cond_0

    new-instance v2, Lcom/dchoc/idead/servlets/UpdateAccountInformation;

    invoke-direct {v2}, Lcom/dchoc/idead/servlets/UpdateAccountInformation;-><init>()V

    invoke-virtual {v2, v6, v1, v0}, Lcom/dchoc/idead/servlets/UpdateAccountInformation;->init(Lcom/dchoc/toolkit/DChocByteArray;Lcom/dchoc/toolkit/DChocByteArray;Lcom/dchoc/toolkit/DChocByteArray;)V

    invoke-virtual {v2}, Lcom/dchoc/idead/servlets/UpdateAccountInformation;->execute()V

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0

    :pswitch_0
    const-string v5, "RMS_PROFILE_DBG_BACKUP"

    const-string v4, "RMS_GAMEFIELD_BACKUP"

    const-string v3, "RMS_MISSIONS_DBG_BACKUP"

    move v9, v1

    move-object v1, v5

    move-object v5, v4

    move-object v4, v3

    move v3, v2

    move v2, v9

    goto :goto_1

    :pswitch_1
    const-string v4, "RMS_PROFILE_BKUP_V1"

    const-string v3, "RMS_GAMEFIELD_BKUP_V1"

    const-string v2, "RMS_MISSION_BACKUP_V1"

    move-object v5, v3

    move v3, v1

    move-object v9, v2

    move v2, v1

    move-object v1, v4

    move-object v4, v9

    goto :goto_1

    :pswitch_2
    const-string v4, "RMS_PROFILE_BKUP_V2"

    const-string v3, "RMS_GAMEFIELD_BKUP_V2"

    const-string v2, "RMS_MISSION_BACKUP_V2"

    move-object v5, v3

    move v3, v1

    move-object v9, v2

    move v2, v1

    move-object v1, v4

    move-object v4, v9

    goto/16 :goto_1

    :pswitch_3
    const-string v4, "RMS_PROFILE_BKUP_V3"

    const-string v3, "RMS_GAMEFIELD_BKUP_V3"

    const-string v2, "RMS_MISSION_BACKUP_V3"
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    move-object v5, v3

    move v3, v1

    move-object v9, v2

    move v2, v1

    move-object v1, v4

    move-object v4, v9

    goto/16 :goto_1

    :catchall_0
    move-exception v0

    :try_start_3
    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    :try_start_4
    throw v0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_8
    move-object v1, v0

    goto :goto_2

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public static setShowNeighbourPopup(Z)V
    .locals 0

    sput-boolean p0, Lcom/dchoc/idead/GameEngine;->showNeighboursPopup:Z

    return-void
.end method

.method private updateFPS(I)V
    .locals 0

    return-void
.end method


# virtual methods
.method public addRob()V
    .locals 2

    new-instance v0, Lcom/dchoc/idead/places/RobsPlace;

    invoke-direct {v0}, Lcom/dchoc/idead/places/RobsPlace;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mRobsPlace:Lcom/dchoc/idead/places/RobsPlace;

    const/16 v0, 0x12

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mRobsPlace:Lcom/dchoc/idead/places/RobsPlace;

    invoke-virtual {v1}, Lcom/dchoc/idead/places/RobsPlace;->getNeighborProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowSocial;->addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    return-void
.end method

.method public changeState(I)V
    .locals 8

    const/4 v7, 0x2

    const/4 v5, 0x4

    const/16 v6, 0x9d2

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v0, p1, :cond_0

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x6

    if-ne p1, v0, :cond_1

    const v0, 0x138fe

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorWoodenBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v0, 0x6

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    goto :goto_0

    :cond_1
    const/16 v0, 0x8

    if-ne p1, v0, :cond_2

    const v0, 0x138fe

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorWoodenBackground:Lcom/dchoc/spriteobject/SpriteObject;

    const v0, 0x10491

    invoke-static {v0}, Lcom/dchoc/idead/animation/AnimationsManager;->loadShared(I)Lcom/dchoc/spriteobject/SpriteObject;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOk:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/DCiDead;->enableImmediateExitOnBackOrPause()V

    const/16 v0, 0x8

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    goto :goto_0

    :cond_2
    const/16 v0, 0xa

    if-eq p1, v0, :cond_3

    const/16 v0, 0xb

    if-ne p1, v0, :cond_4

    :cond_3
    iput p1, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    :cond_4
    if-eq p1, v7, :cond_5

    if-ne p1, v5, :cond_6

    :cond_5
    sget-object v0, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    if-nez v0, :cond_6

    const/16 v0, 0x64

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    invoke-static {}, Lcom/dchoc/DCiDead;->initializeFonts()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->doRepaint()V

    const-wide/16 v3, 0x1e

    :try_start_0
    invoke-static {v3, v4}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_6
    :goto_1
    if-eq p1, v7, :cond_7

    if-ne p1, v5, :cond_a

    :cond_7
    move v0, v2

    :goto_2
    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->enableSoundFX(Z)V

    if-eq p1, v7, :cond_8

    if-eq p1, v5, :cond_8

    const/4 v0, 0x5

    if-ne p1, v0, :cond_b

    :cond_8
    invoke-static {}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->hide()V

    :goto_3
    packed-switch p1, :pswitch_data_0

    :goto_4
    iput p1, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mRunGarbageCollection:Z

    if-eqz v0, :cond_9

    invoke-static {}, Ljava/lang/System;->gc()V

    :cond_9
    const/4 v0, 0x5

    if-eq p1, v0, :cond_24

    :goto_5
    iput-boolean v2, p0, Lcom/dchoc/idead/GameEngine;->mRunGarbageCollection:Z

    goto :goto_0

    :cond_a
    move v0, v1

    goto :goto_2

    :cond_b
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    invoke-static {v0, v3}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->show(II)V

    goto :goto_3

    :pswitch_0
    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/touch/TouchManager;->setIgnoreTouchEvents(Z)V

    goto :goto_4

    :pswitch_1
    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v0, v5, :cond_13

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackCompleted()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_e

    const-string v0, "Rob"

    :goto_6
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Neighbor Id - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Visit Neighbor Completed AllJoyn"

    invoke-static {v0, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_f

    const-string v0, "Rob"

    :goto_7
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Visit Neighbor Completed AllJoyn"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "1"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "90"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Recipient PUid"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_c
    :goto_8
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    if-eqz v0, :cond_d

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_d

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mRobsPlace:Lcom/dchoc/idead/places/RobsPlace;

    invoke-virtual {v0}, Lcom/dchoc/idead/places/RobsPlace;->returnHome()V

    :cond_d
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/touch/TouchManager;->setIgnoreTouchEvents(Z)V

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->closeTooltips(Z)V

    invoke-static {v2, v1}, Lcom/dchoc/hud/HUD;->closeHealthBars(ZZ)V

    goto/16 :goto_4

    :cond_e
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_6

    :cond_f
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    goto/16 :goto_7

    :cond_10
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_11

    const-string v0, "Rob"

    :goto_9
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Neighbor Id - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Visit Neighbor Completed"

    invoke-static {v0, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_12

    const-string v0, "Rob"

    :goto_a
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Visit Neighbor Completed"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "1"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "90"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Recipient PUid"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_8

    :cond_11
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_9

    :cond_12
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    goto/16 :goto_a

    :cond_13
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackError()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-eq v0, v6, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_14

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Neighbor Id - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v4}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Visit Neighbor Error AllJoyn"

    invoke-static {v3, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Error"

    const-string v5, "Visit Neighbor Error AllJoyn"

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_8

    :cond_14
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Neighbor Id - "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v4}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v3, "Visit Neighbor Error"

    invoke-static {v3, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v4, "Error"

    const-string v5, "Visit Neighbor Error"

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_8

    :pswitch_2
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sput-wide v3, Lcom/dchoc/idead/GameEngine;->smAutoSaveTrackingTS:J

    sput-boolean v1, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v1, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/touch/TouchManager;->setIgnoreTouchEvents(Z)V

    invoke-static {v2}, Lcom/dchoc/hud/HUD;->changeState(I)V

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->updateRateApp(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_15

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->openRateMeWindow:Z

    :cond_15
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->updateInAppSale(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_16

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->saleWindowShown:Z

    if-nez v0, :cond_16

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->openSaleWindow:Z

    :cond_16
    invoke-static {}, Lcom/dchoc/TapjoyWrapper;->getInstance()Lcom/dchoc/TapjoyWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/TapjoyWrapper;->getEarnedPoints()V

    goto/16 :goto_4

    :pswitch_3
    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v0, v5, :cond_17

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackCompleted()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_1b

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_19

    const-string v0, "Rob"

    :goto_b
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Neighbor Id - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Visit Neighbor Completed AllJoyn"

    invoke-static {v0, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_1a

    const-string v0, "Rob"

    :goto_c
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Visit Neighbor Completed AllJoyn"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "1"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "90"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Recipient PUid"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :cond_17
    :goto_d
    invoke-static {}, Lcom/dchoc/hud/HUD;->getInGame()Lcom/dchoc/hud/HUDGame;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/hud/HUDGame;->getFriendsPlace()Lcom/dchoc/hud/HUDFriendsPlace;

    move-result-object v0

    iget-object v3, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v3}, Lcom/dchoc/hud/HUDFriendsPlace;->setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    invoke-virtual {p0, v2, v1}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    const/16 v3, 0x786

    if-ne v0, v3, :cond_18

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mVisitNeighbor:Lcom/dchoc/idead/servlets/VisitNeighbor;

    iget-object v3, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0, v3}, Lcom/dchoc/idead/servlets/VisitNeighbor;->init(Lcom/dchoc/idead/player/NeighborProfile;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mVisitNeighbor:Lcom/dchoc/idead/servlets/VisitNeighbor;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/VisitNeighbor;->execute()V

    :cond_18
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/touch/TouchManager;->setIgnoreTouchEvents(Z)V

    invoke-static {v1}, Lcom/dchoc/hud/HUD;->closeTooltips(Z)V

    invoke-static {v2, v1}, Lcom/dchoc/hud/HUD;->closeHealthBars(ZZ)V

    iget-object v3, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_1e

    move v0, v2

    :goto_e
    iget-object v4, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v4}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackStarted(ZLjava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_1f

    const-string v0, "Rob"

    :goto_f
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Neighbor Id - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Visit Neighbor Started AllJoyn"

    invoke-static {v0, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_20

    const-string v0, "Rob"

    :goto_10
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Visit Neighbor Started AllJoyn"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_4

    :cond_19
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_b

    :cond_1a
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    goto/16 :goto_c

    :cond_1b
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_1c

    const-string v0, "Rob"

    :goto_11
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Neighbor Id - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Visit Neighbor Completed"

    invoke-static {v0, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_1d

    const-string v0, "Rob"

    :goto_12
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Visit Neighbor Completed"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->SENT:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->VALUE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "1"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_P_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getPUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_ID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "90"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->REF_APP_UID:Lcom/dchoc/amagicbox/Constants$EventParameter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v4

    invoke-static {v4}, Lcom/dchoc/amagicbox/AMBHelper;->getAppUid(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_IDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "3"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->RECIPIENT_P_UIDS:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Recipient PUid"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_d

    :cond_1c
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_11

    :cond_1d
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    goto/16 :goto_12

    :cond_1e
    move v0, v1

    goto/16 :goto_e

    :cond_1f
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_f

    :cond_20
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    goto/16 :goto_10

    :cond_21
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_22

    const-string v0, "Rob"

    :goto_13
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Neighbor Id - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v0, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v0, "Visit Neighbor Started"

    invoke-static {v0, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    if-ne v0, v6, :cond_23

    const-string v0, "Rob"

    :goto_14
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Visit Neighbor Started"

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Level:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v5}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_4

    :cond_22
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_13

    :cond_23
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    goto :goto_14

    :pswitch_4
    sput-boolean v1, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v1, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/touch/TouchManager;->setIgnoreTouchEvents(Z)V

    invoke-static {v7}, Lcom/dchoc/hud/HUD;->changeState(I)V

    goto/16 :goto_4

    :pswitch_5
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, v1}, Lcom/dchoc/idead/touch/TouchManager;->setIgnoreTouchEvents(Z)V

    const/16 v0, 0xbb8

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    const-string v0, "intro_iphone.mov"

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/MovieWrapper;->playMovie(Ljava/lang/String;)V

    goto/16 :goto_4

    :cond_24
    move v2, v1

    goto/16 :goto_5

    :catch_0
    move-exception v0

    goto/16 :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
        :pswitch_5
    .end packed-switch
.end method

.method public createNotifications()V
    .locals 9

    const-wide/16 v7, 0xdac

    const/4 v6, 0x4

    const/4 v0, 0x0

    sget-boolean v1, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    if-eqz v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->createSceneNotifications()V

    iget-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mSceneNotificationsCreated:Z

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->removeNotifications()V

    :cond_1
    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mGame:Lcom/dchoc/idead/Game;

    invoke-virtual {v1}, Lcom/dchoc/idead/Game;->energyRefillEnabled()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getFullEnergyChargeTime()J

    move-result-wide v1

    const-wide/32 v3, 0xea60

    cmp-long v3, v1, v3

    if-lez v3, :cond_2

    const/16 v3, 0x9ad

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v4

    add-long/2addr v1, v4

    invoke-static {v0, v3, v1, v2}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->getActiveMissions()Ljava/util/Vector;

    move-result-object v2

    move v1, v0

    :goto_1
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_3

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/missions/Mission;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/GameEngine;->createMissionNotifications(Lcom/dchoc/idead/missions/Mission;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_1

    :cond_3
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_4

    const/16 v0, 0x8f1

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_5

    const/16 v0, 0x9b6

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v1

    add-long/2addr v1, v7

    invoke-static {v6, v0, v1, v2}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    :cond_4
    :goto_2
    const/4 v0, 0x5

    const/16 v1, 0x9bb

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v2

    const-wide/32 v4, 0x14997000

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    const/4 v0, 0x6

    const/16 v1, 0x9bc

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v2

    const-wide/32 v4, 0x240c8400

    add-long/2addr v2, v4

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    goto/16 :goto_0

    :cond_5
    const/16 v0, 0x9b5

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/Timing;->getTimestamp()J

    move-result-wide v1

    add-long/2addr v1, v7

    invoke-static {v6, v0, v1, v2}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->add(ILjava/lang/String;J)V

    goto :goto_2
.end method

.method public createSceneNotifications()V
    .locals 3

    const/4 v0, 0x0

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->isVisitingNeighbor()Z

    move-result v1

    if-nez v1, :cond_1

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->removeNotifications()V

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mGame:Lcom/dchoc/idead/Game;

    invoke-virtual {v1}, Lcom/dchoc/idead/Game;->cropsAndHarvestingEnabled()Z

    move-result v1

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    const/4 v2, 0x6

    invoke-virtual {v1, v2}, Lcom/dchoc/idead/isometric/IsometricScene;->getObjects(I)Ljava/util/Vector;

    move-result-object v2

    move v1, v0

    :goto_0
    invoke-virtual {v2}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    invoke-virtual {v2, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/idead/objects/FarmingObject;

    invoke-direct {p0, v0}, Lcom/dchoc/idead/GameEngine;->createFarmingNotifications(Lcom/dchoc/idead/objects/FarmingObject;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mSceneNotificationsCreated:Z

    :goto_1
    return-void

    :cond_1
    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mSceneNotificationsCreated:Z

    goto :goto_1
.end method

.method public doDraw()V
    .locals 9

    const/16 v8, 0xa

    const/4 v1, 0x1

    const/4 v0, 0x0

    const/4 v5, 0x5

    const/16 v7, 0x11

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    packed-switch v2, :pswitch_data_0

    :cond_2
    :goto_1
    :pswitch_0
    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-eqz v2, :cond_0

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v2, v5, :cond_6

    invoke-direct {p0}, Lcom/dchoc/idead/GameEngine;->drawIntroTransition()V

    :cond_3
    sget-boolean v2, Lcom/dchoc/idead/tuner/Tuner;->SKIP_GAME_REFRESH_BEHIND_WINDOWS:Z

    if-eqz v2, :cond_f

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->skipDrawingBackground()Z

    move-result v2

    if-eqz v2, :cond_f

    :goto_2
    if-eqz v0, :cond_4

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->doDraw()V

    :cond_4
    invoke-static {}, Lcom/dchoc/hud/HUD;->drawHUD()V

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->doPostDraw()V

    goto :goto_0

    :pswitch_1
    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    if-eqz v2, :cond_5

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->drawBackground()V

    :cond_5
    const v2, 0x3f008081

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    invoke-static {v0, v0, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    const v2, 0xffffff

    invoke-static {v2}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorWoodenBackground:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v2, :cond_2

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorWoodenBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v2, v3, v4}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    goto :goto_1

    :cond_6
    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-eq v2, v1, :cond_7

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v3, 0x3

    if-ne v2, v3, :cond_8

    :cond_7
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->drawBackground()V

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->firstOpenedWindow()Lcom/dchoc/windows/Window;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/windows/Window;->draw()V

    goto/16 :goto_0

    :cond_8
    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v3, 0x6

    if-ne v2, v3, :cond_9

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, -0x37

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, 0x5

    const-string v3, "Unexpected error..."

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v0, v3, v4, v1, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    const-string v1, "Please restart."

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v1, v3, v2, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto/16 :goto_0

    :cond_9
    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_d

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    if-eqz v0, :cond_a

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    add-int/lit8 v2, v2, -0x73

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    add-int/2addr v3, v2

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v4

    add-int/2addr v4, v3

    const-string v5, "Scene Loss Detected."

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    div-int/lit8 v6, v6, 0x2

    invoke-virtual {v0, v5, v6, v2, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    const-string v2, "Replace Scene and Missions."

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v5

    div-int/lit8 v5, v5, 0x2

    invoke-virtual {v0, v2, v5, v3, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    const-string v2, "+ 250 Cash, 5 ATM\'s and 5 BBQ\'s"

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v2, v3, v4, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    :cond_a
    invoke-static {v1}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x3c

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkY:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    const/16 v2, 0x258

    if-le v1, v2, :cond_b

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, 0x5a

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkY:I

    :cond_b
    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOk:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v1, :cond_0

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOk:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkWidth:I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkWidth:I

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkX:I

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOk:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v1

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkHeight:I

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOk:Lcom/dchoc/spriteobject/SpriteObject;

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkX:I

    iget v3, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkY:I

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    if-eqz v0, :cond_c

    const-string v1, "OK"

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkX:I

    iget v3, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkWidth:I

    div-int/lit8 v3, v3, 0x2

    add-int/2addr v2, v3

    iget v3, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkY:I

    add-int/2addr v3, v8

    invoke-virtual {v0, v1, v2, v3, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    :cond_c
    const v0, 0xffffff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    goto/16 :goto_0

    :cond_d
    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v2, v8, :cond_e

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, -0x73

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v2

    add-int/2addr v2, v1

    const-string v3, "Replacing"

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v0, v3, v4, v1, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    const-string v1, "Scene..."

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v1, v3, v2, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto/16 :goto_0

    :cond_e
    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/16 v3, 0xb

    if-ne v2, v3, :cond_3

    invoke-static {v5}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    add-int/lit8 v1, v1, -0x73

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v2

    add-int/2addr v2, v1

    const-string v3, "Scene Replaced."

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v4

    div-int/lit8 v4, v4, 0x2

    invoke-virtual {v0, v3, v4, v1, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    const-string v1, "Please Restart."

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    invoke-virtual {v0, v1, v3, v2, v7}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    goto/16 :goto_0

    :cond_f
    move v0, v1

    goto/16 :goto_2

    nop

    :pswitch_data_0
    .packed-switch 0x6
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_0
        :pswitch_1
        :pswitch_1
    .end packed-switch
.end method

.method public doPostDraw()V
    .locals 1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->doPostDraw()V

    invoke-direct {p0}, Lcom/dchoc/idead/GameEngine;->drawIntroTransition()V

    goto :goto_0
.end method

.method public getFacebook()Lcom/dchoc/idead/social/SocialFacebook;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mFacebook:Lcom/dchoc/idead/social/SocialFacebook;

    return-object v0
.end method

.method public getGameCenter()Lcom/dchoc/idead/social/SocialGameCenter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGameCenter:Lcom/dchoc/idead/social/SocialGameCenter;

    return-object v0
.end method

.method public getLoadingCount()I
    .locals 1

    const/16 v0, 0x64

    return v0
.end method

.method public getLoadingStep()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    return v0
.end method

.method public getNeighbor()Lcom/dchoc/idead/player/NeighborProfile;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-object v0
.end method

.method public getRobsPlace()Lcom/dchoc/idead/places/RobsPlace;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mRobsPlace:Lcom/dchoc/idead/places/RobsPlace;

    if-nez v0, :cond_0

    const/4 v0, 0x0

    :goto_0
    return-object v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mRobsPlace:Lcom/dchoc/idead/places/RobsPlace;

    goto :goto_0
.end method

.method public getScene()Lcom/dchoc/idead/isometric/IsometricScene;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    return-object v0
.end method

.method public getSessionID()Ljava/lang/String;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mSessionID:Ljava/lang/String;

    return-object v0
.end method

.method public getState()I
    .locals 1

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    return v0
.end method

.method public getTwitter()Lcom/dchoc/idead/social/SocialTwitter;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTwitter:Lcom/dchoc/idead/social/SocialTwitter;

    return-object v0
.end method

.method public isConnected()Z
    .locals 3

    const/4 v0, 0x0

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->isInitialized()Z

    move-result v1

    if-nez v1, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mSessionID:Ljava/lang/String;

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public isLoadingHome()Z
    .locals 2

    const/4 v0, 0x1

    iget v1, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public isVisitingNeighbor()Z
    .locals 2

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v1, 0x4

    if-eq v0, v1, :cond_0

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public keyEventOccurred(III)V
    .locals 0

    return-void
.end method

.method public load(I)V
    .locals 8

    const/4 v7, 0x0

    const/4 v1, 0x5

    const/4 v2, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->smLoadAfterPause:Z

    if-eqz v0, :cond_5

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->isPaused()Z

    move-result v0

    if-nez v0, :cond_0

    sput-boolean v6, Lcom/dchoc/idead/GameEngine;->reloading:Z

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/DCiDead;->initializeLoadingScreen()V

    :cond_2
    sget-object v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    if-nez v0, :cond_3

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    sget-object v3, Ljavax/microedition/lcdui/DCRenderer;->smActiveTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v3

    new-array v3, v3, [Lcom/dchoc/opengl/OGLTexture;

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/dchoc/opengl/OGLTexture;

    sput-object v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    sput v5, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    :cond_3
    :goto_1
    sget v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    sget-object v3, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    array-length v3, v3

    if-ge v0, v3, :cond_4

    sget v3, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    sget v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    mul-int/lit8 v0, v0, 0x64

    sget-object v4, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    array-length v4, v4

    div-int/2addr v0, v4

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    sget v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    sget-object v4, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    array-length v4, v4

    div-int/lit8 v4, v4, 0x6

    if-le v0, v4, :cond_b

    move v0, v1

    :goto_2
    sget-object v4, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v4}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v4

    if-gt v4, v0, :cond_0

    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    sget-object v4, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    aget-object v3, v4, v3

    invoke-virtual {v0, v3}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    sget v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArrayIndex:I

    goto :goto_1

    :cond_4
    sget-object v0, Ljavax/microedition/lcdui/DCRenderer;->smLoadTextures:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/util/concurrent/ConcurrentLinkedQueue;->size()I

    move-result v0

    if-gtz v0, :cond_0

    sput-object v7, Lcom/dchoc/idead/GameEngine;->smActiveTexturesArray:[Lcom/dchoc/opengl/OGLTexture;

    sput-boolean v5, Lcom/dchoc/idead/GameEngine;->smLoadAfterPause:Z

    sput-boolean v5, Lcom/dchoc/idead/GameEngine;->reloading:Z

    sput-boolean v5, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v5, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    sput-boolean v5, Lcom/dchoc/DCiDead;->smDisableDrawing:Z

    iput v5, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    sput-boolean v6, Lcom/dchoc/DCiDead;->isLoadingComplete:Z

    sget v0, Lcom/dchoc/idead/GameEngine;->currentState:I

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    goto :goto_0

    :cond_5
    sparse-switch p1, :sswitch_data_0

    :cond_6
    :goto_3
    iput p1, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    goto/16 :goto_0

    :sswitch_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->show(II)V

    invoke-static {}, Lcom/dchoc/idead/tuner/Tuner;->init()V

    goto :goto_3

    :sswitch_1
    new-instance v0, Lcom/dchoc/idead/social/SocialFacebook;

    invoke-direct {v0}, Lcom/dchoc/idead/social/SocialFacebook;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mFacebook:Lcom/dchoc/idead/social/SocialFacebook;

    new-instance v0, Lcom/dchoc/idead/social/SocialGameCenter;

    invoke-direct {v0}, Lcom/dchoc/idead/social/SocialGameCenter;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGameCenter:Lcom/dchoc/idead/social/SocialGameCenter;

    new-instance v0, Lcom/dchoc/idead/social/SocialTwitter;

    invoke-direct {v0}, Lcom/dchoc/idead/social/SocialTwitter;-><init>()V

    iput-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTwitter:Lcom/dchoc/idead/social/SocialTwitter;

    goto :goto_3

    :sswitch_2
    invoke-static {}, Lcom/dchoc/idead/animation/AnimationsManager;->init()V

    goto :goto_3

    :sswitch_3
    invoke-static {}, Lcom/dchoc/idead/items/ItemManager;->init()V

    goto :goto_3

    :sswitch_4
    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->init()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->init()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->execute()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->init()V

    goto :goto_3

    :sswitch_5
    invoke-static {}, Lcom/dchoc/idead/events/EventManager;->init()V

    invoke-static {}, Lcom/dchoc/idead/spawning/SpawningManager;->init()V

    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->init()V

    goto :goto_3

    :sswitch_6
    invoke-static {}, Lcom/dchoc/hud/HUD;->init()V

    goto :goto_3

    :sswitch_7
    const-string v0, "RMS_GAMEFIELD"

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-static {v0, v6, v5}, Lcom/dchoc/idead/isometric/SceneLoader;->load(Lcom/dchoc/toolkit/DChocByteArray;ZI)Z

    :goto_4
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->isAZL237Present()Z

    move-result v0

    if-eqz v0, :cond_6

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mTriggerAZL237Confirmation:Z

    goto :goto_3

    :cond_7
    const v0, 0x14923

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-static {v0, v5, v5}, Lcom/dchoc/idead/isometric/SceneLoader;->load(Lcom/dchoc/toolkit/DChocByteArray;ZI)Z

    goto :goto_4

    :sswitch_8
    invoke-static {}, Lcom/dchoc/idead/missions/MissionManager;->load()V

    invoke-static {}, Lcom/dchoc/hud/HUD;->initializePayments()V

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mUpdatePaymentManager:Z

    goto :goto_3

    :sswitch_9
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-static {v0}, Lcom/dchoc/idead/tutorial/TutorialFlow;->init(Lcom/dchoc/idead/isometric/IsometricScene;)V

    invoke-static {v1}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_8

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    if-ne v0, v2, :cond_6

    :cond_8
    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->addRob()V

    goto/16 :goto_3

    :sswitch_a
    invoke-static {}, Lcom/dchoc/toolkit/FederalInterface;->startUserSessionInFed()V

    sput-boolean v6, Lcom/dchoc/DCiDead;->isLoadingComplete:Z

    sget-boolean v0, Lcom/dchoc/DCiDead;->applicationLaunched:Z

    if-eqz v0, :cond_9

    const-string v0, "Splash Screen Loaded"

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v3, "Level"

    const-string v4, "Splash Screen Loaded"

    invoke-virtual {v0, v3, v4, v7}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    sput-boolean v5, Lcom/dchoc/DCiDead;->applicationLaunched:Z

    :cond_9
    const-string v0, "Session Started"

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGame:Lcom/dchoc/idead/Game;

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->isShowIntro()Z

    move-result v0

    if-eqz v0, :cond_a

    invoke-virtual {p0, v1}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    :goto_5
    invoke-static {}, Ljavax/microedition/lcdui/DCRenderer;->sleepUntilTexturesLoaded()V

    const v0, 0x7f040030

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    sput-boolean v5, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v5, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_6

    invoke-static {}, Lcom/dchoc/DCiDead;->getAlljoynHandler()Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    goto/16 :goto_3

    :cond_a
    invoke-virtual {p0, v2}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    goto :goto_5

    :cond_b
    move v0, v2

    goto/16 :goto_2

    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0xa -> :sswitch_1
        0x14 -> :sswitch_2
        0x1e -> :sswitch_3
        0x32 -> :sswitch_4
        0x3c -> :sswitch_5
        0x46 -> :sswitch_6
        0x50 -> :sswitch_7
        0x55 -> :sswitch_8
        0x5a -> :sswitch_9
        0x63 -> :sswitch_a
    .end sparse-switch
.end method

.method public loadHome()V
    .locals 1

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    return-void
.end method

.method public loadNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 1

    iput-object p1, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    const/4 v0, 0x3

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    return-void
.end method

.method public logicUpdate(I)I
    .locals 9

    const/4 v3, 0x4

    const/4 v2, 0x2

    const/4 v8, 0x1

    const/4 v7, -0x1

    const/4 v6, 0x0

    invoke-direct {p0, p1}, Lcom/dchoc/idead/GameEngine;->updateFPS(I)V

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_1

    :cond_0
    :goto_0
    return v7

    :cond_1
    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mTriggerAZL237Confirmation:Z

    if-eqz v0, :cond_2

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mTriggerAZL237Confirmation:Z

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    goto :goto_0

    :cond_2
    invoke-static {}, Lcom/dchoc/DCiDead;->didFatalHomeSceneCorruptionOccur()Z

    move-result v0

    if-eqz v0, :cond_3

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/16 v1, 0x8

    if-eq v0, v1, :cond_3

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mTriggerAZL237Confirmation:Z

    if-nez v0, :cond_3

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    goto :goto_0

    :cond_3
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/16 v1, 0xa

    if-ne v0, v1, :cond_4

    const/16 v0, 0xfa

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCash(I)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->RESET_RMS_FIELD:[B

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->RESET_RMS_FIELD:[B

    array-length v1, v1

    invoke-static {v0, v6, v1}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->RESET_RMS_MISSIONS:[B

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->RESET_RMS_MISSIONS:[B

    array-length v2, v2

    invoke-static {v1, v6, v2}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v1

    sput-boolean v6, Lcom/dchoc/idead/GameEngine;->smSceneAndMissionSavingEnabled:Z

    const-string v2, "RMS_GAMEFIELD"

    invoke-static {v2, v0, v8}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    const-string v0, "RMS_MISSIONS"

    invoke-static {v0, v1, v8}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V

    invoke-static {}, Lcom/dchoc/DCiDead;->enableImmediateExitOnBackOrPause()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "Version"

    sget-object v2, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "AZL237 Replaced Scene"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Version:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v2, "Error"

    const-string v3, "AZL237 Replaced Scene"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    const-wide/16 v0, 0x3e8

    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    const/16 v0, 0xb

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    goto/16 :goto_0

    :cond_4
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/16 v1, 0xb

    if-eq v0, v1, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mSaveGameState:Z

    if-eqz v0, :cond_5

    invoke-direct {p0, v8}, Lcom/dchoc/idead/GameEngine;->saveGameState(Z)V

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mSaveGameState:Z

    invoke-static {v7}, Lcom/dchoc/DCiDead;->setActivityState(I)V

    :cond_5
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-nez v0, :cond_6

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->load(I)V

    goto/16 :goto_0

    :cond_6
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v0, v8, :cond_7

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->removeAllObjects()V

    const-string v0, "RMS_GAMEFIELD"

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-static {v0, v8, v6}, Lcom/dchoc/idead/isometric/SceneLoader;->load(Lcom/dchoc/toolkit/DChocByteArray;ZI)Z

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->setUpdateNeighbors()V

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    goto/16 :goto_0

    :cond_7
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_b

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->getType()I

    move-result v0

    const/16 v1, 0x9d2

    if-ne v0, v1, :cond_9

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mRobsPlace:Lcom/dchoc/idead/places/RobsPlace;

    invoke-virtual {v0}, Lcom/dchoc/idead/places/RobsPlace;->loadScene()Z

    move-result v0

    if-eqz v0, :cond_8

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackLoaded()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Neighbor Id - Rob"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Visit Neighbor Loaded"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Visit Neighbor Loaded"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_8
    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    invoke-virtual {p0, v8}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackError()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Neighbor Id - Rob"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Visit Neighbor Error"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v2, "Error"

    const-string v3, "Visit Neighbor Error"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_9
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mVisitNeighbor:Lcom/dchoc/idead/servlets/VisitNeighbor;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/VisitNeighbor;->getResponse()Lcom/dchoc/toolkit/HTTPResponse;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {p0, v3}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTrackVisit:Lcom/dchoc/idead/tracking/VisitingEvent;

    invoke-virtual {v0}, Lcom/dchoc/idead/tracking/VisitingEvent;->trackLoaded()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v0}, Lcom/dchoc/idead/player/NeighborProfile;->isWifiFriend()Z

    move-result v0

    if-eqz v0, :cond_a

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Neighbor Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Visit Neighbor Loaded AllJoyn"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Visit Neighbor Loaded AllJoyn"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_a
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Neighbor Id - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    invoke-virtual {v2}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level - "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Visit Neighbor Loaded"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Visit Neighbor Loaded"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->STARTED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Level:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->SOCIAL:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->REQUEST:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_0

    :cond_b
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v1, 0x5

    if-ne v0, v1, :cond_c

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGame:Lcom/dchoc/idead/Game;

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/Game;->setShowIntro(Z)V

    invoke-virtual {p0, v2}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    const/16 v0, 0xbb8

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    invoke-static {v6}, Lcom/dchoc/idead/tutorial/TutorialFlow;->changeState(I)V

    const v0, 0x7f040030

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    goto/16 :goto_0

    :cond_c
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    if-lez v0, :cond_d

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/4 v1, 0x5

    if-eq v0, v1, :cond_d

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    sub-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mIntroTransitionTimer:I

    :cond_d
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mMemoryTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mMemoryTimer:I

    invoke-static {}, Lcom/dchoc/DCiDead;->freeLoadingScreen()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/touch/TouchManager;->logicUpdate(I)I

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mFacebook:Lcom/dchoc/idead/social/SocialFacebook;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/social/SocialFacebook;->logicUpdate(I)I

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGameCenter:Lcom/dchoc/idead/social/SocialGameCenter;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/social/SocialGameCenter;->logicUpdate(I)I

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTwitter:Lcom/dchoc/idead/social/SocialTwitter;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/social/SocialTwitter;->logicUpdate(I)I

    :goto_2
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchManager;->hasEvents()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchManager;->popEvent()Lcom/dchoc/idead/touch/TouchEvent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v1

    if-nez v1, :cond_e

    invoke-static {v0}, Lcom/dchoc/hud/HUD;->pointerEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_e
    invoke-static {}, Lcom/dchoc/hud/HUD;->isSceneActive()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-virtual {v0}, Lcom/dchoc/idead/touch/TouchEvent;->isConsumed()Z

    move-result v1

    if-nez v1, :cond_f

    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/isometric/IsometricScene;->processTouchEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    :cond_f
    iget-object v1, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v1, v0}, Lcom/dchoc/idead/touch/TouchManager;->pushEvent(Lcom/dchoc/idead/touch/TouchEvent;)V

    goto :goto_2

    :cond_10
    invoke-static {p1}, Lcom/dchoc/idead/servlets/ServletsManager;->logicUpdate(I)I

    invoke-static {p1}, Lcom/dchoc/idead/player/PlayerProfile;->logicUpdate(I)I

    invoke-static {p1}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->logicUpdate(I)I

    invoke-static {p1}, Lcom/dchoc/idead/animation/AnimationsManager;->logicUpdate(I)I

    invoke-static {}, Lcom/dchoc/hud/HUD;->isSceneActive()Z

    move-result v0

    if-eqz v0, :cond_11

    invoke-static {p1}, Lcom/dchoc/idead/missions/MissionManager;->logicUpdate(I)I

    invoke-static {p1}, Lcom/dchoc/idead/events/EventManager;->logicUpdate(I)I

    invoke-static {p1}, Lcom/dchoc/idead/spawning/SpawningManager;->logicUpdate(I)I

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/isometric/IsometricScene;->logicUpdate(I)I

    :cond_11
    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->isServiceStarted()Z

    move-result v0

    if-eqz v0, :cond_12

    sget-boolean v0, Lcom/dchoc/AlljoynBridge;->channelStarted:Z

    if-nez v0, :cond_12

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_12

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/dchoc/AlljoynBridge;->setConnectionState(I)V

    :cond_12
    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_13

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->mCreateTimerTask:Z

    if-nez v0, :cond_13

    invoke-direct {p0}, Lcom/dchoc/idead/GameEngine;->createTimerTask()V

    :cond_13
    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_14

    sget-boolean v0, Lcom/dchoc/AlljoynBridge;->channelStarted:Z

    if-eqz v0, :cond_14

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->isCompleted()Z

    move-result v0

    if-nez v0, :cond_14

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getState()I

    move-result v0

    if-ne v0, v7, :cond_1b

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->setState(I)V

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0, v6}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->logicUpdate(I)V

    :cond_14
    :goto_3
    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->showOfflinePopUp:Z

    if-eqz v0, :cond_16

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->isWifiEnabled()Z

    move-result v0

    if-eqz v0, :cond_15

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->isWiFiAvailable()Z

    move-result v0

    if-nez v0, :cond_16

    :cond_15
    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0, v8}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->logicUpdate(I)V

    sput-boolean v6, Lcom/dchoc/idead/GameEngine;->showOfflinePopUp:Z

    :cond_16
    :goto_4
    invoke-static {p1}, Lcom/dchoc/hud/HUD;->logicUpdate(I)V

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->openRateMeWindow:Z

    if-eqz v0, :cond_17

    const/16 v0, 0x1f

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    sput-boolean v6, Lcom/dchoc/idead/GameEngine;->openRateMeWindow:Z

    :cond_17
    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->openSaleWindow:Z

    if-eqz v0, :cond_18

    invoke-static {}, Lcom/dchoc/idead/tutorial/TutorialFlow;->isCompleted()Z

    move-result v0

    if-eqz v0, :cond_18

    const/16 v0, 0xe

    invoke-static {v0}, Lcom/dchoc/hud/WindowManager;->openNPCDialog(I)V

    sput-boolean v6, Lcom/dchoc/idead/GameEngine;->openSaleWindow:Z

    sput-boolean v8, Lcom/dchoc/idead/GameEngine;->saleWindowShown:Z

    :cond_18
    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_20

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSession:Z

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->init()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->execute()V

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSession:Z

    :cond_19
    :goto_5
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v0, v2, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mTriggerAZL237Confirmation:Z

    if-nez v0, :cond_0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-boolean v2, Lcom/dchoc/idead/tuner/Tuner;->AUTOSAVE_PERIODICALLY:Z

    if-eqz v2, :cond_1a

    sget-wide v2, Lcom/dchoc/idead/GameEngine;->smAutoSaveTrackingTS:J

    sub-long v2, v0, v2

    sget v4, Lcom/dchoc/idead/tuner/Tuner;->AUTOSAVE_PERIOD_IN_SECS:I

    mul-int/lit16 v4, v4, 0x3e8

    int-to-long v4, v4

    cmp-long v2, v2, v4

    if-lez v2, :cond_1a

    sput-wide v0, Lcom/dchoc/idead/GameEngine;->smAutoSaveTrackingTS:J

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->areZombiesSpawning()Z

    move-result v2

    if-nez v2, :cond_1a

    iget-object v2, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v2}, Lcom/dchoc/idead/isometric/IsometricScene;->isAZL237Present()Z

    move-result v2

    if-nez v2, :cond_1a

    sget-object v2, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v3, "JR - autosaving"

    invoke-virtual {v2, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    invoke-virtual {p0, v6, v8}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    :cond_1a
    sget-wide v2, Lcom/dchoc/idead/GameEngine;->smHomeSceneValiditationTS:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0x1388

    cmp-long v2, v2, v4

    if-lez v2, :cond_0

    sput-wide v0, Lcom/dchoc/idead/GameEngine;->smHomeSceneValiditationTS:J

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mScene:Lcom/dchoc/idead/isometric/IsometricScene;

    invoke-virtual {v0}, Lcom/dchoc/idead/isometric/IsometricScene;->isAZL237Present()Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_HOME_SCENE_CORRUPTION_DETECTED:I

    invoke-static {v0}, Lcom/dchoc/DCiDead;->fatalErrorOccurred(I)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const-string v1, "Version"

    sget-object v2, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "AZL237 Detected Corrupted Scene"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Version:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget-object v3, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    const-string v2, "Error"

    const-string v3, "AZL237 Detected Corrupted Scene"

    invoke-virtual {v1, v2, v3, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    const/4 v0, 0x6

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    goto/16 :goto_0

    :cond_1b
    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->showNextStep()Z

    move-result v0

    if-eqz v0, :cond_14

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->setState(I)V

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->logicUpdate(I)V

    goto/16 :goto_3

    :cond_1c
    invoke-static {p1}, Lcom/dchoc/idead/tutorial/TutorialFlow;->logicUpdate(I)I

    goto/16 :goto_4

    :cond_1d
    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformation:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformationServlet:Lcom/dchoc/idead/servlets/GetAccountInformation;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_1e

    invoke-static {}, Lcom/dchoc/spriteobject/ServerAssetLoader;->resumeLoading()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformationServlet:Lcom/dchoc/idead/servlets/GetAccountInformation;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->init()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformationServlet:Lcom/dchoc/idead/servlets/GetAccountInformation;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->execute()V

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformation:Z

    goto/16 :goto_5

    :cond_1e
    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mGetTimers:Z

    if-eqz v0, :cond_1f

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetTimersServlet:Lcom/dchoc/idead/servlets/GetTimers;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetTimers;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_1f

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetTimersServlet:Lcom/dchoc/idead/servlets/GetTimers;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetTimers;->init()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetTimersServlet:Lcom/dchoc/idead/servlets/GetTimers;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetTimers;->execute()V

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mGetTimers:Z

    goto/16 :goto_5

    :cond_1f
    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mSetOption:Z

    if-eqz v0, :cond_19

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mSetOptionServlet:Lcom/dchoc/idead/servlets/SetOption;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/SetOption;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mSetOptionServlet:Lcom/dchoc/idead/servlets/SetOption;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/SetOption;->init()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mSetOptionServlet:Lcom/dchoc/idead/servlets/SetOption;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/SetOption;->execute()V

    iput-boolean v6, p0, Lcom/dchoc/idead/GameEngine;->mSetOption:Z

    goto/16 :goto_5

    :cond_20
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-eqz v0, :cond_19

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mRetryTimer:I

    add-int/2addr v0, p1

    iput v0, p0, Lcom/dchoc/idead/GameEngine;->mRetryTimer:I

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mRetryTimer:I

    const v1, 0xafc8

    if-le v0, v1, :cond_19

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->init()V

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->execute()V

    iput v6, p0, Lcom/dchoc/idead/GameEngine;->mRetryTimer:I

    goto/16 :goto_5

    :catch_0
    move-exception v0

    goto/16 :goto_1
.end method

.method public memoryWarning()V
    .locals 3

    const/4 v2, 0x0

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mMemoryTimer:I

    const v1, 0x249f0

    if-le v0, v1, :cond_0

    invoke-virtual {p0, v2, v2}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    iput v2, p0, Lcom/dchoc/idead/GameEngine;->mMemoryTimer:I

    :cond_0
    return-void
.end method

.method public pauseGame()V
    .locals 2

    const/4 v1, 0x1

    invoke-static {}, Lcom/dchoc/hud/HUD;->resetState()V

    invoke-virtual {p0, v1, v1}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->oneTime:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->createNotifications()V

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->oneTime:Z

    :cond_0
    sget-boolean v0, Lcom/dchoc/idead/tuner/Tuner;->SKIP_GAME_REFRESH_BEHIND_WINDOWS:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->pause()V

    :cond_1
    return-void
.end method

.method public removeNotifications()V
    .locals 1

    invoke-static {}, Lcom/dchoc/idead/notifications/LocalNotificationManager;->removeAll()V

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mSceneNotificationsCreated:Z

    return-void
.end method

.method public resumeGame()V
    .locals 2

    const/4 v1, 0x5

    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->oneTime:Z

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->removeNotifications()V

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->setCreateNewSession()V

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-eq v0, v1, :cond_1

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/iphonewrappers/iWrapper;->stopMusic()V

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->lockScreenInterrupt:Z

    if-nez v0, :cond_0

    const v0, 0x7f040030

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    :cond_0
    :goto_0
    return-void

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-ne v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/iphonewrappers/MovieWrapper;->resumeMovie()V

    goto :goto_0
.end method

.method public returnHome()V
    .locals 10

    const/16 v9, 0x12

    const/4 v3, 0x1

    const/16 v8, 0x18

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelName(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->hostAdvertiseChannel()V

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    move-object v6, v0

    check-cast v6, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {v6}, Lcom/dchoc/windows/WindowSocial;->removeAllNeighbors()V

    invoke-virtual {v6}, Lcom/dchoc/windows/WindowSocial;->removeAcceptNeighborItems()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getNeighboursNames()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    const-string v1, "DEMO.AllJoynService"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "GameEngine$returnHome()"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "GameEngine$returnHome() while (iter.hasNext())"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {}, Lcom/dchoc/DCiDead;->getNeighboursNames()Ljava/util/HashMap;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/AlljoynBridge;->setAddNeighbourToHUD(Z)V

    const-string v0, "DEMO.AllJoynService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "GameEngine$returnHome() while (iter.hasNext()) dcgid "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " name "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "DEMO.AllJoynService"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "GameEngine$returnHome() adding "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Lcom/dchoc/idead/player/NeighborProfile;

    const/16 v4, 0x786

    move v5, v3

    invoke-direct/range {v0 .. v5}, Lcom/dchoc/idead/player/NeighborProfile;-><init>(Ljava/lang/String;Ljava/lang/String;IIZ)V

    invoke-virtual {v6, v0}, Lcom/dchoc/windows/WindowSocial;->addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x5

    invoke-static {v0}, Lcom/dchoc/idead/missions/MissionManager;->getMission(I)Lcom/dchoc/idead/missions/Mission;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->isCompleted()Z

    move-result v1

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lcom/dchoc/idead/missions/Mission;->getState()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_3

    :cond_2
    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->getRobsPlace()Lcom/dchoc/idead/places/RobsPlace;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-static {v9}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowSocial;

    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->getRobsPlace()Lcom/dchoc/idead/places/RobsPlace;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/idead/places/RobsPlace;->getNeighborProfile()Lcom/dchoc/idead/player/NeighborProfile;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/windows/WindowSocial;->addNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    :cond_3
    invoke-virtual {p0}, Lcom/dchoc/idead/GameEngine;->setGetAccountInformation()V

    invoke-static {v8}, Lcom/dchoc/hud/WindowManager;->isWindowOpened(I)Z

    move-result v0

    if-nez v0, :cond_4

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    :cond_4
    invoke-static {v8}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowTraveling;

    invoke-virtual {v0}, Lcom/dchoc/windows/WindowTraveling;->setReturnHome()V

    invoke-static {v8}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    return-void
.end method

.method public saveGameStateBackup()V
    .locals 3

    const/4 v2, 0x1

    const/4 v1, 0x0

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->savingInProgress:Z

    if-nez v0, :cond_0

    iput-boolean v2, p0, Lcom/dchoc/idead/GameEngine;->savingInProgress:Z

    invoke-direct {p0, v1, v2}, Lcom/dchoc/idead/GameEngine;->saveGameStateCommon(ZI)V

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->savingInProgress:Z

    :cond_0
    return-void
.end method

.method public setCreateNewSession()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSessionServlet:Lcom/dchoc/idead/servlets/CreateNewSession;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/CreateNewSession;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mCreateNewSession:Z

    :cond_0
    return-void
.end method

.method public setGetAccountInformation()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformationServlet:Lcom/dchoc/idead/servlets/GetAccountInformation;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetAccountInformation;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mGetAccountInformation:Z

    :cond_0
    return-void
.end method

.method public setGetTimers()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mGetTimersServlet:Lcom/dchoc/idead/servlets/GetTimers;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/GetTimers;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mGetTimers:Z

    :cond_0
    return-void
.end method

.method public setLoadAfterPause()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/idead/GameEngine;->smLoadAfterPause:Z

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    sput v0, Lcom/dchoc/idead/GameEngine;->currentState:I

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    iput v1, p0, Lcom/dchoc/idead/GameEngine;->mLoadingStep:I

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    invoke-virtual {p0, v0}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    return-void
.end method

.method public setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/GameEngine;->mNeighbor:Lcom/dchoc/idead/player/NeighborProfile;

    return-void
.end method

.method public setSaveGameState(ZZ)V
    .locals 2

    const/4 v1, 0x1

    iget-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->savingInProgress:Z

    if-nez v0, :cond_0

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->savingInProgress:Z

    if-eqz p1, :cond_1

    invoke-direct {p0, p2}, Lcom/dchoc/idead/GameEngine;->saveGameState(Z)V

    :goto_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->savingInProgress:Z

    :cond_0
    return-void

    :cond_1
    invoke-static {v1}, Lcom/dchoc/DCiDead;->setActivityState(I)V

    iput-boolean v1, p0, Lcom/dchoc/idead/GameEngine;->mSaveGameState:Z

    goto :goto_0
.end method

.method public setSessionID(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/dchoc/idead/GameEngine;->mSessionID:Ljava/lang/String;

    return-void
.end method

.method public setSetOption()V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mSetOptionServlet:Lcom/dchoc/idead/servlets/SetOption;

    invoke-virtual {v0}, Lcom/dchoc/idead/servlets/SetOption;->isWaitingForResponse()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/idead/GameEngine;->mSetOption:Z

    :cond_0
    return-void
.end method

.method public touchEventOccurred([[I[I)V
    .locals 7

    const/16 v6, 0xa

    const/4 v0, 0x1

    const/4 v1, 0x0

    sget-boolean v2, Lcom/dchoc/toolkit/Toolkit;->lockScreenInterrupt:Z

    if-eqz v2, :cond_0

    sput-boolean v1, Lcom/dchoc/toolkit/Toolkit;->lockScreenInterrupt:Z

    const v2, 0x7f040030

    invoke-static {v2}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    :cond_0
    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/16 v3, 0x8

    if-ne v2, v3, :cond_1

    if-eqz p1, :cond_1

    aget-object v2, p1, v1

    if-eqz v2, :cond_1

    aget-object v2, p1, v1

    aget v2, v2, v1

    aget-object v3, p1, v1

    aget v3, v3, v0

    aget-object v4, p1, v1

    const/4 v5, 0x2

    aget v4, v4, v5

    if-ne v4, v0, :cond_1

    iget v4, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkX:I

    if-lt v2, v4, :cond_4

    iget v4, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkX:I

    iget v5, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkWidth:I

    add-int/2addr v4, v5

    if-gt v2, v4, :cond_4

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkY:I

    if-lt v3, v2, :cond_4

    iget v2, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkY:I

    iget v4, p0, Lcom/dchoc/idead/GameEngine;->mLoadErrorButtonOkHeight:I

    add-int/2addr v2, v4

    if-gt v3, v2, :cond_4

    :goto_0
    if-eqz v0, :cond_1

    invoke-virtual {p0, v6}, Lcom/dchoc/idead/GameEngine;->changeState(I)V

    :cond_1
    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    if-eq v0, v6, :cond_2

    iget v0, p0, Lcom/dchoc/idead/GameEngine;->mState:I

    const/16 v1, 0xb

    if-ne v0, v1, :cond_3

    :cond_2
    :goto_1
    return-void

    :cond_3
    iget-object v0, p0, Lcom/dchoc/idead/GameEngine;->mTouchManager:Lcom/dchoc/idead/touch/TouchManager;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/touch/TouchManager;->touchEventOccurred([[I[I)V

    goto :goto_1

    :cond_4
    move v0, v1

    goto :goto_0
.end method

.method public visitNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V
    .locals 4

    const/16 v3, 0x18

    const-string v0, "Neighbours"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "GameEngine$visitNeighbor direction Travelling to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'s place with dcgid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Travelling to "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "\'s place with dcgid "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getUsername()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getProfile()Lcom/dchoc/idead/player/Profile;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/player/Profile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Lcom/dchoc/idead/player/NeighborProfile;->getUserID()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/AlljoynBridge;->hostSetChannelName(Ljava/lang/String;)V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->hostAdvertiseChannel()V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->isWindowOpened(I)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/hud/WindowManager;->closeWindow()V

    :cond_0
    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->getWindow(I)Lcom/dchoc/windows/Window;

    move-result-object v0

    check-cast v0, Lcom/dchoc/windows/WindowTraveling;

    invoke-virtual {v0, p1}, Lcom/dchoc/windows/WindowTraveling;->setNeighbor(Lcom/dchoc/idead/player/NeighborProfile;)V

    invoke-static {v3}, Lcom/dchoc/hud/WindowManager;->openWindow(I)V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->killConnection()V

    return-void
.end method
