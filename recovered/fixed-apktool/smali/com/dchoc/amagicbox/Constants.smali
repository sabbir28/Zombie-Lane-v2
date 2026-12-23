.class public final Lcom/dchoc/amagicbox/Constants;
.super Ljava/lang/Object;
.source "Constants.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/dchoc/amagicbox/Constants$Env;,
        Lcom/dchoc/amagicbox/Constants$Service;,
        Lcom/dchoc/amagicbox/Constants$FederalPaymentStatus;,
        Lcom/dchoc/amagicbox/Constants$FederalPaymentMethod;,
        Lcom/dchoc/amagicbox/Constants$ContentType;,
        Lcom/dchoc/amagicbox/Constants$UserAction;,
        Lcom/dchoc/amagicbox/Constants$EventType;,
        Lcom/dchoc/amagicbox/Constants$EventGroup;,
        Lcom/dchoc/amagicbox/Constants$EventParameter;,
        Lcom/dchoc/amagicbox/Constants$FedEventParameter;
    }
.end annotation


# static fields
.field public static final CRM_CONFIG_API:Ljava/lang/String; = "/event/config"

.field public static final CRM_CUSTOMIZER_API:Ljava/lang/String; = "/customizer"

.field public static final CRM_RENEW_SESSION_API:Ljava/lang/String; = "/user/renew"

.field public static final CRM_TRACK_API:Ljava/lang/String; = "/event/track"

.field public static final FED_START_SESSION:Ljava/lang/String; = "/account/track_start_mobile_session"

.field public static final FED_TIME_API:Ljava/lang/String; = "/time/current"

.field public static final FED_TRACK_CONFIG:Ljava/lang/String; = "/account/get_mobile_tracking_config"

.field public static final FED_TRACK_PURCHASE:Ljava/lang/String; = "/payment/track_mobile_purchase"

.field public static final HTTP:Ljava/lang/String; = "http://"

.field public static final HTTPS:Ljava/lang/String; = "http://"


# direct methods
.method public constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
