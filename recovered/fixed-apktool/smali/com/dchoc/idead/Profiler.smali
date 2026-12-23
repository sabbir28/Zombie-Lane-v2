.class public Lcom/dchoc/idead/Profiler;
.super Ljava/lang/Object;


# static fields
.field private static final AMOUNT_TIMERS:I = 0x27

.field private static final DEBUG_PROFILER:Z = false

.field public static final TIMER_ANIM_MANAGER:I = 0x18

.field public static final TIMER_AVATAR:I = 0x6

.field public static final TIMER_CSVS:I = 0x1

.field public static final TIMER_EVENT_MANAGER:I = 0x13

.field public static final TIMER_GAMEFIELD:I = 0x5

.field public static final TIMER_GAMEFIELD_LOAD_CSV:I = 0xd

.field public static final TIMER_GAMEFIELD_LOAD_RMS:I = 0xe

.field public static final TIMER_GC:I = 0x26

.field public static final TIMER_GET_BYTE_ARRAY:I = 0x1a

.field public static final TIMER_HUD_INIT:I = 0x10

.field public static final TIMER_HUD_INIT_BUBBLE:I = 0x22

.field public static final TIMER_HUD_INIT_COMPONENTS:I = 0x1e

.field public static final TIMER_HUD_INIT_COUNTERS:I = 0x1c

.field public static final TIMER_HUD_INIT_FONTS:I = 0x1b

.field public static final TIMER_HUD_INIT_MISSIONS:I = 0x20

.field public static final TIMER_HUD_INIT_PAPERDOLL:I = 0x24

.field public static final TIMER_HUD_INIT_PROGRESSBARS:I = 0x1d

.field public static final TIMER_HUD_INIT_STATE:I = 0x25

.field public static final TIMER_HUD_INIT_STRIP:I = 0x1f

.field public static final TIMER_HUD_INIT_TOOLTIP:I = 0x23

.field public static final TIMER_HUD_INIT_WINDOWS:I = 0x21

.field public static final TIMER_ITEMS:I = 0x3

.field public static final TIMER_ITEM_MANAGER:I = 0x17

.field public static final TIMER_LOADING:I = 0x4

.field public static final TIMER_LOAD_FILE:I = 0x19

.field public static final TIMER_MISSIONMANAGER:I = 0xc

.field public static final TIMER_MISSION_MANAGER:I = 0x11

