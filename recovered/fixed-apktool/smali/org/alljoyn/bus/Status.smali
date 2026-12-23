.class public final enum Lorg/alljoyn/bus/Status;
.super Ljava/lang/Enum;
.source "Status.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum",
        "<",
        "Lorg/alljoyn/bus/Status;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lorg/alljoyn/bus/Status;

.field public static final enum ALERTED_THREAD:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_ACCESS_PERMISSION_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_ACCESS_PERMISSION_WARNING:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_ADVERTISENAME_REPLY_ALREADY_ADVERTISING:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_ADVERTISENAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_BINDSESSIONPORT_REPLY_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_BINDSESSIONPORT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_BINDSESSIONPORT_REPLY_INVALID_OPTS:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_CANCELADVERTISENAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_CANCELFINDADVERTISEDNAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_FINDADVERTISEDNAME_REPLY_ALREADY_DISCOVERING:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_FINDADVERTISEDNAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_JOINSESSION_REPLY_ALREADY_JOINED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_JOINSESSION_REPLY_BAD_SESSION_OPTS:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_JOINSESSION_REPLY_CONNECT_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_JOINSESSION_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_JOINSESSION_REPLY_NO_SESSION:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_JOINSESSION_REPLY_REJECTED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_JOINSESSION_REPLY_UNREACHABLE:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_LEAVESESSION_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_LEAVESESSION_REPLY_NO_SESSION:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_SETLINKTIMEOUT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_SETLINKTIMEOUT_REPLY_NOT_SUPPORTED:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_SETLINKTIMEOUT_REPLY_NO_DEST_SUPPORT:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_UNBINDSESSIONPORT_REPLY_BAD_PORT:Lorg/alljoyn/bus/Status;

.field public static final enum ALLJOYN_UNBINDSESSIONPORT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum ALREADY_FINDING:Lorg/alljoyn/bus/Status;

.field public static final enum ALREADY_REGISTERED:Lorg/alljoyn/bus/Status;

.field public static final enum AUTH_FAIL:Lorg/alljoyn/bus/Status;

.field public static final enum AUTH_USER_REJECT:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ANNOTATION:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_1:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_2:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_3:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_4:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_5:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_6:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_7:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_8:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_ARG_COUNT:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_HOSTNAME:Lorg/alljoyn/bus/Status;

.field public static final enum BAD_STRING_ENCODING:Lorg/alljoyn/bus/Status;

.field public static final enum BT_MAX_CONNECTIONS_USED:Lorg/alljoyn/bus/Status;

.field public static final enum BUFFER_TOO_SMALL:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ALREADY_CONNECTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ALREADY_LISTENING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_BODY_LEN:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_BUS_NAME:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_CHILD_PATH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_ERROR_NAME:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_HDR_FLAGS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_HEADER_FIELD:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_HEADER_LEN:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_INTERFACE_NAME:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_LENGTH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_MEMBER_NAME:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_OBJ_PATH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_SENDER_ID:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_SEND_PARAMETER:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_SESSION_OPTS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_SIGNATURE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_TRANSPORT_ARGS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_VALUE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_VALUE_TYPE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BAD_XML:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BLOCKING_CALL_NOT_ALLOWED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BT_TRANSPORT_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BUS_ALREADY_STARTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_BUS_NOT_STARTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_CANNOT_ADD_HANDLER:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_CANNOT_ADD_INTERFACE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_CANNOT_EXPAND_MESSAGE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_CONNECTION_REJECTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_CONNECT_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_CORRUPT_KEYSTORE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_DESTINATION_NOT_AUTHENTICATED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ELEMENT_NOT_FOUND:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_EMPTY_MESSAGE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ENDPOINT_CLOSING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ENDPOINT_REDIRECTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ERRORS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ERROR_NAME_MISSING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ERROR_RESPONSE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_ESTABLISH_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_HANDLES_MISMATCH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_HANDLES_NOT_ENABLED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_HDR_EXPANSION_INVALID:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_IFACE_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_INTERFACE_ACTIVATED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_INTERFACE_MISMATCH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_INTERFACE_MISSING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_INTERFACE_NO_SUCH_MEMBER:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_INVALID_AUTH_MECHANISM:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_INVALID_HEADER_CHECKSUM:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_INVALID_HEADER_SERIAL:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_KEYBLOB_OP_INVALID:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_KEYSTORE_NOT_LOADED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_KEYSTORE_VERSION_MISMATCH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_KEY_EXPIRED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_KEY_STORE_NOT_LOADED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_KEY_UNAVAILABLE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_LISTENER_ALREADY_SET:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_MEMBER_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_MEMBER_MISSING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_MEMBER_NO_SUCH_SIGNATURE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_MESSAGE_DECRYPTION_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_MESSAGE_NOT_ENCRYPTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_METHOD_CALL_ABORTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_MISSING_COMPRESSION_TOKEN:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NAME_TOO_LONG:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_ALLOWED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_AUTHENTICATING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_A_COMPLETE_TYPE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_A_DICTIONARY:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_COMPRESSED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_CONNECTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_NUL_TERMINATED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NOT_OWNER:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_AUTHENTICATION_MECHANISM:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_CALL_FOR_REPLY:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_ENDPOINT:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_LISTENER:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_PEER_GUID:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_ROUTE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_SESSION:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_SUCH_HANDLE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_SUCH_OBJECT:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_SUCH_PROPERTY:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_SUCH_SERVICE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_NO_TRANSPORTS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_OBJECT_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_OBJECT_NO_SUCH_MEMBER:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_OBJ_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_OBJ_NOT_FOUND:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_PATH_MISSING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_PEER_AUTH_VERSION_MISMATCH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_POLICY_VIOLATION:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_PROPERTY_ACCESS_DENIED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_PROPERTY_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_PROPERTY_VALUE_NOT_SET:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_READ_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_REPLY_IS_ERROR_MESSAGE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_REPLY_SERIAL_MISSING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_SECURITY_FATAL:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_SECURITY_NOT_ENABLED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_SELF_CONNECT:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_SET_PROPERTY_REJECTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_SET_WRONG_SIGNATURE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_SIGNATURE_MISMATCH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_STOPPING:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_TIME_TO_LIVE_EXPIRED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_TRANSPORT_NOT_AVAILABLE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_TRANSPORT_NOT_STARTED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_TRUNCATED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_UNEXPECTED_DISPOSITION:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_UNEXPECTED_SIGNATURE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_UNKNOWN_INTERFACE:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_UNKNOWN_PATH:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_UNKNOWN_SERIAL:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_UNMATCHED_REPLY_SERIAL:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_WAIT_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_WRITE_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum BUS_WRITE_QUEUE_FULL:Lorg/alljoyn/bus/Status;

.field public static final enum CANCELLED:Lorg/alljoyn/bus/Status;

.field public static final enum COMMON_ERRORS:Lorg/alljoyn/bus/Status;

.field public static final enum CONN_REFUSED:Lorg/alljoyn/bus/Status;

.field public static final enum CORRUPT_KEYBLOB:Lorg/alljoyn/bus/Status;

.field public static final enum CRYPTO_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum CRYPTO_HASH_UNINITIALIZED:Lorg/alljoyn/bus/Status;

