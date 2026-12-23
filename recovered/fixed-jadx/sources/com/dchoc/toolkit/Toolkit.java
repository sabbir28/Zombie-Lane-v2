package com.dchoc.toolkit;

import android.database.Cursor;
import android.media.MediaPlayer;
import android.net.ConnectivityManager;
import android.net.NetworkInfo;
import com.dchoc.DCiDead;
import com.dchoc.R;
import com.dchoc.idead.Profiler;
import com.dchoc.idead.servlets.Servlets;
import com.dchoc.imagefont.ImageFont;
import com.dchoc.iphonewrappers.FileWrapper;
import com.dchoc.iphonewrappers.iWrapper;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.EOFException;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStream;
import java.lang.reflect.Array;
import java.util.Hashtable;
import java.util.Vector;
import javax.microedition.lcdui.Display;
import javax.microedition.lcdui.Displayable;
import javax.microedition.lcdui.Font;
import javax.microedition.lcdui.GLGraphics;
import javax.microedition.lcdui.Graphics;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.game.GameCanvas;
import javax.microedition.media.Manager;
import javax.microedition.media.Player;
import javax.microedition.media.PlayerListener;
import javax.microedition.media.control.MIDIControl;
import javax.microedition.media.control.RateControl;
import javax.microedition.media.control.VolumeControl;
import javax.microedition.midlet.MIDlet;
import javax.microedition.rms.RecordStore;

