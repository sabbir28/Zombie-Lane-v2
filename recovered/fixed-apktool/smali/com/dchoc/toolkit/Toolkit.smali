.class public final Lcom/dchoc/toolkit/Toolkit;
.super Ljavax/microedition/lcdui/game/GameCanvas;

# interfaces
.implements Ljavax/microedition/media/PlayerListener;


# static fields
.field private static final BUTTON_WIDTH:I = 0x50

.field private static final CACHE_ALL_TEXTS:Z = false

.field public static final CHANNEL_VOLUME_MAX:I = 0x7f

.field public static final CHANNEL_VOLUME_MIN:I = 0x0

.field private static final CHANNEL_VOLUME_ORIGINAL:I = -0x1

.field public static final CONTINUOUS_LOOPING:I = -0x1

.field private static final DEFAULT_MMAPI_MIDI_RATE_MAX:I = 0xf4240

.field private static final DEFAULT_MMAPI_MIDI_RATE_MIN:I = 0x2710

.field private static final DEFAULT_MMAPI_MIDI_RATE_NORMAL:I = 0x186a0

.field private static final DISABLE_FREE_IMAGE_RESOURCES:Z = false

.field public static final DONT_FORCE_WRITING:I = 0x0

.field private static final DO_NOT_SUPPRESS_KEY_EVENTS:Z = false

.field public static final EVENT_KEY_PRESSED:I = 0x0

.field public static final EVENT_KEY_RELEASED:I = 0x1

.field public static final EVENT_KEY_REPEATED:I = 0x2

.field public static final EVENT_MOUSE_WHEEL_SCROLLED_DOWN:I = 0x4

.field public static final EVENT_MOUSE_WHEEL_SCROLLED_UP:I = 0x5

.field public static final EVENT_POINTER_DRAGGED:I = 0x2

.field public static final EVENT_POINTER_PRESSED:I = 0x0

.field public static final EVENT_POINTER_RELEASED:I = 0x1

.field public static final EVENT_SOFT_KEY_PRESSED:I = 0x3

.field private static FIXED_INDEX:I = 0x0

.field public static final FORCE_WRITING:I = 0x1

.field public static final FREE_RESOURCE_CACHE:I = 0x2

.field public static final FREE_RESOURCE_FILES:I = 0x4

.field public static final FREE_TEXT_CACHE:I = 0x1

.field public static final GMG_JAD_PARAM:Ljava/lang/String; = "DCHOC-GMG-"

.field public static final GMG_LINK_SEPERATOR:Ljava/lang/String; = "!.!"

.field public static final GMG_URL_NOLINK:Ljava/lang/String; = "nolink"

.field public static final GMG_URL_NONE:Ljava/lang/String; = "none"

.field public static final INPUT_TYPE_LOCALIZED_TEXT:I = 0x4

.field public static final INPUT_TYPE_NUMERIC:I = 0x2

.field public static final INPUT_TYPE_PASSWORD:I = 0x5

.field public static final INPUT_TYPE_PHONENUMBER:I = 0x3

.field public static final INPUT_TYPE_TEXT:I = 0x1

.field public static final INPUT_TYPE_USER_NAME:I = 0x0

.field public static final KEY_ACTION:I = 0xc

.field public static final KEY_ACTION_2:I = 0x11

.field public static final KEY_ACTION_3:I = 0x12

.field public static final KEY_ACTION_4:I = 0x7

.field public static final KEY_DOWN:I = 0xf

.field public static final KEY_DOWN_LEFT:I = 0xe

.field public static final KEY_DOWN_RIGHT:I = 0x10

.field public static final KEY_LEFT:I = 0xb

.field public static final KEY_RIGHT:I = 0xd

.field public static final KEY_UP:I = 0x9

.field public static final KEY_UP_LEFT:I = 0x8

.field public static final KEY_UP_RIGHT:I = 0xa

.field private static final LANGUAGE_ID_SHIFT:I = 0x18

.field public static final LANGUAGE_NAME_INDEX:I = 0x0

.field private static final LAST_PRESSED_KEYS_ARRAY_SIZE:I = 0x5

.field private static final LAST_RELEASED_KEYS_ARRAY_SIZE:I = 0x5

.field private static final LAST_REPEATED_KEYS_ARRAY_SIZE:I = 0x5

.field public static final MASK_RESOURCE_INDEX:I = 0xffff

.field public static final MASTER_VOLUME_MAX:I = 0x64

.field public static final MASTER_VOLUME_MIN:I = 0x0

.field private static final MAX_NUM_OF_SOFTKEYS:I = 0x28

.field private static final MIDI_CONTROL:Ljava/lang/String; = "MIDIControl"

.field private static final MIDI_RATE_MAX:I = 0x64

.field private static final MIDI_RATE_MIN:I = 0x1

.field private static final MIDI_RATE_NORMAL:I = 0xa

.field public static final NETWORK_USAGE_LOCATION_ID_CONNECTION_QUERY_LONG:I = 0x1

.field public static final NETWORK_USAGE_LOCATION_ID_CONNECTION_QUERY_SHORT:I = 0x0

.field public static final NETWORK_USAGE_LOCATION_ID_GET_MORE_GAMES_QUERY:I = 0x2

.field public static final NOT_NUMBER_KEY:I = -0x1

.field private static final NO_PACKING:I = 0x0

.field public static final NO_SOFT_KEY:I = -0x1