.field public static final enum CRYPTO_ILLEGAL_PARAMETERS:Lorg/alljoyn/bus/Status;

.field public static final enum CRYPTO_INSUFFICIENT_SECURITY:Lorg/alljoyn/bus/Status;

.field public static final enum CRYPTO_KEY_UNAVAILABLE:Lorg/alljoyn/bus/Status;

.field public static final enum CRYPTO_KEY_UNUSABLE:Lorg/alljoyn/bus/Status;

.field public static final enum CRYPTO_TRUNCATED:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_RELEASE_NAME_REPLY_NON_EXISTENT:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_RELEASE_NAME_REPLY_NOT_OWNER:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_RELEASE_NAME_REPLY_RELEASED:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_REQUEST_NAME_REPLY_ALREADY_OWNER:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_REQUEST_NAME_REPLY_EXISTS:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_REQUEST_NAME_REPLY_IN_QUEUE:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_REQUEST_NAME_REPLY_PRIMARY_OWNER:Lorg/alljoyn/bus/Status;

.field public static final enum DBUS_START_REPLY_ALREADY_RUNNING:Lorg/alljoyn/bus/Status;

.field public static final enum DEAD_THREAD:Lorg/alljoyn/bus/Status;

.field public static final enum EMPTY_KEY_BLOB:Lorg/alljoyn/bus/Status;

.field public static final enum END_OF_DATA:Lorg/alljoyn/bus/Status;

.field public static final enum EXTERNAL_THREAD:Lorg/alljoyn/bus/Status;

.field public static final enum FAIL:Lorg/alljoyn/bus/Status;

.field public static final enum INIT_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum INVALID_ADDRESS:Lorg/alljoyn/bus/Status;

.field public static final enum INVALID_CONNECT_ARGS:Lorg/alljoyn/bus/Status;

.field public static final enum INVALID_DATA:Lorg/alljoyn/bus/Status;

.field public static final enum INVALID_GUID:Lorg/alljoyn/bus/Status;

.field public static final enum INVALID_KEY_ENCODING:Lorg/alljoyn/bus/Status;

.field public static final enum NONE:Lorg/alljoyn/bus/Status;

.field public static final enum NOT_IMPLEMENTED:Lorg/alljoyn/bus/Status;

.field public static final enum NO_SUCH_ALARM:Lorg/alljoyn/bus/Status;

.field public static final enum OK:Lorg/alljoyn/bus/Status;

.field public static final enum OPEN_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum OS_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum OUT_OF_MEMORY:Lorg/alljoyn/bus/Status;

.field public static final enum PARSE_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum READ_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum SOCKET_BIND_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum SOCK_OTHER_END_CLOSED:Lorg/alljoyn/bus/Status;

.field public static final enum SSL_CONNECT:Lorg/alljoyn/bus/Status;

.field public static final enum SSL_ERRORS:Lorg/alljoyn/bus/Status;

.field public static final enum SSL_INIT:Lorg/alljoyn/bus/Status;

.field public static final enum SSL_VERIFY:Lorg/alljoyn/bus/Status;

.field public static final enum STOPPING_THREAD:Lorg/alljoyn/bus/Status;

.field public static final enum THREAD_NO_WAIT:Lorg/alljoyn/bus/Status;

.field public static final enum THREAD_RUNNING:Lorg/alljoyn/bus/Status;

.field public static final enum THREAD_STOPPING:Lorg/alljoyn/bus/Status;

.field public static final enum TIMEOUT:Lorg/alljoyn/bus/Status;

.field public static final enum TIMER_EXITING:Lorg/alljoyn/bus/Status;

.field public static final enum TIMER_FALLBEHIND:Lorg/alljoyn/bus/Status;

.field public static final enum UTF_CONVERSION_FAILED:Lorg/alljoyn/bus/Status;

.field public static final enum WARNING:Lorg/alljoyn/bus/Status;

.field public static final enum WOULDBLOCK:Lorg/alljoyn/bus/Status;

.field public static final enum WRITE_ERROR:Lorg/alljoyn/bus/Status;

.field public static final enum XML_MALFORMED:Lorg/alljoyn/bus/Status;


# instance fields
.field private errorCode:I