/* JADX INFO: loaded from: classes.dex */
public final class Toolkit extends GameCanvas implements PlayerListener {
    private static final int BUTTON_WIDTH = 80;
    private static final boolean CACHE_ALL_TEXTS = false;
    public static final int CHANNEL_VOLUME_MAX = 127;
    public static final int CHANNEL_VOLUME_MIN = 0;
    private static final int CHANNEL_VOLUME_ORIGINAL = -1;
    public static final int CONTINUOUS_LOOPING = -1;
    private static final int DEFAULT_MMAPI_MIDI_RATE_MAX = 1000000;
    private static final int DEFAULT_MMAPI_MIDI_RATE_MIN = 10000;
    private static final int DEFAULT_MMAPI_MIDI_RATE_NORMAL = 100000;
    private static final boolean DISABLE_FREE_IMAGE_RESOURCES = false;
    public static final int DONT_FORCE_WRITING = 0;
    private static final boolean DO_NOT_SUPPRESS_KEY_EVENTS = false;
    public static final int EVENT_KEY_PRESSED = 0;
    public static final int EVENT_KEY_RELEASED = 1;
    public static final int EVENT_KEY_REPEATED = 2;
    public static final int EVENT_MOUSE_WHEEL_SCROLLED_DOWN = 4;
    public static final int EVENT_MOUSE_WHEEL_SCROLLED_UP = 5;
    public static final int EVENT_POINTER_DRAGGED = 2;
    public static final int EVENT_POINTER_PRESSED = 0;
    public static final int EVENT_POINTER_RELEASED = 1;
    public static final int EVENT_SOFT_KEY_PRESSED = 3;
    public static final int FORCE_WRITING = 1;
    public static final int FREE_RESOURCE_CACHE = 2;
    public static final int FREE_RESOURCE_FILES = 4;
    public static final int FREE_TEXT_CACHE = 1;
    public static final String GMG_JAD_PARAM = "DCHOC-GMG-";
    public static final String GMG_LINK_SEPERATOR = "!.!";
    public static final String GMG_URL_NOLINK = "nolink";
    public static final String GMG_URL_NONE = "none";
    public static final int INPUT_TYPE_LOCALIZED_TEXT = 4;
    public static final int INPUT_TYPE_NUMERIC = 2;
    public static final int INPUT_TYPE_PASSWORD = 5;
    public static final int INPUT_TYPE_PHONENUMBER = 3;
    public static final int INPUT_TYPE_TEXT = 1;
    public static final int INPUT_TYPE_USER_NAME = 0;
    public static final int KEY_ACTION = 12;
    public static final int KEY_ACTION_2 = 17;
    public static final int KEY_ACTION_3 = 18;
    public static final int KEY_ACTION_4 = 7;
    public static final int KEY_DOWN = 15;
    public static final int KEY_DOWN_LEFT = 14;
    public static final int KEY_DOWN_RIGHT = 16;
    public static final int KEY_LEFT = 11;
    public static final int KEY_RIGHT = 13;
    public static final int KEY_UP = 9;
    public static final int KEY_UP_LEFT = 8;
    public static final int KEY_UP_RIGHT = 10;
    private static final int LANGUAGE_ID_SHIFT = 24;
    public static final int LANGUAGE_NAME_INDEX = 0;
    private static final int LAST_PRESSED_KEYS_ARRAY_SIZE = 5;
    private static final int LAST_RELEASED_KEYS_ARRAY_SIZE = 5;
    private static final int LAST_REPEATED_KEYS_ARRAY_SIZE = 5;
    public static final int MASK_RESOURCE_INDEX = 65535;
    public static final int MASTER_VOLUME_MAX = 100;
    public static final int MASTER_VOLUME_MIN = 0;
    private static final int MAX_NUM_OF_SOFTKEYS = 40;
    private static final String MIDI_CONTROL = "MIDIControl";
    private static final int MIDI_RATE_MAX = 100;
    private static final int MIDI_RATE_MIN = 1;
    private static final int MIDI_RATE_NORMAL = 10;
    public static final int NETWORK_USAGE_LOCATION_ID_CONNECTION_QUERY_LONG = 1;
    public static final int NETWORK_USAGE_LOCATION_ID_CONNECTION_QUERY_SHORT = 0;
    public static final int NETWORK_USAGE_LOCATION_ID_GET_MORE_GAMES_QUERY = 2;
    public static final int NOT_NUMBER_KEY = -1;
    private static final int NO_PACKING = 0;
    public static final int NO_SOFT_KEY = -1;
    private static final int OFFSET_RESOURCES_NUMBER = 4;
    private static final int OFFSET_TABLE = 8;
    private static final boolean PREFETCH_ON_LOADING = false;
    private static final boolean PRELOAD_SOUNDS = false;
    public static final int PROPERTY_COUNT = 25;
    private static final String PROPERTY_FILE_NAME = "p";
    public static final int PROPERTY_GMG_STATE_NONE_DEFINATION = 25;
    public static final int PROPERTY_ID_ = 9;
    public static final int PROPERTY_ID_ASSET_SERVER_URL = 21;
    public static final int PROPERTY_ID_CARRIER_ID = 2;
    public static final int PROPERTY_ID_DEMO_PLAY_COUNT = 12;
    public static final int PROPERTY_ID_DEMO_TIME_LIMIT = 11;
    public static final int PROPERTY_ID_DEMO_URL = 10;
    public static final int PROPERTY_ID_DEVICE_ID = 1;
    public static final int PROPERTY_ID_FEEDBACK_URL = 18;
    public static final int PROPERTY_ID_FREE_TRIAL_UPGRADE_URL = 20;
    public static final int PROPERTY_ID_GAME_SERVER_URL = 13;
    public static final int PROPERTY_ID_GET_MORE_GAMES_URL = 5;
    public static final int PROPERTY_ID_INGAME_ADVERTISING = 15;
    public static final int PROPERTY_ID_INITIAL_STARTUP_LANGUAGE = 7;
    public static final int PROPERTY_ID_ML_SERVER = 4;
    public static final int PROPERTY_ID_NETWORK_COST_TERMS_ID = 22;
    public static final int PROPERTY_ID_NUMERAL_COUNTRY_CODE = 8;
    public static final int PROPERTY_ID_PROMO_URL = 14;
    public static final int PROPERTY_ID_SMS_SHORT_CODE_URL = 19;
    public static final int PROPERTY_ID_USE_CHEAT_CODES = 16;
    public static final int PROPERTY_ID_USE_CHOCOLATE_CLUB = 23;
    public static final int PROPERTY_ID_USE_HYBRID_ML = 3;
    public static final int PROPERTY_ID_USE_MMS_TAF = 17;
    public static final int PROPERTY_ID_USE_PACKAGER_DROPPABLE_CONTENT = 24;
    public static final int PROPERTY_ID_USE_TELL_A_FRIEND = 6;
    public static final String PROPERTY_JAD_ATTRIBUTE = "DCHOC-";
    private static final String RESOURCE_PACK_FILE_NAME = "r";
    private static final boolean RESOURCE_STREAM_MEMORY_LEAK = false;
    public static final int SELECT_SOFTKEY_INDEX = 1;
    public static final int SHIFT_FILE_ID = 16;
    private static final int SK_AREA_NOT_CALCULATED = -1;
    public static final int SK_ID_ACCEPT = 26;
    public static final int SK_ID_BACK = 5;
    public static final int SK_ID_BUY = 20;
    public static final int SK_ID_BYE = 28;
    public static final int SK_ID_CANCEL = 11;
    public static final int SK_ID_CHANGE = 4;
    public static final int SK_ID_CONTINUE = 15;
    public static final int SK_ID_DISCARD = 25;
    public static final int SK_ID_DONE = 10;
    public static final int SK_ID_EDIT = 3;
    public static final int SK_ID_ERASE = 8;
    public static final int SK_ID_EXIT = 6;
    public static final int SK_ID_GET_IT = 24;
    public static final int SK_ID_GET_IT_BROWSE = 34;
    public static final int SK_ID_GO = 40;
    public static final int SK_ID_GO_TO_WAP = 31;
    public static final int SK_ID_GREENHOUSE = 39;
    public static final int SK_ID_HELP = 27;
    public static final int SK_ID_HIRE = 18;
    public static final int SK_ID_MANAGE = 17;
    public static final int SK_ID_MENU = 13;
    public static final int SK_ID_NEXT = 12;
    public static final int SK_ID_NO = 7;
    public static final int SK_ID_OK = 1;
    public static final int SK_ID_PAUSE = 9;
    public static final int SK_ID_PLACE = 22;
    public static final int SK_ID_PLAY = 32;
    public static final int SK_ID_POWER_UP = 38;
    public static final int SK_ID_QUIT = 35;
    public static final int SK_ID_RANKING = 37;
    public static final int SK_ID_REGISTER = 30;
    public static final int SK_ID_RESTART = 36;
    public static final int SK_ID_RETRY = 23;
    public static final int SK_ID_SAVE = 16;
    public static final int SK_ID_SELECT = 0;
    public static final int SK_ID_SEND = 21;
    public static final int SK_ID_SKIP = 14;
    public static final int SK_ID_START = 19;
    public static final int SK_ID_STATS = 33;
    public static final int SK_ID_SYNCHRONIZE = 29;
    public static final int SK_ID_YES = 2;
    public static final int SK_POSITION_BACK_KEY = 4;
    public static final int SK_POSITION_BY_TYPE = 0;
    public static final int SK_POSITION_LEFT = 1;
    public static final int SK_POSITION_MIDDLE = 2;
    public static final int SK_POSITION_RIGHT = 3;
    public static final int SK_TYPE_BACK = 2;
    public static final int SK_TYPE_EDIT = 1;
    public static final int SK_TYPE_ERASE = 4;
    public static final int SK_TYPE_EXIT = 3;
    public static final int SK_TYPE_OK = 0;
    private static final int SOFTKEY_POOL_BUTTON = 2;
    private static final int SOFTKEY_POOL_IMAGE = 2;
    private static final int SOFTKEY_POOL_LABEL = 1;
    private static final int SOFTKEY_POOL_SHIFT = 24;
    private static final int SOFTKEY_POOL_TID = 0;
    private static final int SOFTKEY_POOL_TYPE = 3;
    public static final int SOUND_FORMAT_AMR_INDEX = 2;
    public static final int SOUND_FORMAT_ILLEGAL = -1;
    public static final int SOUND_FORMAT_MIDI_INDEX = 0;
    public static final int SOUND_FORMAT_MMF_INDEX = 5;
    public static final int SOUND_FORMAT_MP3_INDEX = 3;
    public static final int SOUND_FORMAT_OTT_INDEX = 4;
    public static final int SOUND_FORMAT_SPF_INDEX = 6;
    public static final int SOUND_FORMAT_WAV_INDEX = 1;
    public static final int SOUND_INGAME_VOLUME_DEFAULT = 3;
    private static final boolean SOUND_LOOPING_BUG = true;
    public static final int SOUND_TYPE_FX = 0;
    public static final int SOUND_TYPE_MUSIC = 1;
    public static final int SOUND_VOLUME_MAX = 5;
    public static final int SOUND_VOLUME_OFF = 0;
    public static final int SOURCE_FILESYSTEM = 0;
    public static final int SOURCE_RECORDSTORE = 1;
    public static final int SOURCE_URL = 2;
    private static final String TAG = "Toolkit";
    public static final int TOOLKIT_EVENT_KEY_PRESSED = 3;
    public static final int TOOLKIT_EVENT_PAUSE = 0;
    public static final int TOOLKIT_EVENT_RESUME = 1;
    public static final int TOOLKIT_EVENT_UPDATE_LOGIC = 2;
    private static final int TURN_OFF = 0;
    private static final int UNICODE_ARABIC_CHARACTER_RANGE_START_INDEX = 1536;
    private static final int UNICODE_ARABIC_CHARACTER_RANGE_STOP_INDEX = 1791;
    private static final boolean USE_DEFAULT_VOLUME = true;
    private static final boolean USE_IMAGE_CACHING = false;
    private static final boolean USE_INGAME_VOLUME_CONTROL = false;
    private static final boolean USE_LOCALIZED_RESOURCES = false;
    private static final boolean USE_RESOURCE_CACHING = false;
    private static final boolean USE_TEXT_CACHING = false;
    private static final int VIRTUAL_KEY_ICON_HEIGHT = 0;
    private static final int VIRTUAL_KEY_ICON_WIDTH = 0;
    private static final String VOLUME_CONTROL = "VolumeControl";
    private static final int VOLUME_STEP_MMAPI = 20;
    private static int m_controllerPrevDir;
    private static boolean showLeftSoftKey;
    private static boolean showRightSoftKey;
    private static String smCurrentKeyMappingLanguage;
    private static char[][][] smKeyMappings;
    private static byte[] smLangugeBytes;
    private static MIDIControl smMIDIController;
    private static RateControl smRateController;
    private static MediaPlayer sm_androidMediaPlayer;
    private static int sm_backSoftKey;
    private static int sm_bufferedPressedKeyIndex;
    private static int[] sm_bufferedPressedKeys;
    private static int sm_bufferedReleasedKeyIndex;
    private static int[] sm_bufferedReleasedKeys;
    private static int sm_bufferedRepeatedKeyIndex;
    private static int[] sm_bufferedRepeatedKeys;
    private static Player sm_currentMusic;
    private static int sm_currentMusicRID;
    private static Player sm_currentSoundEffect;
    private static int sm_current_master_volume;
    private static int[] sm_current_midi_channels_volume;
    private static int sm_current_rate;
    private static int sm_dataSource;
    private static Graphics sm_graphics;
    private static boolean sm_ignoreStopEvents;
    private static int sm_inputType;
    private static Toolkit sm_instance;
    private static String[] sm_languageCode;
    private static String[][] sm_languageName;
    private static int sm_lastPressedKeyIndex;
    private static int[] sm_lastPressedKeys;
    private static IButton sm_leftButton;
    private static int sm_leftSoftKey;
    private static String sm_leftSoftKeyLabel;
    private static int sm_leftSoftKeyType;
    private static ILicenseManager sm_licenseManager;
    private static DChocMIDlet sm_listener;
    private static byte[] sm_loadedFileData;
    private static String sm_loadedFileName;
    private static Hashtable sm_localizedResourceMapping;
    private static IMouse sm_mouse;
    private static int sm_musicLoopsLeft;
    private static int sm_musicVolume;
    public static boolean sm_okToPaint;
    private static IPaymentManager sm_paymentManager;
    private static boolean[] sm_prevoiusControllerEvents;
    private static String[] sm_properties;
    private static boolean sm_readOnly;
    private static IRenderingPlatform sm_renderingPlatform;
    private static Hashtable sm_resourceCache;
    private static Image sm_returnSoftkeyIcon;
    private static IButton sm_rightButton;
    private static int sm_rightSoftKey;
    private static String sm_rightSoftKeyLabel;
    private static int sm_rightSoftKeyType;
    private static int sm_screenHeight;
    private static boolean sm_screenRatioNotSupported;
    private static String[] sm_screenRatioNotSupportedText;
    private static int sm_screenWidth;
    private static int sm_selectedLanguage;
    private static IServerSocketConnection sm_serverSocketConnection;
    private static boolean sm_settingAnotherDisplayable;
    private static boolean sm_settingAsCurrent;
    private static boolean sm_skipSounds;
    private static Font sm_softKeyFont;
    private static String[] sm_softKeyLabels;
    private static Hashtable sm_softKeyPool;
    private static int[] sm_softKeyTids;
    private static int[] sm_softKeyTypes;
    private static ImageFont sm_softkeyImageFont;
    private static Player[][] sm_soundCache;
    private static int sm_soundEffectLoopsLeft;
    private static int sm_soundEffectVolume;
    private static Vector[] sm_soundEffects;
    private static Hashtable sm_soundIndex;
    private static long sm_soundTimeStamp;
    private static Hashtable sm_sounds;
    private static String[] sm_textCache;
    private static char[] sm_textIndex;
    private static int sm_thirdSoftKey;
    private static String sm_thirdSoftKeyLabel;
    private static int sm_thirdSoftKeyType;
    private static ITwitterConnection sm_twitterConnection;
    private static boolean sm_vibraEnabled;
    private static IVirtualKeypad sm_virtualKeypad;
    private static IWcrmClient sm_wcrmClient;
    private static Image virtual_keypad;
    private Image sm_buffer;
    private Image[] sm_letterboxImage;
    private int sm_screenX;
    private int sm_screenY;
    private static int sm_leftButtonXMargin = 2;
    private static int sm_leftButtonYMargin = 2;
    private static int sm_rightButtonXMargin = 2;
    private static int sm_rightButtonYMargin = 2;
    private static int sm_rightButtonScreenAnchor = 40;
    private static int sm_leftButtonScreenAnchor = 36;
    private static int sm_softkeyAreaHeight = -1;
    public static boolean isKeyPressed = false;
    public static boolean isKeyReleased = false;
    public static boolean isKeyRepeated = false;
    public static boolean lockScreenInterrupt = false;
    private static final String[] SOUND_FORMATS = {"audio/midi", "audio/wav", "audio/amr", "audio/mpeg"};
    private static final String[] SOUND_FILE_EXTENSIONS = {".mid", ".wav", ".amr", ".mp3"};
    private static int sm_currentSoundEffectRID = -1;
    private static boolean USE_INGAME_RATE_CONTROL = false;
    private static boolean USE_INGAME_MASTER_VOLUME_CONTROL = false;
    private static boolean USE_INGAME_CHANNEL_VOLUME_CONTROL = false;
    private static final char[] NUMBERLIKE_SYMBOLS = {'#', 8722, '-'};
    public static String smResourcePath = "";
    private static int FIXED_INDEX = 1000;
    private static final int[] SOUND_RID_INDICES = {R.raw.sound_file_bg, -1, R.raw.sound_file_4, R.raw.sound_file_5, R.raw.sound_file_6, R.raw.sound_file_7, R.raw.sound_file_8, R.raw.sound_file_9, R.raw.sound_file_10, R.raw.sound_file_11, R.raw.sound_file_12, R.raw.sound_file_13, R.raw.sound_file_14, R.raw.sound_file_15, R.raw.sound_file_16, R.raw.sound_file_17, R.raw.sound_file_18, R.raw.sound_file_19, -1, -1, -1, -1, -1, -1, R.raw.sound_file_26, -1, R.raw.sound_file_28, R.raw.sound_file_29, R.raw.sound_file_30, R.raw.sound_file_31, R.raw.sound_file_32, R.raw.sound_file_33, R.raw.sound_file_34, R.raw.sound_file_35, R.raw.sound_file_36, R.raw.sound_file_37, R.raw.sound_file_38, R.raw.sound_file_39, R.raw.sound_file_40, R.raw.sound_file_41, R.raw.sound_file_42, R.raw.sound_file_43, R.raw.sound_file_44, R.raw.sound_file_45, R.raw.sound_file_46, R.raw.sound_file_47, R.raw.sound_file_48, R.raw.sound_file_49, R.raw.sound_file_50};

