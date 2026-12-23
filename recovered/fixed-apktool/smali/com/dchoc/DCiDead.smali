.class public Lcom/dchoc/DCiDead;
.super Lcom/dchoc/toolkit/DChocMIDlet;

# interfaces
.implements Lcom/dchoc/idead/ApplicationControl;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dchoc/DCiDead$26;,
        Lcom/dchoc/DCiDead$FriendCodeHandler;,
        Lcom/dchoc/DCiDead$AlljoynHandler;,
        Lcom/dchoc/DCiDead$NewPlayer;,
        Lcom/dchoc/DCiDead$CheckPendingStatus;,
        Lcom/dchoc/DCiDead$NetworkHandler;,
        Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;,
        Lcom/dchoc/DCiDead$LooperThread;,
        Lcom/dchoc/DCiDead$FortumoHandler;,
        Lcom/dchoc/DCiDead$PaymentHandler;
    }
.end annotation


# static fields
.field private static final ACTIVITY_FADE_TIME:I = 0xc8

.field private static final ACTIVITY_MIN_TIME:I = 0x3e8

.field public static final ACTIVITY_STATE_LOADING:I = 0x0

.field public static final ACTIVITY_STATE_NONE:I = -0x1

.field public static final ACTIVITY_STATE_SAVING:I = 0x1

.field private static final ACTIVITY_TRANSITION_IN:I = 0x0

.field private static final ACTIVITY_TRANSITION_NONE:I = -0x1

.field private static final ACTIVITY_TRANSITION_OUT:I = 0x1

.field public static final ALLJOYN_DIALOG_NONE:I = -0x1

.field public static final ALLJOYN_DIALOG_OTHER_PLAYER_DECLINED_DIALOG:I = 0x4

.field public static final ALLJOYN_DIALOG_PLAYER_LIST:I = 0x1

.field public static final ALLJOYN_DIALOG_REQUEST_CONFIMATION:I = 0x2

.field public static final ALLJOYN_DIALOG_WAITING_FOR_OTHER_DEVICES:I = 0x0

.field public static final ALLJOYN_DIALOG_WAITING_FOR_OTHER_PLAYER_RESPONSE:I = 0x3

.field private static final ALLJOYN_IDS:Ljava/lang/String; = "ALLJOYN_IDS"

.field private static final ALLJOYN_USER_NAMES:Ljava/lang/String; = "ALLJOYN_USER_NAMES"

.field public static final APPID:Ljava/lang/String; = "90"

.field static final BOKU_PANEL_ID:I = 0x4d2

.field public static CURRENT_VERSION:Ljava/lang/String; = null

.field private static final DEBUG_GOOGLE_IN_APP:Z = true

.field private static final DEBUG_LOADING:Z = false

.field public static final DEBUG_SAVE_RESTORE_BUTTON_HEIGHT:I = 0x32

.field public static final DEBUG_SAVE_RESTORE_BUTTON_WIDTH:I = 0xfa

.field public static final DEBUG_SAVE_RESTORE_STATE_DISABLED:I = 0x0

.field public static final DEBUG_SAVE_RESTORE_STATE_RESTORE:I = 0x1

.field public static final DEBUG_SAVE_RESTORE_STATE_RESTORING:I = 0x2

.field public static final DEBUG_SAVE_RESTORE_STATE_SAVE:I = 0x3

.field public static final DEBUG_SAVE_RESTORE_STATE_SAVE_DONE:I = 0x4

.field public static final DEBUG_SAVE_RESTORE_STRING_RESTORE:Ljava/lang/String; = "Restore"

.field public static final DEBUG_SAVE_RESTORE_STRING_RESTORING:Ljava/lang/String; = "Restoring..."

.field public static final DEBUG_SAVE_RESTORE_STRING_SAVE:Ljava/lang/String; = "Save"

.field public static final DEBUG_SAVE_RESTORE_STRING_SAVE_DONE:Ljava/lang/String; = "Saved/Save Again?"

.field public static FATAL_ERROR_CODE_HOME_LOAD_EXCEPTION:I = 0x0

.field public static FATAL_ERROR_CODE_HOME_SCENE_CORRUPTION_DETECTED:I = 0x0

.field public static FATAL_ERROR_CODE_NONE:I = 0x0

.field public static final FONTS_COUNT:I = 0x7

.field public static final FONT_BIG_BROWN:I = 0x4

.field public static final FONT_BROWN_BUTTON:I = 0x0

.field public static final FONT_GREEN_BUTTON:I = 0x1

.field public static final FONT_HEADER:I = 0x2

.field public static final FONT_HEADER_2:I = 0x5

.field public static final FONT_LIGHT_BROWN:I = 0x3

.field public static final FONT_OBJECTIVES:I = 0x6

.field public static final FORTUMO_CASH_IN_APP_SECRET:Ljava/lang/String; = "44b5d2413cd678ffaf3476a14d33b7f2"

.field public static final FORTUMO_CASH_SERVICE_ID:Ljava/lang/String; = "7bfb829321561b1e6a0a584da2cfd770"

.field public static final FORTUMO_COIN_IN_APP_SECRET:Ljava/lang/String; = "acf96c2b9c1b39150b40239f21bda395"

.field public static final FORTUMO_COIN_SERVICE_ID:Ljava/lang/String; = "0d4f8222bce830c6871c32aa5b7b17af"

.field private static final FORTUMO_PAYMENT_REQUEST:I = 0x181cd

.field private static final GAL_INITIATE_PAYMENT:I = 0x2f4c5

.field private static final GAL_PAYMENT_REQUEST:I = 0x51150

.field public static final HANDLE_REMOVE_OTHER_PLAYER_DECLINED_DIALOG:I = 0x9

.field public static final HANDLE_REMOVE_PLAYER_LIST:I = 0x1

.field public static final HANDLE_REMOVE_REQUEST_CONFIRMATION_DIALOG:I = 0x7

.field public static final HANDLE_REMOVE_WAITING_FOR_OTHER_PLAYERS_DIALOG:I = 0x3

.field public static final HANDLE_REMOVE_WAITING_FOR_OTHER_USER_RESPONSE:I = 0x5

.field public static final HANDLE_SHOW_OTHER_PLAYER_DECLINED_DIALOG:I = 0x8

.field public static final HANDLE_SHOW_PLAYER_LIST:I = 0x0

.field public static final HANDLE_SHOW_REQUEST_CONFIRMATION_DIALOG:I = 0x6

.field public static final HANDLE_SHOW_WAITING_FOR_OTHER_PLAYERS_DIALOG:I = 0x2

.field public static final HANDLE_SHOW_WAITING_FOR_OTHER_USER_RESPONSE:I = 0x4

.field public static HVGA:Z = true

.field private static final MULTIPLAYER_TUTORIAL_COMPLETED:Ljava/lang/String; = "MULTIPLAYER_TUTORIAL_COMPLETED"

.field public static final PAYPAL_BASE_ACTIVITY_CODE:I = 0x186a0

.field public static final PLATFORM_ID:Ljava/lang/String; = "3"

.field public static final PREFS_NAME:Ljava/lang/String; = "saved_message_ids"

.field public static final PREFS_NAME_GAME_STATES:Ljava/lang/String; = "game_states_prefs"

.field static final PRODUCT_ID_NONE:I = -0x1

.field public static final PROGRESS_DIALOG_MSG_CODE_PERCENT_LOWER_BOUND:I = 0xc8

.field public static final PROGRESS_DIALOG_MSG_CODE_PERCENT_UPPER_BOUND:I = 0x12c

.field public static final PROGRESS_DIALOG_MSG_CODE_REVERT_TO_LOADING_SPINNER:I = 0x12d

.field public static final PROGRESS_DIALOG_MSG_CODE_SHOW:I = 0x1

.field public static final PROGRESS_DIALOG_MSG_CODE_SHUTDOWN:I = 0x0

.field public static final PROGRESS_DIALOG_MSG_CODE_SWITCH_TO_HD_ASSETS:I = 0xc7

.field public static final SHOW_NEIGHBOUR_HELP:I = 0x2

.field public static final SHOW_NEIGHBOUR_SEND_GIFT:I = 0x3

.field public static final SHOW_NEIGHBOUR_VISIT:I = 0x4

.field public static final SHOW_NEW_NEIGHBOUR:I = 0x1

.field public static final SHOW_REQUEST_NAME:I = 0x0

.field public static final SPAWN_COUNTER:Ljava/lang/String; = "SPAWN_COUNTER"

.field public static final TAG:Ljava/lang/String; = "DCiDead"

.field private static final TRANSPERA_REQUEST_CODE:I = 0xbeef

.field protected static final USD:Ljava/lang/String; = "USD"

.field public static USE_FLURRY_ANALYTICS:Z = false

.field public static USE_GOOGLE_ANALYTICS:Z = false

.field public static WSVGA:Z = false

.field public static WVGA:Z = false

.field public static aMBInstance:Lcom/dchoc/amagicbox/AMagicBox; = null

.field private static appID:Ljava/lang/String; = null

.field public static applicationLaunched:Z = false

.field public static disableInnerActiveAdsOnPayment:Z = false

.field public static flurryAdsHandler:Landroid/os/Handler; = null

.field public static flurryAdsRunnable:Ljava/lang/Runnable; = null

.field public static fortumoLabelString:Ljava/lang/String; = null

.field public static googleSetupSuccessful:Z = false

.field public static isFortumoPayment:Z = false

.field public static isFortumoPaymentPending:Z = false

.field public static isLoadingComplete:Z = false

.field public static isMarketBillingSupported:Z = false

.field private static isTransperaAdLaunched:Z = false

.field private static mAlljoynHandler:Lcom/dchoc/DCiDead$AlljoynHandler; = null

.field public static mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter; = null

.field public static mBillingService:Lcom/dchoc/BillingService; = null

.field static mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener; = null

.field private static mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor; = null

.field private static mDChocLogo:Lcom/dchoc/spriteobject/SpriteObject; = null

.field public static mForceLoadingCounter:I = 0x0

.field public static mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler; = null

.field public static mGiftID:J = 0x0L

.field public static mGoogleHandler:Lcom/dchoc/Utils/IabHelper; = null

.field static mGotInventoryListener:Lcom/dchoc/Utils/IabHelper$QueryInventoryFinishedListener; = null

.field private static mInitialFlowLoadingPercentage:I = 0x0

.field public static mIsItemPurchased:Z = false

.field public static mLoading:Z = false

.field private static mName:Ljava/lang/String; = null

.field private static mNeighboursNames:Ljava/util/HashMap; = null

.field private static mNewPlayer:Lcom/dchoc/DCiDead$NewPlayer; = null

.field private static mProductIdToBuy:I = 0x0

.field static mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener; = null

.field public static mbShowUpdatesPopUp:Z = false

.field private static networkHandler:Lcom/dchoc/DCiDead$NetworkHandler; = null

.field private static paymentHandler:Lcom/dchoc/DCiDead$PaymentHandler; = null

.field public static progressHandler:Landroid/os/Handler; = null

.field public static purchaseInfo:Lcom/dchoc/PurchaseObject; = null

.field public static rateAppHandler:Landroid/os/Handler; = null

.field public static rateAppRunnable:Ljava/lang/Runnable; = null

.field public static remindLaterClicked:Z = false

.field private static server:I = 0x0

.field public static setUserCookie:Z = false

.field private static smActivityGlow:Lcom/dchoc/spriteobject/SpriteObject; = null

.field private static smActivityState:I = 0x0

.field private static smActivityStopped:Z = false