# direct methods
.method static constructor <clinit>()V
    .locals 9

    const/4 v8, 0x4

    const/4 v7, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "OK"

    invoke-direct {v0, v1, v4, v4}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "FAIL"

    invoke-direct {v0, v1, v5, v5}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->FAIL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "UTF_CONVERSION_FAILED"

    invoke-direct {v0, v1, v6, v6}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->UTF_CONVERSION_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUFFER_TOO_SMALL"

    invoke-direct {v0, v1, v7, v7}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUFFER_TOO_SMALL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "OS_ERROR"

    invoke-direct {v0, v1, v8, v8}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->OS_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "OUT_OF_MEMORY"

    const/4 v2, 0x5

    const/4 v3, 0x5

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->OUT_OF_MEMORY:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "SOCKET_BIND_ERROR"

    const/4 v2, 0x6

    const/4 v3, 0x6

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->SOCKET_BIND_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "INIT_FAILED"

    const/4 v2, 0x7

    const/4 v3, 0x7

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->INIT_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "WOULDBLOCK"

    const/16 v2, 0x8

    const/16 v3, 0x8

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->WOULDBLOCK:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "NOT_IMPLEMENTED"

    const/16 v2, 0x9

    const/16 v3, 0x9

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->NOT_IMPLEMENTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "TIMEOUT"

    const/16 v2, 0xa

    const/16 v3, 0xa

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->TIMEOUT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "SOCK_OTHER_END_CLOSED"

    const/16 v2, 0xb

    const/16 v3, 0xb

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->SOCK_OTHER_END_CLOSED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_1"

    const/16 v2, 0xc

    const/16 v3, 0xc

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_1:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_2"

    const/16 v2, 0xd

    const/16 v3, 0xd

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_2:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_3"

    const/16 v2, 0xe

    const/16 v3, 0xe

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_3:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_4"

    const/16 v2, 0xf

    const/16 v3, 0xf

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_4:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_5"

    const/16 v2, 0x10

    const/16 v3, 0x10

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_5:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_6"

    const/16 v2, 0x11

    const/16 v3, 0x11

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_6:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_7"

    const/16 v2, 0x12

    const/16 v3, 0x12

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_7:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_8"

    const/16 v2, 0x13

    const/16 v3, 0x13

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_8:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "INVALID_ADDRESS"

    const/16 v2, 0x14

    const/16 v3, 0x14

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->INVALID_ADDRESS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "INVALID_DATA"

    const/16 v2, 0x15

    const/16 v3, 0x15

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->INVALID_DATA:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "READ_ERROR"

    const/16 v2, 0x16

    const/16 v3, 0x16

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->READ_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "WRITE_ERROR"

    const/16 v2, 0x17

    const/16 v3, 0x17

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->WRITE_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "OPEN_FAILED"

    const/16 v2, 0x18

    const/16 v3, 0x18

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->OPEN_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "PARSE_ERROR"

    const/16 v2, 0x19

    const/16 v3, 0x19

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->PARSE_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "END_OF_DATA"

    const/16 v2, 0x1a

    const/16 v3, 0x1a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->END_OF_DATA:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CONN_REFUSED"

    const/16 v2, 0x1b

    const/16 v3, 0x1b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CONN_REFUSED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ARG_COUNT"

    const/16 v2, 0x1c

    const/16 v3, 0x1c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ARG_COUNT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "WARNING"

    const/16 v2, 0x1d

    const/16 v3, 0x1d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->WARNING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "COMMON_ERRORS"

    const/16 v2, 0x1e

    const/16 v3, 0x1000

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->COMMON_ERRORS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "STOPPING_THREAD"

    const/16 v2, 0x1f

    const/16 v3, 0x1001

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->STOPPING_THREAD:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALERTED_THREAD"

    const/16 v2, 0x20

    const/16 v3, 0x1002

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALERTED_THREAD:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "XML_MALFORMED"

    const/16 v2, 0x21

    const/16 v3, 0x1003

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->XML_MALFORMED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "AUTH_FAIL"

    const/16 v2, 0x22

    const/16 v3, 0x1004

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->AUTH_FAIL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "AUTH_USER_REJECT"

    const/16 v2, 0x23

    const/16 v3, 0x1005

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->AUTH_USER_REJECT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "NO_SUCH_ALARM"

    const/16 v2, 0x24

    const/16 v3, 0x1006

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->NO_SUCH_ALARM:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "TIMER_FALLBEHIND"

    const/16 v2, 0x25

    const/16 v3, 0x1007

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->TIMER_FALLBEHIND:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "SSL_ERRORS"

    const/16 v2, 0x26

    const/16 v3, 0x1008

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->SSL_ERRORS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "SSL_INIT"

    const/16 v2, 0x27

    const/16 v3, 0x1009

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->SSL_INIT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "SSL_CONNECT"

    const/16 v2, 0x28

    const/16 v3, 0x100a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->SSL_CONNECT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "SSL_VERIFY"

    const/16 v2, 0x29

    const/16 v3, 0x100b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->SSL_VERIFY:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "EXTERNAL_THREAD"

    const/16 v2, 0x2a

    const/16 v3, 0x100c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->EXTERNAL_THREAD:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CRYPTO_ERROR"

    const/16 v2, 0x2b

    const/16 v3, 0x100d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CRYPTO_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CRYPTO_TRUNCATED"

    const/16 v2, 0x2c

    const/16 v3, 0x100e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CRYPTO_TRUNCATED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CRYPTO_KEY_UNAVAILABLE"

    const/16 v2, 0x2d

    const/16 v3, 0x100f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CRYPTO_KEY_UNAVAILABLE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_HOSTNAME"

    const/16 v2, 0x2e

    const/16 v3, 0x1010

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_HOSTNAME:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CRYPTO_KEY_UNUSABLE"

    const/16 v2, 0x2f

    const/16 v3, 0x1011

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CRYPTO_KEY_UNUSABLE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "EMPTY_KEY_BLOB"

    const/16 v2, 0x30

    const/16 v3, 0x1012

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->EMPTY_KEY_BLOB:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CORRUPT_KEYBLOB"

    const/16 v2, 0x31

    const/16 v3, 0x1013

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CORRUPT_KEYBLOB:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "INVALID_KEY_ENCODING"

    const/16 v2, 0x32

    const/16 v3, 0x1014

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->INVALID_KEY_ENCODING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DEAD_THREAD"

    const/16 v2, 0x33

    const/16 v3, 0x1015

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DEAD_THREAD:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "THREAD_RUNNING"

    const/16 v2, 0x34

    const/16 v3, 0x1016

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->THREAD_RUNNING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "THREAD_STOPPING"

    const/16 v2, 0x35

    const/16 v3, 0x1017

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->THREAD_STOPPING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_STRING_ENCODING"

    const/16 v2, 0x36

    const/16 v3, 0x1018

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_STRING_ENCODING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CRYPTO_INSUFFICIENT_SECURITY"

    const/16 v2, 0x37

    const/16 v3, 0x1019

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CRYPTO_INSUFFICIENT_SECURITY:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CRYPTO_ILLEGAL_PARAMETERS"

    const/16 v2, 0x38

    const/16 v3, 0x101a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CRYPTO_ILLEGAL_PARAMETERS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CRYPTO_HASH_UNINITIALIZED"

    const/16 v2, 0x39

    const/16 v3, 0x101b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CRYPTO_HASH_UNINITIALIZED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "THREAD_NO_WAIT"

    const/16 v2, 0x3a

    const/16 v3, 0x101c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->THREAD_NO_WAIT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "TIMER_EXITING"

    const/16 v2, 0x3b

    const/16 v3, 0x101d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->TIMER_EXITING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "INVALID_GUID"

    const/16 v2, 0x3c

    const/16 v3, 0x101e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->INVALID_GUID:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "NONE"

    const/16 v2, 0x3d

    const v3, 0xffff

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->NONE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ERRORS"

    const/16 v2, 0x3e

    const v3, 0x9000

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ERRORS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_READ_ERROR"

    const/16 v2, 0x3f

    const v3, 0x9001

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_READ_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_WRITE_ERROR"

    const/16 v2, 0x40

    const v3, 0x9002

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_WRITE_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_VALUE_TYPE"

    const/16 v2, 0x41

    const v3, 0x9003

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_VALUE_TYPE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_HEADER_FIELD"

    const/16 v2, 0x42

    const v3, 0x9004

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_HEADER_FIELD:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_SIGNATURE"

    const/16 v2, 0x43

    const v3, 0x9005

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_SIGNATURE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_OBJ_PATH"

    const/16 v2, 0x44

    const v3, 0x9006

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_OBJ_PATH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_MEMBER_NAME"

    const/16 v2, 0x45

    const v3, 0x9007

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_MEMBER_NAME:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_INTERFACE_NAME"

    const/16 v2, 0x46

    const v3, 0x9008

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_INTERFACE_NAME:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_ERROR_NAME"

    const/16 v2, 0x47

    const v3, 0x9009

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_ERROR_NAME:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_BUS_NAME"

    const/16 v2, 0x48

    const v3, 0x900a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_BUS_NAME:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NAME_TOO_LONG"

    const/16 v2, 0x49

    const v3, 0x900b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NAME_TOO_LONG:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_LENGTH"

    const/16 v2, 0x4a

    const v3, 0x900c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_LENGTH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_VALUE"

    const/16 v2, 0x4b

    const v3, 0x900d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_VALUE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_HDR_FLAGS"

    const/16 v2, 0x4c

    const v3, 0x900e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_HDR_FLAGS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_BODY_LEN"

    const/16 v2, 0x4d

    const v3, 0x900f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_BODY_LEN:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_HEADER_LEN"

    const/16 v2, 0x4e

    const v3, 0x9010

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_HEADER_LEN:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_UNKNOWN_SERIAL"

    const/16 v2, 0x4f

    const v3, 0x9011

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_UNKNOWN_SERIAL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_UNKNOWN_PATH"

    const/16 v2, 0x50

    const v3, 0x9012

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_UNKNOWN_PATH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_UNKNOWN_INTERFACE"

    const/16 v2, 0x51

    const v3, 0x9013

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_UNKNOWN_INTERFACE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ESTABLISH_FAILED"

    const/16 v2, 0x52

    const v3, 0x9014

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ESTABLISH_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_UNEXPECTED_SIGNATURE"

    const/16 v2, 0x53

    const v3, 0x9015

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_UNEXPECTED_SIGNATURE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_INTERFACE_MISSING"

    const/16 v2, 0x54

    const v3, 0x9016

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_MISSING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_PATH_MISSING"

    const/16 v2, 0x55

    const v3, 0x9017

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_PATH_MISSING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_MEMBER_MISSING"

    const/16 v2, 0x56

    const v3, 0x9018

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_MEMBER_MISSING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_REPLY_SERIAL_MISSING"

    const/16 v2, 0x57

    const v3, 0x9019

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_REPLY_SERIAL_MISSING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ERROR_NAME_MISSING"

    const/16 v2, 0x58

    const v3, 0x901a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ERROR_NAME_MISSING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_INTERFACE_NO_SUCH_MEMBER"

    const/16 v2, 0x59

    const v3, 0x901b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_NO_SUCH_MEMBER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_SUCH_OBJECT"

    const/16 v2, 0x5a

    const v3, 0x901c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_OBJECT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_OBJECT_NO_SUCH_MEMBER"

    const/16 v2, 0x5b

    const v3, 0x901d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_OBJECT_NO_SUCH_MEMBER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_OBJECT_NO_SUCH_INTERFACE"

    const/16 v2, 0x5c

    const v3, 0x901e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_OBJECT_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_SUCH_INTERFACE"

    const/16 v2, 0x5d

    const v3, 0x901f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_MEMBER_NO_SUCH_SIGNATURE"

    const/16 v2, 0x5e

    const v3, 0x9020

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_MEMBER_NO_SUCH_SIGNATURE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_NUL_TERMINATED"

    const/16 v2, 0x5f

    const v3, 0x9021

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_NUL_TERMINATED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_SUCH_PROPERTY"

    const/16 v2, 0x60

    const v3, 0x9022

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_PROPERTY:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_SET_WRONG_SIGNATURE"

    const/16 v2, 0x61

    const v3, 0x9023

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_SET_WRONG_SIGNATURE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_PROPERTY_VALUE_NOT_SET"

    const/16 v2, 0x62

    const v3, 0x9024

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_PROPERTY_VALUE_NOT_SET:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_PROPERTY_ACCESS_DENIED"

    const/16 v2, 0x63

    const v3, 0x9025

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_PROPERTY_ACCESS_DENIED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_TRANSPORTS"

    const/16 v2, 0x64

    const v3, 0x9026

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_TRANSPORTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_TRANSPORT_ARGS"

    const/16 v2, 0x65

    const v3, 0x9027

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_TRANSPORT_ARGS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_ROUTE"

    const/16 v2, 0x66

    const v3, 0x9028

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_ROUTE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_ENDPOINT"

    const/16 v2, 0x67

    const v3, 0x9029

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_ENDPOINT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_SEND_PARAMETER"

    const/16 v2, 0x68

    const v3, 0x902a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_SEND_PARAMETER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_UNMATCHED_REPLY_SERIAL"

    const/16 v2, 0x69

    const v3, 0x902b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_UNMATCHED_REPLY_SERIAL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_SENDER_ID"

    const/16 v2, 0x6a

    const v3, 0x902c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_SENDER_ID:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_TRANSPORT_NOT_STARTED"

    const/16 v2, 0x6b

    const v3, 0x902d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_TRANSPORT_NOT_STARTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_EMPTY_MESSAGE"

    const/16 v2, 0x6c

    const v3, 0x902e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_EMPTY_MESSAGE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_OWNER"

    const/16 v2, 0x6d

    const v3, 0x902f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_OWNER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_SET_PROPERTY_REJECTED"

    const/16 v2, 0x6e

    const v3, 0x9030

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_SET_PROPERTY_REJECTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_CONNECT_FAILED"

    const/16 v2, 0x6f

    const v3, 0x9031

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_CONNECT_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_REPLY_IS_ERROR_MESSAGE"

    const/16 v2, 0x70

    const v3, 0x9032

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_REPLY_IS_ERROR_MESSAGE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_AUTHENTICATING"

    const/16 v2, 0x71

    const v3, 0x9033

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_AUTHENTICATING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_LISTENER"

    const/16 v2, 0x72

    const v3, 0x9034

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_LISTENER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BT_TRANSPORT_ERROR"

    const/16 v2, 0x73

    const v3, 0x9035

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BT_TRANSPORT_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_ALLOWED"

    const/16 v2, 0x74

    const v3, 0x9036

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_ALLOWED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_WRITE_QUEUE_FULL"

    const/16 v2, 0x75

    const v3, 0x9037

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_WRITE_QUEUE_FULL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ENDPOINT_CLOSING"

    const/16 v2, 0x76

    const v3, 0x9038

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ENDPOINT_CLOSING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_INTERFACE_MISMATCH"

    const/16 v2, 0x77

    const v3, 0x9039

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_MISMATCH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_MEMBER_ALREADY_EXISTS"

    const/16 v2, 0x78

    const v3, 0x903a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_MEMBER_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_PROPERTY_ALREADY_EXISTS"

    const/16 v2, 0x79

    const v3, 0x903b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_PROPERTY_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_IFACE_ALREADY_EXISTS"

    const/16 v2, 0x7a

    const v3, 0x903c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_IFACE_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ERROR_RESPONSE"

    const/16 v2, 0x7b

    const v3, 0x903d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ERROR_RESPONSE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_XML"

    const/16 v2, 0x7c

    const v3, 0x903e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_XML:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_CHILD_PATH"

    const/16 v2, 0x7d

    const v3, 0x903f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_CHILD_PATH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_OBJ_ALREADY_EXISTS"

    const/16 v2, 0x7e

    const v3, 0x9040

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_OBJ_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_OBJ_NOT_FOUND"

    const/16 v2, 0x7f

    const v3, 0x9041

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_OBJ_NOT_FOUND:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_CANNOT_EXPAND_MESSAGE"

    const/16 v2, 0x80

    const v3, 0x9042

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_CANNOT_EXPAND_MESSAGE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_COMPRESSED"

    const/16 v2, 0x81

    const v3, 0x9043

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_COMPRESSED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ALREADY_CONNECTED"

    const/16 v2, 0x82

    const v3, 0x9044

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ALREADY_CONNECTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_CONNECTED"

    const/16 v2, 0x83

    const v3, 0x9045

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_CONNECTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ALREADY_LISTENING"

    const/16 v2, 0x84

    const v3, 0x9046

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ALREADY_LISTENING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_KEY_UNAVAILABLE"

    const/16 v2, 0x85

    const v3, 0x9047

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_KEY_UNAVAILABLE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_TRUNCATED"

    const/16 v2, 0x86

    const v3, 0x9048

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_TRUNCATED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_KEY_STORE_NOT_LOADED"

    const/16 v2, 0x87

    const v3, 0x9049

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_KEY_STORE_NOT_LOADED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_AUTHENTICATION_MECHANISM"

    const/16 v2, 0x88

    const v3, 0x904a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_AUTHENTICATION_MECHANISM:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BUS_ALREADY_STARTED"

    const/16 v2, 0x89

    const v3, 0x904b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BUS_ALREADY_STARTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BUS_NOT_STARTED"

    const/16 v2, 0x8a

    const v3, 0x904c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BUS_NOT_STARTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_KEYBLOB_OP_INVALID"

    const/16 v2, 0x8b

    const v3, 0x904d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_KEYBLOB_OP_INVALID:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_INVALID_HEADER_CHECKSUM"

    const/16 v2, 0x8c

    const v3, 0x904e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_INVALID_HEADER_CHECKSUM:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_MESSAGE_NOT_ENCRYPTED"

    const/16 v2, 0x8d

    const v3, 0x904f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_MESSAGE_NOT_ENCRYPTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_INVALID_HEADER_SERIAL"

    const/16 v2, 0x8e

    const v3, 0x9050

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_INVALID_HEADER_SERIAL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_TIME_TO_LIVE_EXPIRED"

    const/16 v2, 0x8f

    const v3, 0x9051

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_TIME_TO_LIVE_EXPIRED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_HDR_EXPANSION_INVALID"

    const/16 v2, 0x90

    const v3, 0x9052

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_HDR_EXPANSION_INVALID:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_MISSING_COMPRESSION_TOKEN"

    const/16 v2, 0x91

    const v3, 0x9053

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_MISSING_COMPRESSION_TOKEN:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_PEER_GUID"

    const/16 v2, 0x92

    const v3, 0x9054

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_PEER_GUID:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_MESSAGE_DECRYPTION_FAILED"

    const/16 v2, 0x93

    const v3, 0x9055

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_MESSAGE_DECRYPTION_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_SECURITY_FATAL"

    const/16 v2, 0x94

    const v3, 0x9056

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_SECURITY_FATAL:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_KEY_EXPIRED"

    const/16 v2, 0x95

    const v3, 0x9057

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_KEY_EXPIRED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_CORRUPT_KEYSTORE"

    const/16 v2, 0x96

    const v3, 0x9058

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_CORRUPT_KEYSTORE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_CALL_FOR_REPLY"

    const/16 v2, 0x97

    const v3, 0x9059

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_CALL_FOR_REPLY:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_A_COMPLETE_TYPE"

    const/16 v2, 0x98

    const v3, 0x905a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_A_COMPLETE_TYPE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_POLICY_VIOLATION"

    const/16 v2, 0x99

    const v3, 0x905b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_POLICY_VIOLATION:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_SUCH_SERVICE"

    const/16 v2, 0x9a

    const v3, 0x905c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_SERVICE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_TRANSPORT_NOT_AVAILABLE"

    const/16 v2, 0x9b

    const v3, 0x905d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_TRANSPORT_NOT_AVAILABLE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_INVALID_AUTH_MECHANISM"

    const/16 v2, 0x9c

    const v3, 0x905e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_INVALID_AUTH_MECHANISM:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_KEYSTORE_VERSION_MISMATCH"

    const/16 v2, 0x9d

    const v3, 0x905f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_KEYSTORE_VERSION_MISMATCH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BLOCKING_CALL_NOT_ALLOWED"

    const/16 v2, 0x9e

    const v3, 0x9060

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BLOCKING_CALL_NOT_ALLOWED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_SIGNATURE_MISMATCH"

    const/16 v2, 0x9f

    const v3, 0x9061

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_SIGNATURE_MISMATCH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_STOPPING"

    const/16 v2, 0xa0

    const v3, 0x9062

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_STOPPING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_METHOD_CALL_ABORTED"

    const/16 v2, 0xa1

    const v3, 0x9063

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_METHOD_CALL_ABORTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_CANNOT_ADD_INTERFACE"

    const/16 v2, 0xa2

    const v3, 0x9064

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_CANNOT_ADD_INTERFACE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_CANNOT_ADD_HANDLER"

    const/16 v2, 0xa3

    const v3, 0x9065

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_CANNOT_ADD_HANDLER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_KEYSTORE_NOT_LOADED"

    const/16 v2, 0xa4

    const v3, 0x9066

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_KEYSTORE_NOT_LOADED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_SUCH_HANDLE"

    const/16 v2, 0xa5

    const v3, 0x906b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_HANDLE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_HANDLES_NOT_ENABLED"

    const/16 v2, 0xa6

    const v3, 0x906c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_HANDLES_NOT_ENABLED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_HANDLES_MISMATCH"

    const/16 v2, 0xa7

    const v3, 0x906d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_HANDLES_MISMATCH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BT_MAX_CONNECTIONS_USED"

    const/16 v2, 0xa8

    const v3, 0x906e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BT_MAX_CONNECTIONS_USED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NO_SESSION"

    const/16 v2, 0xa9

    const v3, 0x906f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NO_SESSION:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ELEMENT_NOT_FOUND"

    const/16 v2, 0xaa

    const v3, 0x9070

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ELEMENT_NOT_FOUND:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_NOT_A_DICTIONARY"

    const/16 v2, 0xab

    const v3, 0x9071

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_NOT_A_DICTIONARY:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_WAIT_FAILED"

    const/16 v2, 0xac

    const v3, 0x9072

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_WAIT_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_BAD_SESSION_OPTS"

    const/16 v2, 0xad

    const v3, 0x9074

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_BAD_SESSION_OPTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_CONNECTION_REJECTED"

    const/16 v2, 0xae

    const v3, 0x9075

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_CONNECTION_REJECTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_REQUEST_NAME_REPLY_PRIMARY_OWNER"

    const/16 v2, 0xaf

    const v3, 0x9076

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_PRIMARY_OWNER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_REQUEST_NAME_REPLY_IN_QUEUE"

    const/16 v2, 0xb0

    const v3, 0x9077

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_IN_QUEUE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_REQUEST_NAME_REPLY_EXISTS"

    const/16 v2, 0xb1

    const v3, 0x9078

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_EXISTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_REQUEST_NAME_REPLY_ALREADY_OWNER"

    const/16 v2, 0xb2

    const v3, 0x9079

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_ALREADY_OWNER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_RELEASE_NAME_REPLY_RELEASED"

    const/16 v2, 0xb3

    const v3, 0x907a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_RELEASE_NAME_REPLY_RELEASED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_RELEASE_NAME_REPLY_NON_EXISTENT"

    const/16 v2, 0xb4

    const v3, 0x907b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_RELEASE_NAME_REPLY_NON_EXISTENT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_RELEASE_NAME_REPLY_NOT_OWNER"

    const/16 v2, 0xb5

    const v3, 0x907c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_RELEASE_NAME_REPLY_NOT_OWNER:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "DBUS_START_REPLY_ALREADY_RUNNING"

    const/16 v2, 0xb6

    const v3, 0x907e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->DBUS_START_REPLY_ALREADY_RUNNING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_BINDSESSIONPORT_REPLY_ALREADY_EXISTS"

    const/16 v2, 0xb7

    const v3, 0x9080

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_BINDSESSIONPORT_REPLY_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_BINDSESSIONPORT_REPLY_FAILED"

    const/16 v2, 0xb8

    const v3, 0x9081

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_BINDSESSIONPORT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_JOINSESSION_REPLY_NO_SESSION"

    const/16 v2, 0xb9

    const v3, 0x9083

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_NO_SESSION:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_JOINSESSION_REPLY_UNREACHABLE"

    const/16 v2, 0xba

    const v3, 0x9084

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_UNREACHABLE:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_JOINSESSION_REPLY_CONNECT_FAILED"

    const/16 v2, 0xbb

    const v3, 0x9085

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_CONNECT_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_JOINSESSION_REPLY_REJECTED"

    const/16 v2, 0xbc

    const v3, 0x9086

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_REJECTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_JOINSESSION_REPLY_BAD_SESSION_OPTS"

    const/16 v2, 0xbd

    const v3, 0x9087

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_BAD_SESSION_OPTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_JOINSESSION_REPLY_FAILED"

    const/16 v2, 0xbe

    const v3, 0x9088

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_LEAVESESSION_REPLY_NO_SESSION"

    const/16 v2, 0xbf

    const v3, 0x908a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_LEAVESESSION_REPLY_NO_SESSION:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_LEAVESESSION_REPLY_FAILED"

    const/16 v2, 0xc0

    const v3, 0x908b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_LEAVESESSION_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_ADVERTISENAME_REPLY_ALREADY_ADVERTISING"

    const/16 v2, 0xc1

    const v3, 0x908d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_ADVERTISENAME_REPLY_ALREADY_ADVERTISING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_ADVERTISENAME_REPLY_FAILED"

    const/16 v2, 0xc2

    const v3, 0x908e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_ADVERTISENAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_CANCELADVERTISENAME_REPLY_FAILED"

    const/16 v2, 0xc3

    const v3, 0x9090

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_CANCELADVERTISENAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_FINDADVERTISEDNAME_REPLY_ALREADY_DISCOVERING"

    const/16 v2, 0xc4

    const v3, 0x9092

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_FINDADVERTISEDNAME_REPLY_ALREADY_DISCOVERING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_FINDADVERTISEDNAME_REPLY_FAILED"

    const/16 v2, 0xc5

    const v3, 0x9093

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_FINDADVERTISEDNAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_CANCELFINDADVERTISEDNAME_REPLY_FAILED"

    const/16 v2, 0xc6

    const v3, 0x9095

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_CANCELFINDADVERTISEDNAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_UNEXPECTED_DISPOSITION"

    const/16 v2, 0xc7

    const v3, 0x9096

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_UNEXPECTED_DISPOSITION:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_INTERFACE_ACTIVATED"

    const/16 v2, 0xc8

    const v3, 0x9097

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_ACTIVATED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_UNBINDSESSIONPORT_REPLY_BAD_PORT"

    const/16 v2, 0xc9

    const v3, 0x9098

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_UNBINDSESSIONPORT_REPLY_BAD_PORT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_UNBINDSESSIONPORT_REPLY_FAILED"

    const/16 v2, 0xca

    const v3, 0x9099

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_UNBINDSESSIONPORT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_BINDSESSIONPORT_REPLY_INVALID_OPTS"

    const/16 v2, 0xcb

    const v3, 0x909a

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_BINDSESSIONPORT_REPLY_INVALID_OPTS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_JOINSESSION_REPLY_ALREADY_JOINED"

    const/16 v2, 0xcc

    const v3, 0x909b

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_ALREADY_JOINED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_SELF_CONNECT"

    const/16 v2, 0xcd

    const v3, 0x909c

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_SELF_CONNECT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_SECURITY_NOT_ENABLED"

    const/16 v2, 0xce

    const v3, 0x909d

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_SECURITY_NOT_ENABLED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_LISTENER_ALREADY_SET"

    const/16 v2, 0xcf

    const v3, 0x909e

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_LISTENER_ALREADY_SET:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_PEER_AUTH_VERSION_MISMATCH"

    const/16 v2, 0xd0

    const v3, 0x909f

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_PEER_AUTH_VERSION_MISMATCH:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_SETLINKTIMEOUT_REPLY_NOT_SUPPORTED"

    const/16 v2, 0xd1

    const v3, 0x90a0

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_SETLINKTIMEOUT_REPLY_NOT_SUPPORTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_SETLINKTIMEOUT_REPLY_NO_DEST_SUPPORT"

    const/16 v2, 0xd2

    const v3, 0x90a1

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_SETLINKTIMEOUT_REPLY_NO_DEST_SUPPORT:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_SETLINKTIMEOUT_REPLY_FAILED"

    const/16 v2, 0xd3

    const v3, 0x90a2

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_SETLINKTIMEOUT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_ACCESS_PERMISSION_WARNING"

    const/16 v2, 0xd4

    const v3, 0x90a3

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_ACCESS_PERMISSION_WARNING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALLJOYN_ACCESS_PERMISSION_ERROR"

    const/16 v2, 0xd5

    const v3, 0x90a4

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALLJOYN_ACCESS_PERMISSION_ERROR:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_DESTINATION_NOT_AUTHENTICATED"

    const/16 v2, 0xd6

    const v3, 0x90a5

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_DESTINATION_NOT_AUTHENTICATED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BUS_ENDPOINT_REDIRECTED"

    const/16 v2, 0xd7

    const v3, 0x90a6

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BUS_ENDPOINT_REDIRECTED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "BAD_ANNOTATION"

    const/16 v2, 0xd8

    const v3, 0xa000

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->BAD_ANNOTATION:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "INVALID_CONNECT_ARGS"

    const/16 v2, 0xd9

    const v3, 0xa001

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->INVALID_CONNECT_ARGS:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALREADY_FINDING"

    const/16 v2, 0xda

    const v3, 0xa002

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALREADY_FINDING:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "CANCELLED"

    const/16 v2, 0xdb

    const v3, 0xa003

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->CANCELLED:Lorg/alljoyn/bus/Status;

    new-instance v0, Lorg/alljoyn/bus/Status;

    const-string v1, "ALREADY_REGISTERED"

    const/16 v2, 0xdc

    const v3, 0xa004

    invoke-direct {v0, v1, v2, v3}, Lorg/alljoyn/bus/Status;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lorg/alljoyn/bus/Status;->ALREADY_REGISTERED:Lorg/alljoyn/bus/Status;

    const/16 v0, 0xdd

    new-array v0, v0, [Lorg/alljoyn/bus/Status;

    sget-object v1, Lorg/alljoyn/bus/Status;->OK:Lorg/alljoyn/bus/Status;

    aput-object v1, v0, v4

    sget-object v1, Lorg/alljoyn/bus/Status;->FAIL:Lorg/alljoyn/bus/Status;

    aput-object v1, v0, v5

    sget-object v1, Lorg/alljoyn/bus/Status;->UTF_CONVERSION_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v1, v0, v6

    sget-object v1, Lorg/alljoyn/bus/Status;->BUFFER_TOO_SMALL:Lorg/alljoyn/bus/Status;

    aput-object v1, v0, v7

    sget-object v1, Lorg/alljoyn/bus/Status;->OS_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v1, v0, v8

    const/4 v1, 0x5

    sget-object v2, Lorg/alljoyn/bus/Status;->OUT_OF_MEMORY:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/4 v1, 0x6

    sget-object v2, Lorg/alljoyn/bus/Status;->SOCKET_BIND_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/4 v1, 0x7

    sget-object v2, Lorg/alljoyn/bus/Status;->INIT_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x8

    sget-object v2, Lorg/alljoyn/bus/Status;->WOULDBLOCK:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x9

    sget-object v2, Lorg/alljoyn/bus/Status;->NOT_IMPLEMENTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa

    sget-object v2, Lorg/alljoyn/bus/Status;->TIMEOUT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb

    sget-object v2, Lorg/alljoyn/bus/Status;->SOCK_OTHER_END_CLOSED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_1:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_2:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xe

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_3:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xf

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_4:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x10

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_5:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x11

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_6:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x12

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_7:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x13

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_8:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x14

    sget-object v2, Lorg/alljoyn/bus/Status;->INVALID_ADDRESS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x15

    sget-object v2, Lorg/alljoyn/bus/Status;->INVALID_DATA:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x16

    sget-object v2, Lorg/alljoyn/bus/Status;->READ_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x17

    sget-object v2, Lorg/alljoyn/bus/Status;->WRITE_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x18

    sget-object v2, Lorg/alljoyn/bus/Status;->OPEN_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x19

    sget-object v2, Lorg/alljoyn/bus/Status;->PARSE_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x1a

    sget-object v2, Lorg/alljoyn/bus/Status;->END_OF_DATA:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x1b

    sget-object v2, Lorg/alljoyn/bus/Status;->CONN_REFUSED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x1c

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ARG_COUNT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x1d

    sget-object v2, Lorg/alljoyn/bus/Status;->WARNING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x1e

    sget-object v2, Lorg/alljoyn/bus/Status;->COMMON_ERRORS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x1f

    sget-object v2, Lorg/alljoyn/bus/Status;->STOPPING_THREAD:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x20

    sget-object v2, Lorg/alljoyn/bus/Status;->ALERTED_THREAD:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x21

    sget-object v2, Lorg/alljoyn/bus/Status;->XML_MALFORMED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x22

    sget-object v2, Lorg/alljoyn/bus/Status;->AUTH_FAIL:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x23

    sget-object v2, Lorg/alljoyn/bus/Status;->AUTH_USER_REJECT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x24

    sget-object v2, Lorg/alljoyn/bus/Status;->NO_SUCH_ALARM:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x25

    sget-object v2, Lorg/alljoyn/bus/Status;->TIMER_FALLBEHIND:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x26

    sget-object v2, Lorg/alljoyn/bus/Status;->SSL_ERRORS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x27

    sget-object v2, Lorg/alljoyn/bus/Status;->SSL_INIT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x28

    sget-object v2, Lorg/alljoyn/bus/Status;->SSL_CONNECT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x29

    sget-object v2, Lorg/alljoyn/bus/Status;->SSL_VERIFY:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x2a

    sget-object v2, Lorg/alljoyn/bus/Status;->EXTERNAL_THREAD:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x2b

    sget-object v2, Lorg/alljoyn/bus/Status;->CRYPTO_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x2c

    sget-object v2, Lorg/alljoyn/bus/Status;->CRYPTO_TRUNCATED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x2d

    sget-object v2, Lorg/alljoyn/bus/Status;->CRYPTO_KEY_UNAVAILABLE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x2e

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_HOSTNAME:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x2f

    sget-object v2, Lorg/alljoyn/bus/Status;->CRYPTO_KEY_UNUSABLE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x30

    sget-object v2, Lorg/alljoyn/bus/Status;->EMPTY_KEY_BLOB:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x31

    sget-object v2, Lorg/alljoyn/bus/Status;->CORRUPT_KEYBLOB:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x32

    sget-object v2, Lorg/alljoyn/bus/Status;->INVALID_KEY_ENCODING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x33

    sget-object v2, Lorg/alljoyn/bus/Status;->DEAD_THREAD:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x34

    sget-object v2, Lorg/alljoyn/bus/Status;->THREAD_RUNNING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x35

    sget-object v2, Lorg/alljoyn/bus/Status;->THREAD_STOPPING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x36

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_STRING_ENCODING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x37

    sget-object v2, Lorg/alljoyn/bus/Status;->CRYPTO_INSUFFICIENT_SECURITY:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x38

    sget-object v2, Lorg/alljoyn/bus/Status;->CRYPTO_ILLEGAL_PARAMETERS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x39

    sget-object v2, Lorg/alljoyn/bus/Status;->CRYPTO_HASH_UNINITIALIZED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x3a

    sget-object v2, Lorg/alljoyn/bus/Status;->THREAD_NO_WAIT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x3b

    sget-object v2, Lorg/alljoyn/bus/Status;->TIMER_EXITING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x3c

    sget-object v2, Lorg/alljoyn/bus/Status;->INVALID_GUID:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x3d

    sget-object v2, Lorg/alljoyn/bus/Status;->NONE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x3e

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ERRORS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x3f

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_READ_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x40

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_WRITE_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x41

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_VALUE_TYPE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x42

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_HEADER_FIELD:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x43

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_SIGNATURE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x44

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_OBJ_PATH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x45

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_MEMBER_NAME:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x46

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_INTERFACE_NAME:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x47

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_ERROR_NAME:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x48

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_BUS_NAME:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x49

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NAME_TOO_LONG:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x4a

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_LENGTH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x4b

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_VALUE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x4c

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_HDR_FLAGS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x4d

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_BODY_LEN:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x4e

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_HEADER_LEN:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x4f

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_UNKNOWN_SERIAL:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x50

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_UNKNOWN_PATH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x51

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_UNKNOWN_INTERFACE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x52

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ESTABLISH_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x53

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_UNEXPECTED_SIGNATURE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x54

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_MISSING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x55

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_PATH_MISSING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x56

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_MEMBER_MISSING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x57

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_REPLY_SERIAL_MISSING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x58

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ERROR_NAME_MISSING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x59

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_NO_SUCH_MEMBER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x5a

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_OBJECT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x5b

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_OBJECT_NO_SUCH_MEMBER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x5c

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_OBJECT_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x5d

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_INTERFACE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x5e

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_MEMBER_NO_SUCH_SIGNATURE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x5f

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_NUL_TERMINATED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x60

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_PROPERTY:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x61

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_SET_WRONG_SIGNATURE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x62

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_PROPERTY_VALUE_NOT_SET:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x63

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_PROPERTY_ACCESS_DENIED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x64

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_TRANSPORTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x65

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_TRANSPORT_ARGS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x66

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_ROUTE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x67

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_ENDPOINT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x68

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_SEND_PARAMETER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x69

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_UNMATCHED_REPLY_SERIAL:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x6a

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_SENDER_ID:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x6b

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_TRANSPORT_NOT_STARTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x6c

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_EMPTY_MESSAGE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x6d

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_OWNER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x6e

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_SET_PROPERTY_REJECTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x6f

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_CONNECT_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x70

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_REPLY_IS_ERROR_MESSAGE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x71

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_AUTHENTICATING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x72

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_LISTENER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x73

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BT_TRANSPORT_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x74

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_ALLOWED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x75

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_WRITE_QUEUE_FULL:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x76

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ENDPOINT_CLOSING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x77

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_MISMATCH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x78

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_MEMBER_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x79

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_PROPERTY_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x7a

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_IFACE_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x7b

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ERROR_RESPONSE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x7c

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_XML:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x7d

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_CHILD_PATH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x7e

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_OBJ_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x7f

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_OBJ_NOT_FOUND:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x80

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_CANNOT_EXPAND_MESSAGE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x81

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_COMPRESSED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x82

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ALREADY_CONNECTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x83

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_CONNECTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x84

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ALREADY_LISTENING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x85

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_KEY_UNAVAILABLE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x86

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_TRUNCATED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x87

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_KEY_STORE_NOT_LOADED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x88

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_AUTHENTICATION_MECHANISM:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x89

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BUS_ALREADY_STARTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x8a

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BUS_NOT_STARTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x8b

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_KEYBLOB_OP_INVALID:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x8c

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_INVALID_HEADER_CHECKSUM:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x8d

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_MESSAGE_NOT_ENCRYPTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x8e

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_INVALID_HEADER_SERIAL:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x8f

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_TIME_TO_LIVE_EXPIRED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x90

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_HDR_EXPANSION_INVALID:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x91

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_MISSING_COMPRESSION_TOKEN:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x92

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_PEER_GUID:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x93

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_MESSAGE_DECRYPTION_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x94

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_SECURITY_FATAL:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x95

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_KEY_EXPIRED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x96

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_CORRUPT_KEYSTORE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x97

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_CALL_FOR_REPLY:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x98

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_A_COMPLETE_TYPE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x99

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_POLICY_VIOLATION:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x9a

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_SERVICE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x9b

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_TRANSPORT_NOT_AVAILABLE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x9c

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_INVALID_AUTH_MECHANISM:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x9d

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_KEYSTORE_VERSION_MISMATCH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x9e

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BLOCKING_CALL_NOT_ALLOWED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0x9f

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_SIGNATURE_MISMATCH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa0

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_STOPPING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa1

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_METHOD_CALL_ABORTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa2

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_CANNOT_ADD_INTERFACE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa3

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_CANNOT_ADD_HANDLER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa4

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_KEYSTORE_NOT_LOADED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa5

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_SUCH_HANDLE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa6

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_HANDLES_NOT_ENABLED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa7

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_HANDLES_MISMATCH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa8

    sget-object v2, Lorg/alljoyn/bus/Status;->BT_MAX_CONNECTIONS_USED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xa9

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NO_SESSION:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xaa

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ELEMENT_NOT_FOUND:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xab

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_NOT_A_DICTIONARY:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xac

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_WAIT_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xad

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_BAD_SESSION_OPTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xae

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_CONNECTION_REJECTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xaf

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_PRIMARY_OWNER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb0

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_IN_QUEUE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb1

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_EXISTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb2

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_REQUEST_NAME_REPLY_ALREADY_OWNER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb3

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_RELEASE_NAME_REPLY_RELEASED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb4

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_RELEASE_NAME_REPLY_NON_EXISTENT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb5

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_RELEASE_NAME_REPLY_NOT_OWNER:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb6

    sget-object v2, Lorg/alljoyn/bus/Status;->DBUS_START_REPLY_ALREADY_RUNNING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb7

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_BINDSESSIONPORT_REPLY_ALREADY_EXISTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb8

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_BINDSESSIONPORT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xb9

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_NO_SESSION:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xba

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_UNREACHABLE:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xbb

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_CONNECT_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xbc

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_REJECTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xbd

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_BAD_SESSION_OPTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xbe

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xbf

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_LEAVESESSION_REPLY_NO_SESSION:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc0

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_LEAVESESSION_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc1

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_ADVERTISENAME_REPLY_ALREADY_ADVERTISING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc2

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_ADVERTISENAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc3

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_CANCELADVERTISENAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc4

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_FINDADVERTISEDNAME_REPLY_ALREADY_DISCOVERING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc5

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_FINDADVERTISEDNAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc6

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_CANCELFINDADVERTISEDNAME_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc7

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_UNEXPECTED_DISPOSITION:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc8

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_INTERFACE_ACTIVATED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xc9

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_UNBINDSESSIONPORT_REPLY_BAD_PORT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xca

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_UNBINDSESSIONPORT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xcb

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_BINDSESSIONPORT_REPLY_INVALID_OPTS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xcc

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_JOINSESSION_REPLY_ALREADY_JOINED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xcd

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_SELF_CONNECT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xce

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_SECURITY_NOT_ENABLED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xcf

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_LISTENER_ALREADY_SET:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd0

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_PEER_AUTH_VERSION_MISMATCH:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd1

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_SETLINKTIMEOUT_REPLY_NOT_SUPPORTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd2

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_SETLINKTIMEOUT_REPLY_NO_DEST_SUPPORT:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd3

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_SETLINKTIMEOUT_REPLY_FAILED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd4

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_ACCESS_PERMISSION_WARNING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd5

    sget-object v2, Lorg/alljoyn/bus/Status;->ALLJOYN_ACCESS_PERMISSION_ERROR:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd6

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_DESTINATION_NOT_AUTHENTICATED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd7

    sget-object v2, Lorg/alljoyn/bus/Status;->BUS_ENDPOINT_REDIRECTED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd8

    sget-object v2, Lorg/alljoyn/bus/Status;->BAD_ANNOTATION:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xd9

    sget-object v2, Lorg/alljoyn/bus/Status;->INVALID_CONNECT_ARGS:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xda

    sget-object v2, Lorg/alljoyn/bus/Status;->ALREADY_FINDING:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xdb

    sget-object v2, Lorg/alljoyn/bus/Status;->CANCELLED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    const/16 v1, 0xdc

    sget-object v2, Lorg/alljoyn/bus/Status;->ALREADY_REGISTERED:Lorg/alljoyn/bus/Status;

    aput-object v2, v0, v1

    sput-object v0, Lorg/alljoyn/bus/Status;->$VALUES:[Lorg/alljoyn/bus/Status;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lorg/alljoyn/bus/Status;->errorCode:I

    return-void
.end method

.method private static create(I)Lorg/alljoyn/bus/Status;
    .locals 5

    invoke-static {}, Lorg/alljoyn/bus/Status;->values()[Lorg/alljoyn/bus/Status;

    move-result-object v2

    array-length v3, v2

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v0, v2, v1

    invoke-virtual {v0}, Lorg/alljoyn/bus/Status;->getErrorCode()I

    move-result v4

    if-ne v4, p0, :cond_0

    :goto_1
    return-object v0

    :cond_0
    add-int/lit8 v0, v1, 0x1

    move v1, v0

    goto :goto_0

    :cond_1
    sget-object v0, Lorg/alljoyn/bus/Status;->NONE:Lorg/alljoyn/bus/Status;

    goto :goto_1
.end method

.method public static valueOf(Ljava/lang/String;)Lorg/alljoyn/bus/Status;
    .locals 1

    const-class v0, Lorg/alljoyn/bus/Status;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object v0

    check-cast v0, Lorg/alljoyn/bus/Status;

    return-object v0
.end method

.method public static final values()[Lorg/alljoyn/bus/Status;
    .locals 1

    sget-object v0, Lorg/alljoyn/bus/Status;->$VALUES:[Lorg/alljoyn/bus/Status;

    invoke-virtual {v0}, [Lorg/alljoyn/bus/Status;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lorg/alljoyn/bus/Status;

    return-object v0
.end method


# virtual methods
.method public getErrorCode()I
    .locals 1

    iget v0, p0, Lorg/alljoyn/bus/Status;->errorCode:I

    return v0
.end method