    public Toolkit() {
        super(false);
        setFullScreenMode(true);
        sm_lastPressedKeys = new int[5];
        sm_bufferedPressedKeys = new int[5];
        sm_bufferedReleasedKeys = new int[5];
        sm_bufferedRepeatedKeys = new int[5];
        sm_lastPressedKeyIndex = -1;
        sm_bufferedPressedKeyIndex = -1;
        sm_bufferedReleasedKeyIndex = -1;
        sm_bufferedRepeatedKeyIndex = -1;
    }

    public static void create(DChocMIDlet dChocMIDlet) {
        if (sm_instance == null) {
            sm_instance = new Toolkit();
        }
        sm_listener = dChocMIDlet;
    }

    public static Player createPlayer(int i) {
        try {
            Player playerCreatePlayer = Manager.createPlayer(smResourcePath + i + SOUND_FILE_EXTENSIONS[getSoundFormat(i)]);
            playerCreatePlayer.addPlayerListener(sm_instance);
            return playerCreatePlayer;
        } catch (Exception e) {
            return null;
        }
    }

    private static Player[] createPlayers(int i, int i2) {
        return null;
    }

    public static void createSoftKey(int i, int i2, Image image, int i3) {
        sm_softKeyPool.put(new Integer(i | 0), new Integer(i2));
        sm_softKeyPool.put(new Integer(16777216 | i), getText(i2));
        if (image != null) {
            sm_softKeyPool.put(new Integer(33554432 | i), image);
        }
        sm_softKeyPool.put(new Integer(50331648 | i), new Integer(i3));
    }

    public static void createSoftKeyButton(int i, int i2, IButton iButton, int i3) {
        createSoftKey(i, i2, null, i3);
        sm_softKeyPool.put(new Integer(33554432 | i), iButton);
    }

    public static void doRepaint() {
        if (!isGlReady()) {
            getInstance().makeGl();
        }
        if (!sm_instance.isGLReady() || sm_okToPaint) {
            return;
        }
        sm_okToPaint = true;
        getView().doRequestRender();
    }

    private static void drawScreenRatioNotSupportedWarningScreen(Graphics graphics) {
        graphics.setColor(16777215);
        graphics.fillRect(0, 0, sm_instance.getWidth(), sm_instance.getHeight());
        graphics.setColor(0);
        graphics.setFont(sm_softKeyFont);
        if (sm_screenRatioNotSupportedText == null) {
            sm_screenRatioNotSupportedText = splitText(replaceParameters(getText(-2), new String[]{getText(2471)}), sm_screenWidth - (sm_screenWidth / 8), sm_softKeyFont);
        }
        int height = (sm_instance.getHeight() / 2) - ((sm_screenRatioNotSupportedText.length * sm_softKeyFont.getHeight()) / 2);
        for (int i = 0; i < sm_screenRatioNotSupportedText.length; i++) {
            graphics.drawString(sm_screenRatioNotSupportedText[i], (sm_instance.getWidth() / 2) - (sm_softKeyFont.stringWidth(sm_screenRatioNotSupportedText[i]) / 2), height, 20);
            height += sm_softKeyFont.getHeight();
        }
    }

    private static void drawSoftKeyLabels(Graphics graphics) {
        if (isSoftKeyVisible()) {
            int screenWidth = getScreenWidth();
            int screenHeight = getScreenHeight() - 2;
            graphics.setClip(0, 0, getScreenWidth(), getScreenHeight());
            graphics.setFont(sm_softKeyFont);
            if (showLeftSoftKey && sm_leftSoftKey != -1) {
                if (sm_softkeyImageFont != null) {
                    sm_softkeyImageFont.drawString(graphics, sm_leftSoftKeyLabel, 2, screenHeight, 36);
                } else {
                    int i = screenHeight - 1;
                    graphics.setColor(0);
                    graphics.drawString(sm_leftSoftKeyLabel, 2, i, 36);
                    graphics.drawString(sm_leftSoftKeyLabel, 3, i - 1, 36);
                    graphics.drawString(sm_leftSoftKeyLabel, 4, i, 36);
                    graphics.drawString(sm_leftSoftKeyLabel, 3, i + 1, 36);
                    graphics.setColor(16777215);
                    graphics.drawString(sm_leftSoftKeyLabel, 3, i, 36);
                }
            }
            if (!showRightSoftKey || sm_rightSoftKey == -1) {
                return;
            }
            if (sm_softkeyImageFont != null) {
                sm_softkeyImageFont.drawString(graphics, sm_rightSoftKeyLabel, (screenWidth - 2) - sm_softkeyImageFont.stringWidth(sm_rightSoftKeyLabel), screenHeight, 36);
                return;
            }
            int i2 = screenWidth - 2;
            int i3 = screenHeight - 1;
            graphics.setColor(0);
            graphics.drawString(sm_rightSoftKeyLabel, i2 - 1, i3, 40);
            graphics.drawString(sm_rightSoftKeyLabel, i2, i3 - 1, 40);
            graphics.drawString(sm_rightSoftKeyLabel, i2 + 1, i3, 40);
            graphics.drawString(sm_rightSoftKeyLabel, i2, i3 + 1, 40);
            graphics.setColor(16777215);
            graphics.drawString(sm_rightSoftKeyLabel, i2, i3, 40);
        }
    }

    public static void drawVirtualKeypad(Graphics graphics) {
        graphics.setClip(0, 0, getScreenWidth(), sm_instance.getHeight());
        graphics.setColor(0, 0, 0);
        graphics.fillRect(0, getScreenHeight(), getScreenWidth(), virtual_keypad.getHeight());
        graphics.drawImage(virtual_keypad, 0, getScreenHeight(), 20);
    }

    public static void enableWritingToRecordStore(boolean z) {
        sm_readOnly = !z;
    }

    private static void fetchRateController() {
        if (sm_currentMusic != null) {
            smRateController = (RateControl) sm_currentMusic.getControl("RateControl");
        } else {
            smRateController = null;
        }
    }

    public static void forceBacklightOn() {
    }

    public static void freeHeap() {
        sm_loadedFileName = null;
        sm_loadedFileData = null;
    }

    public static void freeHeap(int i) {
        if ((i & 4) != 0) {
            sm_loadedFileName = null;
            sm_loadedFileData = null;
        }
    }

    public static void freeResource(int i) {
    }

    public static void freeSoftKey(int i) {
        sm_softKeyPool.remove(new Integer(i | 0));
        sm_softKeyPool.remove(new Integer(16777216 | i));
        sm_softKeyPool.remove(new Integer(33554432 | i));
        sm_softKeyPool.remove(new Integer(50331648 | i));
    }

    public static void freeText(int i) {
    }

    public static boolean getBacklightControlEnabled() {
        return false;
    }

    public static IButton getButton(int i) {
        return (IButton) sm_softKeyPool.get(new Integer(33554432 | i));
    }

    public static int getChannelVolume(int i) {
        if (sm_currentMusic == null || sm_current_midi_channels_volume == null) {
            return 0;
        }
        return sm_current_midi_channels_volume[i];
    }

    public static String getChocolateClubCode() {
        return null;
    }

    public static int getCurrentRate() {
        return sm_current_rate;
    }

    public static IHTTPConnection getHTTPConnection() {
        return new DChocHTTPConnection();
    }

    public static Image getImage(int i) {
        return getImage(i, (byte) -1);
    }

    public static Image getImage(int i, byte b) {
        if (i == -1 || 0 != 0) {
            return null;
        }
        try {
            return Image.createImage("/" + i + ".png");
        } catch (Exception e) {
            return null;
        }
    }

    private static int getIndex(int i) {
        if (i != -1) {
            for (int i2 = 0; i2 < SOUND_RID_INDICES.length; i2++) {
                if (SOUND_RID_INDICES[i2] == i) {
                    return i2;
                }
            }
        }
        return -1;
    }

    public static char[] getInputKeyMapping(int i, int i2) {
        return null;
    }

    public static int getInputType() {
        return sm_inputType;
    }

    public static Toolkit getInstance() {
        return sm_instance;
    }

    public static String getJadPropertyValue(String str) {
        return DChocMIDlet.getInstance().getAppProperty(str);
    }

    public static String[][] getLanguageDescriptions() {
        return sm_languageName;
    }

    public static ILicenseManager getLicenseManager() {
        if (sm_licenseManager == null) {
            sm_licenseManager = new FreeTrial();
        }
        return sm_licenseManager;
    }

    public static int getMasterVolume() {
        if (sm_currentMusic != null) {
            return sm_current_master_volume;
        }
        return 0;
    }