.field private static TIMER_NAMES:[Ljava/lang/String; = null

.field public static final TIMER_NEW_PROFILE:I = 0x15

.field public static final TIMER_PAYMENTS:I = 0xb

.field public static final TIMER_PLAYERPROFILE:I = 0x16

.field public static final TIMER_ROBS:I = 0x9

.field public static final TIMER_SCENELOADER_INIT:I = 0xf

.field public static final TIMER_SCENE_INIT:I = 0x14

.field public static final TIMER_SOCIAL:I = 0x8

.field public static final TIMER_SPAWNING_MANAGER:I = 0x12

.field public static final TIMER_SPRITEOBJECTS:I = 0x0

.field public static final TIMER_TEXTURES:I = 0x2

.field public static final TIMER_TUNER:I = 0x7

.field public static final TIMER_TUTORIALFLOW:I = 0xa

.field private static TIMER_TYPES:[I = null

.field private static final TYPE_HUD_INIT:I = 0x2

.field private static final TYPE_LOADING_STEP:I = 0x0

.field private static final TYPE_LOW_LEVEL:I = 0x3

.field private static final TYPE_NAMES:[Ljava/lang/String;

.field private static final TYPE_RESOURCES:I = 0x1

.field private static final USE_PROFILER:Z = true

.field private static smStartTime:[J

.field private static smTimerCallCount:[I

.field private static smTimerCounters:[I

.field private static smTimers:[I


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    const/16 v3, 0x27

    new-array v0, v3, [Ljava/lang/String;

    const-string v1, "Profiler: SpriteObjects: "

    aput-object v1, v0, v4

    const-string v1, "Profiler: CSVIDs: "

    aput-object v1, v0, v5

    const-string v1, "Profiler: Textures "

    aput-object v1, v0, v6

    const-string v1, "Profiler: items: "

    aput-object v1, v0, v7

    const/4 v1, 0x4

    const-string v2, "Profiler: loading: "

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "Profiler: gamefield: "

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "Profiler: avatar: "

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "Profiler: loading tuner: "

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "Profiler: loading social: "

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "Profiler: loading robs: "

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "Profiler: loading tutorial flow: "

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "Profiler: payments: "

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "Profiler: missionmanager: "

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "Profiler: gamefield csv: "

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "Profiler: gamefield rms: "

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "Profiler: scene init "

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "Profiler: hud init: "

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "Profiler: mission manager: "

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "Profiler: spawning manager: "

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "Profiler: event manager "

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "Profiler: scene init"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "Profiler: new profile: "

    aput-object v2, v0, v1

    const/16 v1, 0x16

    const-string v2, "Profiler: player profile: "

    aput-object v2, v0, v1

    const/16 v1, 0x17

    const-string v2, "Profiler: item manager: "

    aput-object v2, v0, v1

    const/16 v1, 0x18

    const-string v2, "Profiler: anim manager: "

    aput-object v2, v0, v1

    const/16 v1, 0x19

    const-string v2, "Profiler: TK loadFile: "

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    const-string v2, "Profiler: TK getByteArray: "

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    const-string v2, "Profiler: HUD init FONTS: "

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    const-string v2, "Profiler: HUD init COUNTERS: "

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    const-string v2, "Profiler: HUD init PROGRESSBARS "

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    const-string v2, "Profiler: HUD init COMPONENTS "

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    const-string v2, "Profiler: HUD init STRIP: "

    aput-object v2, v0, v1

    const/16 v1, 0x20

    const-string v2, "Profiler: HUD init MISSIONS: "

    aput-object v2, v0, v1

    const/16 v1, 0x21

    const-string v2, "Profiler: HUD init WINDOWS: "

    aput-object v2, v0, v1

    const/16 v1, 0x22

    const-string v2, "Profiler: HUD init BUBBLE: "

    aput-object v2, v0, v1

    const/16 v1, 0x23

    const-string v2, "Profiler: HUD init TOOLTIP: "

    aput-object v2, v0, v1

    const/16 v1, 0x24

    const-string v2, "Profiler: HUD init PAPERDOLL: "

    aput-object v2, v0, v1

    const/16 v1, 0x25

    const-string v2, "Profiler: HUD init STATE: "

    aput-object v2, v0, v1

    const/16 v1, 0x26

    const-string v2, "Profiler: GC: "

    aput-object v2, v0, v1

    sput-object v0, Lcom/dchoc/idead/Profiler;->TIMER_NAMES:[Ljava/lang/String;

    const/4 v0, 0x4

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "========== Loading steps =========="

    aput-object v1, v0, v4

    const-string v1, "============ Resources ============"

    aput-object v1, v0, v5

    const-string v1, "============ HUD init ============="

    aput-object v1, v0, v6

    const-string v1, "============ Low level ============"

    aput-object v1, v0, v7

    sput-object v0, Lcom/dchoc/idead/Profiler;->TYPE_NAMES:[Ljava/lang/String;

    new-array v0, v3, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/dchoc/idead/Profiler;->TIMER_TYPES:[I

    new-array v0, v3, [I

    sput-object v0, Lcom/dchoc/idead/Profiler;->smTimers:[I

    new-array v0, v3, [J

    sput-object v0, Lcom/dchoc/idead/Profiler;->smStartTime:[J

    new-array v0, v3, [I

    sput-object v0, Lcom/dchoc/idead/Profiler;->smTimerCounters:[I

    new-array v0, v3, [I

    sput-object v0, Lcom/dchoc/idead/Profiler;->smTimerCallCount:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x1
        0x1
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x1
        0x1
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x2
        0x3
    .end array-data
.end method

.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static printTimer(I)V
    .locals 3

    sget-object v0, Ljava/lang/System;->out:Ljava/io/PrintStream;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/dchoc/idead/Profiler;->TIMER_NAMES:[Ljava/lang/String;

    aget-object v2, v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dchoc/idead/Profiler;->smTimers:[I

    aget v2, v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    sget-object v2, Lcom/dchoc/idead/Profiler;->smTimerCallCount:[I

    aget v2, v2, p0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " times"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V

    return-void
.end method

.method public static printTimers()V
    .locals 4

    const/4 v1, 0x0

    move v0, v1

    :goto_0
    sget-object v2, Lcom/dchoc/idead/Profiler;->TYPE_NAMES:[Ljava/lang/String;

    array-length v2, v2

    if-ge v0, v2, :cond_2

    move v2, v1

    :goto_1
    sget-object v3, Lcom/dchoc/idead/Profiler;->smTimers:[I

    array-length v3, v3

    if-ge v2, v3, :cond_1

    sget-object v3, Lcom/dchoc/idead/Profiler;->TIMER_TYPES:[I

    aget v3, v3, v2

    if-ne v3, v0, :cond_0

    invoke-static {v2}, Lcom/dchoc/idead/Profiler;->printTimer(I)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method public static resetTimer(I)V
    .locals 4

    const/4 v3, 0x0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimers:[I

    aput v3, v0, p0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smStartTime:[J

    const-wide/16 v1, 0x0

    aput-wide v1, v0, p0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCounters:[I

    aput v3, v0, p0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCallCount:[I

    aput v3, v0, p0

    return-void
.end method

.method public static resetTimers()V
    .locals 2

    const/4 v0, 0x0

    :goto_0
    sget-object v1, Lcom/dchoc/idead/Profiler;->smTimers:[I

    array-length v1, v1

    if-ge v0, v1, :cond_0

    invoke-static {v0}, Lcom/dchoc/idead/Profiler;->resetTimer(I)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public static startTimer(I)V
    .locals 3

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCounters:[I

    aget v0, v0, p0

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smStartTime:[J

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    aput-wide v1, v0, p0

    :cond_0
    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCounters:[I

    aget v1, v0, p0

    add-int/lit8 v1, v1, 0x1

    aput v1, v0, p0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCallCount:[I

    aget v1, v0, p0

    add-int/lit8 v1, v1, 0x1

    aput v1, v0, p0

    return-void
.end method

.method public static stopTimer(I)V
    .locals 6

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCounters:[I

    aget v1, v0, p0

    add-int/lit8 v1, v1, -0x1

    aput v1, v0, p0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCounters:[I

    aget v0, v0, p0

    if-nez v0, :cond_0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimerCounters:[I

    const/4 v1, 0x0

    aput v1, v0, p0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smTimers:[I

    aget v1, v0, p0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sget-object v4, Lcom/dchoc/idead/Profiler;->smStartTime:[J

    aget-wide v4, v4, p0

    sub-long/2addr v2, v4

    long-to-int v2, v2

    add-int/2addr v1, v2

    aput v1, v0, p0

    sget-object v0, Lcom/dchoc/idead/Profiler;->smStartTime:[J

    const-wide/16 v1, 0x0

    aput-wide v1, v0, p0

    :cond_0
    return-void
.end method