.field public static smActivityTexts:[Ljava/lang/String; = null

.field private static smActivityTimer:I = 0x0

.field private static smActivityTransition:I = 0x0

.field public static smAndroidPleaseWaitDialog:Landroid/app/ProgressDialog; = null

.field private static smDebugLoadingFrameCounter:I = 0x0

.field public static smDebugSaveRestore_buttonX:I = 0x0

.field public static smDebugSaveRestore_buttonY:I = 0x0

.field public static smDebugSaveRestore_state:I = 0x0

.field public static smDisableDrawing:Z = false

.field private static smEvents:[[I = null

.field private static smExceptionText:Ljava/lang/String; = null

.field private static smFatalErrorCode:I = 0x0

.field public static smFonts:[Lcom/dchoc/imagefont/ImageFont; = null

.field private static smGestures:[I = null

.field private static smImmediateExitOnBackOrPause:Z = false

.field public static smInitialLoading:Z = false

.field private static smLoadingBar:Lcom/dchoc/spriteobject/SpriteObject; = null

.field private static smLoadingBarH:I = 0x0

.field private static smLoadingBarTagLine:[Ljava/lang/String; = null

.field private static smLoadingBarTexturePackId:I = 0x0

.field private static smLoadingBarY:I = 0x0

.field public static smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject; = null

.field private static smLoadingScreenTexturePackId:I = 0x0

.field private static smParams1:[Ljava/lang/String; = null

.field private static smParams2:[Ljava/lang/String; = null

.field private static smPayPalInitializationFailed:Z = false

.field public static smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject; = null

.field public static smProgressDialog:Landroid/app/ProgressDialog; = null

.field private static smProgressDialogHDAssetsLoadingStr:Ljava/lang/String; = null

.field private static smProgressDialogLoadingStr:Ljava/lang/String; = null

.field public static smProgressDialogShown:Z = true

.field private static smProgressDialogSkipButtonStr:Ljava/lang/String;

.field public static smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

.field private static smResumeScreen:Lcom/dchoc/spriteobject/SpriteObject;

.field public static spawnCounter:I

.field private static splitHandler:Lcom/dchoc/DCiDead$FortumoHandler;

.field public static wentToRateApp:Z


# instance fields
.field public aLooperThread:Lcom/dchoc/DCiDead$LooperThread;

.field alertHandler:Landroid/os/Handler;

.field alertRunnable:Ljava/lang/Runnable;

.field private currentDialogId:I

.field private j2abThread:Ljava/lang/Thread;

.field private j2abTkHandler:Landroid/os/Handler;

.field private lock:Ljava/lang/Object;

.field public mFortumoPaymentManager:Lcom/dchoc/FortumoPaymentManager;

.field private mGameFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

.field public mGoogleInAppPurchaseObserver:Lcom/dchoc/DCiDead$GoogleInAppPurchaseObserver;

.field public mHandler:Landroid/os/Handler;

.field private mInitialized:Z

.field public mLinkedList:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private mLoadingCounter:I

.field private mMaxLoadingCount:I

.field private mNextFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

.field private mResolution:Z

.field public paymentMessageIds:Landroid/content/SharedPreferences;

.field public progressRunnable:Ljava/lang/Runnable;

.field public tracker:Lcom/google/android/apps/analytics/GoogleAnalyticsTracker;


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v5, 0x4

    const/4 v4, 0x2

    const/4 v1, -0x1

    const/4 v3, 0x1

    const/4 v2, 0x0

    sput-boolean v2, Lcom/dchoc/DCiDead;->HVGA:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->WVGA:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->WSVGA:Z

    new-array v0, v3, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/DCiDead;->smParams1:[Ljava/lang/String;

    new-array v0, v4, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/DCiDead;->smParams2:[Ljava/lang/String;

    sput-boolean v2, Lcom/dchoc/DCiDead;->googleSetupSuccessful:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->disableInnerActiveAdsOnPayment:Z

    sput v1, Lcom/dchoc/DCiDead;->mProductIdToBuy:I

    sput-boolean v2, Lcom/dchoc/DCiDead;->mbShowUpdatesPopUp:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->isTransperaAdLaunched:Z

    sput-boolean v3, Lcom/dchoc/DCiDead;->USE_GOOGLE_ANALYTICS:Z

    sput-boolean v3, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    const-string v0, "1.0.0"

    sput-object v0, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;

    sput-boolean v2, Lcom/dchoc/DCiDead;->applicationLaunched:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->setUserCookie:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->mIsItemPurchased:Z

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->flurryAdsHandler:Landroid/os/Handler;

    new-instance v0, Lcom/dchoc/DCiDead$1;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$1;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->flurryAdsRunnable:Ljava/lang/Runnable;

    sput-boolean v2, Lcom/dchoc/DCiDead;->remindLaterClicked:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->wentToRateApp:Z

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->rateAppHandler:Landroid/os/Handler;

    new-instance v0, Lcom/dchoc/DCiDead$2;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$2;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->rateAppRunnable:Ljava/lang/Runnable;

    sput v1, Lcom/dchoc/DCiDead;->smActivityState:I

    sput v1, Lcom/dchoc/DCiDead;->smActivityTransition:I

    sput-boolean v2, Lcom/dchoc/DCiDead;->smActivityStopped:Z

    sput v2, Lcom/dchoc/DCiDead;->smDebugSaveRestore_state:I

    sput v2, Lcom/dchoc/DCiDead;->smDebugLoadingFrameCounter:I

    sput-boolean v2, Lcom/dchoc/DCiDead;->smProgressDialogShown:Z

    new-instance v0, Ljava/lang/String;

    const-string v1, "Loading Grrr... Please wait."

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressDialogLoadingStr:Ljava/lang/String;

    new-instance v0, Ljava/lang/String;

    const-string v1, "Downloading HD assets... Please wait."

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressDialogHDAssetsLoadingStr:Ljava/lang/String;

    new-instance v0, Ljava/lang/String;

    const-string v1, "Skip"

    invoke-direct {v0, v1}, Ljava/lang/String;-><init>(Ljava/lang/String;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressDialogSkipButtonStr:Ljava/lang/String;

    new-instance v0, Lcom/dchoc/DCiDead$6;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$6;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->progressHandler:Landroid/os/Handler;

    filled-new-array {v3, v5}, [I

    move-result-object v0

    sget-object v1, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    invoke-static {v1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[I

    sput-object v0, Lcom/dchoc/DCiDead;->smEvents:[[I

    new-array v0, v5, [I

    sput-object v0, Lcom/dchoc/DCiDead;->smGestures:[I

    new-instance v0, Lcom/dchoc/DCiDead$PaymentHandler;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$PaymentHandler;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->paymentHandler:Lcom/dchoc/DCiDead$PaymentHandler;

    new-instance v0, Lcom/dchoc/DCiDead$NetworkHandler;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$NetworkHandler;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->networkHandler:Lcom/dchoc/DCiDead$NetworkHandler;

    new-instance v0, Lcom/dchoc/DCiDead$9;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$9;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mPurchaseFinishedListener:Lcom/dchoc/Utils/IabHelper$OnIabPurchaseFinishedListener;

    new-instance v0, Lcom/dchoc/DCiDead$10;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$10;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mConsumeFinishedListener:Lcom/dchoc/Utils/IabHelper$OnConsumeFinishedListener;

    new-instance v0, Lcom/dchoc/DCiDead$11;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$11;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mGotInventoryListener:Lcom/dchoc/Utils/IabHelper$QueryInventoryFinishedListener;

    sput v2, Lcom/dchoc/DCiDead;->server:I

    const-string v0, "APP-80W284485P519543T"

    sput-object v0, Lcom/dchoc/DCiDead;->appID:Ljava/lang/String;

    sput-boolean v2, Lcom/dchoc/DCiDead;->smPayPalInitializationFailed:Z

    new-instance v0, Lcom/dchoc/DCiDead$FortumoHandler;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$FortumoHandler;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->splitHandler:Lcom/dchoc/DCiDead$FortumoHandler;

    sput-boolean v2, Lcom/dchoc/DCiDead;->isFortumoPayment:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->isFortumoPaymentPending:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->isLoadingComplete:Z

    new-instance v0, Lcom/dchoc/DCiDead$NewPlayer;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$NewPlayer;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mNewPlayer:Lcom/dchoc/DCiDead$NewPlayer;

    new-instance v0, Lcom/dchoc/DCiDead$AlljoynHandler;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$AlljoynHandler;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mAlljoynHandler:Lcom/dchoc/DCiDead$AlljoynHandler;

    const-wide/32 v0, 0x989680

    sput-wide v0, Lcom/dchoc/DCiDead;->mGiftID:J

    const-string v0, ""

    sput-object v0, Lcom/dchoc/DCiDead;->mName:Ljava/lang/String;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mNeighboursNames:Ljava/util/HashMap;

    sput v2, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_NONE:I

    sput v3, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_HOME_LOAD_EXCEPTION:I

    sput v4, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_HOME_SCENE_CORRUPTION_DETECTED:I

    sget v0, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_NONE:I

    sput v0, Lcom/dchoc/DCiDead;->smFatalErrorCode:I

    sput-boolean v2, Lcom/dchoc/DCiDead;->smImmediateExitOnBackOrPause:Z

    new-instance v0, Lcom/dchoc/DCiDead$FriendCodeHandler;

    invoke-direct {v0}, Lcom/dchoc/DCiDead$FriendCodeHandler;-><init>()V

    sput-object v0, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    sput v2, Lcom/dchoc/DCiDead;->spawnCounter:I

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Lcom/dchoc/toolkit/DChocMIDlet;-><init>()V

    new-instance v0, Lcom/dchoc/DCiDead$7;

    invoke-direct {v0, p0}, Lcom/dchoc/DCiDead$7;-><init>(Lcom/dchoc/DCiDead;)V

    iput-object v0, p0, Lcom/dchoc/DCiDead;->progressRunnable:Ljava/lang/Runnable;

    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/dchoc/DCiDead;->alertHandler:Landroid/os/Handler;

    new-instance v0, Lcom/dchoc/DCiDead$8;

    invoke-direct {v0, p0}, Lcom/dchoc/DCiDead$8;-><init>(Lcom/dchoc/DCiDead;)V

    iput-object v0, p0, Lcom/dchoc/DCiDead;->alertRunnable:Ljava/lang/Runnable;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/dchoc/DCiDead;->lock:Ljava/lang/Object;

    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/DCiDead;->currentDialogId:I

    return-void
.end method

.method static synthetic access$000(Lcom/dchoc/DCiDead;)V
    .locals 0

    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initLibrary()V

    return-void
.end method

.method static synthetic access$100()V
    .locals 0

    invoke-static {}, Lcom/dchoc/DCiDead;->progressDialogSpawnSpinner()V

    return-void
.end method

.method static synthetic access$1000()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->mName:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$1002(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    sput-object p0, Lcom/dchoc/DCiDead;->mName:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$1200()V
    .locals 0

    invoke-static {}, Lcom/dchoc/DCiDead;->saveUserName()V

    return-void
.end method

.method static synthetic access$200(I)V
    .locals 0

    invoke-static {p0}, Lcom/dchoc/DCiDead;->progressDialogShowPercentage(I)V

    return-void
.end method

.method static synthetic access$300()V
    .locals 0

    invoke-static {}, Lcom/dchoc/DCiDead;->progressDialogSpawnHDAssets()V

    return-void
.end method

.method static synthetic access$400()V
    .locals 0

    invoke-static {}, Lcom/dchoc/DCiDead;->progressDialogShow()V

    return-void
.end method

.method static synthetic access$500()V
    .locals 0

    invoke-static {}, Lcom/dchoc/DCiDead;->progressDialogShutdown()V

    return-void
.end method

.method static synthetic access$600()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialogLoadingStr:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$802(Lcom/dchoc/DCiDead;I)I
    .locals 0

    iput p1, p0, Lcom/dchoc/DCiDead;->currentDialogId:I

    return p1
.end method

.method static synthetic access$900(Lcom/dchoc/DCiDead;)Ljava/lang/Object;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead;->lock:Ljava/lang/Object;

    return-object v0
.end method

.method private static debugSaveRestore_doDraw()V
    .locals 6

    const/16 v5, 0xfa

    const/16 v4, 0x32

    const/4 v2, 0x0

    sget v0, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonX:I

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, -0x7d

    sput v0, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonX:I

    const/16 v0, 0xa

    sput v0, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonY:I

    const-string v0, "RMS_MISSIONS_DBG_BACKUP"

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    sput v0, Lcom/dchoc/DCiDead;->smDebugSaveRestore_state:I

    :cond_0
    const/4 v0, 0x0

    sget v1, Lcom/dchoc/DCiDead;->smDebugSaveRestore_state:I

    packed-switch v1, :pswitch_data_0

    :goto_0
    sget v1, Lcom/dchoc/DCiDead;->smDebugSaveRestore_state:I

    packed-switch v1, :pswitch_data_1

    move v1, v2

    :goto_1
    if-eqz v0, :cond_1

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorARGB(I)V

    sget v1, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonX:I

    sget v3, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonY:I

    invoke-static {v1, v3, v5, v4}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const v1, 0xffffff

    invoke-static {v1}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    sget v1, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonX:I

    sget v3, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonY:I

    invoke-static {v1, v3, v5, v4}, Lcom/dchoc/opengl/OGL;->drawRect(IIII)V

    invoke-static {v2}, Lcom/dchoc/DCiDead;->getFont(I)Lcom/dchoc/imagefont/ImageFont;

    move-result-object v1

    sget v2, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonX:I

    add-int/lit8 v2, v2, 0x7d

    sget v3, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonY:I

    add-int/lit8 v3, v3, 0xa

    const/16 v4, 0x11

    invoke-virtual {v1, v0, v2, v3, v4}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    :cond_1
    return-void

    :pswitch_0
    const-string v0, "Restore"

    goto :goto_0

    :pswitch_1
    const-string v0, "Restoring..."

    goto :goto_0

    :pswitch_2
    const-string v0, "Save"

    goto :goto_0

    :pswitch_3
    const-string v0, "Saved/Save Again?"

    goto :goto_0

    :pswitch_4
    const v1, -0x33ffff01    # -3.3555452E7f

    goto :goto_1

    :pswitch_5
    const v1, -0x33ff0100    # -3.381555E7f

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x1
        :pswitch_4
        :pswitch_4
        :pswitch_5
        :pswitch_5
    .end packed-switch
.end method

.method public static debugSaveRestore_pointInRect(IIIIII)Z
    .locals 1

    if-lt p1, p3, :cond_0

    add-int v0, p3, p5

    if-gt p1, v0, :cond_0

    if-lt p0, p2, :cond_0

    add-int v0, p2, p4

    if-gt p0, v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static debugSaveRestore_pointerEventOccurred(III)V
    .locals 6

    sget v2, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonX:I

    sget v3, Lcom/dchoc/DCiDead;->smDebugSaveRestore_buttonY:I

    const/16 v4, 0xfa

    const/16 v5, 0x32

    move v0, p0

    move v1, p1

    invoke-static/range {v0 .. v5}, Lcom/dchoc/DCiDead;->debugSaveRestore_pointInRect(IIIIII)Z

    move-result v0

    if-eqz v0, :cond_0

    sget v0, Lcom/dchoc/DCiDead;->smDebugSaveRestore_state:I

    packed-switch v0, :pswitch_data_0

    :cond_0
    :goto_0
    :pswitch_0
    return-void

    :pswitch_1
    const/4 v0, 0x2

    sput v0, Lcom/dchoc/DCiDead;->smDebugSaveRestore_state:I

    goto :goto_0

    :pswitch_2
    const/4 v0, 0x4

    sput v0, Lcom/dchoc/DCiDead;->smDebugSaveRestore_state:I

    invoke-static {}, Lcom/dchoc/idead/Game;->getInstance()Lcom/dchoc/idead/Game;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->getGameEngine()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->saveGameStateBackup()V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_1
        :pswitch_0
        :pswitch_2
        :pswitch_2
    .end packed-switch
.end method

.method public static didFatalErrorOccur()Z
    .locals 2

    sget v0, Lcom/dchoc/DCiDead;->smFatalErrorCode:I

    sget v1, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_NONE:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static didFatalHomeSceneCorruptionOccur()Z
    .locals 2

    sget v0, Lcom/dchoc/DCiDead;->smFatalErrorCode:I

    sget v1, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_HOME_LOAD_EXCEPTION:I

    if-eq v0, v1, :cond_0

    sget v0, Lcom/dchoc/DCiDead;->smFatalErrorCode:I

    sget v1, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_HOME_SCENE_CORRUPTION_DETECTED:I

    if-ne v0, v1, :cond_1

    :cond_0
    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_1
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static drawActivityAnim()V
    .locals 8

    const/4 v3, -0x1

    const/high16 v4, 0x43480000    # 200.0f

    const/4 v0, 0x0

    const/4 v7, 0x0

    const/high16 v1, 0x3f800000    # 1.0f

    sget v2, Lcom/dchoc/DCiDead;->smActivityState:I

    if-ne v2, v3, :cond_0

    sget v2, Lcom/dchoc/DCiDead;->smActivityTransition:I

    if-eq v2, v3, :cond_1

    :cond_0
    sget v2, Lcom/dchoc/DCiDead;->smActivityTransition:I

    if-nez v2, :cond_2

    sget v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    div-float/2addr v2, v4

    :goto_0
    cmpg-float v3, v2, v0

    if-gez v3, :cond_3

    :goto_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    shr-int/lit8 v1, v1, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v2

    shr-int/lit8 v2, v2, 0x1

    sget-object v3, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v4, 0x2

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v3

    shr-int/lit8 v4, v3, 0x1

    sub-int v4, v2, v4

    shl-int/lit8 v3, v3, 0x2

    invoke-static {}, Lcom/dchoc/opengl/OGL;->pushParameters()Lcom/dchoc/opengl/OGLParameters;

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v5, v0

    invoke-static {v5}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    invoke-static {v7}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    shr-int/lit8 v5, v3, 0x1

    sub-int v5, v2, v5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    invoke-static {v7, v5, v6, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setAlpha(F)V

    shr-int/lit8 v0, v3, 0x1

    sub-int v0, v2, v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v5

    const/4 v6, 0x3

    invoke-static {v7, v0, v5, v6}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    shr-int/lit8 v0, v3, 0x1

    add-int/2addr v0, v2

    add-int/lit8 v0, v0, -0x3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    const/4 v3, 0x3

    invoke-static {v7, v0, v2, v3}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    sget-object v0, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x2

    aget-object v0, v0, v2

    sget-object v2, Lcom/dchoc/DCiDead;->smActivityTexts:[Ljava/lang/String;

    sget v3, Lcom/dchoc/DCiDead;->smActivityState:I

    aget-object v2, v2, v3

    const/16 v3, 0x11

    invoke-virtual {v0, v2, v1, v4, v3}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->popParameters()V

    :cond_1
    return-void

    :cond_2
    sget v2, Lcom/dchoc/DCiDead;->smActivityTransition:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_5

    sget v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    rsub-int v2, v2, 0xc8

    int-to-float v2, v2

    mul-float/2addr v2, v1

    div-float/2addr v2, v4

    goto :goto_0

    :cond_3
    cmpl-float v0, v2, v1

    if-lez v0, :cond_4

    move v0, v1

    goto :goto_1

    :cond_4
    move v0, v2

    goto :goto_1

    :cond_5
    move v2, v1

    goto :goto_0
.end method

.method public static drawLoadingScreen(I)V
    .locals 14

    const/4 v13, 0x2

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v4

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipX()I

    move-result v5

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipY()I

    move-result v6

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipWidth()I

    move-result v7

    invoke-static {}, Lcom/dchoc/opengl/OGL;->getClipHeight()I

    move-result v8

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    const v0, 0xffffff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {v2, v2, v3, v4}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget-boolean v0, Lcom/dchoc/DCiDead;->smInitialLoading:Z

    if-nez v0, :cond_4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    shr-int/lit8 v1, v0, 0x1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v9

    if-nez v9, :cond_1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v9

    const/16 v10, 0x1e0

    if-gt v9, v10, :cond_2

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    sget-object v1, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    sub-int/2addr v0, v1

    div-int/lit8 v1, v0, 0x2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    sget-object v9, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v9

    sub-int/2addr v0, v9

    div-int/lit8 v0, v0, 0x2

    :cond_2
    sget-object v9, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9, v1, v0}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingBarTagLine:[Ljava/lang/String;

    if-eqz v0, :cond_4

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->reloading:Z

    if-nez v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getY()I

    move-result v1

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/CollisionBox;->getHeight()I

    move-result v0

    shr-int/lit8 v0, v0, 0x1

    add-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/DCiDead;->smLoadingBarTagLine:[Ljava/lang/String;

    array-length v1, v1

    sget-object v9, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v9, v9, v13

    invoke-virtual {v9}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v9

    mul-int/2addr v1, v9

    shr-int/lit8 v1, v1, 0x1

    sub-int/2addr v0, v1

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    div-int/lit8 v0, v0, 0x10

    :cond_3
    move v1, v0

    move v0, v2

    :goto_1
    sget-object v9, Lcom/dchoc/DCiDead;->smLoadingBarTagLine:[Ljava/lang/String;

    array-length v9, v9

    if-ge v0, v9, :cond_4

    sget-object v9, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v9, v9, v13

    sget-object v10, Lcom/dchoc/DCiDead;->smLoadingBarTagLine:[Ljava/lang/String;

    aget-object v10, v10, v0

    shr-int/lit8 v11, v3, 0x1

    const/16 v12, 0x11

    invoke-virtual {v9, v10, v11, v1, v12}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljava/lang/String;III)V

    add-int/lit8 v0, v0, 0x1

    sget-object v9, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v9, v9, v13

    invoke-virtual {v9}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v9

    add-int/2addr v1, v9

    goto :goto_1

    :cond_4
    if-eqz p0, :cond_5

    sget-boolean v0, Lcom/dchoc/DCiDead;->smInitialLoading:Z

    if-nez v0, :cond_6

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    sub-int v1, v3, v1

    div-int/lit8 v1, v1, 0x2

    sget-object v9, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v9

    mul-int/lit8 v9, v9, 0x2

    sub-int v9, v4, v9

    invoke-virtual {v0, v1, v9}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    sub-int v0, v3, v0

    div-int/lit8 v0, v0, 0x2

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    mul-int/2addr v1, p0

    div-int/lit8 v1, v1, 0x64

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v9

    invoke-static {v0, v2, v1, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    sub-int v1, v3, v1

    div-int/lit8 v1, v1, 0x2

    sget-object v3, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v3

    mul-int/lit8 v3, v3, 0x2

    sub-int v3, v4, v3

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    :cond_5
    :goto_2
    invoke-static {v5, v6, v7, v8}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto/16 :goto_0

    :cond_6
    sget-object v0, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    sub-int v1, v3, v1

    div-int/lit8 v1, v1, 0x2

    sget-object v9, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v9}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v9

    sub-int v9, v4, v9

    shr-int/lit8 v9, v9, 0x1

    invoke-virtual {v0, v1, v9}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v0

    sub-int v0, v3, v0

    div-int/lit8 v0, v0, 0x2

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getPivotX()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Math;->abs(I)I

    move-result v1

    add-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    mul-int/2addr v1, p0

    div-int/lit8 v1, v1, 0x64

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v9

    invoke-static {v0, v2, v1, v9}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v1}, Lcom/dchoc/spriteobject/SpriteObject;->getWidth()I

    move-result v1

    sub-int v1, v3, v1

    div-int/lit8 v1, v1, 0x2

    sget-object v3, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v3}, Lcom/dchoc/spriteobject/SpriteObject;->getHeight()I

    move-result v3

    sub-int v3, v4, v3

    shr-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v1, v3}, Lcom/dchoc/spriteobject/SpriteObject;->draw(II)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v2, v2, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    goto :goto_2
.end method

.method public static enableImmediateExitOnBackOrPause()V
    .locals 1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->smImmediateExitOnBackOrPause:Z

    return-void
.end method

.method public static fatalErrorOccurred(I)V
    .locals 2

    sput p0, Lcom/dchoc/DCiDead;->smFatalErrorCode:I

    sget v0, Lcom/dchoc/DCiDead;->smFatalErrorCode:I

    sget v1, Lcom/dchoc/DCiDead;->FATAL_ERROR_CODE_NONE:I

    if-eq v0, v1, :cond_0

    invoke-static {}, Lcom/dchoc/DCiDead;->enableImmediateExitOnBackOrPause()V

    :cond_0
    return-void
.end method

.method public static freeFonts()V
    .locals 3

    const/4 v2, 0x0

    sget-object v0, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_2

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v1, v1, v0

    if-eqz v1, :cond_0

    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v1, v1, v0

    invoke-virtual {v1}, Lcom/dchoc/imagefont/ImageFont;->freeResources()V

    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aput-object v2, v1, v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    sput-object v2, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    :cond_2
    return-void
.end method

.method public static freeLoadingScreen()V
    .locals 2

    const/4 v1, 0x0

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    sput-object v1, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    sget-object v0, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    sput-object v1, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_1
    sget-object v0, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->freeResources()V

    sput-object v1, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_2
    return-void
.end method

.method public static getAllJoynIDs()J
    .locals 4

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "ALLJOYN_IDS"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "gift_id"

    const-wide/32 v2, 0x989680

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0
.end method

.method public static getAlljoynHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->mAlljoynHandler:Lcom/dchoc/DCiDead$AlljoynHandler;

    return-object v0
.end method

.method public static getAlljoynIDs()Z
    .locals 3

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "MULTIPLAYER_TUTORIAL_COMPLETED"

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "isCompleted"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method public static getFont(I)Lcom/dchoc/imagefont/ImageFont;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v0, v0, p0

    return-object v0
.end method

.method public static getFriendCodeHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->mFriendCodeHandler:Lcom/dchoc/DCiDead$FriendCodeHandler;

    return-object v0
.end method

.method public static getLoadingBarTexturePackId()I
    .locals 1

    sget v0, Lcom/dchoc/DCiDead;->smLoadingBarTexturePackId:I

    return v0
.end method

.method public static getLoadingScreenTexturePackId()I
    .locals 1

    sget v0, Lcom/dchoc/DCiDead;->smLoadingScreenTexturePackId:I

    return v0
.end method

.method public static getMultiplayerTutorialState()Z
    .locals 3

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "MULTIPLAYER_TUTORIAL_COMPLETED"

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "isCompleted"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    return v0
.end method

.method private static getNeighbourNames()Ljava/util/Map;
    .locals 3

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "ALLJOYN_USER_NAMES"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    return-object v0
.end method

.method public static getNeighboursNames()Ljava/util/HashMap;
    .locals 1

    invoke-static {}, Lcom/dchoc/DCiDead;->getNeighbourNames()Ljava/util/Map;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    return-object v0
.end method

.method public static getNetworkHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->networkHandler:Lcom/dchoc/DCiDead$NetworkHandler;

    return-object v0
.end method

.method public static getNewPlayerHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->mNewPlayer:Lcom/dchoc/DCiDead$NewPlayer;

    return-object v0
.end method

.method public static getPaymentHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->paymentHandler:Lcom/dchoc/DCiDead$PaymentHandler;

    return-object v0
.end method

.method private static getSavedUserName()Ljava/lang/String;
    .locals 3

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "ALLJOYN_USER_NAMES"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "name"

    const-string v2, ""

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getSpawnCounter()I
    .locals 3

    const/4 v2, 0x0

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "SPAWN_COUNTER"

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string/jumbo v1, "spawn_counter"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    return v0
.end method

.method public static getSplitHandler()Landroid/os/Handler;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->splitHandler:Lcom/dchoc/DCiDead$FortumoHandler;

    return-object v0
.end method

.method public static getUsername()Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->mName:Ljava/lang/String;

    return-object v0
.end method

.method public static goToRateApp(Landroid/content/Context;)V
    .locals 4

    const/4 v3, 0x1

    sput-boolean v3, Lcom/dchoc/DCiDead;->wentToRateApp:Z

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    const-string v2, "market://details?id=com.sc.switchcompagnie"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    const-string v0, "rateapp"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "dontshowagain"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static inAppSalePurchased(Landroid/content/Context;)V
    .locals 4

    const/4 v3, 0x0

    const-string v0, "inappsale"

    invoke-virtual {p0, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "inapp_purchased"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "inapp_purchased"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "insale_launch_count"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0
.end method

.method private initDatabase()V
    .locals 2

    new-instance v0, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/dchoc/DCiDead;->mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    sget-object v0, Lcom/dchoc/DCiDead;->mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->open()Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    return-void
.end method

.method private initHandler()V
    .locals 1

    new-instance v0, Lcom/dchoc/DCiDead$24;

    invoke-direct {v0, p0}, Lcom/dchoc/DCiDead$24;-><init>(Lcom/dchoc/DCiDead;)V

    iput-object v0, p0, Lcom/dchoc/DCiDead;->j2abTkHandler:Landroid/os/Handler;

    return-void
.end method

.method public static initInAppSale(Landroid/content/Context;)V
    .locals 4

    const/4 v3, 0x0

    const-string v0, "inappsale"

    invoke-virtual {p0, v0, v3}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "inapp_purchased"

    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return-void

    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "insale_launch_count"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    const-string v2, "insale_launch_count"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0
.end method

.method private initLibrary()V
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x1

    sput v1, Lcom/dchoc/DCiDead;->server:I

    const-string v2, "APP-90G66992J5441803S"

    sput-object v2, Lcom/dchoc/DCiDead;->appID:Ljava/lang/String;

    :try_start_0
    const-string v2, "JR"

    const-string v3, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "JR"

    const-string v3, ">>>>>>>> PAYPAL INITIALIZING >>>>>>>>>>>>>"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v2, "JR"

    const-string v3, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/paypal/android/MEP/PayPal;->getInstance()Lcom/paypal/android/MEP/PayPal;

    move-result-object v2

    if-nez v2, :cond_0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    sget-object v3, Lcom/dchoc/DCiDead;->appID:Ljava/lang/String;

    sget v4, Lcom/dchoc/DCiDead;->server:I

    invoke-static {v2, v3, v4}, Lcom/paypal/android/MEP/PayPal;->initWithAppID(Landroid/content/Context;Ljava/lang/String;I)Lcom/paypal/android/MEP/PayPal;

    move-result-object v2

    const-string v3, "en_US"

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPal;->setLanguage(Ljava/lang/String;)V

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Lcom/paypal/android/MEP/PayPal;->setShippingEnabled(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    if-nez v2, :cond_1

    move v0, v1

    :cond_1
    :goto_0
    if-eqz v0, :cond_2

    const-string v0, "JR"

    const-string v2, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v2, ">>>>>>>> PAYPAL INIT FAILURE >>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v2, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    sput-boolean v1, Lcom/dchoc/DCiDead;->smPayPalInitializationFailed:Z

    :cond_2
    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_GOOGLE_IN_APP_PURCHASE:Z

    if-eqz v0, :cond_3

    const-string v0, "PJ"

    const-string v2, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "PJ"

    const-string v2, ">>>>>>>>>>> INITITALIZING GOOGLE IN-APP >>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "PJ"

    const-string v2, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAmZaYYCJ64mnG+jcDQq11fEJ5sTLwaAPHBLBBDoBBEIIpW3Jbg60xHI9ILWlQvBLyKxwJeFwzH/n0cP+FcGqcArjphDWBvAB2U303ph0maWXJDZPtSo9GS7+TDGkAqoXyO+/38FEm3xhWulWkBOjWCYQEXVN/HxhiRMLYETUqUsdslafwPEPAHnh1XAlDSPig8MSaxAFvC85qgTbLVpdYYIXTbp5FhcHUkxMLamc3JTtJU4NeV/MHpHuJViZMEyNUlGUKvf5giDsQcdLEjB2gxdRH1L9U36tyocvf8/X8xRjarKCA8CZYSCxcDxdRikPgTlgt9JAArBQyYvxghK9IkQIDAQAB"

    const-string v2, "PJ"

    const-string v3, "Creating IAB helper."

    invoke-static {v2, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Lcom/dchoc/Utils/IabHelper;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-direct {v2, v3, v0}, Lcom/dchoc/Utils/IabHelper;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    sput-object v2, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-virtual {v0, v1}, Lcom/dchoc/Utils/IabHelper;->enableDebugLogging(Z)V

    const-string v0, "PJ"

    const-string v1, "Starting setup."

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    new-instance v1, Lcom/dchoc/DCiDead$20;

    invoke-direct {v1, p0}, Lcom/dchoc/DCiDead$20;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1}, Lcom/dchoc/Utils/IabHelper;->startSetup(Lcom/dchoc/Utils/IabHelper$OnIabSetupFinishedListener;)V

    :cond_3
    return-void

    :catch_0
    move-exception v0

    const-string v0, "JR"

    const-string v2, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v2, ">>>>>>>> PAYPAL INIT FAILURE >>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    const-string v0, "JR"

    const-string v2, ">>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>"

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v1

    goto :goto_0
.end method

.method public static initRateApp(Landroid/content/Context;)V
    .locals 7

    const-wide/16 v5, 0x1

    const/4 v2, 0x0

    const-string v0, "rateapp"

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dontshowagain"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "launch_count"

    const-wide/16 v3, 0x0

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    add-long/2addr v2, v5

    const-string v0, "launch_count"

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    cmp-long v0, v2, v5

    if-nez v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->applicationLaunched:Z

    goto :goto_0
.end method

.method private initSounds()V
    .locals 1

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidAudioManager;->initSounds(Landroid/content/Context;)V

    invoke-static {}, Lcom/dchoc/toolkit/AndroidAudioManager;->loadSounds()V

    return-void
.end method

.method private initialize()V
    .locals 5

    const/4 v4, 0x4

    const/4 v1, 0x0

    const/4 v2, 0x1

    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-nez v0, :cond_2

    invoke-static {v4}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    sget-object v0, Lcom/dchoc/DCiDead;->progressHandler:Landroid/os/Handler;

    iget-object v3, p0, Lcom/dchoc/DCiDead;->progressRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    sget-object v0, Lcom/dchoc/DCiDead;->progressHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    iput v2, v0, Landroid/os/Message;->arg1:I

    sget-object v3, Lcom/dchoc/DCiDead;->progressHandler:Landroid/os/Handler;

    invoke-virtual {v3, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    iput v4, p0, Lcom/dchoc/DCiDead;->mMaxLoadingCount:I

    iput v1, p0, Lcom/dchoc/DCiDead;->mLoadingCounter:I

    const/16 v0, 0x14

    sput v0, Lcom/dchoc/DCiDead;->mForceLoadingCounter:I

    sput-boolean v2, Lcom/dchoc/DCiDead;->mLoading:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->loading:Z

    sput-boolean v2, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    sput-boolean v2, Lcom/dchoc/DCiDead;->smInitialLoading:Z

    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initDatabase()V

    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initSounds()V

    invoke-static {}, Lcom/dchoc/opengl/OGL;->init()V

    invoke-static {}, Lcom/dchoc/iphonewrappers/SettingsWrapper;->init()V

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smScheduleDownload:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initializeGraphics()V

    invoke-static {}, Lcom/dchoc/DCiDead;->initializeLoadingScreen()V

    :cond_0
    invoke-static {}, Lcom/dchoc/idead/tracking/Event;->initialize()V

    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->getFortumoPaymentPendingStatus()V

    invoke-static {}, Lcom/dchoc/DCiDead;->getSavedUserName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dchoc/DCiDead;->mName:Ljava/lang/String;

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/DCiDead;->getMultiplayerTutorialState()Z

    move-result v2

    invoke-virtual {v0, v2}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->setCompleted(Z)V

    invoke-static {}, Lcom/dchoc/DCiDead;->getNeighbourNames()Ljava/util/Map;

    move-result-object v0

    check-cast v0, Ljava/util/HashMap;

    sput-object v0, Lcom/dchoc/DCiDead;->mNeighboursNames:Ljava/util/HashMap;

    invoke-static {}, Lcom/dchoc/DCiDead;->getAllJoynIDs()J

    move-result-wide v2

    sput-wide v2, Lcom/dchoc/DCiDead;->mGiftID:J

    invoke-static {}, Lcom/dchoc/DCiDead;->getSpawnCounter()I

    move-result v0

    sput v0, Lcom/dchoc/DCiDead;->spawnCounter:I

    sget-object v0, Lcom/dchoc/DCiDead;->progressHandler:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->obtainMessage()Landroid/os/Message;

    move-result-object v0

    iput v1, v0, Landroid/os/Message;->arg1:I

    sget-object v1, Lcom/dchoc/DCiDead;->progressHandler:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->sendMessage(Landroid/os/Message;)Z

    :cond_1
    :goto_0
    return-void

    :cond_2
    iget v0, p0, Lcom/dchoc/DCiDead;->mLoadingCounter:I

    iget v3, p0, Lcom/dchoc/DCiDead;->mMaxLoadingCount:I

    if-ge v0, v3, :cond_6

    iget v0, p0, Lcom/dchoc/DCiDead;->mLoadingCounter:I

    packed-switch v0, :pswitch_data_0

    :cond_3
    move v1, v2

    :cond_4
    :goto_1
    if-eqz v1, :cond_1

    iget v0, p0, Lcom/dchoc/DCiDead;->mLoadingCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/dchoc/DCiDead;->mLoadingCounter:I

    goto :goto_0

    :pswitch_0
    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initializePaymentManager()V

    const/16 v0, 0x28

    sput v0, Lcom/dchoc/DCiDead;->mForceLoadingCounter:I

    move v1, v2

    goto :goto_1

    :pswitch_1
    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smScheduleDownload:Z

    if-eqz v0, :cond_5

    sput-boolean v2, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->getInstance()Lcom/dchoc/spriteobject/AssetServerPackageLoader;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->downloadAndUnpackPackages()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initializeGraphics()V

    invoke-static {}, Lcom/dchoc/DCiDead;->initializeLoadingScreen()V

    sput-boolean v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smScheduleDownload:Z

    sput-boolean v1, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->freeTexturesAndRegions()V

    goto :goto_1

    :cond_5
    invoke-static {}, Lcom/dchoc/DCiDead;->initializeFonts()V

    const/16 v0, 0x3c

    sput v0, Lcom/dchoc/DCiDead;->mForceLoadingCounter:I

    move v1, v2

    goto :goto_1

    :pswitch_2
    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initializeGameFlow()V

    invoke-static {}, Lcom/dchoc/TapjoyWrapper;->getInstance()Lcom/dchoc/TapjoyWrapper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/TapjoyWrapper;->initiallizeTapjoy()V

    const/16 v0, 0x50

    sput v0, Lcom/dchoc/DCiDead;->mForceLoadingCounter:I

    move v1, v2

    goto :goto_1

    :pswitch_3
    const/16 v0, 0x64

    sput v0, Lcom/dchoc/DCiDead;->mForceLoadingCounter:I

    move v0, v1

    :goto_2
    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->getAdditionalLoadingCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadNext()V

    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_6
    iput-boolean v2, p0, Lcom/dchoc/DCiDead;->mInitialized:Z

    sput-boolean v1, Lcom/dchoc/DCiDead;->mLoading:Z

    iget-object v0, p0, Lcom/dchoc/DCiDead;->mGameFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    iput-object v0, p0, Lcom/dchoc/DCiDead;->mNextFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->resetTimer()V

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_0
    .end packed-switch
.end method

.method public static initializeFonts()V
    .locals 5

    const/4 v0, 0x2

    :try_start_0
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/DCiDead;->smActivityTexts:[Ljava/lang/String;

    sget-object v0, Lcom/dchoc/DCiDead;->smActivityTexts:[Ljava/lang/String;

    const/4 v1, 0x0

    const/16 v2, 0xa87

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sget-object v0, Lcom/dchoc/DCiDead;->smActivityTexts:[Ljava/lang/String;

    const/4 v1, 0x1

    const/16 v2, 0xa88

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v0, 0x7

    new-array v0, v0, [Lcom/dchoc/imagefont/ImageFont;

    sput-object v0, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x10002

    :goto_0
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x0

    new-instance v3, Lcom/dchoc/imagefont/ImageFont;

    const v4, 0x1052a

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/imagefont/ImageFont;-><init>(ILcom/dchoc/toolkit/IByteArray;)V

    aput-object v3, v1, v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0x10005

    :goto_1
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x1

    new-instance v3, Lcom/dchoc/imagefont/ImageFont;

    const v4, 0x10523

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/imagefont/ImageFont;-><init>(ILcom/dchoc/toolkit/IByteArray;)V

    aput-object v3, v1, v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_4

    const v0, 0x10008

    :goto_2
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x2

    new-instance v3, Lcom/dchoc/imagefont/ImageFont;

    const v4, 0x1051f

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/imagefont/ImageFont;-><init>(ILcom/dchoc/toolkit/IByteArray;)V

    aput-object v3, v1, v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_6

    const v0, 0x1000b

    :goto_3
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x3

    new-instance v3, Lcom/dchoc/imagefont/ImageFont;

    const v4, 0x1052e

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/imagefont/ImageFont;-><init>(ILcom/dchoc/toolkit/IByteArray;)V

    aput-object v3, v1, v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_8

    const v0, 0x1000e

    :goto_4
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x4

    new-instance v3, Lcom/dchoc/imagefont/ImageFont;

    const v4, 0x1393a

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/imagefont/ImageFont;-><init>(ILcom/dchoc/toolkit/IByteArray;)V

    aput-object v3, v1, v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, 0x10011

    :goto_5
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x5

    new-instance v3, Lcom/dchoc/imagefont/ImageFont;

    const v4, 0x12129

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/imagefont/ImageFont;-><init>(ILcom/dchoc/toolkit/IByteArray;)V

    aput-object v3, v1, v2

    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->useHDGraphics()Z

    move-result v0

    if-eqz v0, :cond_c

    const v0, 0x10014

    :goto_6
    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x6

    new-instance v3, Lcom/dchoc/imagefont/ImageFont;

    const v4, 0x13986

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-direct {v3, v4, v0}, Lcom/dchoc/imagefont/ImageFont;-><init>(ILcom/dchoc/toolkit/IByteArray;)V

    aput-object v3, v1, v2

    sget-object v0, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setSoftkeyImageFont(Lcom/dchoc/imagefont/ImageFont;)V

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_e

    const/16 v0, 0x712

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    sget-object v2, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Lcom/dchoc/spriteobject/SpriteObject;->getCollisionBox(I)Lcom/dchoc/spriteobject/CollisionBox;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/spriteobject/CollisionBox;->getWidth()I

    move-result v2

    invoke-static {v0, v1, v2}, Lcom/dchoc/menuobject/MenuObject;->splitString(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;I)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dchoc/DCiDead;->smLoadingBarTagLine:[Ljava/lang/String;

    :goto_7
    return-void

    :cond_0
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x10003

    goto/16 :goto_0

    :cond_1
    const v0, 0x10001

    goto/16 :goto_0

    :cond_2
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v0

    if-eqz v0, :cond_3

    const v0, 0x10006

    goto/16 :goto_1

    :cond_3
    const v0, 0x10004

    goto/16 :goto_1

    :cond_4
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v0

    if-eqz v0, :cond_5

    const v0, 0x10009

    goto/16 :goto_2

    :cond_5
    const v0, 0x10007

    goto/16 :goto_2

    :cond_6
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v0

    if-eqz v0, :cond_7

    const v0, 0x1000c

    goto/16 :goto_3

    :cond_7
    const v0, 0x1000a

    goto/16 :goto_3

    :cond_8
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v0

    if-eqz v0, :cond_9

    const v0, 0x1000f

    goto/16 :goto_4

    :cond_9
    const v0, 0x1000d

    goto/16 :goto_4

    :cond_a
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v0

    if-eqz v0, :cond_b

    const v0, 0x10012

    goto/16 :goto_5

    :cond_b
    const v0, 0x10010

    goto/16 :goto_5

    :cond_c
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->isVGA()Z

    move-result v0

    if-eqz v0, :cond_d

    const v0, 0x10015

    goto/16 :goto_6

    :cond_d
    const v0, 0x10013

    goto/16 :goto_6

    :cond_e
    const/16 v0, 0x712

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v2, 0x2

    aget-object v1, v1, v2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    mul-int/lit8 v2, v2, 0x2

    div-int/lit8 v2, v2, 0x3

    invoke-static {v0, v1, v2}, Lcom/dchoc/menuobject/MenuObject;->splitString(Ljava/lang/String;Lcom/dchoc/imagefont/ImageFont;I)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/dchoc/DCiDead;->smLoadingBarTagLine:[Ljava/lang/String;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto/16 :goto_7

    :catch_0
    move-exception v0

    goto/16 :goto_7

    :catch_1
    move-exception v0

    goto/16 :goto_7
.end method

.method private initializeGameFlow()V
    .locals 3

    invoke-static {}, Lcom/dchoc/idead/Game;->getInstance()Lcom/dchoc/idead/Game;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/idead/Game;->init(Lcom/dchoc/idead/ApplicationControl;)V

    new-instance v1, Lcom/dchoc/idead/FlowProcessor;

    const/high16 v2, 0x10000

    invoke-direct {v1, v2, v0}, Lcom/dchoc/idead/FlowProcessor;-><init>(ILcom/dchoc/idead/FlowHandler;)V

    iput-object v1, p0, Lcom/dchoc/DCiDead;->mGameFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    return-void
.end method

.method private initializeGraphics()V
    .locals 0

    invoke-static {}, Lcom/dchoc/spriteobject/DavinciUtilities;->initialize()V

    return-void
.end method

.method public static initializeLoadingScreen()V
    .locals 6

    const v5, 0x104bb

    const/high16 v4, 0x3fa00000    # 1.25f

    const/4 v3, 0x1

    const/4 v2, 0x0

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v5, v3, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    sget-object v0, Lcom/dchoc/DCiDead;->smResumeScreen:Lcom/dchoc/spriteobject/SpriteObject;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    invoke-static {v5, v3, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smResumeScreen:Lcom/dchoc/spriteobject/SpriteObject;

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x3c0

    if-ne v0, v1, :cond_2

    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    const v1, 0x3f90a3d7    # 1.13f

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    :cond_1
    :goto_0
    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10a04

    invoke-static {v1, v3, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressBackground:Lcom/dchoc/spriteobject/SpriteObject;

    new-instance v0, Lcom/dchoc/spriteobject/SpriteObject;

    const v1, 0x10a44

    invoke-static {v1, v3, v2}, Lcom/dchoc/spriteobject/DavinciUtilities;->loadAnimation(IZI)Lcom/dchoc/spriteobject/Animation;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/dchoc/spriteobject/SpriteObject;-><init>(Lcom/dchoc/spriteobject/Animation;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressFill:Lcom/dchoc/spriteobject/SpriteObject;

    return-void

    :cond_2
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x400

    if-eq v0, v1, :cond_3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x3da

    if-ne v0, v1, :cond_4

    :cond_3
    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    goto :goto_0

    :cond_4
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x500

    if-eq v0, v1, :cond_5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x4d0

    if-ne v0, v1, :cond_6

    :cond_5
    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    invoke-virtual {v0, v4}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    goto :goto_0

    :cond_6
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x4ac

    if-eq v0, v1, :cond_7

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x4a0

    if-ne v0, v1, :cond_8

    :cond_7
    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    const v1, 0x3f99999a    # 1.2f

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    goto :goto_0

    :cond_8
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x702

    if-eq v0, v1, :cond_9

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x780

    if-ne v0, v1, :cond_1

    :cond_9
    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    invoke-virtual {v0}, Lcom/dchoc/spriteobject/SpriteObject;->getCurrentAnimationData()Lcom/dchoc/spriteobject/Animation;

    move-result-object v0

    const/high16 v1, 0x40000000    # 2.0f

    invoke-virtual {v0, v1}, Lcom/dchoc/spriteobject/Animation;->setCustomScaleValue(F)V

    goto/16 :goto_0
.end method

.method private initializePaymentManager()V
    .locals 1

    new-instance v0, Lcom/dchoc/DCiDead$4;

    invoke-direct {v0, p0}, Lcom/dchoc/DCiDead$4;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method public static loadActivityTexts()V
    .locals 3

    sget-object v0, Lcom/dchoc/DCiDead;->smActivityTexts:[Ljava/lang/String;

    const/4 v1, 0x0

    const/16 v2, 0xa87

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    sget-object v0, Lcom/dchoc/DCiDead;->smActivityTexts:[Ljava/lang/String;

    const/4 v1, 0x1

    const/16 v2, 0xa88

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    return-void
.end method

.method private static progressDialogShow()V
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->smProgressDialogShown:Z

    :cond_0
    return-void
.end method

.method private static progressDialogShowPercentage(I)V
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0, p0}, Landroid/app/ProgressDialog;->setProgress(I)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    :cond_0
    return-void
.end method

.method private static progressDialogShutdown()V
    .locals 1

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/DCiDead;->smProgressDialogShown:Z

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    :cond_0
    return-void
.end method

.method private static progressDialogSpawnHDAssets()V
    .locals 3

    invoke-static {}, Lcom/dchoc/DCiDead;->progressDialogShutdown()V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_0

    new-instance v0, Landroid/app/ProgressDialog;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressDialogHDAssetsLoadingStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressDialogSkipButtonStr:Ljava/lang/String;

    new-instance v2, Lcom/dchoc/DCiDead$5;

    invoke-direct {v2}, Lcom/dchoc/DCiDead$5;-><init>()V

    invoke-virtual {v0, v1, v2}, Landroid/app/ProgressDialog;->setButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    invoke-static {}, Lcom/dchoc/DCiDead;->progressDialogShow()V

    :cond_0
    return-void
.end method

.method private static progressDialogSpawnSpinner()V
    .locals 2

    invoke-static {}, Lcom/dchoc/DCiDead;->progressDialogShutdown()V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    if-nez v0, :cond_0

    new-instance v0, Landroid/app/ProgressDialog;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    sget-object v1, Lcom/dchoc/DCiDead;->smProgressDialogLoadingStr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setProgressStyle(I)V

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    :cond_0
    return-void
.end method

.method public static resetSpawnCounter()Z
    .locals 3

    const/4 v0, 0x0

    sget v1, Lcom/dchoc/DCiDead;->spawnCounter:I

    const/4 v2, 0x6

    if-lt v1, v2, :cond_0

    sput v0, Lcom/dchoc/DCiDead;->spawnCounter:I

    const/4 v0, 0x1

    :cond_0
    return v0
.end method

.method private retrieveMessageIds(Ljava/lang/String;)Ljava/util/LinkedList;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/LinkedList",
            "<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation

    const/16 v3, 0x20

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    const/16 v0, 0x5b

    invoke-virtual {p1, v0, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x5d

    invoke-virtual {v0, v2, v3}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v0

    const-string v2, ","

    invoke-virtual {v0, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    const/4 v0, 0x0

    :goto_0
    array-length v3, v2

    if-ge v0, v3, :cond_0

    aget-object v3, v2, v0

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-object v1
.end method

.method public static saveAllJoynIDs()V
    .locals 4

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "ALLJOYN_IDS"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "gift_id"

    sget-wide v2, Lcom/dchoc/DCiDead;->mGiftID:J

    invoke-interface {v0, v1, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private saveMessageIds(ZLjava/util/Collection;)V
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(Z",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    const/4 v2, 0x0

    const-string v0, "saved_message_ids"

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/DCiDead;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    const-string v1, "isPaymentPending"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iget-object v1, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    if-nez v0, :cond_0

    const-string v0, "isPaymentPending"

    invoke-interface {v1, v0, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_0
    const-string v0, "messageIds"

    invoke-virtual {p2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v0, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static saveMultiplayerTutorialState()V
    .locals 3

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "MULTIPLAYER_TUTORIAL_COMPLETED"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "isCompleted"

    invoke-static {}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->getInstance()Lcom/dchoc/idead/tutorial/MultiplayerTutorial;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/tutorial/MultiplayerTutorial;->isCompleted()Z

    move-result v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static saveSpawnCounter()V
    .locals 3

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "SPAWN_COUNTER"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string/jumbo v1, "spawn_counter"

    sget v2, Lcom/dchoc/DCiDead;->spawnCounter:I

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private static saveUserName()V
    .locals 3

    invoke-static {}, Lcom/dchoc/DCiDead;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "ALLJOYN_USER_NAMES"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "name"

    sget-object v2, Lcom/dchoc/DCiDead;->mName:Ljava/lang/String;

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method public static setActivityState(I)V
    .locals 4

    const/4 v3, 0x1

    const/4 v1, -0x1

    const/4 v2, 0x0

    sget v0, Lcom/dchoc/DCiDead;->smActivityState:I

    if-ne v0, v1, :cond_1

    sput v2, Lcom/dchoc/DCiDead;->smActivityTransition:I

    sput v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    sput p0, Lcom/dchoc/DCiDead;->smActivityState:I

    :cond_0
    :goto_0
    return-void

    :cond_1
    if-ne p0, v1, :cond_0

    sget v0, Lcom/dchoc/DCiDead;->smActivityTimer:I

    const/16 v1, 0x3e8

    if-le v0, v1, :cond_2

    sput v3, Lcom/dchoc/DCiDead;->smActivityTransition:I

    sput v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    invoke-static {}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->hide()V

    goto :goto_0

    :cond_2
    sput-boolean v3, Lcom/dchoc/DCiDead;->smActivityStopped:Z

    goto :goto_0
.end method

.method private updateActivityTimer(I)Z
    .locals 7

    const/4 v4, 0x2

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v6, -0x1

    sget v2, Lcom/dchoc/DCiDead;->smActivityState:I

    if-ne v2, v6, :cond_0

    sget v2, Lcom/dchoc/DCiDead;->smActivityTransition:I

    if-eq v2, v6, :cond_5

    :cond_0
    sget v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    add-int/2addr v2, p1

    sput v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    sget-boolean v2, Lcom/dchoc/DCiDead;->smActivityStopped:Z

    if-eqz v2, :cond_2

    sget v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    const/16 v3, 0x3e8

    if-le v2, v3, :cond_1

    sput v0, Lcom/dchoc/DCiDead;->smActivityTransition:I

    sput v1, Lcom/dchoc/DCiDead;->smActivityTimer:I

    sput-boolean v1, Lcom/dchoc/DCiDead;->smActivityStopped:Z

    invoke-static {}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->hide()V

    :cond_1
    :goto_0
    return v0

    :cond_2
    sget v2, Lcom/dchoc/DCiDead;->smActivityTransition:I

    if-eq v2, v6, :cond_5

    sget v2, Lcom/dchoc/DCiDead;->smActivityTimer:I

    const/16 v3, 0xc8

    if-lt v2, v3, :cond_1

    sget v2, Lcom/dchoc/DCiDead;->smActivityTransition:I

    if-ne v2, v0, :cond_4

    sput v6, Lcom/dchoc/DCiDead;->smActivityState:I

    :cond_3
    :goto_1
    sput v6, Lcom/dchoc/DCiDead;->smActivityTransition:I

    sput v1, Lcom/dchoc/DCiDead;->smActivityTimer:I

    goto :goto_0

    :cond_4
    sget-object v2, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v2, v2, v4

    if-eqz v2, :cond_3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v2

    sget-object v3, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    aget-object v3, v3, v4

    sget-object v4, Lcom/dchoc/DCiDead;->smActivityTexts:[Ljava/lang/String;

    sget v5, Lcom/dchoc/DCiDead;->smActivityState:I

    aget-object v4, v4, v5

    invoke-virtual {v3, v4}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v3

    sub-int/2addr v2, v3

    shr-int/lit8 v2, v2, 0x1

    sget-object v3, Lcom/dchoc/DCiDead;->smFonts:[Lcom/dchoc/imagefont/ImageFont;

    const/4 v4, 0x5

    aget-object v3, v3, v4

    invoke-virtual {v3}, Lcom/dchoc/imagefont/ImageFont;->getEmptyStringWidth()I

    move-result v3

    shl-int/lit8 v3, v3, 0x1

    sub-int/2addr v2, v3

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v3

    shr-int/lit8 v3, v3, 0x1

    invoke-static {v2, v3}, Lcom/dchoc/iphonewrappers/ActivityWrapper;->show(II)V

    goto :goto_1

    :cond_5
    move v0, v1

    goto :goto_0
.end method

.method public static updateInAppSale(Landroid/content/Context;)Z
    .locals 3

    const/4 v0, 0x0

    const-string v1, "inappsale"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "inapp_purchased"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const-string v2, "insale_launch_count"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    rem-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method public static updateRateApp(Landroid/content/Context;)Z
    .locals 5

    const/4 v0, 0x0

    const-string v1, "rateapp"

    invoke-virtual {p0, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "dontshowagain"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_1

    :cond_0
    :goto_0
    return v0

    :cond_1
    const-string v2, "launch_count"

    const-wide/16 v3, 0x0

    invoke-interface {v1, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v1

    const-wide/16 v3, 0x3

    cmp-long v3, v1, v3

    if-eqz v3, :cond_2

    const-wide/16 v3, 0x5

    cmp-long v3, v1, v3

    if-eqz v3, :cond_2

    const-wide/16 v3, 0x7

    cmp-long v3, v1, v3

    if-eqz v3, :cond_2

    const-wide/16 v3, 0xc

    cmp-long v1, v1, v3

    if-nez v1, :cond_0

    :cond_2
    sget-boolean v1, Lcom/dchoc/DCiDead;->remindLaterClicked:Z

    if-nez v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0
.end method

.method private static updateRateAppComments()V
    .locals 1

    const/16 v0, 0x1f4

    invoke-static {v0}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCoins(I)V

    return-void
.end method

.method public static updateRemindCounter(Landroid/content/Context;)V
    .locals 7

    const/4 v6, 0x1

    const/4 v2, 0x0

    const-string v0, "rateapp"

    invoke-virtual {p0, v0, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "dontshowagain"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    :goto_0
    return-void

    :cond_0
    sput-boolean v6, Lcom/dchoc/DCiDead;->remindLaterClicked:Z

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "remind_count"

    const-wide/16 v3, 0x0

    invoke-interface {v0, v2, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v2

    const-wide/16 v4, 0x1

    add-long/2addr v2, v4

    const-string v0, "remind_count"

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    const-wide/16 v4, 0x4

    cmp-long v0, v2, v4

    if-ltz v0, :cond_1

    const-string v0, "dontshowagain"

    invoke-interface {v1, v0, v6}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :cond_1
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_0
.end method

.method static verifyDeveloperPayload(Lcom/dchoc/Utils/Purchase;)Z
    .locals 1

    invoke-virtual {p0}, Lcom/dchoc/Utils/Purchase;->getDeveloperPayload()Ljava/lang/String;

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method public appEventOccurred(I)V
    .locals 3

    const/4 v2, 0x3

    const/4 v1, 0x1

    if-ne p1, v2, :cond_0

    invoke-static {}, Lcom/dchoc/idead/tracking/Event;->close()V

    :cond_0
    if-nez p1, :cond_1

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->freeTexturesAndRegions()V

    :cond_1
    if-nez p1, :cond_2

    sget-boolean v0, Lcom/dchoc/DCiDead;->smImmediateExitOnBackOrPause:Z

    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->shutDownApp()V

    :cond_2
    if-ne p1, v1, :cond_3

    sget-boolean v0, Lcom/dchoc/DCiDead;->wentToRateApp:Z

    if-eqz v0, :cond_3

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/DCiDead;->wentToRateApp:Z

    invoke-static {}, Lcom/dchoc/DCiDead;->updateRateAppComments()V

    :cond_3
    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-eqz v0, :cond_5

    :cond_4
    :goto_0
    return-void

    :cond_5
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_4

    if-eqz p1, :cond_6

    if-ne p1, v2, :cond_7

    :cond_6
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0}, Lcom/dchoc/idead/FlowProcessor;->pause()V

    goto :goto_0

    :cond_7
    if-ne p1, v1, :cond_8

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0}, Lcom/dchoc/idead/FlowProcessor;->resume()V

    goto :goto_0

    :cond_8
    const/16 v0, 0x8

    if-ne p1, v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0}, Lcom/dchoc/idead/FlowProcessor;->memoryWarning()V

    goto :goto_0
.end method

.method protected destroyApp(Z)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation

    const/4 v1, 0x0

    sget-boolean v0, Lcom/dchoc/toolkit/Statics;->USE_GOOGLE_IN_APP_PURCHASE:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    if-eqz v0, :cond_0

    sput-object v1, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    :cond_0
    sget-object v0, Lcom/dchoc/DCiDead;->mBillingService:Lcom/dchoc/BillingService;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/DCiDead;->mBillingService:Lcom/dchoc/BillingService;

    invoke-virtual {v0}, Lcom/dchoc/BillingService;->unbind()V

    :cond_1
    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_3

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->textureLoading:Z

    if-nez v0, :cond_2

    const-string v0, "Session Ended"

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    :cond_2
    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->onEndSession(Landroid/content/Context;)V

    :cond_3
    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v0}, Lcom/dchoc/amagicbox/AMagicBox;->destroy()V

    sget-boolean v0, Lcom/dchoc/DCiDead;->smProgressDialogShown:Z

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/DCiDead;->smProgressDialogShown:Z

    sput-object v1, Lcom/dchoc/DCiDead;->smProgressDialog:Landroid/app/ProgressDialog;

    :cond_4
    invoke-static {}, Lcom/dchoc/toolkit/AndroidAudioManager;->cleanup()V

    invoke-super {p0, p1}, Lcom/dchoc/toolkit/DChocMIDlet;->destroyApp(Z)V

    return-void
.end method

.method public doDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 5

    const/4 v4, 0x0

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->reloading:Z

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/GameEngine;->getLoadingStep()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->drawLoadingScreen(I)V

    :cond_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isGlReady()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/dchoc/DCiDead;->smDisableDrawing:Z

    if-nez v0, :cond_1

    invoke-static {}, Lcom/dchoc/opengl/OGL;->applyDefaults()V

    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-eqz v0, :cond_5

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    if-eqz v0, :cond_4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v4, v4, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    const v0, 0xaaaaaa

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v4, v4, v0, v1}, Lcom/dchoc/opengl/OGL;->fillRect(IIII)V

    const v0, 0xffffff

    invoke-static {v0}, Lcom/dchoc/opengl/OGL;->setColorRGB(I)V

    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->getSkip()Z

    move-result v0

    if-nez v0, :cond_1

    sget-object v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smTextureDownloading:Lcom/dchoc/opengl/OGLTexture;

    if-nez v0, :cond_3

    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->loadUITextures()V

    :cond_1
    :goto_0
    invoke-static {}, Lcom/dchoc/DCiDead$AlljoynHandler;->getMsgToDraw()Landroid/os/Message;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {v4, v4, v0, v1}, Lcom/dchoc/opengl/OGL;->setClip(IIII)V

    invoke-static {}, Lcom/dchoc/DCiDead$AlljoynHandler;->getMsgToDraw()Landroid/os/Message;

    move-result-object v0

    iget v1, v0, Landroid/os/Message;->what:I

    packed-switch v1, :pswitch_data_0

    :goto_1
    invoke-static {}, Lcom/dchoc/DCiDead$AlljoynHandler;->clearMsgToDraw()V

    :cond_2
    return-void

    :cond_3
    invoke-static {}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->drawUI()V

    goto :goto_0

    :cond_4
    sget-object v0, Lcom/dchoc/DCiDead;->smLoadingScreen:Lcom/dchoc/spriteobject/SpriteObject;

    if-eqz v0, :cond_1

    sget v0, Lcom/dchoc/DCiDead;->mForceLoadingCounter:I

    invoke-static {v0}, Lcom/dchoc/DCiDead;->drawLoadingScreen(I)V

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_1

    sget v0, Lcom/dchoc/DCiDead;->mInitialFlowLoadingPercentage:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_6

    const/16 v0, 0x64

    invoke-static {v0}, Lcom/dchoc/DCiDead;->drawLoadingScreen(I)V

    :goto_2
    invoke-static {}, Lcom/dchoc/DCiDead;->drawActivityAnim()V

    goto :goto_0

    :cond_6
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/FlowProcessor;->doDraw(Ljavax/microedition/lcdui/Graphics;)V

    goto :goto_2

    :pswitch_0
    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "dcgid"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    const-string v3, "ALLJOYN_USER_NAMES"

    invoke-virtual {v2, v3, v4}, Ljavax/microedition/midlet/MIDlet;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->commit()Z

    invoke-static {v1}, Lcom/dchoc/DCiDead$AlljoynHandler;->showFriendOnline(Ljava/lang/String;)V

    const-string v2, "DEMO.AllJoynService"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Saving neighbour name "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " dcgid "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1

    :pswitch_1
    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "action"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v2

    invoke-virtual {v2}, Lcom/dchoc/idead/GameEngine;->getState()I

    move-result v2

    const/4 v3, 0x2

    if-ne v2, v3, :cond_2

    invoke-static {v1, v0}, Lcom/dchoc/DCiDead$AlljoynHandler;->showNeighbourHelp(Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_2
    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "name"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v2

    const-string v3, "giftId"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v0

    const-string v3, "neighborID"

    invoke-virtual {v0, v3}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v2, v0}, Lcom/dchoc/DCiDead$AlljoynHandler;->showNeighbourSendGift(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_3
    invoke-virtual {v0}, Landroid/os/Message;->peekData()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "name"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead$AlljoynHandler;->showNeighbourVisit(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method public doPostDraw(Ljavax/microedition/lcdui/Graphics;)V
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isGlReady()Z

    move-result v0

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/FlowProcessor;->doPostDraw(Ljavax/microedition/lcdui/Graphics;)V

    :cond_0
    return-void
.end method

.method public getFortumoPaymentPendingStatus()V
    .locals 3

    const/4 v2, 0x0

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/dchoc/DCiDead;->mLinkedList:Ljava/util/Collection;

    iget-object v0, p0, Lcom/dchoc/DCiDead;->mLinkedList:Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->clear()V

    const-string v0, "saved_message_ids"

    invoke-virtual {p0, v0, v2}, Lcom/dchoc/DCiDead;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    const-string v1, "isPaymentPending"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    sput-boolean v0, Lcom/dchoc/DCiDead;->isFortumoPaymentPending:Z

    return-void
.end method

.method public getHandler()Landroid/os/Handler;
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead;->j2abTkHandler:Landroid/os/Handler;

    return-object v0
.end method

.method public getKeyHash()V
    .locals 5

    :try_start_0
    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "com.dchoc"

    const/16 v2, 0x40

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v1, v0, Landroid/content/pm/PackageInfo;->signatures:[Landroid/content/pm/Signature;

    array-length v2, v1

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v2, :cond_0

    aget-object v3, v1, v0

    const-string v4, "SHA"

    invoke-static {v4}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v4

    invoke-virtual {v3}, Landroid/content/pm/Signature;->toByteArray()[B

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/security/MessageDigest;->update([B)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/security/NoSuchAlgorithmException; {:try_start_0 .. :try_end_0} :catch_1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :catch_0
    move-exception v0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "NameNotFoundException"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    :cond_0
    :goto_1
    return-void

    :catch_1
    move-exception v0

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    const-string v1, "NoSuchAlgorithmException"

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    goto :goto_1
.end method

.method public invokeAndWait(Ljava/lang/Runnable;)V
    .locals 3

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    iget-object v1, p0, Lcom/dchoc/DCiDead;->j2abThread:Ljava/lang/Thread;

    if-ne v0, v1, :cond_0

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :goto_0
    return-void

    :cond_0
    new-instance v0, Lcom/dchoc/DCiDead$25;

    invoke-direct {v0, p0, p1}, Lcom/dchoc/DCiDead$25;-><init>(Lcom/dchoc/DCiDead;Ljava/lang/Runnable;)V

    iget-object v1, p0, Lcom/dchoc/DCiDead;->lock:Ljava/lang/Object;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, Lcom/dchoc/DCiDead;->j2abTkHandler:Landroid/os/Handler;

    invoke-virtual {v2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :try_start_1
    iget-object v0, p0, Lcom/dchoc/DCiDead;->lock:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->wait()V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :goto_1
    :try_start_2
    monitor-exit v1

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    :catch_0
    move-exception v0

    :try_start_3
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1
.end method

.method public keyEventOccurred(II)V
    .locals 2

    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x4

    if-ne p1, v0, :cond_2

    sget-boolean v0, Lcom/dchoc/DCiDead;->smImmediateExitOnBackOrPause:Z

    if-eqz v0, :cond_3

    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->shutDownApp()V

    :cond_2
    :goto_1
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/FlowProcessor;->keyEventOccurred(II)V

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lcom/dchoc/DCiDead;->alertHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dchoc/DCiDead;->alertRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_1
.end method

.method public keyEventOccurred(III[C)V
    .locals 1

    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/dchoc/idead/FlowProcessor;->keyEventOccurred(III[C)V

    goto :goto_0
.end method

.method public logicUpdate(I)V
    .locals 3

    const/16 v2, 0x1e0

    :try_start_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isGlReady()Z

    move-result v0

    if-eqz v0, :cond_2

    sget-boolean v0, Lcom/dchoc/DCiDead;->isLoadingComplete:Z

    if-eqz v0, :cond_0

    sget-boolean v0, Lcom/dchoc/DCiDead;->isFortumoPaymentPending:Z

    if-eqz v0, :cond_0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    new-instance v1, Lcom/dchoc/DCiDead$3;

    invoke-direct {v1, p0}, Lcom/dchoc/DCiDead$3;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/DCiDead;->isLoadingComplete:Z

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/DCiDead;->mResolution:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/dchoc/DCiDead;->mResolution:Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    if-gt v0, v2, :cond_3

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->HVGA:Z

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->enableSoundFX(Z)V

    :cond_1
    :goto_0
    iget-boolean v0, p0, Lcom/dchoc/DCiDead;->mInitialized:Z

    if-nez v0, :cond_5

    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initialize()V

    :cond_2
    :goto_1
    return-void

    :cond_3
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    if-le v0, v2, :cond_4

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    const/16 v1, 0x400

    if-ge v0, v1, :cond_4

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->WVGA:Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :cond_4
    const/4 v0, 0x1

    :try_start_1
    sput-boolean v0, Lcom/dchoc/DCiDead;->WSVGA:Z

    goto :goto_0

    :cond_5
    invoke-direct {p0, p1}, Lcom/dchoc/DCiDead;->updateActivityTimer(I)Z

    move-result v0

    if-nez v0, :cond_2

    iget-object v0, p0, Lcom/dchoc/DCiDead;->mNextFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    sget-object v1, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eq v0, v1, :cond_6

    iget-object v0, p0, Lcom/dchoc/DCiDead;->mNextFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    sput-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    :cond_6
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_2

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0, p1}, Lcom/dchoc/idead/FlowProcessor;->logicUpdate(I)V

    sget v0, Lcom/dchoc/DCiDead;->mInitialFlowLoadingPercentage:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0}, Lcom/dchoc/idead/FlowProcessor;->getLoadingPercentage()I

    move-result v0

    sput v0, Lcom/dchoc/DCiDead;->mInitialFlowLoadingPercentage:I
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 12

    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/DCiDead;->mGoogleHandler:Lcom/dchoc/Utils/IabHelper;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/Utils/IabHelper;->handleActivityResult(IILandroid/content/Intent;)Z

    move-result v0

    if-nez v0, :cond_2

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onActivityResult :: reqCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " resultCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-super {p0, p1, p2, p3}, Lcom/dchoc/toolkit/DChocMIDlet;->onActivityResult(IILandroid/content/Intent;)V

    :cond_2
    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v0

    if-eqz v0, :cond_3

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "ADD_FACEBOOK_CONNECT  : onActivityResult :: reqCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " resultCode "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/facebook/Session;->getActiveSession()Lcom/facebook/Session;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2, p3}, Lcom/facebook/Session;->onActivityResult(Landroid/app/Activity;IILandroid/content/Intent;)Z

    :cond_3
    const v0, 0x186a0

    if-ne p1, v0, :cond_4

    sget-object v0, Lcom/dchoc/DCiDead;->smAndroidPleaseWaitDialog:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidPaymentManager;->setCurrentRequestState(I)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/windows/WindowMarket;->mPaymentInProgress:Z

    const-string v0, "PJ"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "resultCode:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    packed-switch p2, :pswitch_data_0

    :cond_4
    :goto_1
    :pswitch_0
    const v0, 0x181cd

    if-ne p1, v0, :cond_0

    const/16 v0, 0xb

    if-ne p2, v0, :cond_f

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_5

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Fortumo Transaction - Fortumo Currency"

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

    const-string v1, "Purchase Fortumo Cancelled"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_5
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Transaction Cancelled"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Payment was cancelled by the user."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$15;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$15;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_0

    :pswitch_1
    const-string v0, "com.paypal.android.PAY_KEY"

    invoke-virtual {p3, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x447a0000    # 1000.0f

    div-float/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v0, "USD"

    sget-object v0, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v0

    invoke-static {v0}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v3

    const-string v1, ""

    invoke-static {v0}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCash(I)V

    const-string v10, "Cash"

    new-instance v0, Lcom/dchoc/amagicbox/FederalPayment;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->PAYPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const/16 v4, 0x55

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    const-string v7, "USD"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lcom/dchoc/amagicbox/FederalPayment;-><init>(Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;Ljava/lang/String;IIDLjava/lang/String;J)V

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackPurchase(Lcom/dchoc/amagicbox/FederalPayment;)Z

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_6

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Cash - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " USD"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Cash Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_6
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Cash"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v0, v10

    :goto_2
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/DCiDead;->inAppSalePurchased(Landroid/content/Context;)V

    invoke-static {}, Lcom/dchoc/idead/GameEngine;->getInstance()Lcom/dchoc/idead/GameEngine;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v4, 0x1

    invoke-virtual {v1, v2, v4}, Lcom/dchoc/idead/GameEngine;->setSaveGameState(ZZ)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Transaction Successful"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Thank you for buying "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, ".\n"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$12;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$12;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_1

    :cond_7
    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCoins(I)V

    const-string v10, "Coins"

    new-instance v0, Lcom/dchoc/amagicbox/FederalPayment;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->PAYPAL:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const/16 v4, 0x56

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    const-string v7, "USD"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lcom/dchoc/amagicbox/FederalPayment;-><init>(Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;Ljava/lang/String;IIDLjava/lang/String;J)V

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackPurchase(Lcom/dchoc/amagicbox/FederalPayment;)Z

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_8

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Coins - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " USD"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Coins Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_8
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Coins"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v0, v10

    goto/16 :goto_2

    :pswitch_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v2

    sget-boolean v3, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v3, :cond_9

    invoke-static {v1}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v3

    if-eqz v3, :cond_a

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Cash - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " USD"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Purchase Cash Cancelled"

    invoke-static {v4, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_9
    :goto_3
    invoke-static {v1}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v1

    if-eqz v1, :cond_b

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Cash"

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :goto_4
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Transaction Cancelled"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Cancelled by user.\n"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$13;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$13;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_1

    :cond_a
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Coins - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " USD"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Purchase Coins Cancelled"

    invoke-static {v4, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_3

    :cond_b
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_4

    :pswitch_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getPrice()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/AndroidPaymentManager;->purchaseRequest:Lcom/dchoc/toolkit/PurchaseRequest;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/PurchaseRequest;->getProduct()Lcom/dchoc/toolkit/Product;

    move-result-object v1

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Product;->getDchocId()I

    move-result v1

    invoke-static {v1}, Lcom/dchoc/windows/WindowMarket;->getProductAmount(I)I

    move-result v2

    sget-boolean v3, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v3, :cond_c

    invoke-static {v1}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v3

    if-eqz v3, :cond_d

    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Cash - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " USD"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Purchase Cash Failed"

    invoke-static {v4, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_c
    :goto_5
    invoke-static {v1}, Lcom/dchoc/windows/WindowMarket;->isCashProduct(I)Z

    move-result v1

    if-eqz v1, :cond_e

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Cash"

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    :goto_6
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Transaction Failure"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Unable to complete your transaction, please try again later.\n"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$14;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$14;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_1

    :cond_d
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v3}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " Coins - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " USD"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Level - "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v4, "Purchase Coins Failed"

    invoke-static {v4, v3}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    goto/16 :goto_5

    :cond_e
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v4, "Coins"

    invoke-virtual {v1, v3, v4}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, ""

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCoins()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CANCELLED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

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

    invoke-virtual {v1, v0, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v3}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v2, v3, v1}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    goto/16 :goto_6

    :cond_f
    const/16 v0, 0x16

    if-ne p2, v0, :cond_11

    const-string v0, "AJ"

    const-string v1, "Paypal Failure"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_10

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    const-string v1, "Fortumo Transaction - Fortumo Currency"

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

    const-string v1, "Purchase Fortumo Failed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_10
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Transaction Failed"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Unable to process payment."

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$16;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$16;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_0

    :cond_11
    const/16 v0, 0x21

    if-ne p2, v0, :cond_13

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "messageId"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Transaction Pending"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Request has been sent to Fortumo. You will be notified of the payment status later msgId "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x104000a

    new-instance v3, Lcom/dchoc/DCiDead$17;

    invoke-direct {v3, p0}, Lcom/dchoc/DCiDead$17;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    const/4 v1, 0x1

    sput-boolean v1, Lcom/dchoc/DCiDead;->isFortumoPaymentPending:Z

    iget-object v1, p0, Lcom/dchoc/DCiDead;->mLinkedList:Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_12

    iget-object v1, p0, Lcom/dchoc/DCiDead;->mLinkedList:Ljava/util/Collection;

    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :cond_12
    sget-boolean v0, Lcom/dchoc/DCiDead;->isFortumoPaymentPending:Z

    iget-object v1, p0, Lcom/dchoc/DCiDead;->mLinkedList:Ljava/util/Collection;

    invoke-direct {p0, v0, v1}, Lcom/dchoc/DCiDead;->saveMessageIds(ZLjava/util/Collection;)V

    goto/16 :goto_0

    :cond_13
    const/16 v0, 0x2c

    if-ne p2, v0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->isFortumoPayment:Z

    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "messageId"

    const-wide/16 v2, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Bundle;->getLong(Ljava/lang/String;J)J

    move-result-wide v0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-static {v2, v0, v1}, Lcom/fortumo/android/Fortumo;->getPaymentResponse(Landroid/content/Context;J)Lcom/fortumo/android/PaymentResponse;

    move-result-object v1

    invoke-virtual {v1}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v1}, Lcom/fortumo/android/PaymentResponse;->getPriceCurrency()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v1}, Lcom/fortumo/android/PaymentResponse;->getCreditAmount()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1}, Lcom/fortumo/android/PaymentResponse;->getCreditName()Ljava/lang/String;

    invoke-virtual {v1}, Lcom/fortumo/android/PaymentResponse;->getPaymentCode()Ljava/lang/String;

    move-result-object v2

    const-string v0, ""

    const/4 v3, 0x0

    :try_start_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    :goto_7
    invoke-virtual {v1}, Lcom/fortumo/android/PaymentResponse;->getServiceId()Ljava/lang/String;

    move-result-object v4

    const-string v5, "7bfb829321561b1e6a0a584da2cfd770"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_16

    const-string v10, " Cash "

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCash(I)V

    new-instance v0, Lcom/dchoc/amagicbox/FederalPayment;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FORTUMO:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const/16 v4, 0x55

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lcom/dchoc/amagicbox/FederalPayment;-><init>(Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;Ljava/lang/String;IIDLjava/lang/String;J)V

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackPurchase(Lcom/dchoc/amagicbox/FederalPayment;)Z

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_14

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Cash - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Cash Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_14
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Cash"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v0, v10

    :cond_15
    :goto_8
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/DCiDead;->inAppSalePurchased(Landroid/content/Context;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Transaction Completed"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "You have successfully bought "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " for "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$19;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$19;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_0

    :catch_0
    move-exception v4

    new-instance v4, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v5, "Exception"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const-string v5, "Parsing String to int failed"

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const v5, 0x104000a

    new-instance v6, Lcom/dchoc/DCiDead$18;

    invoke-direct {v6, p0}, Lcom/dchoc/DCiDead$18;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v4, v5, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v4

    invoke-virtual {v4}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_7

    :cond_16
    invoke-virtual {v1}, Lcom/fortumo/android/PaymentResponse;->getServiceId()Ljava/lang/String;

    move-result-object v1

    const-string v4, "0d4f8222bce830c6871c32aa5b7b17af"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_15

    const-string v10, " Coins "

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCoins(I)V

    new-instance v0, Lcom/dchoc/amagicbox/FederalPayment;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FORTUMO:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    const/16 v4, 0x56

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lcom/dchoc/amagicbox/FederalPayment;-><init>(Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;Ljava/lang/String;IIDLjava/lang/String;J)V

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackPurchase(Lcom/dchoc/amagicbox/FederalPayment;)Z

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_17

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Coins - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Coins Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_17
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Coins"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {v11}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v0, v10

    goto/16 :goto_8

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_3
    .end packed-switch
.end method

.method protected onCreateDialog(I)Landroid/app/Dialog;
    .locals 3

    const-string v0, "DEMO.AllJoynService"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onCreateDialog id "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v0, 0x0

    packed-switch p1, :pswitch_data_0

    :goto_0
    return-object v0

    :pswitch_0
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "createWaitingForDevicesDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->createWaitingForDevicesDialog()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    :pswitch_1
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "createWaitingForDevicesDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->createPlayerListDialog()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    :pswitch_2
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "createRequestConfirmationDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->createRequestConfirmationDialog()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    :pswitch_3
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "createWaitingForOtherPlayerResponseDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->createWaitingForOtherPlayerResponseDialog()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    :pswitch_4
    const-string v0, "DEMO.AllJoynService"

    const-string v1, "createOtherPlayerDeclinedDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->createOtherPlayerDeclinedDialog()Landroid/app/Dialog;

    move-result-object v0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
        :pswitch_4
    .end packed-switch
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .locals 2

    const/4 v0, 0x4

    if-ne p1, v0, :cond_1

    sget-boolean v0, Lcom/dchoc/DCiDead;->smImmediateExitOnBackOrPause:Z

    if-eqz v0, :cond_0

    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->shutDownApp()V

    :goto_0
    const/4 v0, 0x1

    :goto_1
    return v0

    :cond_0
    iget-object v0, p0, Lcom/dchoc/DCiDead;->alertHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/dchoc/DCiDead;->alertRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method public pauseApp()V
    .locals 0

    return-void
.end method

.method public pointerEventOccurred(III)V
    .locals 4

    const/4 v3, 0x2

    const/4 v2, 0x0

    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-nez v0, :cond_0

    sget-boolean v0, Lcom/dchoc/idead/GameEngine;->reloading:Z

    if-eqz v0, :cond_2

    :cond_0
    sget-boolean v0, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->smDownloading:Z

    if-eqz v0, :cond_1

    invoke-static {p1, p2}, Lcom/dchoc/spriteobject/AssetServerPackageLoader;->handleSkipButtonClick(II)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {}, Lcom/dchoc/idead/Game;->getInstance()Lcom/dchoc/idead/Game;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/idead/Game;->getCurrentState()I

    move-result v0

    if-ne v0, v3, :cond_3

    sget-object v0, Lcom/dchoc/DCiDead;->smEvents:[[I

    aget-object v0, v0, v2

    aput p1, v0, v2

    sget-object v0, Lcom/dchoc/DCiDead;->smEvents:[[I

    aget-object v0, v0, v2

    const/4 v1, 0x1

    aput p2, v0, v1

    sget-object v0, Lcom/dchoc/DCiDead;->smEvents:[[I

    aget-object v0, v0, v2

    aput p3, v0, v3

    sget-object v0, Lcom/dchoc/DCiDead;->smEvents:[[I

    sget-object v1, Lcom/dchoc/DCiDead;->smGestures:[I

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/DCiDead;->touchEventOccurred([[I[I)V

    goto :goto_0

    :cond_3
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0, p1, p2, p3}, Lcom/dchoc/idead/FlowProcessor;->pointerEventOccurred(III)V

    goto :goto_0
.end method

.method public removeExistingDialog()V
    .locals 2

    const-string v0, "DEMO.AllJoynService"

    const-string v1, "removeExistingDialog"

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    iget v0, p0, Lcom/dchoc/DCiDead;->currentDialogId:I

    packed-switch v0, :pswitch_data_0

    :goto_0
    const/4 v0, -0x1

    iput v0, p0, Lcom/dchoc/DCiDead;->currentDialogId:I

    return-void

    :pswitch_0
    iget v0, p0, Lcom/dchoc/DCiDead;->currentDialogId:I

    invoke-virtual {p0, v0}, Lcom/dchoc/DCiDead;->removeDialog(I)V

    goto :goto_0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
        :pswitch_0
    .end packed-switch
.end method

.method public runGetPaymentStatus()V
    .locals 4

    const/4 v3, 0x0

    const/4 v0, 0x0

    const-string v1, "saved_message_ids"

    invoke-virtual {p0, v1, v3}, Lcom/dchoc/DCiDead;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    iget-object v1, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    const-string v2, "isPaymentPending"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    sput-boolean v1, Lcom/dchoc/DCiDead;->isFortumoPaymentPending:Z

    iget-object v1, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    const-string v2, "messageIds"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget-boolean v2, Lcom/dchoc/DCiDead;->isFortumoPaymentPending:Z

    if-eqz v2, :cond_0

    invoke-direct {p0, v1}, Lcom/dchoc/DCiDead;->retrieveMessageIds(Ljava/lang/String;)Ljava/util/LinkedList;

    move-result-object v1

    iput-object v1, p0, Lcom/dchoc/DCiDead;->mLinkedList:Ljava/util/Collection;

    new-instance v1, Lcom/dchoc/DCiDead$CheckPendingStatus;

    invoke-direct {v1, p0, v0}, Lcom/dchoc/DCiDead$CheckPendingStatus;-><init>(Lcom/dchoc/DCiDead;Lcom/dchoc/DCiDead$1;)V

    check-cast v0, [Landroid/content/Context;

    invoke-virtual {v1, v0}, Lcom/dchoc/DCiDead$CheckPendingStatus;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    :cond_0
    return-void
.end method

.method public setLanguage(I)V
    .locals 1

    iget-boolean v0, p0, Lcom/dchoc/DCiDead;->mInitialized:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/dchoc/DCiDead;->mGameFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0}, Lcom/dchoc/idead/FlowProcessor;->languageChanged()V

    :cond_0
    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->setSelectedLanguage(I)V

    return-void
.end method

.method public shutDownApp()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->notifyDestroyed()V

    return-void
.end method

.method protected startApp()V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljavax/microedition/midlet/MIDletStateChangeException;
        }
    .end annotation

    const/4 v4, 0x0

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_GOOGLE_ANALYTICS:Z

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/dchoc/DCiDead;->m_appStarted:Z

    if-nez v0, :cond_0

    invoke-static {}, Lcom/google/android/apps/analytics/GoogleAnalyticsTracker;->getInstance()Lcom/google/android/apps/analytics/GoogleAnalyticsTracker;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/DCiDead;->tracker:Lcom/google/android/apps/analytics/GoogleAnalyticsTracker;

    iget-object v0, p0, Lcom/dchoc/DCiDead;->tracker:Lcom/google/android/apps/analytics/GoogleAnalyticsTracker;

    const-string v1, "UA-23335700-1"

    const/16 v2, 0x1e

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/google/android/apps/analytics/GoogleAnalyticsTracker;->start(Ljava/lang/String;ILandroid/content/Context;)V

    :cond_0
    iget-boolean v0, p0, Lcom/dchoc/DCiDead;->m_appStarted:Z

    if-nez v0, :cond_2

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->initRateApp(Landroid/content/Context;)V

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/IFAndroidHelper;->setCurrentActivity(Landroid/app/Activity;)V

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/IFAndroidHelper;->isWiFiAvailable()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {}, Lcom/dchoc/IFAndroidHelper;->getInstance()Lcom/dchoc/IFAndroidHelper;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/IFAndroidHelper;->setCurrentActivity(Landroid/app/Activity;)V

    invoke-static {}, Lcom/dchoc/AlljoynConnection;->initialize()V

    invoke-static {}, Lcom/dchoc/AlljoynBridge;->getInstance()Lcom/dchoc/AlljoynBridge;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/AlljoynBridge;->startService()V

    invoke-direct {p0}, Lcom/dchoc/DCiDead;->initHandler()V

    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    sput-object v0, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/DCiDead;->initInAppSale(Landroid/content/Context;)V

    new-instance v0, Lcom/dchoc/amagicbox/CRMSession;

    const/4 v1, 0x0

    invoke-direct {v0, v4, v4, v4, v1}, Lcom/dchoc/amagicbox/CRMSession;-><init>(IIILjava/util/Map;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    const-string v2, "90"

    sget-object v3, Lcom/dchoc/amagicbox/Constants$Env;->PROD:Lcom/dchoc/amagicbox/Constants$Env;

    invoke-static {v1, v2, v3, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->getInstance(Landroid/content/Context;Ljava/lang/String;Lcom/dchoc/amagicbox/Constants$Env;ZLcom/dchoc/amagicbox/CRMSession;)Lcom/dchoc/amagicbox/AMagicBox;

    move-result-object v0

    sput-object v0, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-boolean v0, Lcom/dchoc/DCiDead;->applicationLaunched:Z

    if-eqz v0, :cond_2

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackAppInstalled(Ljava/util/Map;)V

    :cond_2
    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Lcom/dchoc/DCiDead;->m_appStarted:Z

    if-nez v0, :cond_5

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "ZPSIGPCAMTNG4LKQCXZ4"

    invoke-static {v0, v1}, Lcom/flurry/android/FlurryAgent;->onStartSession(Landroid/content/Context;Ljava/lang/String;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->initializeAds(Landroid/content/Context;)V

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v1, "phone"

    invoke-virtual {v0, v1}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/telephony/TelephonyManager;

    invoke-static {v0}, Lcom/dchoc/compat/Compat;->getDeviceId(Landroid/telephony/TelephonyManager;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_3

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_4

    :cond_3
    invoke-static {}, Lcom/dchoc/iphonewrappers/DeviceWrapper;->getUDID()Ljava/lang/String;

    move-result-object v0

    :cond_4
    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->setUserId(Ljava/lang/String;)V

    sget-boolean v0, Lcom/dchoc/DCiDead;->applicationLaunched:Z

    if-eqz v0, :cond_5

    const-string v0, "Application Launched"

    invoke-static {v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;)V

    :cond_5
    invoke-virtual {p0}, Lcom/dchoc/DCiDead;->getKeyHash()V

    invoke-super {p0}, Lcom/dchoc/toolkit/DChocMIDlet;->startApp()V

    return-void

    :catch_0
    move-exception v0

    const-string v0, "1.0.3"

    sput-object v0, Lcom/dchoc/DCiDead;->CURRENT_VERSION:Ljava/lang/String;

    goto :goto_0
.end method

.method public switchFlowProcessor(I)V
    .locals 1

    iget-object v0, p0, Lcom/dchoc/DCiDead;->mGameFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    iput-object v0, p0, Lcom/dchoc/DCiDead;->mNextFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    return-void
.end method

.method public touchEventOccurred([[I[I)V
    .locals 1

    sget-boolean v0, Lcom/dchoc/DCiDead;->mLoading:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/DCiDead;->mCurrentFlowProcessor:Lcom/dchoc/idead/FlowProcessor;

    invoke-virtual {v0, p1, p2}, Lcom/dchoc/idead/FlowProcessor;->touchEventOccurred([[I[I)V

    goto :goto_0
.end method

.method public updateMessageIds(Ljava/util/Collection;Ljava/util/Collection;)V
    .locals 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;",
            "Ljava/util/Collection",
            "<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_0
    :goto_0
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-interface {p1, v0}, Ljava/util/Collection;->remove(Ljava/lang/Object;)Z

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lcom/fortumo/android/Fortumo;->getPaymentResponse(Landroid/content/Context;J)Lcom/fortumo/android/PaymentResponse;

    move-result-object v12

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getBillingStatus()I

    move-result v1

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getCreditAmount()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v3

    :goto_1
    const-string v0, ""

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getServiceId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "7bfb829321561b1e6a0a584da2cfd770"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v10, " Cash "

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCash(I)V

    new-instance v0, Lcom/dchoc/amagicbox/FederalPayment;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FORTUMO:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPaymentCode()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x55

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceCurrency()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lcom/dchoc/amagicbox/FederalPayment;-><init>(Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;Ljava/lang/String;IIDLjava/lang/String;J)V

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackPurchase(Lcom/dchoc/amagicbox/FederalPayment;)Z

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_1

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Cash - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceCurrency()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Cash Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_1
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Cash"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v0, v10

    :cond_2
    :goto_2
    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/DCiDead;->inAppSalePurchased(Landroid/content/Context;)V

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Payment Successful"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "You have successfully bought "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceCurrency()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    new-instance v2, Lcom/dchoc/DCiDead$22;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$22;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0

    :catch_0
    move-exception v0

    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v1, "Exception"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Parsing String to int failed"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x104000a

    new-instance v2, Lcom/dchoc/DCiDead$21;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$21;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setCancelable(Z)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    goto/16 :goto_1

    :cond_3
    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getServiceId()Ljava/lang/String;

    move-result-object v1

    const-string v2, "0d4f8222bce830c6871c32aa5b7b17af"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    const-string v10, " Coins "

    invoke-static {v3}, Lcom/dchoc/idead/player/PlayerProfile;->addInAppPurchaseCoins(I)V

    new-instance v0, Lcom/dchoc/amagicbox/FederalPayment;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;->FORTUMO:Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPaymentCode()Ljava/lang/String;

    move-result-object v2

    const/16 v4, 0x56

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v5

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceCurrency()Ljava/lang/String;

    move-result-object v7

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    invoke-direct/range {v0 .. v9}, Lcom/dchoc/amagicbox/FederalPayment;-><init>(Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;Ljava/lang/String;IIDLjava/lang/String;J)V

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    invoke-virtual {v1, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackPurchase(Lcom/dchoc/amagicbox/FederalPayment;)Z

    sget-boolean v0, Lcom/dchoc/DCiDead;->USE_FLURRY_ANALYTICS:Z

    if-eqz v0, :cond_4

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " Coins - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceCurrency()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level - "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-string v1, "Purchase Coins Completed"

    invoke-static {v1, v0}, Lcom/flurry/android/FlurryAgent;->logEvent(Ljava/lang/String;Ljava/util/Map;)V

    :cond_4
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PRODUCT:Lcom/dchoc/amagicbox/Constants$EventParameter;

    const-string v2, "Coins"

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PAID_CURRENCY_BALANCE:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getCash()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->REAL_CURRENCY_DELTA:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, ""

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getPriceAmount()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/dchoc/amagicbox/AMBHelper;->getRealCurrecyDelta(D)I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->USER_ACTION:Lcom/dchoc/amagicbox/Constants$EventParameter;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$UserAction;->CONFIRMED:Lcom/dchoc/amagicbox/Constants$UserAction;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$UserAction;->getId()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/amagicbox/Constants$EventParameter;->PARAM_1:Lcom/dchoc/amagicbox/Constants$EventParameter;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Level:"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-static {}, Lcom/dchoc/idead/player/PlayerProfile;->getLevel()I

    move-result v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcom/dchoc/DCiDead;->aMBInstance:Lcom/dchoc/amagicbox/AMagicBox;

    sget-object v2, Lcom/dchoc/amagicbox/Constants$EventGroup;->ECONOMY:Lcom/dchoc/amagicbox/Constants$EventGroup;

    invoke-virtual {v2}, Lcom/dchoc/amagicbox/Constants$EventGroup;->getId()Ljava/lang/String;

    move-result-object v2

    sget-object v4, Lcom/dchoc/amagicbox/Constants$EventType;->PURCHASE_PC:Lcom/dchoc/amagicbox/Constants$EventType;

    invoke-virtual {v4}, Lcom/dchoc/amagicbox/Constants$EventType;->getId()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v2, v4, v0}, Lcom/dchoc/amagicbox/AMagicBox;->trackEvent(Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;)Z

    move-object v0, v10

    goto/16 :goto_2

    :cond_5
    invoke-virtual {v12}, Lcom/fortumo/android/PaymentResponse;->getBillingStatus()I

    move-result v1

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v2, "Payment Failed"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, " Payment of message Id "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " failed."

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "OK"

    new-instance v2, Lcom/dchoc/DCiDead$23;

    invoke-direct {v2, p0}, Lcom/dchoc/DCiDead$23;-><init>(Lcom/dchoc/DCiDead;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto/16 :goto_0

    :cond_6
    const-string v0, "saved_message_ids"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Lcom/dchoc/DCiDead;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    iget-object v0, p0, Lcom/dchoc/DCiDead;->paymentMessageIds:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_7

    const-string v1, "isPaymentPending"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    :goto_3
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->isLoadingComplete:Z

    return-void

    :cond_7
    const-string v1, "messageIds"

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    goto :goto_3
.end method