    public static int getMaxSupportedRate() {
        if (sm_currentMusic != null) {
            fetchRateController();
            if (smRateController != null) {
                return smRateController.getMaxRate();
            }
        }
        return 100000;
    }

    public static int getMinSupportedRate() {
        if (sm_currentMusic != null) {
            fetchRateController();
            if (smRateController != null) {
                return smRateController.getMinRate();
            }
        }
        return 100000;
    }

    public static IMouse getMouse() {
        return null;
    }

    public static int getMusicVolume() {
        return sm_musicVolume;
    }

    public static String getNetworkUsageTerms(int i) {
        if (0 != 0) {
            return null;
        }
        return "";
    }

    public static String getNumberAsString(int i) {
        int i2 = 3;
        StringBuffer stringBufferReverse = new StringBuffer(String.valueOf(i)).reverse();
        String text = getText(3025);
        if (text.equals("")) {
            text = Servlets.VALUE_SEPARATOR;
        }
        for (int i3 = 0; i3 < stringBufferReverse.length() - i2; i3 += 3) {
            stringBufferReverse.insert(i3 + i2, text);
            i2++;
        }
        return stringBufferReverse.reverse().toString();
    }

    public static int getNumberForKey(int i) {
        if (i < 7 || i > 16) {
            return -1;
        }
        return i - 7;
    }

    private static Player getPlayer(int i) {
        return null;
    }

    private static Player[] getPlayers(int i) {
        return null;
    }

    public static IRenderingPlatform getRenderingPlatform() {
        if (sm_renderingPlatform == null) {
            sm_renderingPlatform = new MIDP2RenderingPlatform();
        }
        return sm_renderingPlatform;
    }

    public static DChocByteArray getResourceByteArray(int i) {
        DChocByteArray dChocByteArrayCreateByteArrayForReading = null;
        Profiler.startTimer(26);
        if (i != -1) {
            int i2 = i >>> 16;
            int i3 = 65535 & i;
            if (i2 == 0) {
                try {
                    InputStream resourceAsStream = sm_instance.getClass().getResourceAsStream(smResourcePath + i3);
                    if (resourceAsStream != null) {
                        ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
                        for (int i4 = resourceAsStream.read(); i4 != -1; i4 = resourceAsStream.read()) {
                            byteArrayOutputStream.write(i4);
                        }
                        resourceAsStream.close();
                        dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(byteArrayOutputStream.toByteArray(), 0, byteArrayOutputStream.size());
                        byteArrayOutputStream.close();
                    }
                } catch (IOException e) {
                }
            } else {
                loadFile("r" + i2);
                int length = sm_loadedFileData.length;
                int resourceInt = getResourceInt(4);
                int resourceInt2 = getResourceInt((i3 * 4) + 8);
                dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(sm_loadedFileData, resourceInt2, i3 == resourceInt + (-1) ? length - resourceInt2 : getResourceInt(((i3 * 4) + 8) + 4) - resourceInt2);
            }
            Profiler.stopTimer(26);
        } else {
            Profiler.stopTimer(26);
        }
        return dChocByteArrayCreateByteArrayForReading;
    }

    public static DChocByteArray getResourceByteArray(String str) {
        InputStream resourceAsStream;
        DChocByteArray dChocByteArrayCreateByteArrayForReading = null;
        try {
            if (str.charAt(0) == '/' || str.startsWith(FileWrapper.FLAT_FILE_HIERARCHY_PREFIX_STR)) {
                FileInputStream fileInputStreamLoadFile = FileWrapper.fileExists(str) ? FileWrapper.loadFile(str) : null;
                if (fileInputStreamLoadFile == null) {
                    return null;
                }
                resourceAsStream = fileInputStreamLoadFile;
            } else {
                resourceAsStream = sm_instance.getClass().getResourceAsStream(smResourcePath + str);
            }
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            for (int i = resourceAsStream.read(); i != -1; i = resourceAsStream.read()) {
                byteArrayOutputStream.write(i);
            }
            resourceAsStream.close();
            dChocByteArrayCreateByteArrayForReading = DChocByteArray.createByteArrayForReading(byteArrayOutputStream.toByteArray(), 0, byteArrayOutputStream.size());
            byteArrayOutputStream.close();
            return dChocByteArrayCreateByteArrayForReading;
        } catch (IOException e) {
            return dChocByteArrayCreateByteArrayForReading;
        } catch (Exception e2) {
            return dChocByteArrayCreateByteArrayForReading;
        }
    }

    public static byte[] getResourceBytes(int i) {
        byte[] bArr = null;
        if (i == -1 || 0 != 0) {
            return null;
        }
        int i2 = i >>> 16;
        int i3 = 65535 & i;
        if (i2 != 0) {
            loadFile("r" + i2);
            return getResourceBytesFromLoadedFile(i3, sm_loadedFileData);
        }
        try {
            InputStream resourceAsStream = sm_instance.getClass().getResourceAsStream(smResourcePath + Integer.toString(i3));
            bArr = new byte[resourceAsStream.available()];
            for (int i4 = resourceAsStream.read(bArr, 0, bArr.length); i4 < bArr.length; i4 += resourceAsStream.read(bArr, i4, bArr.length - i4)) {
            }
            resourceAsStream.close();
            return bArr;
        } catch (IOException e) {
            return bArr;
        }
    }

    public static byte[] getResourceBytes(String str) {
        byte[] byteArray = null;
        if (str == null) {
            return null;
        }
        try {
            InputStream resourceAsStream = sm_instance.getClass().getResourceAsStream(smResourcePath + str);
            ByteArrayOutputStream byteArrayOutputStream = new ByteArrayOutputStream();
            for (int i = resourceAsStream.read(); i != -1; i = resourceAsStream.read()) {
                byteArrayOutputStream.write(i);
            }
            resourceAsStream.close();
            byteArray = byteArrayOutputStream.toByteArray();
            byteArrayOutputStream.close();
            return byteArray;
        } catch (IOException e) {
            return byteArray;
        }
    }

    private static byte[] getResourceBytesFromLoadedFile(int i, byte[] bArr) {
        int length = bArr.length;
        int resourceInt = getResourceInt(4, bArr);
        int resourceInt2 = getResourceInt((i * 4) + 8, bArr);
        int resourceInt3 = i == resourceInt + (-1) ? length - resourceInt2 : getResourceInt(((i * 4) + 8) + 4, bArr) - resourceInt2;
        byte[] bArr2 = new byte[resourceInt3];
        System.arraycopy(bArr, resourceInt2, bArr2, 0, resourceInt3);
        return bArr2;
    }

    private static int getResourceInt(int i) {
        return ((sm_loadedFileData[i] & 255) << 24) | ((sm_loadedFileData[i + 1] & 255) << 16) | ((sm_loadedFileData[i + 2] & 255) << 8) | (sm_loadedFileData[i + 3] & 255);
    }

    private static int getResourceInt(int i, byte[] bArr) {
        return ((bArr[i] & 255) << 24) | ((bArr[i + 1] & 255) << 16) | ((bArr[i + 2] & 255) << 8) | (bArr[i + 3] & 255);
    }

    public static DataInputStream getResourceStream(int i) {
        if (i != -1) {
            return new DataInputStream(new ByteArrayInputStream(getResourceBytes(i)));
        }
        return null;
    }

    public static int getScreenHeight() {
        int width = sm_instance.getWidth();
        int height = sm_instance.getHeight();
        return width < height ? width : height;
    }

    public static int getScreenWidth() {
        int width = sm_instance.getWidth();
        int height = sm_instance.getHeight();
        return height > width ? height : width;
    }

    public static String getSelectedLanguageCode() {
        return sm_languageCode[sm_selectedLanguage];
    }

    public static int getSelectedLanguageIndex() {
        return sm_selectedLanguage;
    }

    public static IServerSocketConnection getServerSocketConnection() {
        return null;
    }

    public static int getSoftKey(int i) {
        if (i == 1) {
            return sm_leftSoftKey;
        }
        if (i == 3) {
            return sm_rightSoftKey;
        }
        if (i == 4) {
            return sm_backSoftKey;
        }
        return -1;
    }

    public static int getSoftKeyAreaHeight() {
        return sm_softkeyAreaHeight;
    }

    public static int getSoftKeyType(int i) {
        return ((Integer) sm_softKeyPool.get(new Integer(50331648 | i))).intValue();
    }

    public static ImageFont getSoftkeyImageFont() {
        return sm_softkeyImageFont;
    }

    public static int getSoundEffectVolume() {
        return sm_soundEffectVolume;
    }

    private static int getSoundFormat(int i) {
        switch (i) {
            case -1:
            case R.raw.sound_file_bg /* 2130968624 */:
                return 3;
            default:
                return 1;
        }
    }

    private static int getSoundLength(int i) {
        switch (i) {
            case R.raw.sound_file_bg /* 2130968624 */:
                return ResourceIDs.ANM_MENU_LEVEL_UP_UPGRADE_BG;
            default:
                return 0;
        }
    }

    public static String getText(int i) {
        String utf = null;
        if (i == -1) {
            return null;
        }
        if (i == -2) {
            return "";
        }
        if (0 != 0) {
            return null;
        }
        try {
            if (smLangugeBytes == null) {
                loadFile("l" + sm_selectedLanguage + "_" + (i >>> 16));
                smLangugeBytes = sm_loadedFileData;
            }
            DataInputStream dataInputStream = new DataInputStream(new ByteArrayInputStream(getResourceBytesFromLoadedFile(65535 & i, smLangugeBytes)));
            utf = dataInputStream.readUTF();
            dataInputStream.close();
            return utf;
        } catch (Exception e) {
            return utf;
        }
    }