.field private static final NUMBERLIKE_SYMBOLS:[C

.field private static final OFFSET_RESOURCES_NUMBER:I = 0x4

.field private static final OFFSET_TABLE:I = 0x8

.field private static final PREFETCH_ON_LOADING:Z = false

.field private static final PRELOAD_SOUNDS:Z = false

.field public static final PROPERTY_COUNT:I = 0x19

.field private static final PROPERTY_FILE_NAME:Ljava/lang/String; = "p"

.field public static final PROPERTY_GMG_STATE_NONE_DEFINATION:I = 0x19

.field public static final PROPERTY_ID_:I = 0x9

.field public static final PROPERTY_ID_ASSET_SERVER_URL:I = 0x15

.field public static final PROPERTY_ID_CARRIER_ID:I = 0x2

.field public static final PROPERTY_ID_DEMO_PLAY_COUNT:I = 0xc

.field public static final PROPERTY_ID_DEMO_TIME_LIMIT:I = 0xb

.field public static final PROPERTY_ID_DEMO_URL:I = 0xa

.field public static final PROPERTY_ID_DEVICE_ID:I = 0x1

.field public static final PROPERTY_ID_FEEDBACK_URL:I = 0x12

.field public static final PROPERTY_ID_FREE_TRIAL_UPGRADE_URL:I = 0x14

.field public static final PROPERTY_ID_GAME_SERVER_URL:I = 0xd

.field public static final PROPERTY_ID_GET_MORE_GAMES_URL:I = 0x5

.field public static final PROPERTY_ID_INGAME_ADVERTISING:I = 0xf

.field public static final PROPERTY_ID_INITIAL_STARTUP_LANGUAGE:I = 0x7

.field public static final PROPERTY_ID_ML_SERVER:I = 0x4

.field public static final PROPERTY_ID_NETWORK_COST_TERMS_ID:I = 0x16

.field public static final PROPERTY_ID_NUMERAL_COUNTRY_CODE:I = 0x8

.field public static final PROPERTY_ID_PROMO_URL:I = 0xe

.field public static final PROPERTY_ID_SMS_SHORT_CODE_URL:I = 0x13

.field public static final PROPERTY_ID_USE_CHEAT_CODES:I = 0x10

.field public static final PROPERTY_ID_USE_CHOCOLATE_CLUB:I = 0x17

.field public static final PROPERTY_ID_USE_HYBRID_ML:I = 0x3

.field public static final PROPERTY_ID_USE_MMS_TAF:I = 0x11

.field public static final PROPERTY_ID_USE_PACKAGER_DROPPABLE_CONTENT:I = 0x18

.field public static final PROPERTY_ID_USE_TELL_A_FRIEND:I = 0x6

.field public static final PROPERTY_JAD_ATTRIBUTE:Ljava/lang/String; = "DCHOC-"

.field private static final RESOURCE_PACK_FILE_NAME:Ljava/lang/String; = "r"

.field private static final RESOURCE_STREAM_MEMORY_LEAK:Z = false

.field public static final SELECT_SOFTKEY_INDEX:I = 0x1

.field public static final SHIFT_FILE_ID:I = 0x10

.field private static final SK_AREA_NOT_CALCULATED:I = -0x1

.field public static final SK_ID_ACCEPT:I = 0x1a

.field public static final SK_ID_BACK:I = 0x5

.field public static final SK_ID_BUY:I = 0x14

.field public static final SK_ID_BYE:I = 0x1c

.field public static final SK_ID_CANCEL:I = 0xb

.field public static final SK_ID_CHANGE:I = 0x4

.field public static final SK_ID_CONTINUE:I = 0xf

.field public static final SK_ID_DISCARD:I = 0x19

.field public static final SK_ID_DONE:I = 0xa

.field public static final SK_ID_EDIT:I = 0x3

.field public static final SK_ID_ERASE:I = 0x8

.field public static final SK_ID_EXIT:I = 0x6

.field public static final SK_ID_GET_IT:I = 0x18

.field public static final SK_ID_GET_IT_BROWSE:I = 0x22

.field public static final SK_ID_GO:I = 0x28

.field public static final SK_ID_GO_TO_WAP:I = 0x1f

.field public static final SK_ID_GREENHOUSE:I = 0x27

.field public static final SK_ID_HELP:I = 0x1b

.field public static final SK_ID_HIRE:I = 0x12

.field public static final SK_ID_MANAGE:I = 0x11

.field public static final SK_ID_MENU:I = 0xd

.field public static final SK_ID_NEXT:I = 0xc

.field public static final SK_ID_NO:I = 0x7

.field public static final SK_ID_OK:I = 0x1

.field public static final SK_ID_PAUSE:I = 0x9

.field public static final SK_ID_PLACE:I = 0x16

.field public static final SK_ID_PLAY:I = 0x20

.field public static final SK_ID_POWER_UP:I = 0x26

.field public static final SK_ID_QUIT:I = 0x23

.field public static final SK_ID_RANKING:I = 0x25

.field public static final SK_ID_REGISTER:I = 0x1e

.field public static final SK_ID_RESTART:I = 0x24

.field public static final SK_ID_RETRY:I = 0x17

.field public static final SK_ID_SAVE:I = 0x10

.field public static final SK_ID_SELECT:I = 0x0

.field public static final SK_ID_SEND:I = 0x15

.field public static final SK_ID_SKIP:I = 0xe

.field public static final SK_ID_START:I = 0x13

.field public static final SK_ID_STATS:I = 0x21

.field public static final SK_ID_SYNCHRONIZE:I = 0x1d

.field public static final SK_ID_YES:I = 0x2

.field public static final SK_POSITION_BACK_KEY:I = 0x4

.field public static final SK_POSITION_BY_TYPE:I = 0x0

.field public static final SK_POSITION_LEFT:I = 0x1

.field public static final SK_POSITION_MIDDLE:I = 0x2

.field public static final SK_POSITION_RIGHT:I = 0x3

.field public static final SK_TYPE_BACK:I = 0x2

.field public static final SK_TYPE_EDIT:I = 0x1

.field public static final SK_TYPE_ERASE:I = 0x4

.field public static final SK_TYPE_EXIT:I = 0x3

.field public static final SK_TYPE_OK:I = 0x0

.field private static final SOFTKEY_POOL_BUTTON:I = 0x2

.field private static final SOFTKEY_POOL_IMAGE:I = 0x2

.field private static final SOFTKEY_POOL_LABEL:I = 0x1

.field private static final SOFTKEY_POOL_SHIFT:I = 0x18

.field private static final SOFTKEY_POOL_TID:I = 0x0

.field private static final SOFTKEY_POOL_TYPE:I = 0x3

.field private static final SOUND_FILE_EXTENSIONS:[Ljava/lang/String;

.field private static final SOUND_FORMATS:[Ljava/lang/String;

.field public static final SOUND_FORMAT_AMR_INDEX:I = 0x2

.field public static final SOUND_FORMAT_ILLEGAL:I = -0x1

.field public static final SOUND_FORMAT_MIDI_INDEX:I = 0x0

.field public static final SOUND_FORMAT_MMF_INDEX:I = 0x5

.field public static final SOUND_FORMAT_MP3_INDEX:I = 0x3

.field public static final SOUND_FORMAT_OTT_INDEX:I = 0x4

.field public static final SOUND_FORMAT_SPF_INDEX:I = 0x6

.field public static final SOUND_FORMAT_WAV_INDEX:I = 0x1

.field public static final SOUND_INGAME_VOLUME_DEFAULT:I = 0x3

.field private static final SOUND_LOOPING_BUG:Z = true

.field private static final SOUND_RID_INDICES:[I

.field public static final SOUND_TYPE_FX:I = 0x0

.field public static final SOUND_TYPE_MUSIC:I = 0x1

.field public static final SOUND_VOLUME_MAX:I = 0x5

.field public static final SOUND_VOLUME_OFF:I = 0x0

.field public static final SOURCE_FILESYSTEM:I = 0x0

.field public static final SOURCE_RECORDSTORE:I = 0x1

.field public static final SOURCE_URL:I = 0x2

.field private static final TAG:Ljava/lang/String; = "Toolkit"

.field public static final TOOLKIT_EVENT_KEY_PRESSED:I = 0x3

.field public static final TOOLKIT_EVENT_PAUSE:I = 0x0

.field public static final TOOLKIT_EVENT_RESUME:I = 0x1

.field public static final TOOLKIT_EVENT_UPDATE_LOGIC:I = 0x2

.field private static final TURN_OFF:I = 0x0

.field private static final UNICODE_ARABIC_CHARACTER_RANGE_START_INDEX:I = 0x600

.field private static final UNICODE_ARABIC_CHARACTER_RANGE_STOP_INDEX:I = 0x6ff

.field private static final USE_DEFAULT_VOLUME:Z = true

.field private static final USE_IMAGE_CACHING:Z = false

.field private static USE_INGAME_CHANNEL_VOLUME_CONTROL:Z = false

.field private static USE_INGAME_MASTER_VOLUME_CONTROL:Z = false

.field private static USE_INGAME_RATE_CONTROL:Z = false

.field private static final USE_INGAME_VOLUME_CONTROL:Z = false

.field private static final USE_LOCALIZED_RESOURCES:Z = false

.field private static final USE_RESOURCE_CACHING:Z = false

.field private static final USE_TEXT_CACHING:Z = false

.field private static final VIRTUAL_KEY_ICON_HEIGHT:I = 0x0

.field private static final VIRTUAL_KEY_ICON_WIDTH:I = 0x0

.field private static final VOLUME_CONTROL:Ljava/lang/String; = "VolumeControl"

.field private static final VOLUME_STEP_MMAPI:I = 0x14

.field public static isKeyPressed:Z

.field public static isKeyReleased:Z

.field public static isKeyRepeated:Z

.field public static lockScreenInterrupt:Z

.field private static m_controllerPrevDir:I

.field private static showLeftSoftKey:Z

.field private static showRightSoftKey:Z

.field private static smCurrentKeyMappingLanguage:Ljava/lang/String;

.field private static smKeyMappings:[[[C

.field private static smLangugeBytes:[B

.field private static smMIDIController:Ljavax/microedition/media/control/MIDIControl;

.field private static smRateController:Ljavax/microedition/media/control/RateControl;

.field public static smResourcePath:Ljava/lang/String;

.field private static sm_androidMediaPlayer:Landroid/media/MediaPlayer;

.field private static sm_backSoftKey:I

.field private static sm_bufferedPressedKeyIndex:I

.field private static sm_bufferedPressedKeys:[I

.field private static sm_bufferedReleasedKeyIndex:I

.field private static sm_bufferedReleasedKeys:[I

.field private static sm_bufferedRepeatedKeyIndex:I

.field private static sm_bufferedRepeatedKeys:[I

.field private static sm_currentMusic:Ljavax/microedition/media/Player;

.field private static sm_currentMusicRID:I

.field private static sm_currentSoundEffect:Ljavax/microedition/media/Player;

.field private static sm_currentSoundEffectRID:I

.field private static sm_current_master_volume:I

.field private static sm_current_midi_channels_volume:[I

.field private static sm_current_rate:I

.field private static sm_dataSource:I

.field private static sm_graphics:Ljavax/microedition/lcdui/Graphics;

.field private static sm_ignoreStopEvents:Z

.field private static sm_inputType:I

.field private static sm_instance:Lcom/dchoc/toolkit/Toolkit;

.field private static sm_languageCode:[Ljava/lang/String;

.field private static sm_languageName:[[Ljava/lang/String;

.field private static sm_lastPressedKeyIndex:I

.field private static sm_lastPressedKeys:[I

.field private static sm_leftButton:Lcom/dchoc/toolkit/IButton;

.field private static sm_leftButtonScreenAnchor:I

.field private static sm_leftButtonXMargin:I

.field private static sm_leftButtonYMargin:I

.field private static sm_leftSoftKey:I

.field private static sm_leftSoftKeyLabel:Ljava/lang/String;

.field private static sm_leftSoftKeyType:I

.field private static sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;

.field private static sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

.field private static sm_loadedFileData:[B

.field private static sm_loadedFileName:Ljava/lang/String;

.field private static sm_localizedResourceMapping:Ljava/util/Hashtable;

.field private static sm_mouse:Lcom/dchoc/toolkit/IMouse;

.field private static sm_musicLoopsLeft:I

.field private static sm_musicVolume:I

.field public static sm_okToPaint:Z

.field private static sm_paymentManager:Lcom/dchoc/toolkit/IPaymentManager;

.field private static sm_prevoiusControllerEvents:[Z

.field private static sm_properties:[Ljava/lang/String;

.field private static sm_readOnly:Z

.field private static sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;

.field private static sm_resourceCache:Ljava/util/Hashtable;

.field private static sm_returnSoftkeyIcon:Ljavax/microedition/lcdui/Image;

.field private static sm_rightButton:Lcom/dchoc/toolkit/IButton;

.field private static sm_rightButtonScreenAnchor:I

.field private static sm_rightButtonXMargin:I

.field private static sm_rightButtonYMargin:I

.field private static sm_rightSoftKey:I

.field private static sm_rightSoftKeyLabel:Ljava/lang/String;

.field private static sm_rightSoftKeyType:I

.field private static sm_screenHeight:I

.field private static sm_screenRatioNotSupported:Z

.field private static sm_screenRatioNotSupportedText:[Ljava/lang/String;

.field private static sm_screenWidth:I

.field private static sm_selectedLanguage:I

.field private static sm_serverSocketConnection:Lcom/dchoc/toolkit/IServerSocketConnection;

.field private static sm_settingAnotherDisplayable:Z

.field private static sm_settingAsCurrent:Z

.field private static sm_skipSounds:Z

.field private static sm_softKeyFont:Ljavax/microedition/lcdui/Font;

.field private static sm_softKeyLabels:[Ljava/lang/String;

.field private static sm_softKeyPool:Ljava/util/Hashtable;

.field private static sm_softKeyTids:[I

.field private static sm_softKeyTypes:[I

.field private static sm_softkeyAreaHeight:I

.field private static sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

.field private static sm_soundCache:[[Ljavax/microedition/media/Player;

.field private static sm_soundEffectLoopsLeft:I

.field private static sm_soundEffectVolume:I

.field private static sm_soundEffects:[Ljava/util/Vector;

.field private static sm_soundIndex:Ljava/util/Hashtable;

.field private static sm_soundTimeStamp:J

.field private static sm_sounds:Ljava/util/Hashtable;

.field private static sm_textCache:[Ljava/lang/String;

.field private static sm_textIndex:[C

.field private static sm_thirdSoftKey:I

.field private static sm_thirdSoftKeyLabel:Ljava/lang/String;

.field private static sm_thirdSoftKeyType:I

.field private static sm_twitterConnection:Lcom/dchoc/toolkit/ITwitterConnection;

.field private static sm_vibraEnabled:Z

.field private static sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

.field private static sm_wcrmClient:Lcom/dchoc/toolkit/IWcrmClient;

.field private static virtual_keypad:Ljavax/microedition/lcdui/Image;


# instance fields
.field private sm_buffer:Ljavax/microedition/lcdui/Image;

.field private sm_letterboxImage:[Ljavax/microedition/lcdui/Image;

.field private sm_screenX:I

.field private sm_screenY:I


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v6, 0x1

    const/4 v5, -0x1

    const/4 v4, 0x3

    const/4 v3, 0x2

    const/4 v2, 0x0

    sput v3, Lcom/dchoc/toolkit/Toolkit;->sm_leftButtonXMargin:I

    sput v3, Lcom/dchoc/toolkit/Toolkit;->sm_leftButtonYMargin:I

    sput v3, Lcom/dchoc/toolkit/Toolkit;->sm_rightButtonXMargin:I

    sput v3, Lcom/dchoc/toolkit/Toolkit;->sm_rightButtonYMargin:I

    const/16 v0, 0x28

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_rightButtonScreenAnchor:I

    const/16 v0, 0x24

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_leftButtonScreenAnchor:I

    sput v5, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyAreaHeight:I

    sput-boolean v2, Lcom/dchoc/toolkit/Toolkit;->isKeyPressed:Z

    sput-boolean v2, Lcom/dchoc/toolkit/Toolkit;->isKeyReleased:Z

    sput-boolean v2, Lcom/dchoc/toolkit/Toolkit;->isKeyRepeated:Z

    sput-boolean v2, Lcom/dchoc/toolkit/Toolkit;->lockScreenInterrupt:Z

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "audio/midi"

    aput-object v1, v0, v2

    const-string v1, "audio/wav"

    aput-object v1, v0, v6

    const-string v1, "audio/amr"

    aput-object v1, v0, v3

    const-string v1, "audio/mpeg"

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->SOUND_FORMATS:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, ".mid"

    aput-object v1, v0, v2

    const-string v1, ".wav"

    aput-object v1, v0, v6

    const-string v1, ".amr"

    aput-object v1, v0, v3

    const-string v1, ".mp3"

    aput-object v1, v0, v4

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->SOUND_FILE_EXTENSIONS:[Ljava/lang/String;

    sput v5, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    sput-boolean v2, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_RATE_CONTROL:Z

    sput-boolean v2, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_MASTER_VOLUME_CONTROL:Z

    sput-boolean v2, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_CHANNEL_VOLUME_CONTROL:Z

    new-array v0, v4, [C

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->NUMBERLIKE_SYMBOLS:[C

    const-string v0, ""

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    const/16 v0, 0x3e8

    sput v0, Lcom/dchoc/toolkit/Toolkit;->FIXED_INDEX:I

    const/16 v0, 0x31

    new-array v0, v0, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->SOUND_RID_INDICES:[I

    return-void

    :array_0
    .array-data 2
        0x23s
        0x2212s
        0x2ds
    .end array-data

    nop

    :array_1
    .array-data 4
        0x7f040030
        -0x1
        0x7f04001f
        0x7f04002a
        0x7f04002c
        0x7f04002d
        0x7f04002e
        0x7f04002f
        0x7f040000
        0x7f040001
        0x7f040002
        0x7f040003
        0x7f040004
        0x7f040005
        0x7f040006
        0x7f040007
        0x7f040008
        0x7f040009
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        -0x1
        0x7f040010
        -0x1
        0x7f040012
        0x7f040013
        0x7f040015
        0x7f040016
        0x7f040017
        0x7f040018
        0x7f040019
        0x7f04001a
        0x7f04001b
        0x7f04001c
        0x7f04001d
        0x7f04001e
        0x7f040020
        0x7f040021
        0x7f040022
        0x7f040023
        0x7f040024
        0x7f040025
        0x7f040026
        0x7f040027
        0x7f040028
        0x7f040029
        0x7f04002b
    .end array-data
.end method

.method public constructor <init>()V
    .locals 3

    const/4 v2, 0x5

    const/4 v1, -0x1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Ljavax/microedition/lcdui/game/GameCanvas;-><init>(Z)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Lcom/dchoc/toolkit/Toolkit;->setFullScreenMode(Z)V

    new-array v0, v2, [I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    new-array v0, v2, [I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeys:[I

    new-array v0, v2, [I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeys:[I

    new-array v0, v2, [I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeys:[I

    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeyIndex:I

    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeyIndex:I

    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeyIndex:I

    return-void
.end method

.method public static create(Lcom/dchoc/toolkit/DChocMIDlet;)V
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/Toolkit;

    invoke-direct {v0}, Lcom/dchoc/toolkit/Toolkit;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    :cond_0
    sput-object p0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    return-void
.end method

.method public static createPlayer(I)Ljavax/microedition/media/Player;
    .locals 3

    :try_start_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->SOUND_FILE_EXTENSIONS:[Ljava/lang/String;

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->getSoundFormat(I)I

    move-result v2

    aget-object v1, v1, v2

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljavax/microedition/media/Manager;->createPlayer(Ljava/lang/String;)Ljavax/microedition/media/Player;

    move-result-object v0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-interface {v0, v1}, Ljavax/microedition/media/Player;->addPlayerListener(Ljavax/microedition/media/PlayerListener;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception v0

    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static createPlayers(II)[Ljavax/microedition/media/Player;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static createSoftKey(IILjavax/microedition/lcdui/Image;I)V
    .locals 3

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    or-int/lit8 v2, p0, 0x0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p1}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x1000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    if-eqz p2, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x2000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x3000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    new-instance v2, Ljava/lang/Integer;

    invoke-direct {v2, p3}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1, v2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static createSoftKeyButton(IILcom/dchoc/toolkit/IButton;I)V
    .locals 3

    const/4 v0, 0x0

    invoke-static {p0, p1, v0, p3}, Lcom/dchoc/toolkit/Toolkit;->createSoftKey(IILjavax/microedition/lcdui/Image;I)V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x2000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1, p2}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static doRepaint()V
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isGlReady()Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getInstance()Lcom/dchoc/toolkit/Toolkit;

    move-result-object v0

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Toolkit;->makeGl()Z

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Toolkit;->isGLReady()Z

    move-result v0

    if-eqz v0, :cond_1

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_okToPaint:Z

    if-nez v0, :cond_1

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_okToPaint:Z

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v0

    invoke-interface {v0}, Ljavax/microedition/lcdui/IDCView;->doRequestRender()V

    :cond_1
    return-void
.end method

.method private static drawScreenRatioNotSupportedWarningScreen(Ljavax/microedition/lcdui/Graphics;)V
    .locals 5

    const/4 v0, 0x0

    const v1, 0xffffff

    invoke-virtual {p0, v1}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Toolkit;->getWidth()I

    move-result v1

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Toolkit;->getHeight()I

    move-result v2

    invoke-virtual {p0, v0, v0, v1, v2}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyFont:Ljavax/microedition/lcdui/Font;

    invoke-virtual {p0, v1}, Ljavax/microedition/lcdui/Graphics;->setFont(Ljavax/microedition/lcdui/Font;)V

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupportedText:[Ljava/lang/String;

    if-nez v1, :cond_0

    const/4 v1, -0x2

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/String;

    const/16 v3, 0x9a7

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v2, v0

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_screenWidth:I

    sget v3, Lcom/dchoc/toolkit/Toolkit;->sm_screenWidth:I

    div-int/lit8 v3, v3, 0x8

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyFont:Ljavax/microedition/lcdui/Font;

    invoke-static {v1, v2, v3}, Lcom/dchoc/toolkit/Toolkit;->splitText(Ljava/lang/String;ILjavax/microedition/lcdui/Font;)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupportedText:[Ljava/lang/String;

    :cond_0
    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Toolkit;->getHeight()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupportedText:[Ljava/lang/String;

    array-length v2, v2

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyFont:Ljavax/microedition/lcdui/Font;

    invoke-virtual {v3}, Ljavax/microedition/lcdui/Font;->getHeight()I

    move-result v3

    mul-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    sub-int/2addr v1, v2

    :goto_0
    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupportedText:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v2}, Lcom/dchoc/toolkit/Toolkit;->getWidth()I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyFont:Ljavax/microedition/lcdui/Font;

    sget-object v4, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupportedText:[Ljava/lang/String;

    aget-object v4, v4, v0

    invoke-virtual {v3, v4}, Ljavax/microedition/lcdui/Font;->stringWidth(Ljava/lang/String;)I

    move-result v3

    div-int/lit8 v3, v3, 0x2

    sub-int/2addr v2, v3

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupportedText:[Ljava/lang/String;

    aget-object v3, v3, v0

    const/16 v4, 0x14

    invoke-virtual {p0, v3, v2, v1, v4}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyFont:Ljavax/microedition/lcdui/Font;

    invoke-virtual {v2}, Ljavax/microedition/lcdui/Font;->getHeight()I

    move-result v2

    add-int/2addr v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private static drawSoftKeyLabels(Ljavax/microedition/lcdui/Graphics;)V
    .locals 10

    const/4 v3, 0x2

    const/4 v9, -0x1

    const/4 v8, 0x0

    const/16 v7, 0x28

    const/16 v5, 0x24

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isSoftKeyVisible()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    add-int/lit8 v4, v0, -0x2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-virtual {p0, v8, v8, v0, v1}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyFont:Ljavax/microedition/lcdui/Font;

    invoke-virtual {p0, v0}, Ljavax/microedition/lcdui/Graphics;->setFont(Ljavax/microedition/lcdui/Font;)V

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->showLeftSoftKey:Z

    if-eqz v0, :cond_2

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    if-eq v0, v9, :cond_2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_3

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;III)V

    :cond_2
    :goto_1
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->showRightSoftKey:Z

    if-eqz v0, :cond_0

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    if-eq v0, v9, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    add-int/lit8 v1, v6, -0x2

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v6, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    invoke-virtual {v3, v6}, Lcom/dchoc/imagefont/ImageFont;->stringWidth(Ljava/lang/String;)I

    move-result v3

    sub-int v3, v1, v3

    move-object v1, p0

    invoke-virtual/range {v0 .. v5}, Lcom/dchoc/imagefont/ImageFont;->drawString(Ljavax/microedition/lcdui/Graphics;Ljava/lang/String;III)V

    goto :goto_0

    :cond_3
    const/4 v0, 0x3

    add-int/lit8 v1, v4, -0x1

    invoke-virtual {p0, v8}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    invoke-virtual {p0, v2, v3, v1, v5}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p0, v2, v0, v3, v5}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    const/4 v3, 0x4

    invoke-virtual {p0, v2, v3, v1, v5}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v2, v0, v3, v5}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    const v2, 0xffffff

    invoke-virtual {p0, v2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    invoke-virtual {p0, v2, v0, v1, v5}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    goto :goto_1

    :cond_4
    add-int/lit8 v0, v6, -0x2

    add-int/lit8 v1, v4, -0x1

    invoke-virtual {p0, v8}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    add-int/lit8 v3, v0, -0x1

    invoke-virtual {p0, v2, v3, v1, v7}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    add-int/lit8 v3, v1, -0x1

    invoke-virtual {p0, v2, v0, v3, v7}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    add-int/lit8 v3, v0, 0x1

    invoke-virtual {p0, v2, v3, v1, v7}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    add-int/lit8 v3, v1, 0x1

    invoke-virtual {p0, v2, v0, v3, v7}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    const v2, 0xffffff

    invoke-virtual {p0, v2}, Ljavax/microedition/lcdui/Graphics;->setColor(I)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    invoke-virtual {p0, v2, v0, v1, v7}, Ljavax/microedition/lcdui/Graphics;->drawString(Ljava/lang/String;III)V

    goto/16 :goto_0
.end method

.method public static drawVirtualKeypad(Ljavax/microedition/lcdui/Graphics;)V
    .locals 4

    const/4 v3, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Toolkit;->getHeight()I

    move-result v1

    invoke-virtual {p0, v3, v3, v0, v1}, Ljavax/microedition/lcdui/Graphics;->setClip(IIII)V

    invoke-virtual {p0, v3, v3, v3}, Ljavax/microedition/lcdui/Graphics;->setColor(III)V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->virtual_keypad:Ljavax/microedition/lcdui/Image;

    invoke-virtual {v2}, Ljavax/microedition/lcdui/Image;->getHeight()I

    move-result v2

    invoke-virtual {p0, v3, v0, v1, v2}, Ljavax/microedition/lcdui/Graphics;->fillRect(IIII)V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->virtual_keypad:Ljavax/microedition/lcdui/Image;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    const/16 v2, 0x14

    invoke-virtual {p0, v0, v3, v1, v2}, Ljavax/microedition/lcdui/Graphics;->drawImage(Ljavax/microedition/lcdui/Image;III)V

    return-void
.end method

.method public static enableWritingToRecordStore(Z)V
    .locals 1

    if-nez p0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_readOnly:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private static fetchRateController()V
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    const-string v1, "RateControl"

    invoke-interface {v0, v1}, Ljavax/microedition/media/Player;->getControl(Ljava/lang/String;)Ljavax/microedition/media/Control;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/control/RateControl;

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    :goto_0
    return-void

    :cond_0
    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    goto :goto_0
.end method

.method public static forceBacklightOn()V
    .locals 0

    return-void
.end method

.method public static freeHeap()V
    .locals 1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileName:Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    return-void
.end method

.method public static freeHeap(I)V
    .locals 2

    const/4 v1, 0x0

    and-int/lit8 v0, p0, 0x4

    if-eqz v0, :cond_0

    sput-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileName:Ljava/lang/String;

    sput-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    :cond_0
    return-void
.end method

.method public static freeResource(I)V
    .locals 0

    return-void
.end method

.method public static freeSoftKey(I)V
    .locals 3

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    or-int/lit8 v2, p0, 0x0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x1000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x2000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x3000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static freeText(I)V
    .locals 0

    return-void
.end method

.method public static getBacklightControlEnabled()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public static getButton(I)Lcom/dchoc/toolkit/IButton;
    .locals 3

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x2000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/toolkit/IButton;

    return-object v0
.end method

.method public static getChannelVolume(I)I
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    aget v0, v0, p0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getChocolateClubCode()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getCurrentRate()I
    .locals 1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_rate:I

    return v0
.end method

.method public static getHTTPConnection()Lcom/dchoc/toolkit/IHTTPConnection;
    .locals 1

    new-instance v0, Lcom/dchoc/toolkit/DChocHTTPConnection;

    invoke-direct {v0}, Lcom/dchoc/toolkit/DChocHTTPConnection;-><init>()V

    return-object v0
.end method

.method public static getImage(I)Ljavax/microedition/lcdui/Image;
    .locals 1

    const/4 v0, -0x1

    invoke-static {p0, v0}, Lcom/dchoc/toolkit/Toolkit;->getImage(IB)Ljavax/microedition/lcdui/Image;

    move-result-object v0

    return-object v0
.end method

.method public static getImage(IB)Ljavax/microedition/lcdui/Image;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_0

    if-nez v0, :cond_0

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ".png"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljavax/microedition/lcdui/Image;->createImage(Ljava/lang/String;)Ljavax/microedition/lcdui/Image;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method private static getIndex(I)I
    .locals 3

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->SOUND_RID_INDICES:[I

    array-length v2, v2

    if-ge v0, v2, :cond_1

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->SOUND_RID_INDICES:[I

    aget v2, v2, v0

    if-ne v2, p0, :cond_0

    :goto_1
    return v0

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    move v0, v1

    goto :goto_1
.end method

.method public static getInputKeyMapping(II)[C
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getInputType()I
    .locals 1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_inputType:I

    return v0
.end method

.method public static getInstance()Lcom/dchoc/toolkit/Toolkit;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    return-object v0
.end method

.method public static getJadPropertyValue(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/DChocMIDlet;->getInstance()Lcom/dchoc/toolkit/DChocMIDlet;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/dchoc/toolkit/DChocMIDlet;->getAppProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getLanguageDescriptions()[[Ljava/lang/String;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_languageName:[[Ljava/lang/String;

    return-object v0
.end method

.method public static getLicenseManager()Lcom/dchoc/toolkit/ILicenseManager;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/FreeTrial;

    invoke-direct {v0}, Lcom/dchoc/toolkit/FreeTrial;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_licenseManager:Lcom/dchoc/toolkit/ILicenseManager;

    return-object v0
.end method

.method public static getMasterVolume()I
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_master_volume:I

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getMaxSupportedRate()I
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->fetchRateController()V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    invoke-interface {v0}, Ljavax/microedition/media/control/RateControl;->getMaxRate()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x186a0

    goto :goto_0
.end method

.method public static getMinSupportedRate()I
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->fetchRateController()V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    invoke-interface {v0}, Ljavax/microedition/media/control/RateControl;->getMinRate()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const v0, 0x186a0

    goto :goto_0
.end method

.method public static getMouse()Lcom/dchoc/toolkit/IMouse;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getMusicVolume()I
    .locals 1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    return v0
.end method

.method public static getNetworkUsageTerms(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    if-eqz v0, :cond_0

    :goto_0
    return-object v0

    :cond_0
    const-string v0, ""

    goto :goto_0
.end method

.method public static getNumberAsString(I)Ljava/lang/String;
    .locals 5

    const/4 v2, 0x3

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->reverse()Ljava/lang/StringBuffer;

    move-result-object v3

    const/16 v0, 0xbd1

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v0, ","

    :cond_0
    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    sub-int/2addr v4, v2

    if-ge v1, v4, :cond_1

    add-int v4, v1, v2

    invoke-virtual {v3, v4, v0}, Ljava/lang/StringBuffer;->insert(ILjava/lang/String;)Ljava/lang/StringBuffer;

    add-int/lit8 v2, v2, 0x1

    add-int/lit8 v1, v1, 0x3

    goto :goto_0

    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->reverse()Ljava/lang/StringBuffer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static getNumberForKey(I)I
    .locals 1

    const/4 v0, 0x7

    if-lt p0, v0, :cond_0

    const/16 v0, 0x10

    if-gt p0, v0, :cond_0

    add-int/lit8 v0, p0, -0x7

    :goto_0
    return v0

    :cond_0
    const/4 v0, -0x1

    goto :goto_0
.end method

.method private static getPlayer(I)Ljavax/microedition/media/Player;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method private static getPlayers(I)[Ljavax/microedition/media/Player;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getRenderingPlatform()Lcom/dchoc/toolkit/IRenderingPlatform;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;

    invoke-direct {v0}, Lcom/dchoc/toolkit/MIDP2RenderingPlatform;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_renderingPlatform:Lcom/dchoc/toolkit/IRenderingPlatform;

    return-object v0
.end method

.method public static getResourceByteArray(I)Lcom/dchoc/toolkit/DChocByteArray;
    .locals 6

    const/4 v0, 0x0

    const/16 v5, 0x1a

    const/4 v4, -0x1

    invoke-static {v5}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    if-eq p0, v4, :cond_2

    ushr-int/lit8 v1, p0, 0x10

    const v2, 0xffff

    and-int/2addr v2, p0

    if-nez v1, :cond_3

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :try_start_0
    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    if-nez v2, :cond_0

    :goto_0
    return-object v0

    :cond_0
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    :goto_1
    if-eq v1, v4, :cond_1

    invoke-virtual {v3, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_2
    invoke-static {v5}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    goto :goto_0

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->loadFile(Ljava/lang/String;)Z

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    array-length v0, v0

    const/4 v1, 0x4

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getResourceInt(I)I

    move-result v1

    mul-int/lit8 v3, v2, 0x4

    add-int/lit8 v3, v3, 0x8

    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->getResourceInt(I)I

    move-result v3

    add-int/lit8 v1, v1, -0x1

    if-ne v2, v1, :cond_4

    sub-int/2addr v0, v3

    :goto_3
    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    invoke-static {v1, v3, v0}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    goto :goto_2

    :cond_4
    mul-int/lit8 v0, v2, 0x4

    add-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x4

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceInt(I)I

    move-result v0

    sub-int/2addr v0, v3

    goto :goto_3

    :catch_0
    move-exception v1

    goto :goto_2
.end method

.method public static getResourceByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;
    .locals 5

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const/16 v2, 0x2f

    if-eq v1, v2, :cond_0

    const-string v1, "flat--"

    invoke-virtual {p0, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    invoke-static {p0}, Lcom/dchoc/iphonewrappers/FileWrapper;->fileExists(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    invoke-static {p0}, Lcom/dchoc/iphonewrappers/FileWrapper;->loadFile(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v1

    :goto_0
    if-nez v1, :cond_3

    :goto_1
    return-object v0

    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v1

    move-object v2, v1

    :goto_2
    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    :goto_3
    const/4 v4, -0x1

    if-eq v1, v4, :cond_2

    invoke-virtual {v3, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    goto :goto_3

    :cond_2
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v4

    invoke-static {v1, v2, v4}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_1

    :catch_1
    move-exception v1

    goto :goto_1

    :cond_3
    move-object v2, v1

    goto :goto_2

    :cond_4
    move-object v1, v0

    goto :goto_0
.end method

.method public static getResourceBytes(I)[B
    .locals 5

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-eq p0, v1, :cond_1

    if-nez v0, :cond_1

    ushr-int/lit8 v1, p0, 0x10

    const v2, 0xffff

    and-int/2addr v2, p0

    if-nez v1, :cond_2

    invoke-static {v2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v1

    :try_start_0
    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/InputStream;->available()I

    move-result v1

    new-array v0, v1, [B

    const/4 v1, 0x0

    array-length v3, v0

    invoke-virtual {v2, v0, v1, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v1

    :goto_0
    array-length v3, v0

    if-ge v1, v3, :cond_0

    array-length v3, v0

    sub-int/2addr v3, v1

    invoke-virtual {v2, v0, v1, v3}, Ljava/io/InputStream;->read([BII)I

    move-result v3

    add-int/2addr v1, v3

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_1
    return-object v0

    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "r"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->loadFile(Ljava/lang/String;)Z

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    invoke-static {v2, v0}, Lcom/dchoc/toolkit/Toolkit;->getResourceBytesFromLoadedFile(I[B)[B

    move-result-object v0

    goto :goto_1

    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method public static getResourceBytes(Ljava/lang/String;)[B
    .locals 5

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    :try_start_0
    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v2

    new-instance v3, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v3}, Ljava/io/ByteArrayOutputStream;-><init>()V

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    :goto_0
    const/4 v4, -0x1

    if-eq v1, v4, :cond_0

    invoke-virtual {v3, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    invoke-virtual {v2}, Ljava/io/InputStream;->read()I

    move-result v1

    goto :goto_0

    :cond_0
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object v0

    invoke-virtual {v3}, Ljava/io/ByteArrayOutputStream;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :cond_1
    :goto_1
    return-object v0

    :catch_0
    move-exception v1

    goto :goto_1
.end method

.method private static getResourceBytesFromLoadedFile(I[B)[B
    .locals 4

    array-length v0, p1

    const/4 v1, 0x4

    invoke-static {v1, p1}, Lcom/dchoc/toolkit/Toolkit;->getResourceInt(I[B)I

    move-result v1

    mul-int/lit8 v2, p0, 0x4

    add-int/lit8 v2, v2, 0x8

    invoke-static {v2, p1}, Lcom/dchoc/toolkit/Toolkit;->getResourceInt(I[B)I

    move-result v2

    add-int/lit8 v1, v1, -0x1

    if-ne p0, v1, :cond_0

    sub-int/2addr v0, v2

    :goto_0
    new-array v1, v0, [B

    const/4 v3, 0x0

    invoke-static {p1, v2, v1, v3, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v1

    :cond_0
    mul-int/lit8 v0, p0, 0x4

    add-int/lit8 v0, v0, 0x8

    add-int/lit8 v0, v0, 0x4

    invoke-static {v0, p1}, Lcom/dchoc/toolkit/Toolkit;->getResourceInt(I[B)I

    move-result v0

    sub-int/2addr v0, v2

    goto :goto_0
.end method

.method private static getResourceInt(I)I
    .locals 3

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    aget-byte v0, v0, p0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    add-int/lit8 v2, p0, 0x1

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    add-int/lit8 v2, p0, 0x2

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    add-int/lit8 v2, p0, 0x3

    aget-byte v1, v1, v2

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method private static getResourceInt(I[B)I
    .locals 2

    aget-byte v0, p1, p0

    and-int/lit16 v0, v0, 0xff

    shl-int/lit8 v0, v0, 0x18

    add-int/lit8 v1, p0, 0x1

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x10

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x2

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    or-int/2addr v0, v1

    add-int/lit8 v1, p0, 0x3

    aget-byte v1, p1, v1

    and-int/lit16 v1, v1, 0xff

    or-int/2addr v0, v1

    return v0
.end method

.method public static getResourceStream(I)Ljava/io/DataInputStream;
    .locals 3

    const/4 v0, -0x1

    if-eq p0, v0, :cond_0

    new-instance v0, Ljava/io/DataInputStream;

    new-instance v1, Ljava/io/ByteArrayInputStream;

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->getResourceBytes(I)[B

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v1}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static getScreenHeight()I
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Toolkit;->getWidth()I

    move-result v0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v1}, Lcom/dchoc/toolkit/Toolkit;->getHeight()I

    move-result v1

    if-ge v0, v1, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public static getScreenWidth()I
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Toolkit;->getWidth()I

    move-result v1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Toolkit;->getHeight()I

    move-result v0

    if-le v0, v1, :cond_0

    :goto_0
    return v0

    :cond_0
    move v0, v1

    goto :goto_0
.end method

.method public static getSelectedLanguageCode()Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_languageCode:[Ljava/lang/String;

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_selectedLanguage:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static getSelectedLanguageIndex()I
    .locals 1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_selectedLanguage:I

    return v0
.end method

.method public static getServerSocketConnection()Lcom/dchoc/toolkit/IServerSocketConnection;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getSoftKey(I)I
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_0

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x3

    if-ne p0, v0, :cond_1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    goto :goto_0

    :cond_1
    const/4 v0, 0x4

    if-ne p0, v0, :cond_2

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_backSoftKey:I

    goto :goto_0

    :cond_2
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public static getSoftKeyAreaHeight()I
    .locals 1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyAreaHeight:I

    return v0
.end method

.method public static getSoftKeyType(I)I
    .locals 3

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x3000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    return v0
.end method

.method public static getSoftkeyImageFont()Lcom/dchoc/imagefont/ImageFont;
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    return-object v0
.end method

.method public static getSoundEffectVolume()I
    .locals 1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffectVolume:I

    return v0
.end method

.method private static getSoundFormat(I)I
    .locals 1

    sparse-switch p0, :sswitch_data_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :sswitch_0
    const/4 v0, 0x3

    goto :goto_0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x1 -> :sswitch_0
        0x7f040030 -> :sswitch_0
    .end sparse-switch
.end method

.method private static getSoundLength(I)I
    .locals 1

    packed-switch p0, :pswitch_data_0

    const/4 v0, 0x0

    :goto_0
    return v0

    :pswitch_0
    const v0, 0x109a0

    goto :goto_0

    nop

    :pswitch_data_0
    .packed-switch 0x7f040030
        :pswitch_0
    .end packed-switch
.end method

.method public static getText(I)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p0, v1, :cond_1

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const/4 v1, -0x2

    if-ne p0, v1, :cond_2

    const-string v0, ""

    goto :goto_0

    :cond_2
    if-nez v0, :cond_0

    :try_start_0
    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->smLangugeBytes:[B

    if-nez v1, :cond_3

    ushr-int/lit8 v1, p0, 0x10

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "l"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    sget v3, Lcom/dchoc/toolkit/Toolkit;->sm_selectedLanguage:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->loadFile(Ljava/lang/String;)Z

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    sput-object v1, Lcom/dchoc/toolkit/Toolkit;->smLangugeBytes:[B

    :cond_3
    const v1, 0xffff

    and-int/2addr v1, p0

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->smLangugeBytes:[B

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->getResourceBytesFromLoadedFile(I[B)[B

    move-result-object v1

    new-instance v2, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v1}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v2, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static getToolkitGameAction(I)I
    .locals 3

    const/4 v1, 0x0

    const/4 v0, 0x7

    if-lt p0, v0, :cond_0

    const/16 v0, 0x10

    if-le p0, v0, :cond_1

    :cond_0
    const/16 v0, 0x11

    if-eq p0, v0, :cond_1

    const/16 v0, 0x12

    if-ne p0, v0, :cond_3

    :cond_1
    move v1, p0

    :cond_2
    :goto_0
    return v1

    :cond_3
    const/16 v0, -0x2b67

    if-eq p0, v0, :cond_8

    :try_start_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0, p0}, Lcom/dchoc/toolkit/Toolkit;->getGameAction(I)I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    :goto_1
    if-eqz v0, :cond_2

    const/16 v2, 0x17

    if-ne v0, v2, :cond_4

    const/16 v1, 0xc

    goto :goto_0

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_1

    :cond_4
    const/16 v2, 0x13

    if-ne v0, v2, :cond_5

    const/16 v1, 0x9

    goto :goto_0

    :cond_5
    const/16 v2, 0x14

    if-ne v0, v2, :cond_6

    const/16 v1, 0xf

    goto :goto_0

    :cond_6
    const/16 v2, 0x15

    if-ne v0, v2, :cond_7

    const/16 v1, 0xb

    goto :goto_0

    :cond_7
    const/16 v2, 0x16

    if-ne v0, v2, :cond_2

    const/16 v1, 0xd

    goto :goto_0

    :cond_8
    move v0, v1

    goto :goto_1
.end method

.method public static getToolkitProperty(I)Ljava/lang/String;
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_properties:[Ljava/lang/String;

    add-int/lit8 v1, p0, -0x1

    aget-object v0, v0, v1

    return-object v0
.end method

.method public static getTwitterConnection()Lcom/dchoc/toolkit/ITwitterConnection;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getUsedController()Lcom/dchoc/toolkit/IController;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static getUsedPaymentManager()Lcom/dchoc/toolkit/IPaymentManager;
    .locals 1

    invoke-static {}, Lcom/dchoc/toolkit/AndroidPaymentManager;->getUsedPaymentManager()Lcom/dchoc/toolkit/IPaymentManager;

    move-result-object v0

    return-object v0
.end method

.method public static getUsedVirtualKeypad()Lcom/dchoc/toolkit/IVirtualKeypad;
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    if-nez v0, :cond_0

    new-instance v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;

    invoke-direct {v0}, Lcom/dchoc/toolkit/AndroidVirtualKeypad;-><init>()V

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    check-cast v0, Lcom/dchoc/toolkit/AndroidVirtualKeypad;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getView()Ljavax/microedition/lcdui/IDCView;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/dchoc/toolkit/AndroidVirtualKeypad;->setView(Ljavax/microedition/lcdui/IDCView;)V

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_virtualKeypad:Lcom/dchoc/toolkit/IVirtualKeypad;

    return-object v0
.end method

.method private static getVerifiedGMGProp(Ljava/lang/String;)Ljava/lang/String;
    .locals 12

    const/4 v4, 0x1

    const/4 v11, -0x1

    const/4 v1, 0x0

    const/4 v7, 0x0

    if-eqz p0, :cond_6

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_properties:[Ljava/lang/String;

    const/16 v2, 0x18

    aget-object v8, v0, v2

    move v0, v1

    move v2, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    if-ge v2, v3, :cond_1

    add-int/lit8 v0, v0, 0x1

    const-string v3, "!.!"

    invoke-virtual {p0, v3, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v2

    if-ne v2, v11, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    :cond_0
    const-string v3, "!.!"

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v2, v3

    goto :goto_0

    :cond_1
    new-array v9, v0, [Ljava/lang/String;

    move v0, v1

    move v2, v1

    move v3, v4

    :goto_1
    array-length v5, v9

    if-ge v0, v5, :cond_5

    const-string v5, "!.!"

    invoke-virtual {p0, v5, v2}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v5

    if-ne v5, v11, :cond_2

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v5

    :cond_2
    invoke-virtual {p0, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "DCHOC-GMG-"

    invoke-virtual {v2, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getJadPropertyValue(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_8

    const-string v10, ""

    invoke-virtual {v2, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_8

    invoke-virtual {v2, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    const-string v2, "none"

    :cond_3
    :goto_2
    const-string v6, "none"

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_4

    if-eqz v3, :cond_4

    move v3, v1

    :cond_4
    aput-object v2, v9, v0

    const-string v2, "!.!"

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v2, v5

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_5
    if-nez v3, :cond_6

    aget-object v0, v9, v1

    :goto_3
    array-length v1, v9

    if-ge v4, v1, :cond_7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "!.!"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    aget-object v1, v9, v4

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_6
    move-object v0, v7

    :cond_7
    return-object v0

    :cond_8
    move-object v2, v6

    goto :goto_2
.end method

.method public static getVibraEnabled()Z
    .locals 1

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_vibraEnabled:Z

    return v0
.end method

.method public static getWcrmClient()Lcom/dchoc/toolkit/IWcrmClient;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public static initialize()V
    .locals 12

    const/4 v11, 0x1

    const/4 v10, -0x1

    const/16 v9, 0x28

    const/4 v1, 0x0

    const/16 v0, 0x19

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_properties:[Ljava/lang/String;

    const-string v0, "/assets/"

    const-string v2, "null"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "/assets/"

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    :cond_0
    :try_start_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "p"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    if-eqz v0, :cond_1

    new-instance v2, Ljava/io/DataInputStream;

    invoke-direct {v2, v0}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1

    :goto_0
    :try_start_1
    invoke-virtual {v2}, Ljava/io/DataInputStream;->readByte()B

    move-result v0

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_properties:[Ljava/lang/String;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v2}, Ljava/io/DataInputStream;->readUTF()Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v0
    :try_end_1
    .catch Ljava/io/EOFException; {:try_start_1 .. :try_end_1} :catch_0
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_0
    move-exception v0

    :try_start_2
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1

    :cond_1
    :goto_1
    new-instance v6, Ljava/util/Vector;

    invoke-direct {v6}, Ljava/util/Vector;-><init>()V

    move v0, v1

    :goto_2
    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setSelectedLanguage(I)V

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-static {v11}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->getText(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v6, v2}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    add-int/lit8 v2, v0, 0x1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "l"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "_0"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->loadFile(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 v0, 0x2

    filled-new-array {v2, v0}, [I

    move-result-object v0

    const-class v3, Ljava/lang/String;

    invoke-static {v3, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;[I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [[Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_languageName:[[Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_languageCode:[Ljava/lang/String;

    move v4, v1

    move v3, v1

    move v0, v1

    :goto_3
    if-ge v4, v2, :cond_3

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_languageName:[[Ljava/lang/String;

    aget-object v5, v5, v4

    add-int/lit8 v7, v0, 0x1

    invoke-virtual {v6, v0}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, v5, v1

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_languageCode:[Ljava/lang/String;

    add-int/lit8 v8, v7, 0x1

    invoke-virtual {v6, v7}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, v5, v4

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_languageCode:[Ljava/lang/String;

    aget-object v0, v0, v4

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_properties:[Ljava/lang/String;

    const/4 v7, 0x6

    aget-object v5, v5, v7

    invoke-virtual {v0, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    move v3, v4

    :cond_2
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_languageName:[[Ljava/lang/String;

    aget-object v7, v0, v4

    add-int/lit8 v5, v8, 0x1

    invoke-virtual {v6, v8}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, v7, v11

    add-int/lit8 v4, v4, 0x1

    move v0, v5

    goto :goto_3

    :cond_3
    invoke-static {v3}, Lcom/dchoc/toolkit/Toolkit;->setSelectedLanguage(I)V

    new-array v0, v9, [I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyTids:[I

    new-array v0, v9, [Ljava/lang/String;

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyLabels:[Ljava/lang/String;

    new-array v0, v9, [I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyTypes:[I

    sput v10, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    sput v10, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    return-void

    :catch_1
    move-exception v0

    goto/16 :goto_1

    :cond_4
    move v0, v2

    goto/16 :goto_2
.end method

.method public static isDeviceSoundsEnabled()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static isGlReady()Z
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/Toolkit;->isGLReady()Z

    move-result v0

    return v0
.end method

.method public static isMusicPlaying()Z
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v0

    const/16 v1, 0x190

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public static isNetworkAvailable()Z
    .locals 10

    const/4 v1, 0x1

    const/4 v3, 0x0

    invoke-static {}, Ljavax/microedition/midlet/MIDlet;->getMIDletInstance()Ljavax/microedition/midlet/MIDlet;

    move-result-object v0

    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Ljavax/microedition/midlet/MIDlet;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getAllNetworkInfo()[Landroid/net/NetworkInfo;

    move-result-object v5

    array-length v6, v5

    move v4, v3

    move v2, v3

    move v0, v3

    :goto_0
    if-ge v4, v6, :cond_2

    aget-object v7, v5, v4

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->getTypeName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "WIFI"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_0

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v8

    if-eqz v8, :cond_0

    move v0, v1

    :cond_0
    invoke-virtual {v7}, Landroid/net/NetworkInfo;->getTypeName()Ljava/lang/String;

    move-result-object v8

    const-string v9, "MOBILE"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1

    invoke-virtual {v7}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v7

    if-eqz v7, :cond_1

    move v2, v1

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_2
    if-nez v0, :cond_3

    if-eqz v2, :cond_4

    :cond_3
    :goto_1
    return v1

    :cond_4
    move v1, v3

    goto :goto_1
.end method

.method private static isNumberlikeSymbol(C)Z
    .locals 3

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->NUMBERLIKE_SYMBOLS:[C

    array-length v2, v2

    if-ge v0, v2, :cond_0

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->NUMBERLIKE_SYMBOLS:[C

    aget-char v2, v2, v0

    if-ne p0, v2, :cond_1

    const/4 v1, 0x1

    :cond_0
    return v1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static isSoftKeyVisible()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public static isSoundEffectPlaying(I)Z
    .locals 5

    const/4 v2, 0x0

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->getIndex(I)I

    move-result v3

    const/4 v0, -0x1

    if-eq v3, v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v3

    if-eqz v0, :cond_0

    move v1, v2

    :goto_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v3

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v3

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/Player;

    if-eqz v0, :cond_1

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v0

    const/16 v4, 0x190

    if-ne v0, v4, :cond_1

    const/4 v2, 0x1

    :cond_0
    return v2

    :cond_1
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0
.end method

.method public static loadFile(Ljava/lang/String;)Z
    .locals 8

    const/4 v4, 0x0

    const/16 v7, 0x19

    const/4 v0, 0x1

    const/4 v2, 0x4

    const/4 v1, 0x0

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileName:Ljava/lang/String;

    invoke-virtual {p0, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    :goto_0
    return v0

    :cond_0
    invoke-static {v7}, Lcom/dchoc/idead/Profiler;->startTimer(I)V

    sput-object v4, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileName:Ljava/lang/String;

    sput-object v4, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    :try_start_0
    sget v3, Lcom/dchoc/toolkit/Toolkit;->sm_dataSource:I
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    packed-switch v3, :pswitch_data_0

    :cond_1
    move v0, v1

    :goto_1
    invoke-static {v7}, Lcom/dchoc/idead/Profiler;->stopTimer(I)V

    goto :goto_0

    :pswitch_0
    const/4 v3, 0x4

    :try_start_1
    new-array v3, v3, [B

    sput-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->smResourcePath:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getResourceAsStream(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    if-eqz v3, :cond_1

    sget-object v4, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    const/4 v5, 0x0

    const/4 v6, 0x4

    invoke-virtual {v3, v4, v5, v6}, Ljava/io/InputStream;->read([BII)I

    const/4 v4, 0x0

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    invoke-static {v4, v5}, Lcom/dchoc/toolkit/Toolkit;->getResourceInt(I[B)I

    move-result v4

    new-array v5, v4, [B

    sput-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    :goto_2
    if-ge v2, v4, :cond_2

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileData:[B

    sub-int v6, v4, v2

    invoke-virtual {v3, v5, v2, v6}, Ljava/io/InputStream;->read([BII)I

    move-result v5

    add-int/2addr v2, v5

    goto :goto_2

    :cond_2
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V

    sput-object p0, Lcom/dchoc/toolkit/Toolkit;->sm_loadedFileName:Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    move v0, v1

    goto :goto_1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public static numberOfSoundsPlaying()I
    .locals 6

    const/4 v1, 0x0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isMusicPlaying()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x1

    :goto_0
    move v2, v1

    :goto_1
    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    array-length v3, v3

    if-ge v2, v3, :cond_2

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v3, v3, v2

    if-eqz v3, :cond_3

    move v3, v1

    move v4, v0

    :goto_2
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v3, v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0, v3}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v0

    const/16 v5, 0x190

    if-ne v0, v5, :cond_0

    add-int/lit8 v4, v4, 0x1

    :cond_0
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_2

    :cond_1
    move v3, v4

    :goto_3
    add-int/lit8 v0, v2, 0x1

    move v2, v0

    move v0, v3

    goto :goto_1

    :cond_2
    return v0

    :cond_3
    move v3, v0

    goto :goto_3

    :cond_4
    move v0, v1

    goto :goto_0
.end method

.method public static pauseMidlet(Z)V
    .locals 1

    if-eqz p0, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->lockScreenInterrupt:Z

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocMIDlet;->setAppPaused()V

    invoke-static {}, Ljavax/microedition/lcdui/Displayable;->destroyView()V

    :cond_0
    return-void
.end method

.method public static pauseMusic()V
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->stop()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static playMidi(IIII)Ljavax/microedition/media/Player;
    .locals 3

    const/4 v0, 0x0

    const/4 v1, -0x1

    if-ne p1, v1, :cond_0

    invoke-static {p0}, Lcom/dchoc/toolkit/AndroidAudioManager;->playLoopingmusic(I)V

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusicRID:I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    sput-wide v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundTimeStamp:J

    :goto_0
    return-object v0

    :cond_0
    invoke-static {p0, p1}, Lcom/dchoc/toolkit/AndroidAudioManager;->playSoundEffect(II)V

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    goto :goto_0
.end method

.method public static playMusic(II)V
    .locals 3

    const/4 v2, -0x1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    if-eqz v0, :cond_0

    if-eq p0, v2, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->resetDynamicSoundSettings()V

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    sput p1, Lcom/dchoc/toolkit/Toolkit;->sm_musicLoopsLeft:I

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Lcom/dchoc/toolkit/Toolkit;->playMidi(IIII)Ljavax/microedition/media/Player;

    move-result-object v0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->setDynamicSoundSettings()V

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusicRID:I

    :cond_0
    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    if-eqz v0, :cond_1

    if-eq p0, v2, :cond_1

    invoke-static {}, Lcom/dchoc/iphonewrappers/iWrapper;->stopMusic()V

    if-ne p1, v2, :cond_2

    invoke-static {p0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {p0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusicNoLoop(I)V

    goto :goto_0
.end method

.method public static playSoundEffect(II)V
    .locals 3

    const/4 v2, -0x1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffectVolume:I

    if-eqz v0, :cond_1

    if-eq p0, v2, :cond_1

    sput p1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffectLoopsLeft:I

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffectVolume:I

    const/4 v1, 0x1

    invoke-static {p0, p1, v0, v1}, Lcom/dchoc/toolkit/Toolkit;->playMidi(IIII)Ljavax/microedition/media/Player;

    move-result-object v0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffect:Ljavax/microedition/media/Player;

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->getIndex(I)I

    move-result v0

    if-eq v0, v2, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v1, v1, v0

    if-nez v1, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    new-instance v2, Ljava/util/Vector;

    invoke-direct {v2}, Ljava/util/Vector;-><init>()V

    aput-object v2, v1, v0

    :cond_0
    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v1, v1, v0

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffect:Ljavax/microedition/media/Player;

    invoke-virtual {v1, v2}, Ljava/util/Vector;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v1, v0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffect:Ljavax/microedition/media/Player;

    invoke-virtual {v0, v1}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_1
    return-void
.end method

.method public static preloadSound(I)V
    .locals 1

    const/4 v0, 0x1

    invoke-static {p0, v0}, Lcom/dchoc/toolkit/Toolkit;->preloadSound(II)V

    return-void
.end method

.method public static preloadSound(II)V
    .locals 0

    return-void
.end method

.method public static processBufferedKeyEvent()V
    .locals 11

    const/4 v10, -0x6

    const/4 v9, -0x7

    const/4 v5, 0x3

    const/4 v8, -0x1

    const/4 v1, 0x0

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->isKeyPressed:Z

    if-eqz v0, :cond_7

    move v0, v1

    :goto_0
    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeyIndex:I

    if-gt v0, v2, :cond_6

    invoke-static {v5}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeys:[I

    aget v2, v2, v0

    if-ne v2, v10, :cond_4

    sget v3, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    if-eq v3, v8, :cond_0

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    sget v4, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    invoke-virtual {v3, v4, v5}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    :cond_0
    :goto_1
    const/4 v3, 0x4

    if-ne v2, v3, :cond_5

    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_backSoftKey:I

    if-ne v2, v8, :cond_1

    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    :cond_1
    if-ne v2, v8, :cond_2

    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    :cond_2
    if-eq v2, v8, :cond_3

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v3, v2, v5}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_4
    if-ne v2, v9, :cond_0

    sget v3, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    if-eq v3, v8, :cond_0

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    sget v4, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    invoke-virtual {v3, v4, v5}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    goto :goto_1

    :cond_5
    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v3, v2, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    goto :goto_2

    :cond_6
    sput-boolean v1, Lcom/dchoc/toolkit/Toolkit;->isKeyPressed:Z

    sput v8, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeyIndex:I

    :cond_7
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->isKeyReleased:Z

    if-eqz v0, :cond_e

    move v0, v1

    :goto_3
    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeyIndex:I

    if-gt v0, v2, :cond_d

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeys:[I

    aget v4, v2, v0

    move v2, v1

    move v3, v1

    :goto_4
    sget v5, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    if-gt v2, v5, :cond_a

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    aget v5, v5, v2

    if-ne v5, v4, :cond_8

    add-int/lit8 v3, v3, 0x1

    :cond_8
    add-int v5, v2, v3

    sget v6, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    if-gt v5, v6, :cond_9

    sget-object v5, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    sget-object v6, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    add-int v7, v2, v3

    aget v6, v6, v7

    aput v6, v5, v2

    :cond_9
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_a
    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    sub-int/2addr v2, v3

    sput v2, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    if-ne v4, v10, :cond_c

    :cond_b
    :goto_5
    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    const/4 v3, 0x1

    invoke-virtual {v2, v4, v3}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_3

    :cond_c
    if-ne v4, v9, :cond_b

    goto :goto_5

    :cond_d
    sput-boolean v1, Lcom/dchoc/toolkit/Toolkit;->isKeyReleased:Z

    sput v8, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeyIndex:I

    :cond_e
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->isKeyRepeated:Z

    if-eqz v0, :cond_10

    move v0, v1

    :goto_6
    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeyIndex:I

    if-gt v0, v2, :cond_f

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeys:[I

    aget v2, v2, v0

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    const/4 v4, 0x2

    invoke-virtual {v3, v2, v4}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_6

    :cond_f
    sput-boolean v1, Lcom/dchoc/toolkit/Toolkit;->isKeyRepeated:Z

    sput v8, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeyIndex:I

    :cond_10
    return-void
.end method

.method public static readRecord(Ljava/lang/String;)[B
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    :try_start_0
    invoke-static {p0, v1}, Ljavax/microedition/rms/RecordStore;->openRecordStore(Ljava/lang/String;Z)Ljavax/microedition/rms/RecordStore;

    move-result-object v1

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Ljavax/microedition/rms/RecordStore;->getRecord(I)[B

    move-result-object v0

    invoke-virtual {v1}, Ljavax/microedition/rms/RecordStore;->closeRecordStore()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-object v0

    :catch_0
    move-exception v1

    goto :goto_0
.end method

.method public static readRecordByteArray(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;
    .locals 3

    const/4 v0, 0x0

    sget-object v1, Lcom/dchoc/DCiDead;->mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    invoke-virtual {v1, p0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->getData(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->getCount()I

    move-result v2

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    if-eqz v2, :cond_1

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->readRecordByteArrayFromDB(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    const-string/jumbo v1, "settings"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->readRecord(Ljava/lang/String;)[B

    move-result-object v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/DCiDead;->mbShowUpdatesPopUp:Z

    const/4 v0, 0x0

    array-length v2, v1

    invoke-static {v1, v0, v2}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;

    move-result-object v0

    goto :goto_0
.end method

.method public static readRecordByteArrayFromDB(Ljava/lang/String;)Lcom/dchoc/toolkit/DChocByteArray;
    .locals 6

    const/4 v1, 0x0

    :try_start_0
    sget-object v0, Lcom/dchoc/DCiDead;->mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    invoke-virtual {v0, p0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->getData(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    invoke-interface {v2, v0}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v3, 0x0

    array-length v4, v0

    invoke-static {v0, v3, v4}, Lcom/dchoc/toolkit/DChocByteArray;->createByteArrayForReading([BII)Lcom/dchoc/toolkit/DChocByteArray;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    move-object v0, v1

    :goto_0
    :try_start_1
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :goto_1
    return-object v0

    :catch_0
    move-exception v0

    move-object v5, v0

    move-object v0, v1

    move-object v1, v5

    :goto_2
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v1

    goto :goto_2

    :cond_0
    move-object v0, v1

    goto :goto_0
.end method

.method public static releaseAllSounds()V
    .locals 0

    return-void
.end method

.method public static releaseSound(I)V
    .locals 0

    return-void
.end method

.method public static removeAllSoftKeys()V
    .locals 2

    const/4 v1, 0x0

    const/4 v0, -0x1

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    sput-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    sput-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_backSoftKey:I

    return-void
.end method

.method public static replaceParameters(Ljava/lang/String;[Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    :try_start_0
    array-length v1, p1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1

    const-string v0, "%U"

    const/4 v1, 0x0

    aget-object v1, p1, v1

    invoke-static {p0, v0, v1}, Lcom/dchoc/toolkit/Toolkit;->replaceSubstring(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    :cond_0
    :goto_0
    return-object v0

    :cond_1
    move v1, v0

    move-object v0, p0

    :goto_1
    :try_start_1
    array-length v2, p1

    if-ge v1, v2, :cond_0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "%"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "U"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    aget-object v3, p1, v1

    invoke-static {v0, v2, v3}, Lcom/dchoc/toolkit/Toolkit;->replaceSubstring(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move-result-object p0

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    move-object v0, p0

    goto :goto_1

    :catch_0
    move-exception v0

    move-object v0, p0

    goto :goto_0

    :catch_1
    move-exception v1

    goto :goto_0
.end method

.method public static replaceSubstring(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    invoke-virtual {p0, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    add-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static resetDynamicSoundSettings()V
    .locals 4

    const/16 v3, 0x10

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_CHANNEL_VOLUME_CONTROL:Z

    if-eqz v0, :cond_0

    new-array v0, v3, [I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v3, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    const/4 v2, -0x1

    aput v2, v1, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_MASTER_VOLUME_CONTROL:Z

    if-eqz v0, :cond_1

    const/16 v0, 0x7f

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_master_volume:I

    :cond_1
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_RATE_CONTROL:Z

    if-eqz v0, :cond_2

    const/16 v0, 0xa

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_rate:I

    :cond_2
    return-void
.end method

.method public static resumeMusic()V
    .locals 4

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    :try_start_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v0

    if-nez v0, :cond_1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusicRID:I

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_musicLoopsLeft:I

    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    const/4 v3, 0x1

    invoke-static {v0, v1, v2, v3}, Lcom/dchoc/toolkit/Toolkit;->playMidi(IIII)Ljavax/microedition/media/Player;

    move-result-object v0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    :cond_0
    :goto_0
    return-void

    :cond_1
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static reverseBracketsInString(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "(TM)"

    invoke-virtual {p0, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    :cond_0
    return-object p0
.end method

.method public static reverseDigitsInString(Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    const/4 v1, 0x0

    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x600

    if-lt v2, v3, :cond_7

    const/16 v3, 0x6ff

    if-gt v2, v3, :cond_7

    move v2, v1

    move-object v3, v0

    move v0, v1

    :goto_0
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_7

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_0

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/dchoc/toolkit/Toolkit;->isNumberlikeSymbol(C)Z

    move-result v4

    if-eqz v4, :cond_6

    :cond_0
    :goto_1
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ge v0, v4, :cond_5

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isDigit(C)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Lcom/dchoc/toolkit/Toolkit;->isNumberlikeSymbol(C)Z

    move-result v4

    if-eqz v4, :cond_4

    :cond_1
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-nez v4, :cond_2

    move v2, v0

    :cond_2
    invoke-virtual {p0, v0}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuffer;->append(C)Ljava/lang/StringBuffer;

    :cond_3
    :goto_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_4
    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-eqz v4, :cond_3

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->reverse()Ljava/lang/StringBuffer;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuffer;

    invoke-direct {v3}, Ljava/lang/StringBuffer;-><init>()V

    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_5
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v4

    if-ne v0, v4, :cond_6

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->length()I

    move-result v4

    if-eqz v4, :cond_6

    if-eqz v3, :cond_6

    invoke-virtual {v3}, Ljava/lang/StringBuffer;->reverse()Ljava/lang/StringBuffer;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const/4 v3, 0x0

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto/16 :goto_0

    :cond_7
    return-object p0
.end method

.method public static setBacklightControlEnabled(Z)V
    .locals 0

    return-void
.end method

.method public static setChannelVolume(II)V
    .locals 1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smMIDIController:Ljavax/microedition/media/control/MIDIControl;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smMIDIController:Ljavax/microedition/media/control/MIDIControl;

    invoke-interface {v0, p0, p1}, Ljavax/microedition/media/control/MIDIControl;->setChannelVolume(II)V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    aput p1, v0, p0

    :cond_0
    return-void
.end method

.method public static setCurrentSoundEffectVolume(II)V
    .locals 5

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getIndex(I)I

    move-result v2

    const/4 v0, -0x1

    if-eq v2, v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v0}, Ljavax/microedition/media/Player;->getState()I

    move-result v3

    const/16 v4, 0x64

    if-eq v3, v4, :cond_0

    const-string v3, "VolumeControl"

    invoke-interface {v0, v3}, Ljavax/microedition/media/Player;->getControl(Ljava/lang/String;)Ljavax/microedition/media/Control;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/control/VolumeControl;

    if-eqz v0, :cond_0

    sget v3, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffectVolume:I

    mul-int/2addr v3, p0

    div-int/lit8 v3, v3, 0x64

    invoke-interface {v0, v3}, Ljavax/microedition/media/control/VolumeControl;->setLevel(I)I

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    return-void
.end method

.method public static setDefaultSoftKeyButtonMargins(IIII)V
    .locals 1

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    sput p1, Lcom/dchoc/toolkit/Toolkit;->sm_leftButtonXMargin:I

    sput p2, Lcom/dchoc/toolkit/Toolkit;->sm_leftButtonYMargin:I

    sput p3, Lcom/dchoc/toolkit/Toolkit;->sm_leftButtonScreenAnchor:I

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_0

    sput p1, Lcom/dchoc/toolkit/Toolkit;->sm_rightButtonXMargin:I

    sput p2, Lcom/dchoc/toolkit/Toolkit;->sm_rightButtonYMargin:I

    sput p3, Lcom/dchoc/toolkit/Toolkit;->sm_rightButtonScreenAnchor:I

    goto :goto_0
.end method

.method private static setDynamicSoundSettings()V
    .locals 3

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_CHANNEL_VOLUME_CONTROL:Z

    if-eqz v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smMIDIController:Ljavax/microedition/media/control/MIDIControl;

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    array-length v1, v1

    if-ge v0, v1, :cond_1

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    aget v1, v1, v0

    const/4 v2, -0x1

    if-eq v1, v2, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_current_midi_channels_volume:[I

    aget v1, v1, v0

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Toolkit;->setChannelVolume(II)V

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_MASTER_VOLUME_CONTROL:Z

    if-eqz v0, :cond_2

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_master_volume:I

    const/16 v1, 0x64

    if-eq v0, v1, :cond_2

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_master_volume:I

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setMasterVolume(I)V

    :cond_2
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->USE_INGAME_RATE_CONTROL:Z

    if-eqz v0, :cond_3

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_rate:I

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->setRate(I)V

    :cond_3
    return-void
.end method

.method public static setInputType(I)V
    .locals 0

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_inputType:I

    return-void
.end method

.method public static setMasterVolume(I)V
    .locals 2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    const-string v1, "VolumeControl"

    invoke-interface {v0, v1}, Ljavax/microedition/media/Player;->getControl(Ljava/lang/String;)Ljavax/microedition/media/Control;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/control/VolumeControl;

    if-eqz v0, :cond_0

    mul-int/lit8 v1, p0, 0x32

    div-int/lit8 v1, v1, 0x64

    invoke-interface {v0, v1}, Ljavax/microedition/media/control/VolumeControl;->setLevel(I)I

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_current_master_volume:I

    :cond_0
    return-void
.end method

.method public static setMusicVolume(I)V
    .locals 1

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicVolume:I

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    :cond_0
    return-void
.end method

.method public static setRate(I)V
    .locals 3

    const/16 v1, 0xa

    const v2, 0x186a0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-eqz v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->fetchRateController()V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    if-eqz v0, :cond_0

    if-ge p0, v1, :cond_1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMinSupportedRate()I

    move-result v0

    const/16 v1, 0x2710

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    sub-int v1, v2, v0

    add-int/lit8 v2, p0, -0x1

    mul-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x9

    add-int/2addr v0, v1

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_rate:I

    :goto_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->smRateController:Ljavax/microedition/media/control/RateControl;

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_current_rate:I

    invoke-interface {v0, v1}, Ljavax/microedition/media/control/RateControl;->setRate(I)I

    :cond_0
    return-void

    :cond_1
    if-le p0, v1, :cond_2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getMaxSupportedRate()I

    move-result v0

    const v1, 0xf4240

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    sub-int/2addr v0, v2

    add-int/lit8 v1, p0, -0xa

    mul-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x5a

    add-int/2addr v0, v2

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_current_rate:I

    goto :goto_0

    :cond_2
    sput v2, Lcom/dchoc/toolkit/Toolkit;->sm_current_rate:I

    goto :goto_0
.end method

.method public static setSelectedLanguage(I)V
    .locals 1

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_selectedLanguage:I

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->smLangugeBytes:[B

    return-void
.end method

.method public static setSoftKey(II)V
    .locals 7

    const/4 v4, 0x1

    const/4 v3, 0x0

    const/4 v2, -0x1

    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_backSoftKey:I

    :goto_0
    return-void

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v5, 0x1000000

    or-int/2addr v5, p0

    invoke-direct {v1, v5}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v5, Ljava/lang/Integer;

    const/high16 v6, 0x3000000

    or-int/2addr v6, p0

    invoke-direct {v5, v6}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v1, v5}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-nez p1, :cond_7

    if-eqz v5, :cond_1

    if-ne v5, v4, :cond_4

    :cond_1
    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    if-eq v1, v2, :cond_9

    sget v6, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyType:I

    if-ge v5, v6, :cond_3

    move v3, v4

    :goto_1
    if-eq v1, v2, :cond_2

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->removeAllSoftKeys()V

    if-eqz v3, :cond_6

    const/4 v2, 0x3

    invoke-static {v1, v2}, Lcom/dchoc/toolkit/Toolkit;->setSoftKey(II)V

    :cond_2
    :goto_2
    if-eqz v3, :cond_8

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    sput v5, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyType:I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    goto :goto_0

    :cond_3
    move v1, v2

    goto :goto_1

    :cond_4
    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    if-ne v1, v2, :cond_5

    move v1, v2

    goto :goto_1

    :cond_5
    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyType:I

    if-le v5, v1, :cond_9

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    goto :goto_1

    :cond_6
    invoke-static {v1, v4}, Lcom/dchoc/toolkit/Toolkit;->setSoftKey(II)V

    goto :goto_2

    :cond_7
    if-ne p1, v4, :cond_2

    move v3, v4

    goto :goto_2

    :cond_8
    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    sput v5, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyType:I

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    goto :goto_0

    :cond_9
    move v1, v2

    move v3, v4

    goto :goto_1
.end method

.method public static setSoftKeyLabel(ILjava/lang/String;)V
    .locals 3

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x1000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1, p1}, Ljava/util/Hashtable;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    if-ne v0, p0, :cond_0

    sput-object p1, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKeyLabel:Ljava/lang/String;

    :cond_0
    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    if-ne v0, p0, :cond_1

    sput-object p1, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKeyLabel:Ljava/lang/String;

    :cond_1
    return-void
.end method

.method public static setSoftKeyPosition(IIII)V
    .locals 3

    invoke-static {p0, p1}, Lcom/dchoc/toolkit/Toolkit;->setSoftKey(II)V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softKeyPool:Ljava/util/Hashtable;

    new-instance v1, Ljava/lang/Integer;

    const/high16 v2, 0x2000000

    or-int/2addr v2, p0

    invoke-direct {v1, v2}, Ljava/lang/Integer;-><init>(I)V

    invoke-virtual {v0, v1}, Ljava/util/Hashtable;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/dchoc/toolkit/IButton;

    invoke-interface {v0, p2, p3}, Lcom/dchoc/toolkit/IButton;->setPosition(II)V

    return-void
.end method

.method public static setSoftKeyVisible(ZZ)V
    .locals 0

    return-void
.end method

.method public static setSoftkeyImageFont(Lcom/dchoc/imagefont/ImageFont;)V
    .locals 1

    sput-object p0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyImageFont:Lcom/dchoc/imagefont/ImageFont;

    invoke-virtual {v0}, Lcom/dchoc/imagefont/ImageFont;->getHeight()I

    move-result v0

    add-int/lit8 v0, v0, 0x2

    add-int/lit8 v0, v0, 0x2

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_softkeyAreaHeight:I

    :cond_0
    return-void
.end method

.method public static setSoundEffectVolume(I)V
    .locals 1

    sput p0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffectVolume:I

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffectVolume:I

    if-nez v0, :cond_0

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopSoundEffect()V

    :cond_0
    return-void
.end method

.method public static setVibraEnabled(Z)V
    .locals 2

    if-nez p0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-static {v0}, Ljavax/microedition/lcdui/Display;->getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Display;->vibrate(I)Z

    :cond_0
    sput-boolean p0, Lcom/dchoc/toolkit/Toolkit;->sm_vibraEnabled:Z

    return-void
.end method

.method public static setVisible(Z)V
    .locals 2

    const/4 v1, 0x1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-virtual {v0, p0}, Lcom/dchoc/toolkit/Toolkit;->setFullScreenMode(Z)V

    if-eqz p0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_settingAnotherDisplayable:Z

    sput-boolean v1, Lcom/dchoc/toolkit/Toolkit;->sm_settingAsCurrent:Z

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_instance:Lcom/dchoc/toolkit/Toolkit;

    invoke-static {v0}, Lcom/dchoc/toolkit/DChocMIDlet;->setCurrent(Ljavax/microedition/lcdui/Displayable;)V

    :goto_0
    return-void

    :cond_0
    sput-boolean v1, Lcom/dchoc/toolkit/Toolkit;->sm_settingAnotherDisplayable:Z

    goto :goto_0
.end method

.method private static splitText(Ljava/lang/String;ILjavax/microedition/lcdui/Font;)[Ljava/lang/String;
    .locals 13

    const/4 v7, -0x1

    const/4 v6, 0x0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    new-instance v10, Ljava/util/Vector;

    invoke-direct {v10}, Ljava/util/Vector;-><init>()V

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_0

    invoke-virtual {v10, p0}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    :cond_0
    move v0, v6

    move v9, v6

    :cond_1
    if-ge v0, v1, :cond_9

    const-string v0, "\\n"

    invoke-virtual {p0, v0, v9}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v7, :cond_2

    move v0, v1

    :cond_2
    move v4, v6

    :goto_0
    if-nez v4, :cond_1

    move v2, v7

    move v3, v6

    move v5, v9

    :goto_1
    if-ge v3, p1, :cond_4

    if-ge v5, v0, :cond_4

    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-virtual {p2, v11}, Ljavax/microedition/lcdui/Font;->charWidth(C)I

    move-result v8

    add-int/2addr v8, v3

    add-int/lit8 v3, v5, 0x1

    const/16 v5, 0x20

    if-ne v11, v5, :cond_3

    move v2, v3

    :cond_3
    move v5, v3

    move v3, v8

    goto :goto_1

    :cond_4
    if-ne v5, v0, :cond_6

    if-gt v3, p1, :cond_6

    const/4 v3, 0x1

    move v4, v5

    :goto_2
    invoke-virtual {p0, v9, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v10, v5}, Ljava/util/Vector;->addElement(Ljava/lang/Object;)V

    if-eqz v3, :cond_8

    if-ge v4, v1, :cond_8

    add-int/lit8 v4, v4, 0x2

    :cond_5
    :goto_3
    move v9, v4

    move v4, v3

    goto :goto_0

    :cond_6
    if-eq v2, v7, :cond_7

    add-int/lit8 v3, v2, -0x1

    move v12, v4

    move v4, v3

    move v3, v12

    goto :goto_2

    :cond_7
    add-int/lit8 v3, v5, -0x1

    move v12, v4

    move v4, v3

    move v3, v12

    goto :goto_2

    :cond_8
    if-eq v2, v7, :cond_5

    add-int/lit8 v4, v4, 0x1

    goto :goto_3

    :cond_9
    invoke-virtual {v10}, Ljava/util/Vector;->size()I

    move-result v0

    new-array v2, v0, [Ljava/lang/String;

    move v1, v6

    :goto_4
    array-length v0, v2

    if-ge v1, v0, :cond_a

    invoke-virtual {v10, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    aput-object v0, v2, v1

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_4

    :cond_a
    return-object v2
.end method

.method public static stopCurrentMusic()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/AndroidAudioManager;->stopLoopingMusic()V

    return-void
.end method

.method private static stopMidi(Ljavax/microedition/media/Player;)V
    .locals 1

    if-eqz p0, :cond_0

    :try_start_0
    invoke-interface {p0}, Ljavax/microedition/media/Player;->stop()V

    invoke-interface {p0}, Ljavax/microedition/media/Player;->deallocate()V

    invoke-interface {p0}, Ljavax/microedition/media/Player;->close()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static stopMusic()V
    .locals 0

    invoke-static {}, Lcom/dchoc/toolkit/AndroidAudioManager;->stopLoopingMusic()V

    return-void
.end method

.method public static stopSoundEffect()V
    .locals 2

    const/4 v1, -0x1

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffect:Ljavax/microedition/media/Player;

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    if-eq v0, v1, :cond_0

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    invoke-static {v0}, Lcom/dchoc/toolkit/AndroidAudioManager;->stopSound(I)V

    :cond_0
    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    return-void
.end method

.method public static stopSoundEffect(I)V
    .locals 4

    const/4 v3, -0x1

    invoke-static {p0}, Lcom/dchoc/toolkit/Toolkit;->getIndex(I)I

    move-result v2

    if-eq v2, v3, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-ge v1, v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0, v1}, Ljava/util/Vector;->elementAt(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljavax/microedition/media/Player;

    invoke-static {v0}, Lcom/dchoc/toolkit/Toolkit;->stopMidi(Ljavax/microedition/media/Player;)V

    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->size()I

    move-result v0

    if-lez v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v0, v0, v2

    invoke-virtual {v0}, Ljava/util/Vector;->removeAllElements()V

    :cond_1
    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    if-ne v0, p0, :cond_2

    const/4 v0, 0x0

    sput-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffect:Ljavax/microedition/media/Player;

    sput v3, Lcom/dchoc/toolkit/Toolkit;->sm_currentSoundEffectRID:I

    :cond_2
    return-void
.end method

.method public static stopVibration()V
    .locals 2

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_vibraEnabled:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-static {v0}, Ljavax/microedition/lcdui/Display;->getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljavax/microedition/lcdui/Display;->vibrate(I)Z

    :cond_0
    return-void
.end method

.method public static toolkitEventOccurred(I)V
    .locals 6

    const-wide/16 v4, 0x0

    if-nez p0, :cond_1

    const/4 v0, 0x0

    :goto_0
    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    if-gt v0, v1, :cond_0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    aget v2, v2, v0

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, -0x1

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    :cond_1
    if-nez p0, :cond_2

    sput-wide v4, Lcom/dchoc/toolkit/Toolkit;->sm_soundTimeStamp:J

    :cond_2
    const/4 v0, 0x2

    if-ne p0, v0, :cond_3

    sget-wide v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundTimeStamp:J

    cmp-long v0, v0, v4

    if-eqz v0, :cond_3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lcom/dchoc/toolkit/Toolkit;->sm_soundTimeStamp:J

    sub-long/2addr v0, v2

    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusicRID:I

    invoke-static {v2}, Lcom/dchoc/toolkit/Toolkit;->getSoundLength(I)I

    move-result v2

    int-to-long v2, v2

    cmp-long v0, v0, v2

    if-lez v0, :cond_3

    invoke-static {}, Lcom/dchoc/iphonewrappers/iWrapper;->stopMusic()V

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusicRID:I

    invoke-static {v0}, Lcom/dchoc/iphonewrappers/iWrapper;->playMusic(I)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sput-wide v0, Lcom/dchoc/toolkit/Toolkit;->sm_soundTimeStamp:J

    :cond_3
    return-void
.end method

.method public static translateControllerEventToKeyEvent(IIII)V
    .locals 0

    return-void
.end method

.method private static updateMusicVolume(ILjavax/microedition/media/Player;)V
    .locals 0

    return-void
.end method

.method public static vibrate(I)V
    .locals 1

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_vibraEnabled:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-static {v0}, Ljavax/microedition/lcdui/Display;->getDisplay(Ljavax/microedition/midlet/MIDlet;)Ljavax/microedition/lcdui/Display;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljavax/microedition/lcdui/Display;->vibrate(I)Z

    :cond_0
    return-void
.end method

.method public static writeRecord(Ljava/lang/String;[B)V
    .locals 3

    :try_start_0
    invoke-static {p0}, Ljavax/microedition/rms/RecordStore;->deleteRecordStore(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, v0}, Ljavax/microedition/rms/RecordStore;->openRecordStore(Ljava/lang/String;Z)Ljavax/microedition/rms/RecordStore;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Ljavax/microedition/rms/RecordStore;->addRecord([BII)I

    invoke-virtual {v0}, Ljavax/microedition/rms/RecordStore;->closeRecordStore()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_0
    :goto_1
    return-void

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method public static writeRecord(Ljava/lang/String;[BI)V
    .locals 3

    :try_start_0
    invoke-static {p0}, Ljavax/microedition/rms/RecordStore;->deleteRecordStore(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    if-eqz p1, :cond_0

    const/4 v0, 0x1

    :try_start_1
    invoke-static {p0, v0}, Ljavax/microedition/rms/RecordStore;->openRecordStore(Ljava/lang/String;Z)Ljavax/microedition/rms/RecordStore;

    move-result-object v0

    const/4 v1, 0x0

    array-length v2, p1

    invoke-virtual {v0, p1, v1, v2}, Ljavax/microedition/rms/RecordStore;->addRecord([BII)I

    invoke-virtual {v0}, Ljavax/microedition/rms/RecordStore;->closeRecordStore()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    :cond_0
    :goto_1
    return-void

    :catch_0
    move-exception v0

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_1
.end method

.method public static writeRecordByteArray(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;I)V
    .locals 0

    invoke-static {p0, p1}, Lcom/dchoc/toolkit/Toolkit;->writeRecordByteArrayToDB(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;)V

    return-void
.end method

.method public static writeRecordByteArrayToDB(Ljava/lang/String;Lcom/dchoc/toolkit/DChocByteArray;)V
    .locals 3

    const/4 v0, 0x0

    if-eqz p1, :cond_0

    invoke-virtual {p1}, Lcom/dchoc/toolkit/DChocByteArray;->getBytes()[B

    move-result-object v0

    :cond_0
    sget-object v1, Lcom/dchoc/DCiDead;->mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    invoke-virtual {v1, p0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->getData(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v2, Lcom/dchoc/DCiDead;->mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    invoke-virtual {v2, p0, v0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->updateData(Ljava/lang/String;[B)J

    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    return-void

    :cond_1
    sget-object v2, Lcom/dchoc/DCiDead;->mAndroidDatabaseAdapter:Lcom/dchoc/toolkit/AndroidDatabaseAdapter;

    invoke-virtual {v2, p0, v0}, Lcom/dchoc/toolkit/AndroidDatabaseAdapter;->insertData(Ljava/lang/String;[B)J

    goto :goto_0
.end method


# virtual methods
.method protected hideNotify()V
    .locals 1

    :try_start_0
    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_settingAnotherDisplayable:Z

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocMIDlet;->pauseApp()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_0
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public keyEventWithChars(II[C)V
    .locals 2

    invoke-static {p1}, Lcom/dchoc/toolkit/Toolkit;->getToolkitGameAction(I)I

    move-result v0

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v1, p1, v0, p2, p3}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(III[C)V

    return-void
.end method

.method protected keyPressed(I)V
    .locals 4

    const/4 v3, 0x0

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupported:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    add-int/lit8 v0, v0, 0x1

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    array-length v1, v1

    if-lt v0, v1, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    array-length v1, v0

    add-int/lit8 v1, v1, 0x1

    new-array v1, v1, [I

    sput-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    array-length v2, v0

    invoke-static {v0, v3, v1, v3, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_1
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    aput p1, v0, v1

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeyIndex:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeys:[I

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeyIndex:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedPressedKeyIndex:I

    aput p1, v0, v1

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->isKeyPressed:Z

    goto :goto_0
.end method

.method protected keyReleased(I)V
    .locals 5

    const/4 v0, 0x0

    sget-boolean v1, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupported:Z

    if-eqz v1, :cond_0

    :goto_0
    return-void

    :cond_0
    move v1, v0

    :goto_1
    sget v2, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    if-gt v0, v2, :cond_3

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    aget v2, v2, v0

    if-ne v2, p1, :cond_1

    add-int/lit8 v1, v1, 0x1

    :cond_1
    add-int v2, v0, v1

    sget v3, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    if-gt v2, v3, :cond_2

    sget-object v2, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    sget-object v3, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeys:[I

    add-int v4, v0, v1

    aget v3, v3, v4

    aput v3, v2, v0

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_3
    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    sub-int/2addr v0, v1

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_lastPressedKeyIndex:I

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeyIndex:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_4

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeys:[I

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeyIndex:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedReleasedKeyIndex:I

    aput p1, v0, v1

    :cond_4
    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->isKeyReleased:Z

    goto :goto_0
.end method

.method protected keyRepeated(I)V
    .locals 2

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupported:Z

    if-eqz v0, :cond_1

    :cond_0
    :goto_0
    return-void

    :cond_1
    const/4 v0, -0x6

    if-eq p1, v0, :cond_0

    const/4 v0, -0x7

    if-eq p1, v0, :cond_0

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeyIndex:I

    const/4 v1, 0x4

    if-ge v0, v1, :cond_2

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeys:[I

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeyIndex:I

    add-int/lit8 v1, v1, 0x1

    sput v1, Lcom/dchoc/toolkit/Toolkit;->sm_bufferedRepeatedKeyIndex:I

    aput p1, v0, v1

    :cond_2
    const/4 v0, 0x1

    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->isKeyRepeated:Z

    goto :goto_0
.end method

.method public mouseWheelScrolled(I)V
    .locals 0

    return-void
.end method

.method public paint(Ljavax/microedition/lcdui/GLGraphics;)V
    .locals 1

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_okToPaint:Z

    if-eqz v0, :cond_0

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v0, p1}, Lcom/dchoc/toolkit/DChocMIDlet;->doDraw(Ljavax/microedition/lcdui/Graphics;)V

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v0, p1}, Lcom/dchoc/toolkit/DChocMIDlet;->doPostDraw(Ljavax/microedition/lcdui/Graphics;)V

    :cond_0
    return-void
.end method

.method public playerUpdate(Ljavax/microedition/media/Player;Ljava/lang/String;Ljava/lang/Object;)V
    .locals 2

    :try_start_0
    const-string v0, "endOfMedia"

    if-eq p2, v0, :cond_0

    const-string v0, "closed"

    if-ne p2, v0, :cond_2

    :cond_0
    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    array-length v1, v1

    if-ge v0, v1, :cond_2

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v1, v1, v0

    if-eqz v1, :cond_1

    sget-object v1, Lcom/dchoc/toolkit/Toolkit;->sm_soundEffects:[Ljava/util/Vector;

    aget-object v1, v1, v0

    invoke-virtual {v1, p1}, Ljava/util/Vector;->removeElement(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    const-string v0, "endOfMedia"

    if-ne p2, v0, :cond_5

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-ne p1, v0, :cond_4

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicLoopsLeft:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_3

    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicLoopsLeft:I

    add-int/lit8 v0, v0, -0x1

    sput v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicLoopsLeft:I

    :cond_3
    sget v0, Lcom/dchoc/toolkit/Toolkit;->sm_musicLoopsLeft:I

    if-nez v0, :cond_6

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->stopMusic()V

    :cond_4
    :goto_1
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    if-ne p1, v0, :cond_5

    :cond_5
    :goto_2
    return-void

    :cond_6
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_currentMusic:Ljavax/microedition/media/Player;

    invoke-interface {v0}, Ljavax/microedition/media/Player;->start()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_2
.end method

.method public pointerDragged(II)V
    .locals 2

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupported:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isSoftKeyVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_1
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    const/4 v1, 0x2

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->pointerEventOccurred(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MIDP2TouchScreenCanvas::pointerDragged()"

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Debugger;->exceptionCaught(Ljava/lang/Throwable;Ljava/lang/String;)V

    goto :goto_0
.end method

.method public pointerPressed(II)V
    .locals 4

    const/4 v0, 0x0

    const/4 v3, -0x1

    :try_start_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isSoftKeyVisible()Z

    move-result v1

    if-eqz v1, :cond_0

    :cond_0
    const/4 v1, 0x3

    invoke-static {v1}, Lcom/dchoc/toolkit/Toolkit;->toolkitEventOccurred(I)V

    sget-boolean v1, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupported:Z

    if-eqz v1, :cond_2

    :cond_1
    :goto_0
    return-void

    :cond_2
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenHeight()I

    move-result v1

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getSoftKeyAreaHeight()I

    move-result v2

    sub-int/2addr v1, v2

    if-le p2, v1, :cond_5

    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->getScreenWidth()I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    if-ge p1, v1, :cond_3

    const/4 v0, 0x1

    :cond_3
    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    if-eq v1, v3, :cond_4

    if-eqz v0, :cond_4

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_leftSoftKey:I

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MIDP2TouchScreenCanvas::pointerPressed()"

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Debugger;->exceptionCaught(Ljava/lang/Throwable;Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    :try_start_1
    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    if-eq v1, v3, :cond_1

    if-nez v0, :cond_1

    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    sget v1, Lcom/dchoc/toolkit/Toolkit;->sm_rightSoftKey:I

    const/4 v2, 0x3

    invoke-virtual {v0, v1, v2}, Lcom/dchoc/toolkit/DChocMIDlet;->keyEventOccurred(II)V

    goto :goto_0

    :cond_5
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->pointerEventOccurred(III)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0
.end method

.method public pointerReleased(II)V
    .locals 2

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_screenRatioNotSupported:Z

    if-eqz v0, :cond_0

    :goto_0
    return-void

    :cond_0
    :try_start_0
    invoke-static {}, Lcom/dchoc/toolkit/Toolkit;->isSoftKeyVisible()Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_1
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1}, Lcom/dchoc/toolkit/DChocMIDlet;->pointerEventOccurred(III)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    const-string v1, "MIDP2TouchScreenCanvas::pointerReleased()"

    invoke-static {v0, v1}, Lcom/dchoc/toolkit/Debugger;->exceptionCaught(Ljava/lang/Throwable;Ljava/lang/String;)V

    goto :goto_0
.end method

.method protected showNotify()V
    .locals 1

    sget-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_settingAsCurrent:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    sput-boolean v0, Lcom/dchoc/toolkit/Toolkit;->sm_settingAsCurrent:Z

    :goto_0
    return-void

    :cond_0
    :try_start_0
    sget-object v0, Lcom/dchoc/toolkit/Toolkit;->sm_listener:Lcom/dchoc/toolkit/DChocMIDlet;

    invoke-virtual {v0}, Lcom/dchoc/toolkit/DChocMIDlet;->startApp()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_0
.end method