    public static int getToolkitGameAction(int i) {
        int gameAction;
        if ((i >= 7 && i <= 16) || i == 17 || i == 18) {
            return i;
        }
        if (i != -11111) {
            try {
                gameAction = sm_instance.getGameAction(i);
            } catch (Exception e) {
                gameAction = 0;
            }
        } else {
            gameAction = 0;
        }
        if (gameAction == 0) {
            return 0;
        }
        if (gameAction == 23) {
            return 12;
        }
        if (gameAction == 19) {
            return 9;
        }
        if (gameAction == 20) {
            return 15;
        }
        if (gameAction == 21) {
            return 11;
        }
        return gameAction == 22 ? 13 : 0;
    }

    public static String getToolkitProperty(int i) {
        return sm_properties[i - 1];
    }

    public static ITwitterConnection getTwitterConnection() {
        return null;
    }

    public static IController getUsedController() {
        return null;
    }

    public static IPaymentManager getUsedPaymentManager() {
        return AndroidPaymentManager.getUsedPaymentManager();
    }

    public static IVirtualKeypad getUsedVirtualKeypad() {
        if (sm_virtualKeypad == null) {
            sm_virtualKeypad = new AndroidVirtualKeypad();
            ((AndroidVirtualKeypad) sm_virtualKeypad).setView(getView());
        }
        return sm_virtualKeypad;
    }

    private static String getVerifiedGMGProp(String str) {
        if (str != null) {
            String str2 = sm_properties[24];
            int i = 0;
            int length = 0;
            while (length < str.length()) {
                i++;
                int iIndexOf = str.indexOf(GMG_LINK_SEPERATOR, length);
                if (iIndexOf == -1) {
                    iIndexOf = str.length();
                }
                length = iIndexOf + GMG_LINK_SEPERATOR.length();
            }
            String[] strArr = new String[i];
            int length2 = 0;
            boolean z = true;
            for (int i2 = 0; i2 < strArr.length; i2++) {
                int iIndexOf2 = str.indexOf(GMG_LINK_SEPERATOR, length2);
                if (iIndexOf2 == -1) {
                    iIndexOf2 = str.length();
                }
                String strSubstring = str.substring(length2, iIndexOf2);
                String jadPropertyValue = getJadPropertyValue(GMG_JAD_PARAM + i2);
                if (jadPropertyValue == null || jadPropertyValue.equals("")) {
                    jadPropertyValue = strSubstring;
                } else if (jadPropertyValue.equals(str2)) {
                    jadPropertyValue = "none";
                }
                if (!jadPropertyValue.equals("none") && z) {
                    z = false;
                }
                strArr[i2] = jadPropertyValue;
                length2 = GMG_LINK_SEPERATOR.length() + iIndexOf2;
            }
            if (!z) {
                String str3 = strArr[0];
                for (int i3 = 1; i3 < strArr.length; i3++) {
                    str3 = str3 + GMG_LINK_SEPERATOR + strArr[i3];
                }
                return str3;
            }
        }
        return null;
    }

    public static boolean getVibraEnabled() {
        return sm_vibraEnabled;
    }

    public static IWcrmClient getWcrmClient() {
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:17:0x00a9  */
    /* JADX WARN: Code duplicated, block: B:19:0x00d2  */
    /* JADX WARN: Code duplicated, block: B:25:0x00fc A[LOOP:1: B:13:0x0058->B:25:0x00fc, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:31:0x0091 A[EDGE_INSN: B:31:0x0091->B:15:0x0091 BREAK  A[LOOP:1: B:13:0x0058->B:25:0x00fc], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:34:0x00d3 A[SYNTHETIC] */
    public static void initialize() {
        Vector vector;
        int i;
        int i2;
        int i3;
        int i4;
        int i5;
        sm_properties = new String[25];
        if (!"/assets/".equals("null")) {
            smResourcePath = "/assets/";
        }
        try {
            InputStream resourceAsStream = sm_instance.getClass().getResourceAsStream(smResourcePath + PROPERTY_FILE_NAME);
            if (resourceAsStream != null) {
                DataInputStream dataInputStream = new DataInputStream(resourceAsStream);
                while (true) {
                    try {
                        sm_properties[dataInputStream.readByte() - 1] = dataInputStream.readUTF();
                    } catch (EOFException e) {
                        dataInputStream.close();
                        vector = new Vector();
                        i = 0;
                        while (true) {
                            setSelectedLanguage(i);
                            vector.addElement(getText(0));
                            vector.addElement(getText(1));
                            vector.addElement(getText(0));
                            i2 = i + 1;
                            if (!loadFile("l" + i2 + "_0")) {
                                break;
                            } else {
                                i = i2;
                            }
                        }
                        sm_languageName = (String[][]) Array.newInstance((Class<?>) String.class, i2, 2);
                        sm_languageCode = new String[i2];
                        i3 = 0;
                        i4 = 0;
                        i5 = 0;
                        while (i3 < i2) {
                            int i6 = i5 + 1;
                            sm_languageName[i3][0] = (String) vector.elementAt(i5);
                            int i7 = i6 + 1;
                            sm_languageCode[i3] = (String) vector.elementAt(i6);
                            if (sm_languageCode[i3].equals(sm_properties[6])) {
                                i4 = i3;
                            }
                            sm_languageName[i3][1] = (String) vector.elementAt(i7);
                            i3++;
                            i5 = i7 + 1;
                        }
                        setSelectedLanguage(i4);
                        sm_softKeyTids = new int[40];
                        sm_softKeyLabels = new String[40];
                        sm_softKeyTypes = new int[40];
                        sm_leftSoftKey = -1;
                        sm_rightSoftKey = -1;
                    }
                }
            }
            while (true) {
                setSelectedLanguage(i);
                vector.addElement(getText(0));
                vector.addElement(getText(1));
                vector.addElement(getText(0));
                i2 = i + 1;
                if (!loadFile("l" + i2 + "_0")) {
                    break;
                    break;
                }
                i = i2;
            }
        } catch (Exception e2) {
        }
        vector = new Vector();
        i = 0;
        sm_languageName = (String[][]) Array.newInstance((Class<?>) String.class, i2, 2);
        sm_languageCode = new String[i2];
        i3 = 0;
        i4 = 0;
        i5 = 0;
        while (i3 < i2) {
            int i8 = i5 + 1;
            sm_languageName[i3][0] = (String) vector.elementAt(i5);
            int i9 = i8 + 1;
            sm_languageCode[i3] = (String) vector.elementAt(i8);
            if (sm_languageCode[i3].equals(sm_properties[6])) {
                i4 = i3;
            }
            sm_languageName[i3][1] = (String) vector.elementAt(i9);
            i3++;
            i5 = i9 + 1;
        }
        setSelectedLanguage(i4);
        sm_softKeyTids = new int[40];
        sm_softKeyLabels = new String[40];
        sm_softKeyTypes = new int[40];
        sm_leftSoftKey = -1;
        sm_rightSoftKey = -1;
    }

    public static boolean isDeviceSoundsEnabled() {
        return true;
    }

    public static boolean isGlReady() {
        return sm_instance.isGLReady();
    }

    public static boolean isMusicPlaying() {
        return sm_currentMusic != null && sm_currentMusic.getState() == 400;
    }

    public static boolean isNetworkAvailable() {
        boolean z = false;
        boolean z2 = false;
        for (NetworkInfo networkInfo : ((ConnectivityManager) MIDlet.getMIDletInstance().getSystemService("connectivity")).getAllNetworkInfo()) {
            if (networkInfo.getTypeName().equalsIgnoreCase("WIFI") && networkInfo.isConnected()) {
                z2 = true;
            }
            if (networkInfo.getTypeName().equalsIgnoreCase("MOBILE") && networkInfo.isConnected()) {
                z = true;
            }
        }
        return z2 || z;
    }

    private static boolean isNumberlikeSymbol(char c) {
        for (int i = 0; i < NUMBERLIKE_SYMBOLS.length; i++) {
            if (c == NUMBERLIKE_SYMBOLS[i]) {
                return true;
            }
        }
        return false;
    }

    public static boolean isSoftKeyVisible() {
        return true;
    }

    public static boolean isSoundEffectPlaying(int i) {
        int index = getIndex(i);
        if (index == -1 || sm_soundEffects[index] == null) {
            return false;
        }
        for (int i2 = 0; i2 < sm_soundEffects[index].size(); i2++) {
            Player player = (Player) sm_soundEffects[index].elementAt(i2);
            if (player != null && player.getState() == 400) {
                return true;
            }
        }
        return false;
    }

    public static boolean loadFile(String str) {
        boolean z = true;
        if (!str.equals(sm_loadedFileName)) {
            Profiler.startTimer(25);
            sm_loadedFileName = null;
            sm_loadedFileData = null;
            try {
                switch (sm_dataSource) {
                    case 0:
                        sm_loadedFileData = new byte[4];
                        InputStream resourceAsStream = sm_instance.getClass().getResourceAsStream(smResourcePath + str);
                        if (resourceAsStream != null) {
                            resourceAsStream.read(sm_loadedFileData, 0, 4);
                            int resourceInt = getResourceInt(0, sm_loadedFileData);
                            sm_loadedFileData = new byte[resourceInt];
                            for (int i = 4; i < resourceInt; i += resourceAsStream.read(sm_loadedFileData, i, resourceInt - i)) {
                            }
                            resourceAsStream.close();
                            sm_loadedFileName = str;
                            break;
                        }
                    default:
                        z = false;
                        break;
                }
            } catch (Exception e) {
                z = false;
            }
            Profiler.stopTimer(25);
        }
        return z;
    }

    public static int numberOfSoundsPlaying() {
        int i;
        int i2 = isMusicPlaying() ? 1 : 0;
        int i3 = 0;
        while (i3 < sm_soundEffects.length) {
            if (sm_soundEffects[i3] != null) {
                int i4 = i2;
                for (int i5 = 0; i5 < sm_soundEffects[i3].size(); i5++) {
                    Player player = (Player) sm_soundEffects[i3].elementAt(i5);
                    if (player != null && player.getState() == 400) {
                        i4++;
                    }
                }
                i = i4;
            } else {
                i = i2;
            }
            i3++;
            i2 = i;
        }
        return i2;
    }

    public static void pauseMidlet(boolean z) {
        if (z) {
            lockScreenInterrupt = true;
            sm_listener.setAppPaused();
            Displayable.destroyView();
        }
    }

    public static void pauseMusic() {
        if (sm_currentMusic != null) {
            try {
                sm_currentMusic.stop();
            } catch (Exception e) {
            }
        }
    }

    public static Player playMidi(int i, int i2, int i3, int i4) {
        if (i2 == -1) {
            AndroidAudioManager.playLoopingmusic(i);
            sm_currentMusicRID = i;
            sm_soundTimeStamp = System.currentTimeMillis();
        } else {
            AndroidAudioManager.playSoundEffect(i, i2);
            sm_currentSoundEffectRID = i;
        }
        return null;
    }

    public static void playMusic(int i, int i2) {
        if (sm_musicVolume != 0 && i != -1) {
            resetDynamicSoundSettings();
            stopMusic();
            sm_musicLoopsLeft = i2;
            sm_currentMusic = null;
            sm_currentMusic = playMidi(i, i2, sm_musicVolume, 1);
            setDynamicSoundSettings();
            sm_currentMusicRID = i;
        }
        if (sm_musicVolume == 0 || i == -1) {
            return;
        }
        iWrapper.stopMusic();
        if (i2 == -1) {
            iWrapper.playMusic(i);
        } else {
            iWrapper.playMusicNoLoop(i);
        }
    }

    public static void playSoundEffect(int i, int i2) {
        if (sm_soundEffectVolume == 0 || i == -1) {
            return;
        }
        sm_soundEffectLoopsLeft = i2;
        sm_currentSoundEffect = playMidi(i, i2, sm_soundEffectVolume, 1);
        sm_currentSoundEffectRID = i;
        int index = getIndex(i);
        if (index != -1 && sm_soundEffects[index] == null) {
            sm_soundEffects[index] = new Vector();
        }
        if (sm_soundEffects[index].contains(sm_currentSoundEffect)) {
            return;
        }
        sm_soundEffects[index].addElement(sm_currentSoundEffect);
    }

    public static void preloadSound(int i) {
        preloadSound(i, 1);
    }

    public static void preloadSound(int i, int i2) {
    }

    public static void processBufferedKeyEvent() {
        if (isKeyPressed) {
            for (int i = 0; i <= sm_bufferedPressedKeyIndex; i++) {
                toolkitEventOccurred(3);
                int i2 = sm_bufferedPressedKeys[i];
                if (i2 == -6) {
                    if (sm_leftSoftKey != -1) {
                        sm_listener.keyEventOccurred(sm_leftSoftKey, 3);
                    }
                } else if (i2 == -7 && sm_rightSoftKey != -1) {
                    sm_listener.keyEventOccurred(sm_rightSoftKey, 3);
                }
                if (i2 == 4) {
                    int i3 = sm_backSoftKey;
                    if (i3 == -1) {
                        i3 = sm_rightSoftKey;
                    }
                    if (i3 == -1) {
                        i3 = sm_leftSoftKey;
                    }
                    if (i3 != -1) {
                        sm_listener.keyEventOccurred(i3, 3);
                    }
                } else {
                    sm_listener.keyEventOccurred(i2, 0);
                }
            }
            isKeyPressed = false;
            sm_bufferedPressedKeyIndex = -1;
        }
        if (isKeyReleased) {
            for (int i4 = 0; i4 <= sm_bufferedReleasedKeyIndex; i4++) {
                int i5 = sm_bufferedReleasedKeys[i4];
                int i6 = 0;
                for (int i7 = 0; i7 <= sm_lastPressedKeyIndex; i7++) {
                    if (sm_lastPressedKeys[i7] == i5) {
                        i6++;
                    }
                    if (i7 + i6 <= sm_lastPressedKeyIndex) {
                        sm_lastPressedKeys[i7] = sm_lastPressedKeys[i7 + i6];
                    }
                }
                sm_lastPressedKeyIndex -= i6;
                if (i5 != -6 && i5 == -7) {
                }
                sm_listener.keyEventOccurred(i5, 1);
            }
            isKeyReleased = false;
            sm_bufferedReleasedKeyIndex = -1;
        }
        if (isKeyRepeated) {
            for (int i8 = 0; i8 <= sm_bufferedRepeatedKeyIndex; i8++) {
                sm_listener.keyEventOccurred(sm_bufferedRepeatedKeys[i8], 2);
            }
            isKeyRepeated = false;
            sm_bufferedRepeatedKeyIndex = -1;
        }
    }

    public static byte[] readRecord(String str) {
        byte[] record = null;
        try {
            RecordStore recordStoreOpenRecordStore = RecordStore.openRecordStore(str, false);
            record = recordStoreOpenRecordStore.getRecord(1);
            recordStoreOpenRecordStore.closeRecordStore();
            return record;
        } catch (Exception e) {
            return record;
        }
    }

    public static DChocByteArray readRecordByteArray(String str) {
        byte[] record;
        Cursor data = DCiDead.mAndroidDatabaseAdapter.getData(str);
        int count = data.getCount();
        data.close();
        if (count != 0) {
            return readRecordByteArrayFromDB(str);
        }
        if (str.equals("settings") || (record = readRecord(str)) == null) {
            return null;
        }
        DCiDead.mbShowUpdatesPopUp = true;
        return DChocByteArray.createByteArrayForReading(record, 0, record.length);
    }

    public static DChocByteArray readRecordByteArrayFromDB(String str) {
        DChocByteArray dChocByteArrayCreateByteArrayForReading;
        Exception e;
        byte[] blob;
        try {
            Cursor data = DCiDead.mAndroidDatabaseAdapter.getData(str);
            dChocByteArrayCreateByteArrayForReading = (data.moveToNext() && str.equals(data.getString(1)) && (blob = data.getBlob(2)) != null) ? DChocByteArray.createByteArrayForReading(blob, 0, blob.length) : null;
            try {
                data.close();
            } catch (Exception e2) {
                e = e2;
                e.printStackTrace();
            }
        } catch (Exception e3) {
            dChocByteArrayCreateByteArrayForReading = null;
            e = e3;
        }
        return dChocByteArrayCreateByteArrayForReading;
    }

    public static void releaseAllSounds() {
    }

    public static void releaseSound(int i) {
    }

    public static void removeAllSoftKeys() {
        sm_leftSoftKey = -1;
        sm_leftSoftKeyLabel = null;
        sm_rightSoftKey = -1;
        sm_rightSoftKeyLabel = null;
        sm_backSoftKey = -1;
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v0 */
    /* JADX WARN: Type inference failed for: r0v3 */
    /* JADX WARN: Type inference failed for: r0v4, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v5, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r0v9 */
    /* JADX WARN: Type inference failed for: r1v2 */
    public static String replaceParameters(String str, String[] strArr) {
        ?? r0 = 0;
        try {
            if (strArr.length == 1) {
                return replaceSubstring(str, "%U", strArr[0]);
            }
            while (true) {
                try {
                    ?? r1 = r0;
                    r0 = str;
                    if (r1 >= strArr.length) {
                        return r0;
                    }
                    str = replaceSubstring(r0, "%" + (r1 == true ? 1 : 0) + "U", strArr[r1 == true ? 1 : 0]);
                    r0 = (r1 == true ? 1 : 0) + 1;
                } catch (Exception e) {
                    return r0;
                }
            }
        } catch (Exception e2) {
            return str;
        }
    }

    public static String replaceSubstring(String str, String str2, String str3) {
        int iIndexOf = str.indexOf(str2);
        return iIndexOf >= 0 ? str.substring(0, iIndexOf) + str3 + str.substring(iIndexOf + str2.length()) : str;
    }

    private static void resetDynamicSoundSettings() {
        if (USE_INGAME_CHANNEL_VOLUME_CONTROL) {
            sm_current_midi_channels_volume = new int[16];
            for (int i = 0; i < 16; i++) {
                sm_current_midi_channels_volume[i] = -1;
            }
        }
        if (USE_INGAME_MASTER_VOLUME_CONTROL) {
            sm_current_master_volume = 127;
        }
        if (USE_INGAME_RATE_CONTROL) {
            sm_current_rate = 10;
        }
    }

    public static void resumeMusic() {
        if (sm_musicVolume == 0 || sm_currentMusic == null) {
            return;
        }
        try {
            if (sm_currentMusic.getState() == 0) {
                sm_currentMusic = playMidi(sm_currentMusicRID, sm_musicLoopsLeft, sm_musicVolume, 1);
            } else {
                sm_currentMusic.start();
            }
        } catch (Exception e) {
        }
    }

    public static String reverseBracketsInString(String str) {
        if (str.indexOf("(TM)") == -1) {
        }
        return str;
    }

    public static String reverseDigitsInString(String str) {
        StringBuffer stringBuffer = new StringBuffer();
        char cCharAt = str.charAt(0);
        if (cCharAt >= 1536 && cCharAt <= 1791) {
            int i = 0;
            StringBuffer stringBuffer2 = stringBuffer;
            int i2 = 0;
            while (i2 < str.length()) {
                if (Character.isDigit(str.charAt(i2)) || isNumberlikeSymbol(str.charAt(i2))) {
                    while (i2 < str.length()) {
                        if (Character.isDigit(str.charAt(i2)) || isNumberlikeSymbol(str.charAt(i2))) {
                            if (stringBuffer2.length() == 0) {
                                i = i2;
                            }
                            stringBuffer2.append(str.charAt(i2));
                        } else if (stringBuffer2.length() != 0) {
                            str = str.substring(0, i) + ((Object) stringBuffer2.reverse()) + str.substring(i2);
                            stringBuffer2 = new StringBuffer();
                            i2--;
                        }
                        i2++;
                    }
                    if (i2 == str.length() && stringBuffer2.length() != 0 && stringBuffer2 != null) {
                        str = str.substring(0, i) + ((Object) stringBuffer2.reverse()) + str.substring(i2);
                        stringBuffer2 = null;
                    }
                }
                i2++;
            }
        }
        return str;
    }

    public static void setBacklightControlEnabled(boolean z) {
    }

    public static void setChannelVolume(int i, int i2) {
        if (sm_currentMusic == null || smMIDIController == null) {
            return;
        }
        smMIDIController.setChannelVolume(i, i2);
        sm_current_midi_channels_volume[i] = i2;
    }

    public static void setCurrentSoundEffectVolume(int i, int i2) {
        VolumeControl volumeControl;
        int index = getIndex(i2);
        if (index == -1 || sm_soundEffects[index] == null) {
            return;
        }
        int i3 = 0;
        while (true) {
            int i4 = i3;
            if (i4 >= sm_soundEffects[index].size()) {
                return;
            }
            Player player = (Player) sm_soundEffects[index].elementAt(i4);
            if (player != null && player.getState() != 0 && player.getState() != 100 && (volumeControl = (VolumeControl) player.getControl(VOLUME_CONTROL)) != null) {
                volumeControl.setLevel((sm_soundEffectVolume * i) / 100);
            }
            i3 = i4 + 1;
        }
    }

    public static void setDefaultSoftKeyButtonMargins(int i, int i2, int i3, int i4) {
        if (i == 1) {
            sm_leftButtonXMargin = i2;
            sm_leftButtonYMargin = i3;
            sm_leftButtonScreenAnchor = i4;
        } else if (i == 3) {
            sm_rightButtonXMargin = i2;
            sm_rightButtonYMargin = i3;
            sm_rightButtonScreenAnchor = i4;
        }
    }

    private static void setDynamicSoundSettings() {
        if (USE_INGAME_CHANNEL_VOLUME_CONTROL && smMIDIController != null) {
            for (int i = 0; i < sm_current_midi_channels_volume.length; i++) {
                if (sm_current_midi_channels_volume[i] != -1) {
                    setChannelVolume(i, sm_current_midi_channels_volume[i]);
                }
            }
        }
        if (USE_INGAME_MASTER_VOLUME_CONTROL && sm_current_master_volume != 100) {
            setMasterVolume(sm_current_master_volume);
        }
        if (USE_INGAME_RATE_CONTROL) {
            setRate(sm_current_rate);
        }
    }

    public static void setInputType(int i) {
        sm_inputType = i;
    }

    public static void setMasterVolume(int i) {
        VolumeControl volumeControl;
        if (sm_currentMusic == null || (volumeControl = (VolumeControl) sm_currentMusic.getControl(VOLUME_CONTROL)) == null) {
            return;
        }
        volumeControl.setLevel((i * 50) / 100);
        sm_current_master_volume = i;
    }

    public static void setMusicVolume(int i) {
        sm_musicVolume = i;
        if (sm_musicVolume == 0) {
            stopMusic();
        }
    }

    public static void setRate(int i) {
        if (sm_currentMusic != null) {
            fetchRateController();
            if (smRateController != null) {
                if (i < 10) {
                    int iMax = Math.max(getMinSupportedRate(), 10000);
                    sm_current_rate = iMax + (((100000 - iMax) * (i - 1)) / 9);
                } else if (i > 10) {
                    sm_current_rate = (((Math.min(getMaxSupportedRate(), DEFAULT_MMAPI_MIDI_RATE_MAX) - 100000) * (i - 10)) / 90) + 100000;
                } else {
                    sm_current_rate = 100000;
                }
                smRateController.setRate(sm_current_rate);
            }
        }
    }

    public static void setSelectedLanguage(int i) {
        sm_selectedLanguage = i;
        smLangugeBytes = null;
    }

    /* JADX WARN: Code duplicated, block: B:32:0x006e  */
    public static void setSoftKey(int i, int i2) {
        int i3;
        boolean z = false;
        if (i2 == 4) {
            sm_backSoftKey = i;
            return;
        }
        String str = (String) sm_softKeyPool.get(new Integer(16777216 | i));
        int iIntValue = ((Integer) sm_softKeyPool.get(new Integer(50331648 | i))).intValue();
        if (i2 == 0) {
            if (iIntValue == 0 || iIntValue == 1) {
                i3 = sm_leftSoftKey;
                if (i3 == -1) {
                    i3 = -1;
                    z = true;
                } else if (iIntValue < sm_leftSoftKeyType) {
                    z = true;
                } else {
                    i3 = -1;
                }
            } else if (sm_rightSoftKey == -1) {
                i3 = -1;
            } else if (iIntValue > sm_rightSoftKeyType) {
                i3 = sm_rightSoftKey;
            } else {
                i3 = -1;
                z = true;
            }
            if (i3 != -1) {
                removeAllSoftKeys();
                if (z) {
                    setSoftKey(i3, 3);
                } else {
                    setSoftKey(i3, 1);
                }
            }
        } else if (i2 == 1) {
            z = true;
        }
        if (z) {
            sm_leftSoftKey = i;
            sm_leftSoftKeyType = iIntValue;
            sm_leftSoftKeyLabel = str;
        } else {
            sm_rightSoftKey = i;
            sm_rightSoftKeyType = iIntValue;
            sm_rightSoftKeyLabel = str;
        }
    }

    public static void setSoftKeyLabel(int i, String str) {
        sm_softKeyPool.put(new Integer(16777216 | i), str);
        if (sm_leftSoftKey == i) {
            sm_leftSoftKeyLabel = str;
        }
        if (sm_rightSoftKey == i) {
            sm_rightSoftKeyLabel = str;
        }
    }

    public static void setSoftKeyPosition(int i, int i2, int i3, int i4) {
        setSoftKey(i, i2);
        ((IButton) sm_softKeyPool.get(new Integer(33554432 | i))).setPosition(i3, i4);
    }

    public static void setSoftKeyVisible(boolean z, boolean z2) {
    }

    public static void setSoftkeyImageFont(ImageFont imageFont) {
        sm_softkeyImageFont = imageFont;
        if (sm_softkeyImageFont != null) {
            sm_softkeyAreaHeight = sm_softkeyImageFont.getHeight() + 2 + 2;
        }
    }

    public static void setSoundEffectVolume(int i) {
        sm_soundEffectVolume = i;
        if (sm_soundEffectVolume == 0) {
            stopSoundEffect();
        }
    }

    public static void setVibraEnabled(boolean z) {
        if (!z) {
            Display.getDisplay(sm_listener).vibrate(0);
        }
        sm_vibraEnabled = z;
    }

    public static void setVisible(boolean z) {
        sm_instance.setFullScreenMode(z);
        if (!z) {
            sm_settingAnotherDisplayable = true;
            return;
        }
        sm_settingAnotherDisplayable = false;
        sm_settingAsCurrent = true;
        DChocMIDlet.setCurrent(sm_instance);
    }

    private static String[] splitText(String str, int i, Font font) {
        int i2;
        boolean z;
        int length = str.length();
        Vector vector = new Vector();
        if (str.length() == 0) {
            vector.addElement(str);
        }
        int iIndexOf = 0;
        int i3 = 0;
        while (iIndexOf < length) {
            iIndexOf = str.indexOf(ImageFont.LINE_CHANGE_SYMBOL, i3);
            if (iIndexOf == -1) {
                iIndexOf = length;
            }
            boolean z2 = false;
            while (!z2) {
                int i4 = -1;
                int i5 = 0;
                int i6 = i3;
                while (i5 < i && i6 < iIndexOf) {
                    char cCharAt = str.charAt(i6);
                    int iCharWidth = font.charWidth(cCharAt) + i5;
                    int i7 = i6 + 1;
                    if (cCharAt == ' ') {
                        i4 = i7;
                    }
                    i6 = i7;
                    i5 = iCharWidth;
                }
                if (i6 == iIndexOf && i5 <= i) {
                    z = true;
                    i2 = i6;
                } else if (i4 != -1) {
                    boolean z3 = z2;
                    i2 = i4 - 1;
                    z = z3;
                } else {
                    boolean z4 = z2;
                    i2 = i6 - 1;
                    z = z4;
                }
                vector.addElement(str.substring(i3, i2));
                if (z && i2 < length) {
                    i2 += 2;
                } else if (i4 != -1) {
                    i2++;
                }
                i3 = i2;
                z2 = z;
            }
        }
        String[] strArr = new String[vector.size()];
        for (int i8 = 0; i8 < strArr.length; i8++) {
            strArr[i8] = (String) vector.elementAt(i8);
        }
        return strArr;
    }

    public static void stopCurrentMusic() {
        AndroidAudioManager.stopLoopingMusic();
    }

    private static void stopMidi(Player player) {
        if (player != null) {
            try {
                player.stop();
                player.deallocate();
                player.close();
            } catch (Exception e) {
            }
        }
    }

    public static void stopMusic() {
        AndroidAudioManager.stopLoopingMusic();
    }

    public static void stopSoundEffect() {
        sm_currentSoundEffect = null;
        if (sm_currentSoundEffectRID != -1) {
            AndroidAudioManager.stopSound(sm_currentSoundEffectRID);
        }
        sm_currentSoundEffectRID = -1;
    }

    public static void stopSoundEffect(int i) {
        int index = getIndex(i);
        if (index != -1 && sm_soundEffects[index] != null) {
            int i2 = 0;
            while (true) {
                int i3 = i2;
                if (i3 >= sm_soundEffects[index].size()) {
                    break;
                }
                stopMidi((Player) sm_soundEffects[index].elementAt(i3));
                i2 = i3 + 1;
            }
            if (sm_soundEffects[index].size() > 0) {
                sm_soundEffects[index].removeAllElements();
            }
        }
        if (sm_currentSoundEffectRID == i) {
            sm_currentSoundEffect = null;
            sm_currentSoundEffectRID = -1;
        }
    }

    public static void stopVibration() {
        if (sm_vibraEnabled) {
            Display.getDisplay(sm_listener).vibrate(0);
        }
    }

    public static void toolkitEventOccurred(int i) {
        if (i == 0) {
            for (int i2 = 0; i2 <= sm_lastPressedKeyIndex; i2++) {
                sm_listener.keyEventOccurred(sm_lastPressedKeys[i2], 1);
            }
            sm_lastPressedKeyIndex = -1;
        }
        if (i == 0) {
            sm_soundTimeStamp = 0L;
        }
        if (i != 2 || sm_soundTimeStamp == 0 || System.currentTimeMillis() - sm_soundTimeStamp <= getSoundLength(sm_currentMusicRID)) {
            return;
        }
        iWrapper.stopMusic();
        iWrapper.playMusic(sm_currentMusicRID);
        sm_soundTimeStamp = System.currentTimeMillis();
    }

    public static void translateControllerEventToKeyEvent(int i, int i2, int i3, int i4) {
    }

    private static void updateMusicVolume(int i, Player player) {
    }

    public static void vibrate(int i) {
        if (sm_vibraEnabled) {
            Display.getDisplay(sm_listener).vibrate(i);
        }
    }

    public static void writeRecord(String str, byte[] bArr) {
        try {
            RecordStore.deleteRecordStore(str);
        } catch (Exception e) {
        }
        if (bArr != null) {
            try {
                RecordStore recordStoreOpenRecordStore = RecordStore.openRecordStore(str, true);
                recordStoreOpenRecordStore.addRecord(bArr, 0, bArr.length);
                recordStoreOpenRecordStore.closeRecordStore();
            } catch (Exception e2) {
            }
        }
    }

    public static void writeRecord(String str, byte[] bArr, int i) {
        try {
            RecordStore.deleteRecordStore(str);
        } catch (Exception e) {
        }
        if (bArr != null) {
            try {
                RecordStore recordStoreOpenRecordStore = RecordStore.openRecordStore(str, true);
                recordStoreOpenRecordStore.addRecord(bArr, 0, bArr.length);
                recordStoreOpenRecordStore.closeRecordStore();
            } catch (Exception e2) {
            }
        }
    }

    public static void writeRecordByteArray(String str, DChocByteArray dChocByteArray, int i) {
        writeRecordByteArrayToDB(str, dChocByteArray);
    }

    public static void writeRecordByteArrayToDB(String str, DChocByteArray dChocByteArray) {
        byte[] bytes = dChocByteArray != null ? dChocByteArray.getBytes() : null;
        Cursor data = DCiDead.mAndroidDatabaseAdapter.getData(str);
        if (data.moveToNext()) {
            DCiDead.mAndroidDatabaseAdapter.updateData(str, bytes);
        } else {
            DCiDead.mAndroidDatabaseAdapter.insertData(str, bytes);
        }
        data.close();
    }

    protected void hideNotify() {
        try {
            if (sm_settingAnotherDisplayable) {
                return;
            }
            sm_listener.pauseApp();
        } catch (Throwable th) {
        }
    }

    @Override // javax.microedition.lcdui.Canvas, javax.microedition.lcdui.Displayable
    public void keyEventWithChars(int i, int i2, char[] cArr) {
        sm_listener.keyEventOccurred(i, getToolkitGameAction(i), i2, cArr);
    }

    @Override // javax.microedition.lcdui.Canvas, javax.microedition.lcdui.Displayable
    protected void keyPressed(int i) {
        if (sm_screenRatioNotSupported) {
            return;
        }
        sm_lastPressedKeyIndex++;
        if (sm_lastPressedKeyIndex >= sm_lastPressedKeys.length) {
            int[] iArr = sm_lastPressedKeys;
            sm_lastPressedKeys = new int[iArr.length + 1];
            System.arraycopy(iArr, 0, sm_lastPressedKeys, 0, iArr.length);
        }
        sm_lastPressedKeys[sm_lastPressedKeyIndex] = i;
        if (sm_bufferedPressedKeyIndex < 4) {
            int[] iArr2 = sm_bufferedPressedKeys;
            int i2 = sm_bufferedPressedKeyIndex + 1;
            sm_bufferedPressedKeyIndex = i2;
            iArr2[i2] = i;
        }
        isKeyPressed = true;
    }

    @Override // javax.microedition.lcdui.Canvas, javax.microedition.lcdui.Displayable
    protected void keyReleased(int i) {
        if (sm_screenRatioNotSupported) {
            return;
        }
        int i2 = 0;
        for (int i3 = 0; i3 <= sm_lastPressedKeyIndex; i3++) {
            if (sm_lastPressedKeys[i3] == i) {
                i2++;
            }
            if (i3 + i2 <= sm_lastPressedKeyIndex) {
                sm_lastPressedKeys[i3] = sm_lastPressedKeys[i3 + i2];
            }
        }
        sm_lastPressedKeyIndex -= i2;
        if (sm_bufferedReleasedKeyIndex < 4) {
            int[] iArr = sm_bufferedReleasedKeys;
            int i4 = sm_bufferedReleasedKeyIndex + 1;
            sm_bufferedReleasedKeyIndex = i4;
            iArr[i4] = i;
        }
        isKeyReleased = true;
    }

    @Override // javax.microedition.lcdui.Canvas, javax.microedition.lcdui.Displayable
    protected void keyRepeated(int i) {
        if (sm_screenRatioNotSupported || i == -6 || i == -7) {
            return;
        }
        if (sm_bufferedRepeatedKeyIndex < 4) {
            int[] iArr = sm_bufferedRepeatedKeys;
            int i2 = sm_bufferedRepeatedKeyIndex + 1;
            sm_bufferedRepeatedKeyIndex = i2;
            iArr[i2] = i;
        }
        isKeyRepeated = true;
    }

    public void mouseWheelScrolled(int i) {
    }

    @Override // javax.microedition.lcdui.Displayable
    public void paint(GLGraphics gLGraphics) {
        if (sm_okToPaint) {
            sm_listener.doDraw(gLGraphics);
            sm_listener.doPostDraw(gLGraphics);
        }
    }

    @Override // javax.microedition.media.PlayerListener
    public void playerUpdate(Player player, String str, Object obj) {
        if (str == PlayerListener.END_OF_MEDIA || str == PlayerListener.CLOSED) {
            for (int i = 0; i < sm_soundEffects.length; i++) {
                try {
                    if (sm_soundEffects[i] != null) {
                        sm_soundEffects[i].removeElement(player);
                    }
                } catch (Exception e) {
                    return;
                }
            }
        }
        if (str == PlayerListener.END_OF_MEDIA) {
            if (player == sm_currentMusic) {
                if (sm_musicLoopsLeft != -1) {
                    sm_musicLoopsLeft--;
                }
                if (sm_musicLoopsLeft == 0) {
                    stopMusic();
                } else {
                    sm_currentMusic.start();
                }
            }
            if (player == sm_currentMusic) {
            }
        }
    }

    @Override // javax.microedition.lcdui.Canvas, javax.microedition.lcdui.Displayable
    public void pointerDragged(int i, int i2) {
        if (sm_screenRatioNotSupported) {
            return;
        }
        try {
            if (isSoftKeyVisible()) {
            }
            sm_listener.pointerEventOccurred(i, i2, 2);
        } catch (Exception e) {
            Debugger.exceptionCaught(e, "MIDP2TouchScreenCanvas::pointerDragged()");
        }
    }

    @Override // javax.microedition.lcdui.Canvas, javax.microedition.lcdui.Displayable
    public void pointerPressed(int i, int i2) {
        try {
            if (isSoftKeyVisible()) {
            }
            toolkitEventOccurred(3);
            if (!sm_screenRatioNotSupported) {
                if (i2 > getScreenHeight() - getSoftKeyAreaHeight()) {
                    boolean z = i < getScreenWidth() / 2;
                    if (sm_leftSoftKey != -1 && z) {
                        sm_listener.keyEventOccurred(sm_leftSoftKey, 3);
                    } else if (sm_rightSoftKey != -1 && !z) {
                        sm_listener.keyEventOccurred(sm_rightSoftKey, 3);
                    }
                } else {
                    sm_listener.pointerEventOccurred(i, i2, 0);
                }
            }
        } catch (Exception e) {
            Debugger.exceptionCaught(e, "MIDP2TouchScreenCanvas::pointerPressed()");
        }
    }

    @Override // javax.microedition.lcdui.Canvas, javax.microedition.lcdui.Displayable
    public void pointerReleased(int i, int i2) {
        if (sm_screenRatioNotSupported) {
            return;
        }
        try {
            if (isSoftKeyVisible()) {
            }
            sm_listener.pointerEventOccurred(i, i2, 1);
        } catch (Exception e) {
            Debugger.exceptionCaught(e, "MIDP2TouchScreenCanvas::pointerReleased()");
        }
    }

    protected void showNotify() {
        if (sm_settingAsCurrent) {
            sm_settingAsCurrent = false;
        } else {
            try {
                sm_listener.startApp();
            } catch (Throwable th) {
            }
        }
    }
}
