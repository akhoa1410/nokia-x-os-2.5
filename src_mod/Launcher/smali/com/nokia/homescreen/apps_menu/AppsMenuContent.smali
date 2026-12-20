.class public Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "AppsMenuContent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;,
        Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;
    }
.end annotation


# static fields
.field public static final APP_BROWSER:Landroid/content/ComponentName;

.field public static final APP_CALCULATOR:Landroid/content/ComponentName;

.field public static final APP_CALENDAR:Landroid/content/ComponentName;

.field public static final APP_CAMERA:Landroid/content/ComponentName;

.field public static final APP_CARE:Landroid/content/ComponentName;

.field public static final APP_CLOCK:Landroid/content/ComponentName;

.field public static final APP_CONTACTS:Landroid/content/ComponentName;

.field public static final APP_DOWNLOADS:Landroid/content/ComponentName;

.field public static final APP_DRIVE:Landroid/content/ComponentName;

.field public static final APP_EMAIL:Landroid/content/ComponentName;

.field public static final APP_FM_RADIO:Landroid/content/ComponentName;

.field public static final APP_GALLERY:Landroid/content/ComponentName;

.field public static final APP_MAPS:Landroid/content/ComponentName;

.field public static final APP_MEMLOG:Landroid/content/ComponentName;

.field public static final APP_MESSAGING:Landroid/content/ComponentName;

.field public static final APP_MIX_RADIO:Landroid/content/ComponentName;

.field public static final APP_MOBILE_BROADCASTS:Landroid/content/ComponentName;

.field public static final APP_MUSIC:Landroid/content/ComponentName;

.field public static final APP_NOKIA_MUSIC:Landroid/content/ComponentName;

.field public static final APP_ONEDRIVE:Landroid/content/ComponentName;

.field public static final APP_ONENOTE:Landroid/content/ComponentName;

.field public static final APP_OUTLOOK:Landroid/content/ComponentName;

.field public static final APP_PHONE:Landroid/content/ComponentName;

.field public static final APP_SETTINGS:Landroid/content/ComponentName;

.field public static final APP_SIM2_TOOLKIT:Landroid/content/ComponentName;

.field public static final APP_SIM_TOOLKIT:Landroid/content/ComponentName;

.field public static final APP_SKYPE:Landroid/content/ComponentName;

.field public static final APP_STORE:Landroid/content/ComponentName;

.field private static final BLACKLISTED_WIDGETS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field

.field private static final COLUMNS_ALL:[Ljava/lang/String;

.field private static final COLUMNS_ALPHABET:[Ljava/lang/String;

.field private static final COLUMNS_BRIEF:[Ljava/lang/String;

.field public static final CONTACTS_WIDGET:Landroid/content/ComponentName;

.field private static final CORE_APP_COLORS:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/content/ComponentName;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public static final EMAIL_WIDGET:Landroid/content/ComponentName;

.field private static final HIDDEN_PACKAGES:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final ICONS_NORMAL:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap",
            "<",
            "Landroid/content/ComponentName;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private static final NOT_REMOVED_APPS:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/content/ComponentName;",
            ">;"
        }
    .end annotation
.end field

.field private static mInstance:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;


# instance fields
.field private final COLUMNS_POSITION:[Ljava/lang/String;

.field private final VALIDATE_PROJECTION:[Ljava/lang/String;

.field private final VALIDATE_WIDGET_PROJECTION:[Ljava/lang/String;

.field private homeBootState:I

.field private final mContext:Landroid/content/Context;

.field private final mHandler:Landroid/os/Handler;

.field private final mLocalValidationReceiver:Landroid/content/BroadcastReceiver;

.field private final mValidateFullRunnable:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    .prologue
    const/4 v7, 0x4

    const/4 v3, 0x3

    const/4 v6, 0x2

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 117
    const/16 v0, 0x16

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v4

    const-string v1, "type"

    aput-object v1, v0, v5

    const-string v1, "source"

    aput-object v1, v0, v6

    const-string v1, "name"

    aput-object v1, v0, v3

    const-string v1, "activity"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "parent"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "row"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "pos_x"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "pos_y"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "w"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "h"

    aput-object v2, v0, v1

    const/16 v1, 0xb

    const-string v2, "widget"

    aput-object v2, v0, v1

    const/16 v1, 0xc

    const-string v2, "system_app"

    aput-object v2, v0, v1

    const/16 v1, 0xd

    const-string v2, "color"

    aput-object v2, v0, v1

    const/16 v1, 0xe

    const-string v2, "badge"

    aput-object v2, v0, v1

    const/16 v1, 0xf

    const-string v2, "uri"

    aput-object v2, v0, v1

    const/16 v1, 0x10

    const-string v2, "icon_bitmap"

    aput-object v2, v0, v1

    const/16 v1, 0x11

    const-string v2, "icon_package"

    aput-object v2, v0, v1

    const/16 v1, 0x12

    const-string v2, "icon_resource"

    aput-object v2, v0, v1

    const/16 v1, 0x13

    const-string v2, "tlit_name"

    aput-object v2, v0, v1

    const/16 v1, 0x14

    const-string v2, "available"

    aput-object v2, v0, v1

    const/16 v1, 0x15

    const-string v2, "overriding_name"

    aput-object v2, v0, v1

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    .line 142
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v0, v4

    const-string v1, "type"

    aput-object v1, v0, v5

    const-string v1, "source"

    aput-object v1, v0, v6

    const-string v1, "name"

    aput-object v1, v0, v3

    const-string v1, "activity"

    aput-object v1, v0, v7

    const/4 v1, 0x5

    const-string v2, "badge"

    aput-object v2, v0, v1

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_BRIEF:[Ljava/lang/String;

    .line 151
    new-array v0, v6, [Ljava/lang/String;

    const-string v1, "MIN(_id) AS _id"

    aput-object v1, v0, v4

    const-string v1, "UPPER(SUBSTR(tlit_name, 1, 1)) AS alphabet"

    aput-object v1, v0, v5

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALPHABET:[Ljava/lang/String;

    .line 190
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.opera.browser.nokia"

    const-string v2, "com.opera.Opera"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_BROWSER:Landroid/content/ComponentName;

    .line 192
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.calculator2"

    const-string v2, "com.android.calculator2.Calculator"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CALCULATOR:Landroid/content/ComponentName;

    .line 194
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.calendar"

    const-string v2, "com.android.calendar.AllInOneActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CALENDAR:Landroid/content/ComponentName;

    .line 196
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.gallery3d"

    const-string v2, "com.android.camera.CameraLauncher"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CAMERA:Landroid/content/ComponentName;

    .line 198
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.nokia.alarmclock"

    const-string v2, "com.nokia.alarmclock.NokiaClock"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CLOCK:Landroid/content/ComponentName;

    .line 200
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.contacts"

    const-string v2, "com.android.contacts.activities.PeopleActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CONTACTS:Landroid/content/ComponentName;

    .line 202
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.providers.downloads.ui"

    const-string v2, "com.android.providers.downloads.ui.DownloadList"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_DOWNLOADS:Landroid/content/ComponentName;

    .line 204
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.here.app.maps"

    const-string v2, "unknown"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_DRIVE:Landroid/content/ComponentName;

    .line 206
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.email"

    const-string v2, "com.android.email.activity.Welcome"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_EMAIL:Landroid/content/ComponentName;

    .line 208
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.caf.fmradio"

    const-string v2, "com.caf.fmradio.FMRadio"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_FM_RADIO:Landroid/content/ComponentName;

    .line 210
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.gallery3d"

    const-string v2, "com.android.gallery3d.app.Gallery"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_GALLERY:Landroid/content/ComponentName;

    .line 212
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.here.app.maps"

    const-string v2, "com.nokia.app.maps.activities.OneAppLauncherAlias"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MAPS:Landroid/content/ComponentName;

    .line 214
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.nokia.tool.autostats"

    const-string v2, "com.nokia.tool.autostats.AutostatActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MEMLOG:Landroid/content/ComponentName;

    .line 216
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.mms"

    const-string v2, "com.android.mms.ui.ConversationList"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MESSAGING:Landroid/content/ComponentName;

    .line 218
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.nokia.app.mixradio.client"

    const-string v2, "nokia.music.client.droid.SplashScreen"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MIX_RADIO:Landroid/content/ComponentName;

    .line 220
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.cellbroadcastreceiver"

    const-string v2, "com.android.cellbroadcastreceiver.CellBroadcastListActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MOBILE_BROADCASTS:Landroid/content/ComponentName;

    .line 222
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.music"

    const-string v2, "com.android.music.MusicBrowserActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MUSIC:Landroid/content/ComponentName;

    .line 224
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.nokia.music.client"

    const-string v2, "unknown"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_NOKIA_MUSIC:Landroid/content/ComponentName;

    .line 226
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.dialer"

    const-string v2, "com.android.dialer.DialtactsActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    .line 228
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.settings"

    const-string v2, "com.android.settings.Settings"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SETTINGS:Landroid/content/ComponentName;

    .line 230
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.stk"

    const-string v2, "com.android.stk.StkLauncherActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SIM_TOOLKIT:Landroid/content/ComponentName;

    .line 232
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.stk"

    const-string v2, "com.android.stk.StkLauncherActivity2"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SIM2_TOOLKIT:Landroid/content/ComponentName;

    .line 234
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.nokia.nstore"

    const-string v2, "com.nokia.nstore.HomeListActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_STORE:Landroid/content/ComponentName;

    .line 236
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.skype.raider"

    const-string v2, "com.skype.raider.Main"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SKYPE:Landroid/content/ComponentName;

    .line 238
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.outlook.Z7"

    const-string v2, "com.seven.Z7.app.email.EmailFront"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_OUTLOOK:Landroid/content/ComponentName;

    .line 240
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.microsoft.skydrive"

    const-string v2, "com.microsoft.skydrive.MainActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_ONEDRIVE:Landroid/content/ComponentName;

    .line 242
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.nokia.care"

    const-string v2, "com.nokia.care.Care"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CARE:Landroid/content/ComponentName;

    .line 244
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.microsoft.office.onenote"

    const-string v2, "com.microsoft.office.onenote.ui.ONMSplashActivity"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_ONENOTE:Landroid/content/ComponentName;

    .line 247
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.contacts"

    const-string v2, "com.android.contacts.socialwidget.SocialWidgetProvider"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->CONTACTS_WIDGET:Landroid/content/ComponentName;

    .line 249
    new-instance v0, Landroid/content/ComponentName;

    const-string v1, "com.android.email"

    const-string v2, "com.android.email.provider.WidgetProvider"

    invoke-direct {v0, v1, v2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->EMAIL_WIDGET:Landroid/content/ComponentName;

    .line 273
    new-instance v0, Ljava/util/ArrayList;

    const/16 v1, 0x11

    new-array v1, v1, [Ljava/lang/String;

    const-string v2, "com.nokia.homescreen"

    aput-object v2, v1, v4

    const-string v2, "com.android.quicksearchbox"

    aput-object v2, v1, v5

    const-string v2, "com.nokia.fieldtestdisplay"

    aput-object v2, v1, v6

    const-string v2, "com.qualcomm.sensors.qsensortest"

    aput-object v2, v1, v3

    const-string v2, "com.qualcomm.location.qvtester"

    aput-object v2, v1, v7

    const/4 v2, 0x5

    const-string v3, "com.android.MultiplePdpTest"

    aput-object v3, v1, v2

    const/4 v2, 0x6

    const-string v3, "com.qualcomm.qlogcat"

    aput-object v3, v1, v2

    const/4 v2, 0x7

    const-string v3, "com.quicinc.cne.settings"

    aput-object v3, v1, v2

    const/16 v2, 0x8

    const-string v3, "com.qualcomm.embmstest"

    aput-object v3, v1, v2

    const/16 v2, 0x9

    const-string v3, "com.qualcomm.msapu"

    aput-object v3, v1, v2

    const/16 v2, 0xa

    const-string v3, "com.qualcomm.qct.dlt"

    aput-object v3, v1, v2

    const/16 v2, 0xb

    const-string v3, "com.example.wlan_engine_test"

    aput-object v3, v1, v2

    const/16 v2, 0xc

    const-string v3, "com.example.bt_dut_test_ui"

    aput-object v3, v1, v2

    const/16 v2, 0xd

    const-string v3, "org.codeaurora.bluetooth.bttestapp"

    aput-object v3, v1, v2

    const/16 v2, 0xe

    const-string v3, "com.nokia.dac.dactest"

    aput-object v3, v1, v2

    const/16 v2, 0xf

    const-string v3, "com.nokia.autosmsconfig"

    aput-object v3, v1, v2

    const/16 v2, 0x10

    const-string v3, "com.nokia.pushnotifications.service"

    aput-object v3, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    .line 284
    new-instance v0, Ljava/util/ArrayList;

    new-array v1, v6, [Landroid/content/ComponentName;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SIM_TOOLKIT:Landroid/content/ComponentName;

    aput-object v2, v1, v4

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SIM2_TOOLKIT:Landroid/content/ComponentName;

    aput-object v2, v1, v5

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->NOT_REMOVED_APPS:Ljava/util/ArrayList;

    .line 289
    new-instance v0, Ljava/util/ArrayList;

    new-array v1, v6, [Landroid/content/ComponentName;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->CONTACTS_WIDGET:Landroid/content/ComponentName;

    aput-object v2, v1, v4

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->EMAIL_WIDGET:Landroid/content/ComponentName;

    aput-object v2, v1, v5

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->BLACKLISTED_WIDGETS:Ljava/util/ArrayList;

    .line 297
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    .line 298
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_BROWSER:Landroid/content/ComponentName;

    const v2, 0x7f020032

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CALCULATOR:Landroid/content/ComponentName;

    const v2, 0x7f02001e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 300
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CALENDAR:Landroid/content/ComponentName;

    const v2, 0x7f02001f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 301
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CAMERA:Landroid/content/ComponentName;

    const v2, 0x7f020020

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 302
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CLOCK:Landroid/content/ComponentName;

    const v2, 0x7f020022

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 303
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CONTACTS:Landroid/content/ComponentName;

    const v2, 0x7f020023

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 304
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_DOWNLOADS:Landroid/content/ComponentName;

    const v2, 0x7f020025

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 305
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_DRIVE:Landroid/content/ComponentName;

    const v2, 0x7f020026

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 306
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_EMAIL:Landroid/content/ComponentName;

    const v2, 0x7f020027

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 307
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_FM_RADIO:Landroid/content/ComponentName;

    const v2, 0x7f020029

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 308
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_GALLERY:Landroid/content/ComponentName;

    const v2, 0x7f02002a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 309
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_ONEDRIVE:Landroid/content/ComponentName;

    const v2, 0x7f020030

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 310
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_ONENOTE:Landroid/content/ComponentName;

    const v2, 0x7f020031

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 311
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_OUTLOOK:Landroid/content/ComponentName;

    const v2, 0x7f020033

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 312
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MAPS:Landroid/content/ComponentName;

    const v2, 0x7f02002c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 313
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MESSAGING:Landroid/content/ComponentName;

    const v2, 0x7f02002d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 314
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MIX_RADIO:Landroid/content/ComponentName;

    const v2, 0x7f02002e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 315
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_MUSIC:Landroid/content/ComponentName;

    const v2, 0x7f02002f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 316
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_STORE:Landroid/content/ComponentName;

    const v2, 0x7f02003a

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 317
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    const v2, 0x7f020034

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 318
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SETTINGS:Landroid/content/ComponentName;

    const v2, 0x7f020035

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 319
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SKYPE:Landroid/content/ComponentName;

    const v2, 0x7f020036

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 320
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_CARE:Landroid/content/ComponentName;

    const v2, 0x7f020021

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 322
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->CORE_APP_COLORS:Ljava/util/HashMap;

    .line 323
    return-void
.end method

.method private constructor <init>(Landroid/content/Context;)V
    .locals 10
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v9, 0x4

    const/4 v8, 0x3

    const/4 v7, 0x2

    const/4 v6, 0x1

    const/4 v5, 0x0

    .line 360
    const-string v2, "launcher_menu.db"

    const/4 v3, 0x0

    const/16 v4, 0x10

    invoke-direct {p0, p1, v2, v3, v4}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 156
    new-array v2, v8, [Ljava/lang/String;

    const-string v3, "_id"

    aput-object v3, v2, v5

    const-string v3, "source"

    aput-object v3, v2, v6

    const-string v3, "activity"

    aput-object v3, v2, v7

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_PROJECTION:[Ljava/lang/String;

    .line 162
    const/4 v2, 0x6

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "_id"

    aput-object v3, v2, v5

    const-string v3, "pos_x"

    aput-object v3, v2, v6

    const-string v3, "pos_y"

    aput-object v3, v2, v7

    const-string v3, "source"

    aput-object v3, v2, v8

    const-string v3, "activity"

    aput-object v3, v2, v9

    const/4 v3, 0x5

    const-string v4, "widget"

    aput-object v4, v2, v3

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_WIDGET_PROJECTION:[Ljava/lang/String;

    .line 171
    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "row"

    aput-object v3, v2, v5

    const-string v3, "pos_x"

    aput-object v3, v2, v6

    const-string v3, "pos_y"

    aput-object v3, v2, v7

    const-string v3, "h"

    aput-object v3, v2, v8

    const-string v3, "w"

    aput-object v3, v2, v9

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_POSITION:[Ljava/lang/String;

    .line 328
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mHandler:Landroid/os/Handler;

    .line 357
    iput v5, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->homeBootState:I

    .line 2472
    new-instance v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$1;

    invoke-direct {v2, p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$1;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mValidateFullRunnable:Ljava/lang/Runnable;

    .line 361
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    .line 362
    new-instance v2, Lcom/nokia/homescreen/receivers/Receiver;

    invoke-direct {v2}, Lcom/nokia/homescreen/receivers/Receiver;-><init>()V

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mLocalValidationReceiver:Landroid/content/BroadcastReceiver;

    .line 363
    new-instance v0, Landroid/content/IntentFilter;

    const-string v2, "com.nokia.homescreen.FULL_VALIDATION"

    invoke-direct {v0, v2}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 364
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v2, "com.nokia.homescreen.intent.REINIT"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 365
    const-string v2, "com.nokia.homescreen.intent.PENDING_WIDGET_INSTALL"

    invoke-virtual {v0, v2}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 366
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v2}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v2

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mLocalValidationReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v2, v3, v0}, Landroid/support/v4/content/LocalBroadcastManager;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)V

    .line 367
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->checkCustomizationCompleted()V

    .line 368
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->requestFullValidationDelayed()V

    .line 370
    const-string v2, "AppsMenuContent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "AppsMenuContent("

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->homeBootState:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ")"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 372
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    const-string v3, "phone_msim"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/telephony/MSimTelephonyManager;

    .line 373
    .local v1, "mMSimManager":Landroid/telephony/MSimTelephonyManager;
    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/telephony/MSimTelephonyManager;->isMultiSimEnabled()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 374
    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SIM_TOOLKIT:Landroid/content/ComponentName;

    const v4, 0x7f020037

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 375
    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SIM2_TOOLKIT:Landroid/content/ComponentName;

    const v4, 0x7f020038

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 379
    :goto_0
    return-void

    .line 377
    :cond_0
    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_SIM_TOOLKIT:Landroid/content/ComponentName;

    const v4, 0x7f020039

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .prologue
    .line 58
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->requestFullValidation()V

    return-void
.end method

.method private addDeeplinkItem(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2200
    const/4 v0, 0x1

    invoke-virtual {p2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->validateInstance()Z

    move-result v1

    if-ne v0, v1, :cond_0

    .line 2202
    invoke-virtual {p0, p2, v2, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZI)V

    .line 2206
    :goto_0
    return-void

    .line 2204
    :cond_0
    const-string v0, "AppsMenuContent"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Can\'t add deeplink: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private addPermanentAppsToList(Ljava/util/ArrayList;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;)V"
        }
    .end annotation

    .prologue
    .local p1, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v8, -0x1

    .line 2015
    sget-object v6, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->NOT_REMOVED_APPS:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_3

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/ComponentName;

    .line 2016
    .local v2, "comp":Landroid/content/ComponentName;
    const/4 v0, 0x1

    .line 2019
    .local v0, "add":Z
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    .local v4, "i$":Ljava/util/Iterator;
    :cond_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_2

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 2020
    .local v5, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v6

    iget-object v7, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 2023
    const/4 v0, 0x0

    .line 2028
    .end local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_2
    const/4 v6, 0x1

    if-ne v6, v0, :cond_0

    .line 2029
    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {p0, v6, v7}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getApplicationLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2030
    .local v1, "appName":Ljava/lang/String;
    new-instance v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v5, v6, v1, v7}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2031
    .restart local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const/4 v6, 0x0

    iput-boolean v6, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 2032
    iput v8, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 2033
    iput v8, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 2034
    iget-object v6, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v6}, Lcom/nokia/homescreen/utils/Utils;->getDefaultBackgroundColor(Landroid/content/Context;)I

    move-result v6

    iput v6, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 2035
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 2038
    .end local v0    # "add":Z
    .end local v1    # "appName":Ljava/lang/String;
    .end local v2    # "comp":Landroid/content/ComponentName;
    .end local v4    # "i$":Ljava/util/Iterator;
    .end local v5    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_3
    return-void
.end method

.method private addVariantDeeplinks(Ljava/util/ArrayList;)Z
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;)Z"
        }
    .end annotation

    .prologue
    .line 1944
    const/4 v1, 0x1

    .line 1946
    :try_start_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->deleteDeeplinks()V

    .line 1947
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1948
    const/4 v3, 0x3

    iget v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v3, v4, :cond_0

    instance-of v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    if-eqz v3, :cond_0

    .line 1950
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    invoke-direct {p0, v3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addDeeplinkItem(Landroid/content/Context;Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 1953
    :catch_0
    move-exception v0

    .line 1954
    const-string v1, "AppsMenuContent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while adding deeplinks: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1955
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1956
    const/4 v0, 0x0

    .line 1959
    :goto_1
    return v0

    :cond_1
    move v0, v1

    .line 1957
    goto :goto_1
.end method

.method private addVariantFolderContent(Ljava/util/ArrayList;ILjava/lang/String;)V
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;I",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .prologue
    const/4 v5, -0x1

    .line 1997
    if-eq v5, p2, :cond_2

    .line 1998
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1999
    const/4 v2, 0x1

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v2, v3, :cond_0

    .line 2000
    iget-object v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {p3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2001
    iget-object v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {p0, v2, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getItemId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    .line 2002
    if-eq v5, v2, :cond_1

    .line 2004
    const/4 v0, 0x0

    invoke-virtual {p0, p2, v2, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addToFolder(IIZ)V

    goto :goto_0

    .line 2006
    :cond_1
    const-string v2, "AppsMenuContent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t add item to folder"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 2012
    :cond_2
    return-void
.end method

.method private addVariantFolders(Ljava/util/ArrayList;)Z
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 1965
    .line 1968
    :try_start_0
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->deleteFolders()V

    move v3, v2

    .line 1969
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v3, v0, :cond_1

    .line 1970
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1971
    const/4 v4, 0x5

    iget v5, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v4, v5, :cond_0

    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    if-eqz v4, :cond_0

    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_0

    .line 1973
    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {p0, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->createFolder(Ljava/lang/String;)J

    move-result-wide v4

    long-to-int v4, v4

    .line 1974
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v5

    .line 1975
    new-instance v6, Landroid/content/ContentValues;

    invoke-direct {v6}, Landroid/content/ContentValues;-><init>()V

    .line 1976
    invoke-direct {p0, v6, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionAndSize(Landroid/content/ContentValues;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 1977
    monitor-enter p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 1978
    :try_start_1
    const-string v7, "content"

    const-string v8, "_id =? "

    const/4 v9, 0x1

    new-array v9, v9, [Ljava/lang/String;

    const/4 v10, 0x0

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v11

    aput-object v11, v9, v10

    invoke-virtual {v5, v7, v6, v8, v9}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1980
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1982
    :try_start_2
    iget-object v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-direct {p0, p1, v4, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addVariantFolderContent(Ljava/util/ArrayList;ILjava/lang/String;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    .line 1969
    :cond_0
    add-int/lit8 v0, v3, 0x1

    move v3, v0

    goto :goto_0

    .line 1980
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

    .line 1985
    :catch_0
    move-exception v0

    .line 1986
    const-string v1, "AppsMenuContent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error while adding folders: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1988
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    move v0, v2

    .line 1991
    :goto_1
    return v0

    :cond_1
    move v0, v1

    .line 1989
    goto :goto_1
.end method

.method private addVariantWidgets(Ljava/util/ArrayList;)I
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;)I"
        }
    .end annotation

    .prologue
    .line 1840
    .local p1, "homeContent":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v2, 0x0

    .line 1842
    .local v2, "updateCount":I
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v0, v3, :cond_1

    .line 1843
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1844
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    iget-object v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 1847
    add-int/lit8 v2, v2, 0x1

    .line 1842
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1851
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_1
    if-lez v2, :cond_2

    .line 1853
    invoke-static {}, Lcom/nokia/homescreen/widgets/WidgetsManager;->installPendingWidget()V

    .line 1861
    :goto_1
    return v2

    .line 1856
    :cond_2
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->customizationComplete(Landroid/content/Context;)V

    .line 1857
    const/4 v3, 0x4

    iput v3, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->homeBootState:I

    .line 1858
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->requestFullValidation()V

    goto :goto_1
.end method

.method private canInstallWidget(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)Landroid/appwidget/AppWidgetProviderInfo;
    .locals 7

    .prologue
    const/4 v2, 0x0

    const/4 v4, 0x1

    .line 2373
    .line 2374
    const/4 v1, 0x0

    .line 2376
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 2379
    :cond_0
    :try_start_0
    const-string v0, "source"

    invoke-static {p1, v0}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2380
    const-string v3, "activity"

    invoke-static {p1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2381
    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {v3, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result v0

    if-eqz v0, :cond_3

    move v3, v2

    .line 2391
    :goto_0
    if-ne v4, v3, :cond_6

    .line 2392
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->BLACKLISTED_WIDGETS:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_1
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/ComponentName;

    .line 2393
    invoke-virtual {v0}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-virtual {v0}, Landroid/content/ComponentName;->getClassName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2395
    const-string v0, "AppsMenuContent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Widget install skipped, blacklisted: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move v0, v2

    .line 2402
    :goto_1
    if-ne v4, v0, :cond_5

    .line 2403
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {p2, p3, v0}, Lcom/nokia/homescreen/widgets/WidgetsManager;->findProvider(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v0

    .line 2404
    if-nez v0, :cond_2

    .line 2405
    const-string v1, "AppsMenuContent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Widget install skipped, no provider:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2409
    :cond_2
    :goto_2
    return-object v0

    .line 2385
    :catch_0
    move-exception v0

    .line 2386
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 2388
    :cond_3
    invoke-interface {p1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v0

    if-nez v0, :cond_0

    :cond_4
    move v3, v4

    goto :goto_0

    :cond_5
    move-object v0, v1

    goto :goto_2

    :cond_6
    move v0, v3

    goto :goto_1
.end method

.method private checkCustomizationCompleted()V
    .locals 3

    .prologue
    .line 2441
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetHomeCustomizationState(Landroid/content/Context;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->homeBootState:I

    .line 2442
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->homeBootState:I

    sparse-switch v0, :sswitch_data_0

    .line 2449
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetHomeCustomizationFailCount(Landroid/content/Context;)I

    move-result v0

    .line 2450
    const/4 v1, 0x2

    if-le v1, v0, :cond_0

    .line 2451
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    add-int/lit8 v0, v0, 0x1

    invoke-static {v1, v0}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetHomeCustomizationFailCount(Landroid/content/Context;I)V

    .line 2452
    const-string v0, "AppsMenuContent"

    const-string v1, "Reinitializing homescreen..."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2453
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v0

    new-instance v1, Landroid/content/Intent;

    const-string v2, "com.nokia.homescreen.intent.REINIT"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 2456
    :cond_0
    :sswitch_0
    return-void

    .line 2442
    nop

    :sswitch_data_0
    .sparse-switch
        0x0 -> :sswitch_0
        0x4 -> :sswitch_0
    .end sparse-switch
.end method

.method private closeNonExistingDatabase()Z
    .locals 2

    .prologue
    .line 2540
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->dbExists()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2544
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    .line 2545
    const-string v0, "AppsMenuContent"

    const-string v1, "Database does not exist => closed"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2546
    const/4 v0, 0x1

    .line 2548
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private convertUXType(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 4
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 567
    const-string v0, "UPDATE content SET system_app = 0 WHERE system_app = 1"

    .line 569
    .local v0, "sqlConvertCoreApps":Ljava/lang/String;
    const-string v2, "UPDATE content SET system_app = 0 WHERE system_app = 1"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 572
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "UPDATE content SET system_app = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const/4 v3, 0x3

    invoke-static {v3}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " WHERE "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "system_app"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " = 2"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 576
    .local v1, "sqlConvertPreInstalledApps":Ljava/lang/String;
    invoke-virtual {p1, v1}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 577
    return-void
.end method

.method private deleteDeeplinks()V
    .locals 4

    .prologue
    .line 954
    monitor-enter p0

    .line 955
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 956
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    const-string v2, "type = 3"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 957
    monitor-exit p0

    .line 958
    return-void

    .line 957
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method private deleteOrInvalidateWidget(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 6
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "widgetId"    # I
    .param p3, "itemID"    # I

    .prologue
    const/4 v5, 0x0

    const/4 v4, -0x1

    const/4 v3, 0x1

    .line 1501
    invoke-static {p2}, Lcom/nokia/homescreen/widgets/WidgetsManager;->removeWidget(I)Z

    move-result v1

    if-ne v3, v1, :cond_0

    .line 1503
    const-string v1, "content"

    const-string v2, "_id =? "

    new-array v3, v3, [Ljava/lang/String;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {p1, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1515
    :goto_0
    return-void

    .line 1509
    :cond_0
    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    .line 1510
    .local v0, "cv":Landroid/content/ContentValues;
    const-string v1, "pos_x"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1511
    const-string v1, "pos_y"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1512
    const-string v1, "content"

    const-string v2, "_id =? "

    new-array v3, v3, [Ljava/lang/String;

    invoke-static {p3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v3, v5

    invoke-virtual {p1, v1, v0, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    goto :goto_0
.end method

.method public static findActivitiesForPackage(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "packageName"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List",
            "<",
            "Landroid/content/pm/ResolveInfo;",
            ">;"
        }
    .end annotation

    .prologue
    .line 511
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    .line 513
    .local v2, "packageManager":Landroid/content/pm/PackageManager;
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    const/4 v4, 0x0

    invoke-direct {v1, v3, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 514
    .local v1, "mainIntent":Landroid/content/Intent;
    const-string v3, "android.intent.category.LAUNCHER"

    invoke-virtual {v1, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    .line 515
    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 517
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/content/pm/PackageManager;->queryIntentActivities(Landroid/content/Intent;I)Ljava/util/List;

    move-result-object v0

    .line 518
    .local v0, "apps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    if-eqz v0, :cond_0

    .end local v0    # "apps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :goto_0
    return-object v0

    .restart local v0    # "apps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_0
    new-instance v0, Ljava/util/ArrayList;

    .end local v0    # "apps":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    goto :goto_0
.end method

.method private findApplConfiguration(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .locals 4
    .param p1, "source"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;)",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;"
        }
    .end annotation

    .prologue
    .local p3, "appListOrder":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v3, 0x1

    .line 1818
    const/4 v0, 0x0

    .local v0, "i":I
    :goto_0
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 1819
    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 1820
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iget v2, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v2, v3, :cond_0

    iget-object v2, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-ne v3, v2, :cond_0

    iget-object v2, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v2, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-ne v3, v2, :cond_0

    .line 1826
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :goto_1
    return-object v1

    .line 1818
    .restart local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1826
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_1
    const/4 v1, 0x0

    goto :goto_1
.end method

.method public static getAppIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;

    .prologue
    .line 2289
    invoke-static {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getMetaIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 2291
    .local v2, "img":Landroid/graphics/drawable/Drawable;
    if-nez v2, :cond_0

    .line 2292
    :try_start_0
    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {v0, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2293
    .local v0, "component":Landroid/content/ComponentName;
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 2299
    .end local v0    # "component":Landroid/content/ComponentName;
    :cond_0
    :goto_0
    invoke-static {v2}, Landroid/app/IconMetaData;->getIcon(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    .line 2300
    return-object v2

    .line 2295
    :catch_0
    move-exception v1

    .line 2296
    .local v1, "err":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method

.method private static getAppIcon(Landroid/content/Context;Ljava/util/HashMap;Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p2, "component"    # Landroid/content/ComponentName;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/HashMap",
            "<",
            "Landroid/content/ComponentName;",
            "Ljava/lang/Integer;",
            ">;",
            "Landroid/content/ComponentName;",
            ")",
            "Landroid/graphics/drawable/Drawable;"
        }
    .end annotation

    .prologue
    .line 2325
    .local p1, "map":Ljava/util/HashMap;, "Ljava/util/HashMap<Landroid/content/ComponentName;Ljava/lang/Integer;>;"
    const/4 v1, 0x0

    .line 2327
    .local v1, "img":Landroid/graphics/drawable/Drawable;
    if-eqz p2, :cond_2

    .line 2328
    :try_start_0
    invoke-virtual {p2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getMetaIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 2329
    if-nez v1, :cond_1

    .line 2330
    invoke-virtual {p1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    .line 2331
    .local v2, "res":Ljava/lang/Integer;
    if-eqz v2, :cond_0

    .line 2332
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 2334
    :cond_0
    if-nez v1, :cond_1

    .line 2335
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    invoke-virtual {v3, p2}, Landroid/content/pm/PackageManager;->getActivityIcon(Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 2339
    .end local v2    # "res":Ljava/lang/Integer;
    :cond_1
    invoke-static {v1}, Landroid/app/IconMetaData;->getIcon(Landroid/graphics/drawable/Drawable;)Landroid/graphics/drawable/Drawable;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v1

    .line 2344
    :cond_2
    :goto_0
    return-object v1

    .line 2341
    :catch_0
    move-exception v0

    .line 2342
    .local v0, "err":Landroid/content/pm/PackageManager$NameNotFoundException;
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0
.end method

.method private getAppIconBgColor(Ljava/lang/String;Ljava/lang/String;)I
    .locals 3
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;

    .prologue
    .line 2308
    const/4 v0, 0x0

    .line 2310
    .local v0, "color":I
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v2, p1}, Landroid/app/IconMetaData;->getBackgroundColor(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 2311
    if-nez v0, :cond_0

    .line 2312
    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2313
    .local v1, "component":Landroid/content/ComponentName;
    if-eqz v1, :cond_0

    .line 2315
    invoke-direct {p0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getCoreAppBgColor(Landroid/content/ComponentName;)I

    move-result v0

    .line 2318
    .end local v1    # "component":Landroid/content/ComponentName;
    :cond_0
    const/4 v2, -0x1

    if-ne v0, v2, :cond_1

    .line 2319
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/nokia/homescreen/utils/Utils;->getDefaultBackgroundColor(Landroid/content/Context;)I

    move-result v0

    .line 2321
    :cond_1
    return v0
.end method

.method public static getAppIconBitmap(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/BitmapDrawable;
    .locals 4

    .prologue
    .line 2357
    invoke-static {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    .line 2358
    const/4 v1, 0x0

    .line 2359
    instance-of v2, v0, Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_0

    .line 2360
    check-cast v0, Landroid/graphics/drawable/BitmapDrawable;

    .line 2364
    :goto_0
    return-object v0

    .line 2362
    :cond_0
    const-string v0, "AppsMenuContent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Unable to find valid bitmap for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v1

    goto :goto_0
.end method

.method public static getAppNormalIcon(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 2
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;

    .prologue
    .line 2304
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->ICONS_NORMAL:Ljava/util/HashMap;

    new-instance v1, Landroid/content/ComponentName;

    invoke-direct {v1, p1, p2}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIcon(Landroid/content/Context;Ljava/util/HashMap;Landroid/content/ComponentName;)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    return-object v0
.end method

.method private getApplicationLabel(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 6

    .prologue
    .line 2524
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    .line 2526
    const/16 v0, 0x201

    :try_start_0
    invoke-virtual {v1, p1, v0}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v0

    .line 2527
    iget-object v2, v0, Landroid/content/pm/PackageInfo;->activities:[Landroid/content/pm/ActivityInfo;

    array-length v3, v2

    const/4 v0, 0x0

    :goto_0
    if-ge v0, v3, :cond_1

    aget-object v4, v2, v0

    .line 2528
    iget-object v5, v4, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    if-eqz v5, :cond_0

    iget-object v5, v4, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-virtual {v5, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_0

    .line 2530
    invoke-virtual {v4, v1}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v0

    .line 2536
    :goto_1
    return-object v0

    .line 2527
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 2533
    :catch_0
    move-exception v0

    .line 2534
    const-string v0, "AppsMenuContent"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Activity not found: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 2536
    :cond_1
    const/4 v0, 0x0

    goto :goto_1
.end method

.method private getAppsList()Ljava/util/ArrayList;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;"
        }
    .end annotation

    .prologue
    .line 480
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    .line 481
    .local v5, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-virtual {v9}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 482
    .local v8, "pm":Landroid/content/pm/PackageManager;
    const/16 v9, 0x80

    invoke-virtual {v8, v9}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v7

    .line 484
    .local v7, "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/content/pm/ApplicationInfo;

    .line 485
    .local v0, "appInfo":Landroid/content/pm/ApplicationInfo;
    sget-object v9, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    iget-object v10, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_0

    .line 486
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    iget-object v10, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-static {v9, v10}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->findActivitiesForPackage(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v6

    .line 487
    .local v6, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v9

    if-lez v9, :cond_0

    .line 488
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .local v2, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/pm/ResolveInfo;

    .line 489
    .local v3, "info":Landroid/content/pm/ResolveInfo;
    new-instance v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v9, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v10, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    invoke-virtual {v10, v8}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v10

    iget-object v11, v3, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v11, v11, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    invoke-direct {v4, v9, v10, v11}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 493
    .local v4, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const/4 v9, 0x3

    iput v9, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 494
    iget-object v9, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v9, v0}, Lcom/nokia/homescreen/utils/Utils;->getBackgroundColor(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)I

    move-result v9

    iput v9, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 495
    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 500
    .end local v0    # "appInfo":Landroid/content/pm/ApplicationInfo;
    .end local v2    # "i$":Ljava/util/Iterator;
    .end local v3    # "info":Landroid/content/pm/ResolveInfo;
    .end local v4    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v6    # "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    :cond_1
    return-object v5
.end method

.method private getCoreAppBgColor(Landroid/content/ComponentName;)I
    .locals 4
    .param p1, "cn"    # Landroid/content/ComponentName;

    .prologue
    .line 2459
    const/4 v1, -0x1

    .line 2460
    .local v1, "iBgColor":I
    const/4 v2, 0x1

    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->CORE_APP_COLORS:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->isEmpty()Z

    move-result v3

    if-ne v2, v3, :cond_0

    .line 2461
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->CORE_APP_COLORS:Ljava/util/HashMap;

    invoke-static {v2, v3}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readCoreAppColors(Landroid/content/Context;Ljava/util/HashMap;)V

    .line 2463
    :cond_0
    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->CORE_APP_COLORS:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    .line 2465
    .local v0, "bgColor":Ljava/lang/Integer;
    if-eqz v0, :cond_1

    .line 2466
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 2469
    :cond_1
    return v1
.end method

.method private getDeeplinks(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9
    .param p1, "uri"    # Ljava/lang/String;

    .prologue
    .line 944
    monitor-enter p0

    .line 945
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 946
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    const-string v3, "uri =? "

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 949
    .local v8, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v8

    .line 950
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v8    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public static declared-synchronized getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 382
    const-class v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    monitor-enter v1

    :try_start_0
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mInstance:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    if-nez v0, :cond_0

    .line 383
    new-instance v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;-><init>(Landroid/content/Context;)V

    sput-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mInstance:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 385
    :cond_0
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mInstance:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    return-object v0

    .line 382
    :catchall_0
    move-exception v0

    monitor-exit v1

    throw v0
.end method

.method private getItemName(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 11
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "pkg"    # Ljava/lang/String;
    .param p3, "activity"    # Ljava/lang/String;

    .prologue
    const/4 v3, 0x1

    const/4 v1, 0x0

    const/4 v5, 0x0

    .line 1119
    const-string v10, "( type = 1 AND source=? AND activity=?)"

    .line 1122
    .local v10, "selection":Ljava/lang/String;
    const/4 v9, 0x0

    .line 1123
    .local v9, "scName":Ljava/lang/String;
    new-array v2, v3, [Ljava/lang/String;

    const-string v0, "name"

    aput-object v0, v2, v1

    .line 1125
    .local v2, "columns":[Ljava/lang/String;
    const/4 v0, 0x2

    new-array v4, v0, [Ljava/lang/String;

    aput-object p2, v4, v1

    aput-object p3, v4, v3

    .line 1126
    .local v4, "selectionArgs":[Ljava/lang/String;
    const-string v1, "content"

    const-string v3, "( type = 1 AND source=? AND activity=?)"

    move-object v0, p1

    move-object v6, v5

    move-object v7, v5

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 1127
    .local v8, "cursor":Landroid/database/Cursor;
    if-eqz v8, :cond_1

    .line 1128
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1129
    const-string v0, "name"

    invoke-static {v8, v0}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 1131
    :cond_0
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 1133
    :cond_1
    return-object v9
.end method

.method private static getMetaIcon(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/drawable/Drawable;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;

    .prologue
    .line 2348
    const/4 v1, 0x0

    .line 2349
    .local v1, "img":Landroid/graphics/drawable/Drawable;
    invoke-static {p0, p1}, Landroid/app/IconMetaData;->getIconResource(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 2350
    .local v0, "icon":I
    if-eqz v0, :cond_0

    .line 2351
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {v2, p1, v0, v3}, Landroid/content/pm/PackageManager;->getDrawable(Ljava/lang/String;ILandroid/content/pm/ApplicationInfo;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 2353
    :cond_0
    return-object v1
.end method

.method private getValues(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Landroid/content/ContentValues;
    .locals 5
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 680
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 681
    .local v2, "row":Landroid/content/ContentValues;
    const-string v3, "type"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 682
    const-string v3, "name"

    iget-object v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 683
    const-string v3, "tlit_name"

    iget-object v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 684
    const-string v3, "overriding_name"

    iget-object v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 685
    const-string v3, "source"

    iget-object v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    const-string v3, "activity"

    iget-object v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 687
    const-string v3, "w"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 688
    const-string v3, "h"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 689
    const-string v3, "row"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 690
    const-string v3, "pos_x"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 691
    const-string v3, "pos_y"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 692
    const-string v3, "parent"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 693
    const-string v3, "available"

    iget-boolean v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 695
    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    packed-switch v3, :pswitch_data_0

    .line 727
    :cond_0
    :goto_0
    return-object v2

    .line 697
    :pswitch_0
    const-string v3, "system_app"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 698
    const-string v3, "color"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    :pswitch_1
    move-object v1, p1

    .line 702
    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    .line 704
    .local v1, "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    const-string v3, "uri"

    iget-object v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 705
    const-string v3, "system_app"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 706
    const-string v3, "color"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 708
    iget-object v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    if-eqz v3, :cond_1

    .line 709
    iget-object v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconBmp:Landroid/graphics/Bitmap;

    invoke-static {v3}, Lcom/nokia/homescreen/utils/Utils;->bitmapToByteArray(Landroid/graphics/Bitmap;)[B

    move-result-object v0

    .line 710
    .local v0, "data":[B
    const-string v3, "icon_bitmap"

    invoke-virtual {v2, v3, v0}, Landroid/content/ContentValues;->put(Ljava/lang/String;[B)V

    goto :goto_0

    .line 712
    .end local v0    # "data":[B
    :cond_1
    iget-object v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    if-eqz v3, :cond_0

    .line 713
    const-string v3, "icon_package"

    iget-object v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    iget-object v4, v4, Landroid/content/Intent$ShortcutIconResource;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 714
    const-string v3, "icon_resource"

    iget-object v4, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->iconRes:Landroid/content/Intent$ShortcutIconResource;

    iget-object v4, v4, Landroid/content/Intent$ShortcutIconResource;->resourceName:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 719
    .end local v1    # "desc":Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;
    :pswitch_2
    const-string v3, "widget"

    iget v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0

    .line 695
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private isVariantManagerReady()Z
    .locals 3

    .prologue
    const/4 v0, 0x0

    .line 2481
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "device_provisioned"

    invoke-static {v1, v2, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    .line 2484
    :cond_0
    return v0
.end method

.method private mergePackageLists(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;",
            ">;",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;",
            ">;)Z"
        }
    .end annotation

    .prologue
    const/4 v10, -0x1

    const/4 v5, 0x1

    const/4 v4, 0x0

    .line 1532
    .line 1533
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getLastRowIndex()I

    move-result v0

    .line 1535
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    move v2, v0

    move v3, v4

    :goto_0
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;

    .line 1538
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_7

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;

    .line 1539
    iget-boolean v8, v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->valid:Z

    if-nez v8, :cond_0

    .line 1540
    iget-object v8, v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->source:Ljava/lang/String;

    iget-object v9, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->source:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    iget-object v8, v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->activity:Ljava/lang/String;

    iget-object v9, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->activity:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    .line 1541
    iput-boolean v5, v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->valid:Z

    move v1, v4

    .line 1547
    :goto_1
    if-eqz v1, :cond_6

    .line 1548
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->source:Ljava/lang/String;

    iget-object v7, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->name:Ljava/lang/String;

    iget-object v8, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->activity:Ljava/lang/String;

    invoke-direct {v1, v3, v7, v8}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1549
    const-string v3, "AppsMenuContent"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Validation: add pkg:"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v8, "/"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    iget-object v8, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v3, v7}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1550
    add-int/lit8 v2, v2, 0x1

    iput v2, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 1551
    iput v10, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 1552
    iput v10, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 1553
    iget v0, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;->color:I

    iput v0, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 1554
    invoke-virtual {p0, v1, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)J

    move v0, v2

    move v1, v5

    :goto_2
    move v2, v0

    move v3, v1

    .line 1557
    goto :goto_0

    .line 1559
    :cond_1
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_2
    :goto_3
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;

    .line 1560
    iget-boolean v1, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->valid:Z

    if-nez v1, :cond_2

    .line 1562
    sget-object v1, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->NOT_REMOVED_APPS:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v7

    move v2, v4

    :goto_4
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/ComponentName;

    .line 1563
    invoke-virtual {v1}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v1

    iget-object v8, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->source:Ljava/lang/String;

    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_5

    move v1, v5

    :goto_5
    move v2, v1

    .line 1565
    goto :goto_4

    .line 1568
    :cond_3
    if-nez v2, :cond_2

    .line 1569
    const-string v1, "AppsMenuContent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Validation: remove pkg:"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->source:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->activity:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1570
    iget v0, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;->id:I

    invoke-virtual {p0, v0, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(IZ)V

    move v3, v5

    .line 1571
    goto :goto_3

    .line 1575
    :cond_4
    return v3

    :cond_5
    move v1, v2

    goto :goto_5

    :cond_6
    move v0, v2

    move v1, v3

    goto :goto_2

    :cond_7
    move v1, v5

    goto/16 :goto_1
.end method

.method private readyToValidate()Z
    .locals 3

    .prologue
    .line 2413
    const/4 v0, 0x4

    iget v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->homeBootState:I

    if-ne v0, v1, :cond_0

    .line 2414
    const-string v0, "sys.boot_completed"

    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2415
    const-string v1, "sys.shutdown.requested"

    invoke-static {v1}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2417
    const-string v2, "1"

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, ""

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2419
    const/4 v0, 0x1

    .line 2423
    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method private requestFullValidation()V
    .locals 2

    .prologue
    .line 2436
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.homescreen.FULL_VALIDATION"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2437
    .local v0, "intent":Landroid/content/Intent;
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 2438
    return-void
.end method

.method private setPositionAndSize(Landroid/content/ContentValues;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 3
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "data"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v2, -0x1

    .line 2042
    const-string v0, "h"

    iget v1, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2043
    const-string v0, "w"

    iget v1, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2046
    iget v0, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    if-ne v2, v0, :cond_0

    .line 2048
    const-string v0, "row"

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2049
    const-string v0, "pos_x"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2050
    const-string v0, "pos_y"

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2058
    :goto_0
    return-void

    .line 2053
    :cond_0
    const-string v0, "row"

    iget v1, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2055
    const-string v0, "pos_y"

    iget v1, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2056
    const-string v0, "pos_x"

    iget v1, p2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1, v0, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    goto :goto_0
.end method

.method private validateShortcutDBEntries()Z
    .locals 23

    .prologue
    .line 1367
    const/16 v17, 0x0

    .line 1368
    .local v17, "modified":Z
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    .line 1369
    .local v11, "databaseItems":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;>;"
    new-instance v18, Ljava/util/ArrayList;

    invoke-direct/range {v18 .. v18}, Ljava/util/ArrayList;-><init>()V

    .line 1373
    .local v18, "packageItems":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;>;"
    const-string v22, "type=1"

    .line 1375
    .local v22, "selection":Ljava/lang/String;
    monitor-enter p0

    .line 1376
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 1377
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v3, "content"

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_PROJECTION:[Ljava/lang/String;

    const-string v5, "type=1"

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    .line 1378
    .local v10, "cursor":Landroid/database/Cursor;
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1380
    if-eqz v10, :cond_2

    .line 1382
    :try_start_1
    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_1

    .line 1383
    invoke-interface {v10}, Landroid/database/Cursor;->getCount()I

    move-result v3

    invoke-virtual {v11, v3}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 1385
    :cond_0
    new-instance v15, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;

    const-string v3, "_id"

    invoke-static {v10, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "source"

    invoke-static {v10, v4}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "activity"

    invoke-static {v10, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, p0

    invoke-direct {v15, v0, v3, v4, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;ILjava/lang/String;Ljava/lang/String;)V

    .line 1389
    .local v15, "item":Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;
    invoke-virtual {v11, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1390
    invoke-interface {v10}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    move-result v3

    if-nez v3, :cond_0

    .line 1393
    .end local v15    # "item":Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;
    :cond_1
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    .line 1397
    :cond_2
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v21

    .line 1398
    .local v21, "pm":Landroid/content/pm/PackageManager;
    const/16 v3, 0x80

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Landroid/content/pm/PackageManager;->getInstalledApplications(I)Ljava/util/List;

    move-result-object v19

    .line 1400
    .local v19, "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    invoke-interface/range {v19 .. v19}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_3
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    check-cast v20, Landroid/content/pm/ApplicationInfo;

    .line 1401
    .local v20, "pkg":Landroid/content/pm/ApplicationInfo;
    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    move-object/from16 v0, v20

    iget-object v4, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    .line 1402
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    move-object/from16 v0, v20

    iget-object v4, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-static {v3, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->findActivitiesForPackage(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v16

    .line 1403
    .local v16, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_3

    .line 1404
    invoke-interface/range {v16 .. v16}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .local v13, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroid/content/pm/ResolveInfo;

    .line 1405
    .local v14, "info":Landroid/content/pm/ResolveInfo;
    new-instance v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;

    move-object/from16 v0, v20

    iget-object v5, v0, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    iget-object v4, v14, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    move-object/from16 v0, v21

    invoke-virtual {v4, v0}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    iget-object v4, v14, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v4, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    move-object/from16 v0, v20

    invoke-static {v4, v0}, Lcom/nokia/homescreen/utils/Utils;->getBackgroundColor(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)I

    move-result v8

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    move-object/from16 v0, v18

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 1378
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v10    # "cursor":Landroid/database/Cursor;
    .end local v13    # "i$":Ljava/util/Iterator;
    .end local v14    # "info":Landroid/content/pm/ResolveInfo;
    .end local v16    # "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v19    # "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    .end local v20    # "pkg":Landroid/content/pm/ApplicationInfo;
    .end local v21    # "pm":Landroid/content/pm/PackageManager;
    :catchall_0
    move-exception v3

    :try_start_2
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v3

    .line 1393
    .restart local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v10    # "cursor":Landroid/database/Cursor;
    :catchall_1
    move-exception v3

    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    throw v3

    .line 1412
    .restart local v19    # "packages":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ApplicationInfo;>;"
    .restart local v21    # "pm":Landroid/content/pm/PackageManager;
    :cond_4
    move-object/from16 v0, p0

    move-object/from16 v1, v18

    invoke-direct {v0, v1, v11}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mergePackageLists(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result v17

    .line 1414
    return v17
.end method


# virtual methods
.method public addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)J
    .locals 8
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "notify"    # Z

    .prologue
    const/4 v7, -0x1

    .line 595
    const-wide/16 v2, -0x1

    .line 597
    .local v2, "rowId":J
    iget v5, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    const/4 v6, 0x1

    if-ne v5, v6, :cond_2

    .line 598
    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    iget-object v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-static {v5, v6}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->readAppUiOptions(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    .line 599
    .local v4, "uiOptions":I
    if-eq v7, v4, :cond_2

    .line 601
    and-int/lit8 v5, v4, 0x2

    if-nez v5, :cond_0

    .line 603
    iget-object v5, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-direct {p0, v5, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppIconBgColor(Ljava/lang/String;Ljava/lang/String;)I

    move-result v5

    iput v5, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 606
    :cond_0
    invoke-virtual {p1}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->hasCustomBackground()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 607
    or-int/lit8 v4, v4, 0x4

    .line 610
    :cond_1
    iput v4, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 614
    .end local v4    # "uiOptions":I
    :cond_2
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getValues(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Landroid/content/ContentValues;

    move-result-object v1

    .line 616
    .local v1, "row":Landroid/content/ContentValues;
    monitor-enter p0

    .line 617
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 618
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v5, "content"

    const/4 v6, 0x0

    invoke-virtual {v0, v5, v6, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v2

    .line 619
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 621
    if-eqz p2, :cond_3

    .line 622
    iget v5, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-ne v5, v7, :cond_4

    .line 623
    const/4 v5, 0x2

    long-to-int v6, v2

    invoke-virtual {p0, v5, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 628
    :cond_3
    :goto_0
    return-wide v2

    .line 619
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v5

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v5

    .line 625
    .restart local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :cond_4
    const/4 v5, 0x4

    long-to-int v6, v2

    invoke-virtual {p0, v5, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    goto :goto_0
.end method

.method public addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZI)V
    .locals 3
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "notify"    # Z
    .param p3, "reason"    # I

    .prologue
    .line 586
    const/4 v2, 0x0

    invoke-virtual {p0, p1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)J

    move-result-wide v0

    .line 587
    .local v0, "rowId":J
    if-eqz p2, :cond_0

    .line 588
    long-to-int v2, v0

    invoke-virtual {p0, p3, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 590
    :cond_0
    return-void
.end method

.method public addItems(Ljava/util/ArrayList;Z)V
    .locals 6
    .param p2, "notify"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .local p1, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v4, -0x1

    const/4 v5, 0x0

    .line 633
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 635
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    iput v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 636
    iput v4, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 637
    iput v4, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 638
    invoke-virtual {p0, v2, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)J

    goto :goto_0

    .line 640
    .end local v2    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :cond_0
    if-eqz p2, :cond_2

    .line 641
    const/4 v0, -0x1

    .line 642
    .local v0, "added":I
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    .line 643
    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    .line 645
    :cond_1
    const/4 v3, 0x2

    invoke-virtual {p0, v3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 647
    .end local v0    # "added":I
    :cond_2
    return-void
.end method

.method public addToFolder(IIZ)V
    .locals 6
    .param p1, "folderId"    # I
    .param p2, "appId"    # I
    .param p3, "notify"    # Z

    .prologue
    .line 797
    const-wide/16 v1, -0x1

    .line 798
    .local v1, "newId":J
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 800
    .local v3, "row":Landroid/content/ContentValues;
    const-string v4, "folder_id"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 801
    const-string v4, "app_id"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 802
    monitor-enter p0

    .line 803
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 804
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v4, "folderitems"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    .line 805
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 807
    const/4 v4, 0x1

    if-ne v4, p3, :cond_0

    .line 808
    const/4 v4, 0x5

    long-to-int v5, v1

    invoke-virtual {p0, v4, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 810
    :cond_0
    return-void

    .line 805
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v4

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v4
.end method

.method public addVariantWidget()I
    .locals 12

    .prologue
    const/4 v8, 0x0

    const/4 v10, 0x0

    .line 1873
    .line 1874
    new-instance v11, Lcom/nokia/homescreen/widgets/WidgetsManager;

    invoke-direct {v11}, Lcom/nokia/homescreen/widgets/WidgetsManager;-><init>()V

    .line 1877
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getWidgetToInstall(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v9

    .line 1879
    if-eqz v9, :cond_5

    .line 1880
    monitor-enter p0

    .line 1883
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1885
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    const-string v3, "type = 2"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result-object v0

    move-object v2, v0

    .line 1896
    :goto_0
    if-eqz v2, :cond_2

    move-object v0, v9

    move-object v1, v10

    .line 1897
    :goto_1
    if-eqz v0, :cond_0

    .line 1901
    :try_start_1
    iget-object v1, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-direct {p0, v2, v1, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->canInstallWidget(Landroid/database/Cursor;Ljava/lang/String;Ljava/lang/String;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v1

    .line 1903
    if-nez v1, :cond_0

    .line 1906
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getWidgetToInstall(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v0

    goto :goto_1

    .line 1887
    :catch_0
    move-exception v0

    .line 1888
    const-string v1, "AppsMenuContent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t add widget: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v9, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ", "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1889
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1890
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->closeNonExistingDatabase()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1892
    monitor-exit p0

    .line 1938
    :goto_2
    return v8

    .line 1912
    :cond_0
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1916
    :goto_3
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1919
    :goto_4
    if-eqz v0, :cond_3

    if-eqz v1, :cond_3

    .line 1921
    iget v2, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    iget v3, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-virtual {v11, v1, v2, v3, v0}, Lcom/nokia/homescreen/widgets/WidgetsManager;->createWidget(Landroid/appwidget/AppWidgetProviderInfo;III)Z

    move-result v0

    .line 1922
    if-nez v0, :cond_1

    .line 1925
    invoke-static {}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->clearWidgetList()V

    .line 1927
    :cond_1
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    const/4 v1, 0x3

    invoke-static {v0, v1}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetHomeCustomizationState(Landroid/content/Context;I)V

    .line 1929
    const/4 v0, 0x1

    :goto_5
    move v8, v0

    .line 1938
    goto :goto_2

    .line 1914
    :cond_2
    :try_start_2
    const-string v0, "AppsMenuContent"

    const-string v1, "Error opening cursor"

    invoke-static {v0, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    move-object v0, v9

    move-object v1, v10

    goto :goto_3

    .line 1916
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    throw v0

    .line 1933
    :cond_3
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->customizationComplete(Landroid/content/Context;)V

    .line 1934
    const/4 v0, 0x4

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->homeBootState:I

    .line 1935
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->requestFullValidation()V

    move v0, v8

    goto :goto_5

    :cond_4
    move-object v2, v10

    goto/16 :goto_0

    :cond_5
    move-object v0, v9

    move-object v1, v10

    goto :goto_4
.end method

.method public checkFolderName(Ljava/lang/String;)I
    .locals 7
    .param p1, "nameToCheck"    # Ljava/lang/String;

    .prologue
    .line 856
    const/4 v3, 0x0

    .line 857
    .local v3, "num":I
    const/4 v5, 0x1

    new-array v0, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v5

    .line 858
    .local v0, "args":[Ljava/lang/String;
    const-string v4, "SELECT COUNT(_id) AS num FROM content where type=5 AND LOWER(name) = ?"

    .line 864
    .local v4, "selection":Ljava/lang/String;
    monitor-enter p0

    .line 865
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 866
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v5, "SELECT COUNT(_id) AS num FROM content where type=5 AND LOWER(name) = ?"

    invoke-virtual {v2, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 867
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    .line 868
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 869
    const-string v5, "num"

    invoke-static {v1, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 871
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 873
    :cond_1
    invoke-virtual {v2}, Landroid/database/sqlite/SQLiteClosable;->close()V

    .line 874
    monitor-exit p0

    .line 876
    return v3

    .line 874
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v5

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v5
.end method

.method public countFolderItems(I)I
    .locals 7
    .param p1, "folderId"    # I

    .prologue
    .line 880
    const/4 v3, 0x0

    .line 881
    .local v3, "num":I
    const/4 v5, 0x1

    new-array v0, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v5

    .line 882
    .local v0, "args":[Ljava/lang/String;
    const-string v4, "SELECT COUNT(app_id) AS num FROM folderitems where folder_id= ?"

    .line 887
    .local v4, "selection":Ljava/lang/String;
    monitor-enter p0

    .line 888
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 889
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v5, "SELECT COUNT(app_id) AS num FROM folderitems where folder_id= ?"

    invoke-virtual {v2, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 890
    .local v1, "cursor":Landroid/database/Cursor;
    if-eqz v1, :cond_1

    .line 891
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_0

    .line 892
    const-string v5, "num"

    invoke-static {v1, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 894
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 896
    :cond_1
    monitor-exit p0

    .line 898
    return v3

    .line 896
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v5

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v5
.end method

.method public createFolder(Ljava/lang/String;)J
    .locals 8
    .param p1, "name"    # Ljava/lang/String;

    .prologue
    const/4 v7, -0x1

    const/4 v6, 0x0

    .line 752
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 753
    .local v3, "row":Landroid/content/ContentValues;
    const-wide/16 v1, -0x1

    .line 755
    .local v1, "newId":J
    const-string v4, "type"

    const/4 v5, 0x5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 756
    const-string v4, "name"

    invoke-virtual {v3, v4, p1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 757
    const-string v4, "tlit_name"

    invoke-static {p1}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 758
    const-string v4, "parent"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 759
    const-string v4, "w"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 760
    const-string v4, "h"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 761
    const-string v4, "row"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 762
    const-string v4, "pos_x"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 763
    const-string v4, "pos_y"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 764
    monitor-enter p0

    .line 765
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 766
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v4, "content"

    const/4 v5, 0x0

    invoke-virtual {v0, v4, v5, v3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v1

    .line 767
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 768
    const/4 v4, 0x2

    long-to-int v5, v1

    invoke-virtual {p0, v4, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 770
    return-wide v1

    .line 767
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v4

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v4
.end method

.method public dbExists()Z
    .locals 4

    .prologue
    .line 580
    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    const-string v3, "launcher_menu.db"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 581
    .local v1, "path":Ljava/lang/String;
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 582
    .local v0, "dbFile":Ljava/io/File;
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    return v2
.end method

.method public dbQuery([Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9
    .param p1, "projection"    # [Ljava/lang/String;
    .param p2, "selection"    # Ljava/lang/String;
    .param p3, "selectionArgs"    # [Ljava/lang/String;
    .param p4, "sortOrder"    # Ljava/lang/String;

    .prologue
    .line 1210
    new-instance v0, Landroid/database/sqlite/SQLiteQueryBuilder;

    invoke-direct {v0}, Landroid/database/sqlite/SQLiteQueryBuilder;-><init>()V

    .line 1211
    .local v0, "qb":Landroid/database/sqlite/SQLiteQueryBuilder;
    const-string v2, "content"

    invoke-virtual {v0, v2}, Landroid/database/sqlite/SQLiteQueryBuilder;->setTables(Ljava/lang/String;)V

    .line 1213
    monitor-enter p0

    .line 1214
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1215
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v5, 0x0

    const/4 v6, 0x0

    move-object v2, p1

    move-object v3, p2

    move-object v4, p3

    move-object v7, p4

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteQueryBuilder;->query(Landroid/database/sqlite/SQLiteDatabase;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 1217
    .local v8, "c":Landroid/database/Cursor;
    monitor-exit p0

    return-object v8

    .line 1218
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v8    # "c":Landroid/database/Cursor;
    :catchall_0
    move-exception v2

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v2
.end method

.method public dbUpdate(Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    .locals 5
    .param p1, "values"    # Landroid/content/ContentValues;
    .param p2, "where"    # Ljava/lang/String;
    .param p3, "whereArgs"    # [Ljava/lang/String;

    .prologue
    .line 1222
    const/4 v2, 0x0

    .line 1223
    .local v2, "updateCount":I
    monitor-enter p0

    .line 1225
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1226
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v3, "content"

    invoke-virtual {v0, v3, p1, p2, p3}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v2

    .line 1232
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :goto_0
    :try_start_1
    monitor-exit p0

    return v2

    .line 1227
    :catch_0
    move-exception v1

    .line 1228
    .local v1, "se":Landroid/database/SQLException;
    const-string v3, "AppsMenuContent"

    const-string v4, "Database update failed!"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1229
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    .line 1230
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->closeNonExistingDatabase()Z

    goto :goto_0

    .line 1233
    .end local v1    # "se":Landroid/database/SQLException;
    :catchall_0
    move-exception v3

    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method public deleteFolder(I)V
    .locals 6
    .param p1, "folderId"    # I

    .prologue
    .line 774
    const/4 v4, 0x1

    new-array v0, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v4

    .line 775
    .local v0, "args":[Ljava/lang/String;
    const-string v3, "folder_id = ?"

    .line 776
    .local v3, "folderClause":Ljava/lang/String;
    const-string v1, "_id = ?"

    .line 778
    .local v1, "contentClause":Ljava/lang/String;
    monitor-enter p0

    .line 779
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 780
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v4, "folderitems"

    const-string v5, "folder_id = ?"

    invoke-virtual {v2, v4, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 781
    const-string v4, "content"

    const-string v5, "_id = ?"

    invoke-virtual {v2, v4, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 782
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 784
    const/4 v4, 0x5

    const/4 v5, -0x1

    invoke-virtual {p0, v4, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 785
    return-void

    .line 782
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v4

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v4
.end method

.method public deleteFolders()V
    .locals 4

    .prologue
    .line 788
    monitor-enter p0

    .line 789
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 790
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "folderitems"

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 791
    const-string v1, "content"

    const-string v2, "type = 5"

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 792
    monitor-exit p0

    .line 793
    return-void

    .line 792
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAll()Landroid/database/Cursor;
    .locals 10

    .prologue
    .line 1007
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 1009
    .local v8, "builder":Ljava/lang/StringBuilder;
    monitor-enter p0

    .line 1010
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1011
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "((type = 1 AND available = 1 ) OR type = 5) AND _id NOT IN (SELECT app_id FROM folderitems)"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1016
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "tlit_name"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 1017
    .local v9, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v9

    .line 1018
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v9    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAll(I)Landroid/database/Cursor;
    .locals 10
    .param p1, "parent"    # I

    .prologue
    .line 924
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "parent = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " AND "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "pos_x"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " != "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 926
    .local v3, "selection":Ljava/lang/String;
    const-string v9, "row, pos_x"

    .line 928
    .local v9, "orderby":Ljava/lang/String;
    monitor-enter p0

    .line 929
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 930
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "row, pos_x"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 939
    .local v8, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v8

    .line 940
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v8    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAllNonVisible()Landroid/database/Cursor;
    .locals 10

    .prologue
    .line 1022
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 1024
    .local v8, "builder":Ljava/lang/StringBuilder;
    const-string v1, "((type = 1 AND available = 1 ) OR type = 5) AND pos_x = -1 AND _id NOT IN (SELECT app_id FROM folderitems)"

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1031
    monitor-enter p0

    .line 1032
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1033
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "tlit_name"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 1034
    .local v9, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v9

    .line 1035
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v9    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAlphabets()Landroid/database/Cursor;
    .locals 12

    .prologue
    .line 1039
    const-string v11, "((type = 1 AND available = 1 ) OR type = 5) AND (_id NOT IN (SELECT app_id FROM folderitems))"

    .line 1043
    .local v11, "selection":Ljava/lang/String;
    monitor-enter p0

    .line 1044
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1045
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v1, 0x1

    const-string v2, "content"

    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALPHABET:[Ljava/lang/String;

    const-string v4, "((type = 1 AND available = 1 ) OR type = 5) AND (_id NOT IN (SELECT app_id FROM folderitems))"

    const/4 v5, 0x0

    const-string v6, "alphabet"

    const/4 v7, 0x0

    const-string v8, "alphabet COLLATE LOCALIZED ASC"

    const/4 v9, 0x0

    invoke-virtual/range {v0 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v10

    .line 1047
    .local v10, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v10

    .line 1048
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v10    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getAlphabetsNonVisible()Landroid/database/Cursor;
    .locals 12

    .prologue
    .line 1053
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 1054
    .local v10, "builder":Ljava/lang/StringBuilder;
    const-string v1, "((type = 1 AND available = 1 ) OR type = 5) AND pos_x = -1 AND (_id NOT IN (SELECT app_id FROM folderitems))"

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1060
    monitor-enter p0

    .line 1061
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1062
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v1, 0x1

    const-string v2, "content"

    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALPHABET:[Ljava/lang/String;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    const-string v6, "alphabet"

    const/4 v7, 0x0

    const-string v8, "alphabet COLLATE LOCALIZED ASC"

    const/4 v9, 0x0

    invoke-virtual/range {v0 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(ZLjava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v11

    .line 1065
    .local v11, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v11

    .line 1066
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v11    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getChildren(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 9
    .param p1, "letter"    # Ljava/lang/String;

    .prologue
    .line 1070
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "((type = 1 AND available = 1 ) OR type = 5) AND tlit_name LIKE \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%\' AND "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " NOT IN (SELECT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "app_id"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " FROM "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "folderitems"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 1075
    .local v3, "selection":Ljava/lang/String;
    monitor-enter p0

    .line 1076
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1077
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "tlit_name"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 1078
    .local v8, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v8

    .line 1079
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v8    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getChildrenNonVisible(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "letter"    # Ljava/lang/String;

    .prologue
    .line 1083
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    .line 1085
    .local v8, "builder":Ljava/lang/StringBuilder;
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "((type = 1 AND available = 1 ) OR type = 5) AND pos_x = -1 AND tlit_name LIKE \'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "%\'"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " AND "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "_id"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " NOT IN (SELECT "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "app_id"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " FROM "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "folderitems"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1092
    monitor-enter p0

    .line 1093
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1094
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const-string v7, "tlit_name"

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v9

    .line 1095
    .local v9, "cursor":Landroid/database/Cursor;
    monitor-exit p0

    return-object v9

    .line 1096
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v9    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getDeletedItem(Ljava/lang/String;)Landroid/database/Cursor;
    .locals 10
    .param p1, "source"    # Ljava/lang/String;

    .prologue
    .line 1680
    const-string v9, "source = ?"

    .line 1681
    .local v9, "selection":Ljava/lang/String;
    const/4 v1, 0x1

    new-array v4, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v4, v1

    .line 1682
    .local v4, "args":[Ljava/lang/String;
    const/4 v8, 0x0

    .line 1684
    .local v8, "cursor":Landroid/database/Cursor;
    monitor-enter p0

    .line 1685
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1686
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "deletedcontent"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_ALL:[Ljava/lang/String;

    const-string v3, "source = ?"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 1694
    monitor-exit p0

    .line 1696
    return-object v8

    .line 1694
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getFolderItems(II)Landroid/database/Cursor;
    .locals 7
    .param p1, "folderId"    # I
    .param p2, "minNumItems"    # I

    .prologue
    .line 962
    const/4 v5, 0x1

    new-array v0, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v0, v5

    .line 963
    .local v0, "args":[Ljava/lang/String;
    const-string v3, "SELECT * FROM content INNER JOIN folderitems ON folderitems.app_id = content._id WHERE folderitems.folder_id = ? AND available = 1 UNION  SELECT 0 AS _id, 6 AS type, 0 AS source, \'\' AS name, \'\' AS activity, 0 AS parent, 0 AS pos_x, 0 AS pos_y, 1 AS row, 0 AS w, 0 AS h, 0 AS widget, 0 AS system_app, 0 AS color, \'\' AS badge, \'\' AS uri, \'\' AS icon_bitmap, \'\' AS icon_package, \'\' AS icon_resource, \'\' AS tlit_name, 0 AS folder_id, 0 AS app_id, 1 AS available, \'\' AS overriding_name ORDER BY type, tlit_name COLLATE LOCALIZED ASC"

    .line 998
    .local v3, "selection":Ljava/lang/String;
    monitor-enter p0

    .line 999
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 1000
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v5, "SELECT * FROM content INNER JOIN folderitems ON folderitems.app_id = content._id WHERE folderitems.folder_id = ? AND available = 1 UNION  SELECT 0 AS _id, 6 AS type, 0 AS source, \'\' AS name, \'\' AS activity, 0 AS parent, 0 AS pos_x, 0 AS pos_y, 1 AS row, 0 AS w, 0 AS h, 0 AS widget, 0 AS system_app, 0 AS color, \'\' AS badge, \'\' AS uri, \'\' AS icon_bitmap, \'\' AS icon_package, \'\' AS icon_resource, \'\' AS tlit_name, 0 AS folder_id, 0 AS app_id, 1 AS available, \'\' AS overriding_name ORDER BY type, tlit_name COLLATE LOCALIZED ASC"

    invoke-virtual {v2, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 1001
    .local v1, "cursor":Landroid/database/Cursor;
    new-instance v4, Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;

    invoke-direct {v4, v1, p2}, Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;-><init>(Landroid/database/Cursor;I)V

    .line 1002
    .local v4, "wrappedCursor":Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;
    monitor-exit p0

    return-object v4

    .line 1003
    .end local v1    # "cursor":Landroid/database/Cursor;
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v4    # "wrappedCursor":Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;
    :catchall_0
    move-exception v5

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v5
.end method

.method public getFolders()Landroid/database/Cursor;
    .locals 6

    .prologue
    .line 1144
    const-string v2, "SELECT 0 AS _id, 4 AS type, 0 AS source, \'\' AS name, \'\' AS activity, 0 AS parent, 0 AS pos_x, 0 AS pos_y, 1 AS row, 0 AS w, 0 AS h, 0 AS widget, 0 AS system_app, 0 AS color, \'\' AS badge, \'\' AS uri, \'\' AS icon_bitmap, \'\' AS icon_package, \'\' AS icon_resource, \'\' AS tlit_name, 1 AS available, \'\' AS overriding_name UNION SELECT * FROM content WHERE content.type = 5 UNION  SELECT 0 AS _id, 6 AS type, 0 AS source, \'\' AS name, \'\' AS activity, 0 AS parent, 0 AS pos_x, 0 AS pos_y, 1 AS row, 0 AS w, 0 AS h, 0 AS widget, 0 AS system_app, 0 AS color, \'\' AS badge, \'\' AS uri, \'\' AS icon_bitmap, \'\' AS icon_package, \'\' AS icon_resource, \'\' AS tlit_name, 1 AS available, \'\' AS overriding_name ORDER BY type, tlit_name COLLATE LOCALIZED ASC"

    .line 1198
    .local v2, "selection":Ljava/lang/String;
    monitor-enter p0

    .line 1199
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1200
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v4, "SELECT 0 AS _id, 4 AS type, 0 AS source, \'\' AS name, \'\' AS activity, 0 AS parent, 0 AS pos_x, 0 AS pos_y, 1 AS row, 0 AS w, 0 AS h, 0 AS widget, 0 AS system_app, 0 AS color, \'\' AS badge, \'\' AS uri, \'\' AS icon_bitmap, \'\' AS icon_package, \'\' AS icon_resource, \'\' AS tlit_name, 1 AS available, \'\' AS overriding_name UNION SELECT * FROM content WHERE content.type = 5 UNION  SELECT 0 AS _id, 6 AS type, 0 AS source, \'\' AS name, \'\' AS activity, 0 AS parent, 0 AS pos_x, 0 AS pos_y, 1 AS row, 0 AS w, 0 AS h, 0 AS widget, 0 AS system_app, 0 AS color, \'\' AS badge, \'\' AS uri, \'\' AS icon_bitmap, \'\' AS icon_package, \'\' AS icon_resource, \'\' AS tlit_name, 1 AS available, \'\' AS overriding_name ORDER BY type, tlit_name COLLATE LOCALIZED ASC"

    const/4 v5, 0x0

    invoke-virtual {v1, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1201
    .local v0, "cursor":Landroid/database/Cursor;
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1203
    new-instance v3, Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;

    const/16 v4, 0x9

    invoke-direct {v3, v0, v4}, Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;-><init>(Landroid/database/Cursor;I)V

    .line 1204
    .local v3, "wrappedCursor":Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;
    return-object v3

    .line 1201
    .end local v0    # "cursor":Landroid/database/Cursor;
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v3    # "wrappedCursor":Lcom/nokia/homescreen/apps_list/AppsListFolderWrapper;
    :catchall_0
    move-exception v4

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v4
.end method

.method public getItemId(Ljava/lang/String;Ljava/lang/String;)I
    .locals 11
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "activity"    # Ljava/lang/String;

    .prologue
    .line 1100
    const-string v10, "( type = 1 AND source=? AND activity=?)"

    .line 1103
    .local v10, "selection":Ljava/lang/String;
    const/4 v9, -0x1

    .line 1104
    .local v9, "itemId":I
    const/4 v1, 0x2

    new-array v4, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v4, v1

    const/4 v1, 0x1

    aput-object p2, v4, v1

    .line 1105
    .local v4, "selectionArgs":[Ljava/lang/String;
    monitor-enter p0

    .line 1106
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1107
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_PROJECTION:[Ljava/lang/String;

    const-string v3, "( type = 1 AND source=? AND activity=?)"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 1108
    .local v8, "cursor":Landroid/database/Cursor;
    if-eqz v8, :cond_1

    .line 1109
    invoke-interface {v8}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 1110
    const-string v1, "_id"

    invoke-static {v8, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v9

    .line 1112
    :cond_0
    invoke-interface {v8}, Landroid/database/Cursor;->close()V

    .line 1114
    :cond_1
    monitor-exit p0

    .line 1115
    return v9

    .line 1114
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v8    # "cursor":Landroid/database/Cursor;
    :catchall_0
    move-exception v1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method

.method public getLastRowIndex()I
    .locals 4

    .prologue
    .line 2132
    const/4 v0, 0x0

    .line 2134
    const-string v1, "select max(row) as row from content"

    .line 2135
    monitor-enter p0

    .line 2136
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 2137
    const/4 v3, 0x0

    invoke-virtual {v2, v1, v3}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 2138
    if-eqz v1, :cond_1

    .line 2139
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 2140
    const-string v0, "row"

    invoke-static {v1, v0}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v0

    .line 2142
    :cond_0
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 2144
    :cond_1
    monitor-exit p0

    .line 2145
    return v0

    .line 2144
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public getUninstalledWidgets()Landroid/database/Cursor;
    .locals 8

    .prologue
    .line 1520
    const-string v0, "type = 2 AND pos_x=-1 AND pos_y=-1"

    .line 1524
    monitor-enter p0

    .line 1525
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1526
    const-string v1, "content"

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_WIDGET_PROJECTION:[Ljava/lang/String;

    const-string v3, "type = 2 AND pos_x=-1 AND pos_y=-1"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 1527
    monitor-exit p0

    return-object v0

    .line 1528
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public handleVariantBackground()V
    .locals 1

    .prologue
    .line 2552
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->setVariantBackground(Landroid/content/Context;)V

    .line 2553
    return-void
.end method

.method public installDeeplink(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .prologue
    const/4 v2, 0x1

    .line 2209
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 2210
    const-string v1, "com.android.launcher.action.INSTALL_SHORTCUT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2211
    const-string v0, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 2212
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    invoke-direct {v1, p1, p2, v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/Intent;)V

    .line 2214
    invoke-virtual {v1}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->validateInstance()Z

    move-result v0

    if-ne v2, v0, :cond_1

    .line 2215
    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 2216
    invoke-virtual {p0, v1, v2, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;ZI)V

    .line 2218
    new-instance v0, Landroid/content/Intent;

    const-string v2, "com.android.launcher.action.INSTALL_SHORTCUT_SUCCESSFUL"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2219
    const-string v2, "response_packagename"

    iget-object v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2220
    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    .line 2225
    :cond_0
    :goto_0
    return-void

    .line 2222
    :cond_1
    const-string v0, "AppsMenuContent"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Can\'t add deeplink: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    iget-object v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method public isHiddenPackage(Ljava/lang/String;)Z
    .locals 1
    .param p1, "pckg"    # Ljava/lang/String;

    .prologue
    .line 504
    sget-object v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method

.method public moveToDeleted(Ljava/lang/String;)V
    .locals 3

    .prologue
    .line 1653
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    .line 1654
    const-string v1, "INSERT INTO deletedcontent SELECT * FROM content WHERE source=?"

    .line 1659
    monitor-enter p0

    .line 1660
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1661
    const-string v2, "INSERT INTO deletedcontent SELECT * FROM content WHERE source=?"

    invoke-virtual {v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1662
    monitor-exit p0

    .line 1663
    return-void

    .line 1662
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public notifyChanged(II)V
    .locals 2
    .param p1, "reason"    # I
    .param p2, "itemId"    # I

    .prologue
    .line 744
    new-instance v0, Landroid/content/Intent;

    const-string v1, "com.nokia.homescreen.APPS_MENU_CONTENT_CHANGED"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 745
    .local v0, "intent":Landroid/content/Intent;
    const-string v1, "reason"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 746
    const-string v1, "item"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 747
    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v1}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 748
    return-void
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 9
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    const/4 v8, 0x1

    const/4 v7, 0x0

    const/4 v6, -0x1

    .line 391
    const-string v4, "CREATE TABLE content (_id integer primary key autoincrement, type integer, source TEXT, name TEXT, activity TEXT, parent integer, pos_x integer, pos_y integer, row integer, w integer, h integer, widget integer, system_app integer, color integer, badge TEXT, uri TEXT, icon_bitmap BLOB, icon_package TEXT, icon_resource TEXT, tlit_name TEXT, available integer, overriding_name TEXT )"

    invoke-virtual {p1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 417
    const-string v4, "CREATE TABLE folderitems (folder_id integer not null, app_id integer not null, PRIMARY KEY (folder_id, app_id));"

    invoke-virtual {p1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 427
    const-string v4, "CREATE TABLE deletedcontent AS SELECT * FROM content WHERE 1=2"

    invoke-virtual {p1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 432
    const-string v4, "CREATE TRIGGER IF NOT EXISTS inserttrigger AFTER INSERT ON content BEGIN UPDATE content SET name = trim( name); END"

    invoke-virtual {p1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 438
    const-string v4, "CREATE TRIGGER IF NOT EXISTS updatetrigger AFTER UPDATE ON content BEGIN UPDATE content SET name = trim( name); END"

    invoke-virtual {p1, v4}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 444
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAppsList()Ljava/util/ArrayList;

    move-result-object v2

    .line 445
    .local v2, "list":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    invoke-direct {p0, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addPermanentAppsToList(Ljava/util/ArrayList;)V

    .line 447
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .local v0, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 448
    .local v1, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 449
    .local v3, "row":Landroid/content/ContentValues;
    const-string v4, "type"

    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 450
    const-string v4, "source"

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 451
    const-string v4, "name"

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 452
    const-string v4, "tlit_name"

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 453
    const-string v4, "overriding_name"

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 454
    const-string v4, "activity"

    iget-object v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 455
    const-string v4, "parent"

    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 456
    const-string v4, "row"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 457
    const-string v4, "pos_x"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 458
    const-string v4, "pos_y"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 459
    const-string v4, "w"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 460
    const-string v4, "h"

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 461
    const-string v4, "system_app"

    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 462
    const-string v4, "color"

    iget v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 463
    const-string v4, "available"

    iget-boolean v5, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 464
    const-string v4, "content"

    const/4 v5, 0x0

    invoke-virtual {p1, v4, v5, v3}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    goto/16 :goto_0

    .line 467
    .end local v1    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .end local v3    # "row":Landroid/content/ContentValues;
    :cond_0
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v4}, Lcom/nokia/homescreen/widgets/WidgetsManager;->removeHostResources(Landroid/content/Context;)V

    .line 473
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->isVariantManagerReady()Z

    move-result v4

    if-eqz v4, :cond_1

    .line 474
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v4, v7}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetHomeCustomizationFailCount(Landroid/content/Context;I)V

    .line 475
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v4}, Landroid/support/v4/content/LocalBroadcastManager;->getInstance(Landroid/content/Context;)Landroid/support/v4/content/LocalBroadcastManager;

    move-result-object v4

    new-instance v5, Landroid/content/Intent;

    const-string v6, "com.nokia.homescreen.intent.REINIT"

    invoke-direct {v5, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Landroid/support/v4/content/LocalBroadcastManager;->sendBroadcast(Landroid/content/Intent;)Z

    .line 477
    :cond_1
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 3
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 525
    const/4 v1, 0x0

    .line 527
    .local v1, "upgradeFail":Z
    packed-switch p2, :pswitch_data_0

    .line 554
    const/4 v1, 0x1

    .line 557
    :goto_0
    const/4 v2, 0x1

    if-ne v2, v1, :cond_0

    .line 558
    const-string v2, "DROP TABLE content;"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 559
    const-string v2, "DROP TABLE folderitems;"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 560
    const-string v2, "DROP TABLE deletedcontent;"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 561
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 563
    :cond_0
    return-void

    .line 530
    :pswitch_0
    :try_start_0
    const-string v2, "ALTER TABLE content ADD COLUMN available INTEGER DEFAULT 1"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 531
    const-string v2, "ALTER TABLE deletedcontent ADD COLUMN available INTEGER DEFAULT 1"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_1

    .line 538
    :pswitch_1
    :try_start_1
    const-string v2, "ALTER TABLE content ADD COLUMN overriding_name TEXT"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 539
    const-string v2, "ALTER TABLE deletedcontent ADD COLUMN overriding_name TEXT"

    invoke-virtual {p1, v2}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V
    :try_end_1
    .catch Landroid/database/SQLException; {:try_start_1 .. :try_end_1} :catch_2

    .line 546
    :pswitch_2
    :try_start_2
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->convertUXType(Landroid/database/sqlite/SQLiteDatabase;)V
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_0

    .line 547
    :catch_0
    move-exception v0

    .line 548
    .local v0, "e":Landroid/database/SQLException;
    const/4 v1, 0x1

    .line 549
    goto :goto_0

    .line 532
    .end local v0    # "e":Landroid/database/SQLException;
    :catch_1
    move-exception v0

    .line 533
    .restart local v0    # "e":Landroid/database/SQLException;
    const/4 v1, 0x1

    .line 534
    goto :goto_0

    .line 540
    .end local v0    # "e":Landroid/database/SQLException;
    :catch_2
    move-exception v0

    .line 541
    .restart local v0    # "e":Landroid/database/SQLException;
    const/4 v1, 0x1

    .line 542
    goto :goto_0

    .line 527
    :pswitch_data_0
    .packed-switch 0xd
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method public pinningAllowed(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Z
    .locals 1
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    .line 1137
    const/4 v0, 0x1

    return v0
.end method

.method public refreshFolderAppId(II)V
    .locals 6
    .param p1, "oldId"    # I
    .param p2, "newId"    # I

    .prologue
    .line 902
    const/4 v4, 0x1

    new-array v0, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v4

    .line 903
    .local v0, "args":[Ljava/lang/String;
    const-string v2, "app_id= ?"

    .line 904
    .local v2, "query":Ljava/lang/String;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 905
    .local v3, "row":Landroid/content/ContentValues;
    const-string v4, "app_id"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 906
    monitor-enter p0

    .line 907
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 908
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v4, "folderitems"

    const-string v5, "app_id= ?"

    invoke-virtual {v1, v4, v3, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 909
    monitor-exit p0

    .line 910
    return-void

    .line 909
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v4

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v4
.end method

.method public removeFolder(I)V
    .locals 7
    .param p1, "folderId"    # I

    .prologue
    const/4 v6, -0x1

    .line 843
    const/4 v4, 0x1

    new-array v0, v4, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v0, v4

    .line 844
    .local v0, "args":[Ljava/lang/String;
    const-string v2, "_id = ?"

    .line 845
    .local v2, "query":Ljava/lang/String;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 846
    .local v3, "row":Landroid/content/ContentValues;
    const-string v4, "pos_x"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 847
    const-string v4, "pos_y"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 848
    monitor-enter p0

    .line 849
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 850
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v4, "content"

    const-string v5, "_id = ?"

    invoke-virtual {v1, v4, v3, v5, v0}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 851
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 852
    const/16 v4, 0x9

    invoke-virtual {p0, v4, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 853
    return-void

    .line 851
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v4

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v4
.end method

.method public removeFromDeleted(Ljava/lang/String;)V
    .locals 5
    .param p1, "source"    # Ljava/lang/String;

    .prologue
    .line 732
    const/4 v3, 0x1

    new-array v0, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    aput-object p1, v0, v3

    .line 733
    .local v0, "args":[Ljava/lang/String;
    const-string v2, "source = ?"

    .line 734
    .local v2, "sourceClause":Ljava/lang/String;
    monitor-enter p0

    .line 735
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 736
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v3, "deletedcontent"

    const-string v4, "source = ?"

    invoke-virtual {v1, v3, v4, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 737
    monitor-exit p0

    .line 738
    return-void

    .line 737
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v3

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v3
.end method

.method public removeFromFolder(I)V
    .locals 5
    .param p1, "appId"    # I

    .prologue
    .line 813
    const/4 v3, 0x1

    new-array v0, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v0, v3

    .line 814
    .local v0, "args":[Ljava/lang/String;
    const-string v2, "app_id = ?"

    .line 816
    .local v2, "query":Ljava/lang/String;
    monitor-enter p0

    .line 817
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 818
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v3, "folderitems"

    const-string v4, "app_id = ?"

    invoke-virtual {v1, v3, v4, v0}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 819
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 821
    const/4 v3, 0x6

    const/4 v4, -0x1

    invoke-virtual {p0, v3, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 822
    return-void

    .line 819
    .end local v1    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3
.end method

.method public removeItem(IZ)V
    .locals 6
    .param p1, "id"    # I
    .param p2, "notify"    # Z

    .prologue
    .line 1701
    monitor-enter p0

    .line 1702
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1704
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v1, "content"

    const-string v2, "_id =? "

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    aput-object v5, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1707
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1708
    if-eqz p2, :cond_0

    .line 1709
    const/4 v1, 0x5

    invoke-virtual {p0, v1, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 1711
    :cond_0
    return-void

    .line 1707
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v1

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v1
.end method

.method public removeItem(Ljava/lang/String;Z)V
    .locals 5

    .prologue
    .line 1639
    monitor-enter p0

    .line 1640
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1642
    const-string v1, "content"

    const-string v2, "source =? "

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/String;

    const/4 v4, 0x0

    aput-object p1, v3, v4

    invoke-virtual {v0, v1, v2, v3}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1645
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1646
    if-eqz p2, :cond_0

    .line 1647
    const/4 v0, 0x5

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 1649
    :cond_0
    return-void

    .line 1645
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0
.end method

.method public removeWidgets([Ljava/lang/String;)Z
    .locals 10

    .prologue
    const/4 v8, 0x1

    .line 1465
    const/4 v9, 0x0

    .line 1467
    const-string v0, "type = 2 AND (source=?"

    .line 1469
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1471
    const-string v0, "type = 2 AND (source=?"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move v0, v8

    .line 1472
    :goto_0
    array-length v1, p1

    if-ge v0, v1, :cond_0

    .line 1473
    const-string v1, " OR source=?"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1472
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 1475
    :cond_0
    const-string v0, ")"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1477
    monitor-enter p0

    .line 1478
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1479
    const-string v1, "content"

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_WIDGET_PROJECTION:[Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v4, p1

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result-object v1

    .line 1480
    if-eqz v1, :cond_3

    .line 1482
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1485
    :cond_1
    const-string v2, "_id"

    invoke-static {v1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 1486
    const-string v3, "widget"

    invoke-static {v1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 1487
    invoke-direct {p0, v0, v3, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->deleteOrInvalidateWidget(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 1488
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v2

    if-nez v2, :cond_1

    move v0, v8

    .line 1491
    :goto_1
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 1494
    :goto_2
    monitor-exit p0

    .line 1496
    return v0

    .line 1491
    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0

    .line 1494
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :cond_2
    move v0, v9

    goto :goto_1

    :cond_3
    move v0, v9

    goto :goto_2
.end method

.method public renameFolder(ILjava/lang/String;)V
    .locals 7
    .param p1, "folderId"    # I
    .param p2, "name"    # Ljava/lang/String;

    .prologue
    .line 827
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 828
    .local v1, "row":Landroid/content/ContentValues;
    const-string v2, "name"

    invoke-virtual {v1, v2, p2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 829
    const-string v2, "tlit_name"

    invoke-static {p2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 831
    monitor-enter p0

    .line 832
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 833
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v2, "content"

    const-string v3, "_id =? "

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 836
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 837
    const/4 v2, 0x7

    invoke-virtual {p0, v2, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 838
    return-void

    .line 836
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method

.method public requestFullValidationDelayed()V
    .locals 4

    .prologue
    .line 2428
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mValidateFullRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2429
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mValidateFullRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0xbb8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2430
    return-void
.end method

.method public restoreFromDeleted(I)V
    .locals 3

    .prologue
    .line 1667
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 1668
    const-string v1, "INSERT INTO content SELECT * FROM deletedcontent WHERE _id=?"

    .line 1673
    monitor-enter p0

    .line 1674
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 1675
    const-string v2, "INSERT INTO content SELECT * FROM deletedcontent WHERE _id=?"

    invoke-virtual {v1, v2, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;[Ljava/lang/Object;)V

    .line 1676
    monitor-exit p0

    .line 1677
    return-void

    .line 1676
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method

.method public setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 12

    .prologue
    const/4 v10, 0x1

    const/4 v8, 0x0

    const/4 v9, 0x0

    .line 2149
    .line 2150
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getLastRowIndex()I

    move-result v11

    .line 2151
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    if-ne v0, v10, :cond_4

    .line 2154
    const-string v0, "pos_x!=-1 AND row =? "

    .line 2157
    monitor-enter p0

    .line 2158
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 2159
    const-string v1, "content"

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_POSITION:[Ljava/lang/String;

    const-string v3, "pos_x!=-1 AND row =? "

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {v11}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v1

    .line 2162
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 2165
    if-eqz v1, :cond_6

    .line 2166
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 2167
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0, v9, v9}, Landroid/graphics/Point;-><init>(II)V

    .line 2169
    :cond_0
    const-string v2, "pos_y"

    invoke-static {v1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    .line 2170
    const-string v3, "h"

    invoke-static {v1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 2171
    const-string v4, "pos_x"

    invoke-static {v1, v4}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 2172
    const-string v5, "w"

    invoke-static {v1, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v5

    .line 2173
    add-int v6, v2, v3

    iget v7, v0, Landroid/graphics/Point;->y:I

    if-le v6, v7, :cond_3

    .line 2174
    add-int/2addr v2, v3

    iput v2, v0, Landroid/graphics/Point;->y:I

    .line 2175
    add-int v2, v4, v5

    iput v2, v0, Landroid/graphics/Point;->x:I

    .line 2179
    :cond_1
    :goto_0
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 2181
    :goto_1
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 2183
    :goto_2
    if-eqz v0, :cond_4

    iget v1, v0, Landroid/graphics/Point;->x:I

    iget v2, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    add-int/2addr v1, v2

    const/4 v2, 0x4

    if-gt v1, v2, :cond_4

    .line 2186
    iput v11, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 2187
    iget v1, v0, Landroid/graphics/Point;->x:I

    iput v1, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 2188
    iget v0, v0, Landroid/graphics/Point;->y:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    move v0, v9

    .line 2191
    :goto_3
    if-eqz v0, :cond_2

    .line 2192
    iput v9, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 2193
    iput v9, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 2194
    add-int/lit8 v0, v11, 0x1

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 2196
    :cond_2
    return-void

    .line 2162
    :catchall_0
    move-exception v0

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v0

    .line 2176
    :cond_3
    add-int/2addr v2, v3

    iget v3, v0, Landroid/graphics/Point;->y:I

    if-ne v2, v3, :cond_1

    add-int v2, v4, v5

    iget v3, v0, Landroid/graphics/Point;->x:I

    if-le v2, v3, :cond_1

    .line 2177
    add-int v2, v4, v5

    iput v2, v0, Landroid/graphics/Point;->x:I

    goto :goto_0

    :cond_4
    move v0, v10

    goto :goto_3

    :cond_5
    move-object v0, v8

    goto :goto_1

    :cond_6
    move-object v0, v8

    goto :goto_2
.end method

.method public uninstallDeeplink(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 2228
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 2229
    const-string v1, "com.android.launcher.action.UNINSTALL_SHORTCUT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2230
    const-string v0, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 2231
    if-eqz v0, :cond_1

    .line 2233
    invoke-virtual {v0, v2}, Landroid/content/Intent;->toUri(I)Ljava/lang/String;

    move-result-object v0

    .line 2234
    if-eqz v0, :cond_1

    .line 2235
    invoke-direct {p0, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getDeeplinks(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2236
    if-eqz v0, :cond_1

    .line 2237
    :goto_0
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2238
    const-string v1, "_id"

    invoke-static {v0, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v1

    .line 2239
    invoke-virtual {p0, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->removeItem(IZ)V

    goto :goto_0

    .line 2241
    :cond_0
    const/4 v1, 0x5

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 2242
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 2247
    :cond_1
    return-void
.end method

.method public updateAppInfo(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/Boolean;)I
    .locals 7

    .prologue
    const/4 v1, 0x0

    .line 2489
    .line 2490
    monitor-enter p0

    .line 2492
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 2493
    new-instance v2, Landroid/content/ContentValues;

    invoke-direct {v2}, Landroid/content/ContentValues;-><init>()V

    .line 2494
    if-eqz p3, :cond_0

    .line 2495
    invoke-virtual {p3}, Ljava/lang/String;->length()I

    move-result v3

    if-eqz v3, :cond_2

    .line 2497
    const-string v3, "overriding_name"

    invoke-virtual {v2, v3, p3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2498
    const-string v3, "tlit_name"

    invoke-static {p3}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2506
    :cond_0
    :goto_0
    if-eqz p4, :cond_1

    .line 2507
    const-string v3, "available"

    invoke-virtual {p4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 2509
    :cond_1
    const-string v3, "content"

    const-string v4, "source =? AND activity =? "

    const/4 v5, 0x2

    new-array v5, v5, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object p1, v5, v6

    const/4 v6, 0x1

    aput-object p2, v5, v6

    invoke-virtual {v0, v3, v2, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_0
    .catch Landroid/database/SQLException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v0

    .line 2517
    :goto_1
    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 2518
    const/4 v1, 0x3

    invoke-virtual {p0, p1, p2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getItemId(Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p0, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 2520
    return v0

    .line 2501
    :cond_2
    :try_start_2
    const-string v3, "overriding_name"

    invoke-virtual {v2, v3}, Landroid/content/ContentValues;->putNull(Ljava/lang/String;)V

    .line 2502
    invoke-direct {p0, v0, p1, p2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getItemName(Landroid/database/sqlite/SQLiteDatabase;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 2503
    const-string v4, "tlit_name"

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v4, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_2
    .catch Landroid/database/SQLException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_0

    .line 2512
    :catch_0
    move-exception v0

    .line 2513
    :try_start_3
    const-string v2, "AppsMenuContent"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Can\'t update app: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, ", "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2514
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    .line 2515
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->closeNonExistingDatabase()Z

    move v0, v1

    goto :goto_1

    .line 2517
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public updateDeeplink(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 4

    .prologue
    .line 2250
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 2251
    const-string v1, "com.android.launcher.action.UPDATE_SHORTCUT"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2252
    const-string v0, "com.android.launcher.extra.shortcut.NEWNAME"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 2253
    const-string v0, "android.intent.extra.shortcut.INTENT"

    invoke-virtual {p2, v0}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v0

    check-cast v0, Landroid/content/Intent;

    .line 2255
    if-eqz v1, :cond_1

    if-eqz v0, :cond_1

    .line 2256
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_0

    .line 2257
    const-string v2, "android.intent.action.VIEW"

    invoke-virtual {p2, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 2259
    :cond_0
    new-instance v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    invoke-direct {v2, p1, p2, v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/content/Intent;)V

    .line 2260
    invoke-virtual {v2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->validateInstance()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2261
    const-string v0, "AppsMenuContent"

    const-string v1, "Can\'t update shorcut"

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 2286
    :cond_1
    :goto_0
    return-void

    .line 2265
    :cond_2
    iput-object v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    .line 2266
    iget-object v0, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;->uri:Ljava/lang/String;

    invoke-direct {p0, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getDeeplinks(Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v0

    .line 2267
    if-eqz v0, :cond_1

    .line 2268
    :goto_1
    invoke-interface {v0}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2269
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;

    invoke-direct {v1, v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructureDeeplink;-><init>(Landroid/database/Cursor;)V

    .line 2270
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    .line 2272
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 2273
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 2274
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 2275
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 2276
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 2277
    iget v3, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    iput v3, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 2278
    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    iput v1, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 2279
    const/4 v1, 0x0

    invoke-virtual {p0, v2, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V

    goto :goto_1

    .line 2281
    :cond_3
    const/4 v1, 0x3

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 2282
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    goto :goto_0
.end method

.method public updateHomeContent()I
    .locals 15

    .prologue
    .line 1725
    const/4 v9, 0x1

    .line 1726
    const/4 v8, 0x0

    .line 1727
    const/4 v11, 0x0

    .line 1728
    const/4 v10, 0x0

    .line 1730
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/HomeConfig;->getHomeItems(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v12

    .line 1731
    new-instance v13, Landroid/content/ContentValues;

    invoke-direct {v13}, Landroid/content/ContentValues;-><init>()V

    .line 1733
    monitor-enter p0

    .line 1734
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1735
    const-string v1, "content"

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->COLUMNS_BRIEF:[Ljava/lang/String;

    const-string v3, "type = 1"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v4

    .line 1738
    if-eqz v4, :cond_8

    .line 1739
    invoke-interface {v4}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    if-eqz v1, :cond_7

    move-object v1, v10

    move-object v2, v11

    move v3, v8

    .line 1742
    :cond_0
    :try_start_1
    const-string v5, "source"

    invoke-static {v4, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1743
    const-string v5, "activity"

    invoke-static {v4, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1745
    invoke-direct {p0, v2, v1, v12}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->findApplConfiguration(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    move-result-object v5

    .line 1747
    if-eqz v5, :cond_5

    .line 1750
    const-string v6, "system_app"

    iget v7, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1751
    iget v6, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    if-eqz v6, :cond_4

    .line 1752
    const-string v6, "color"

    iget v7, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1757
    :goto_0
    iget-object v6, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    if-eqz v6, :cond_1

    iget-object v6, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    if-lez v6, :cond_1

    .line 1760
    const/4 v6, -0x1

    iput v6, v5, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 1763
    :cond_1
    invoke-direct {p0, v13, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionAndSize(Landroid/content/ContentValues;Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    .line 1764
    add-int/lit8 v3, v3, 0x1

    .line 1772
    :goto_1
    const-string v5, "content"

    const-string v6, "_id =? "

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    const/4 v8, 0x0

    const-string v10, "_id"

    invoke-static {v4, v10}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v10

    invoke-static {v10}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v10

    aput-object v10, v7, v8

    invoke-virtual {v0, v5, v13, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1776
    invoke-virtual {v13}, Landroid/content/ContentValues;->clear()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1785
    :try_start_2
    invoke-interface {v4}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-nez v5, :cond_0

    move v0, v3

    move v1, v9

    .line 1787
    :goto_2
    invoke-interface {v4}, Landroid/database/Cursor;->close()V

    move v14, v0

    move v0, v1

    move v1, v14

    .line 1789
    :goto_3
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1791
    if-eqz v0, :cond_2

    .line 1792
    invoke-direct {p0, v12}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addVariantDeeplinks(Ljava/util/ArrayList;)Z

    move-result v0

    .line 1795
    :cond_2
    if-eqz v0, :cond_3

    .line 1796
    invoke-direct {p0, v12}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addVariantFolders(Ljava/util/ArrayList;)Z

    move-result v0

    .line 1799
    :cond_3
    if-nez v0, :cond_6

    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->closeNonExistingDatabase()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 1801
    const/4 v0, 0x0

    .line 1812
    :goto_4
    return v0

    .line 1754
    :cond_4
    :try_start_3
    const-string v6, "color"

    iget-object v7, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v7, v2}, Lcom/nokia/homescreen/utils/Utils;->getBackgroundColor(Landroid/content/Context;Ljava/lang/String;)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v13, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_0

    .line 1777
    :catch_0
    move-exception v0

    .line 1780
    :try_start_4
    const-string v5, "AppsMenuContent"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Can\'t customize! "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v6, "/"

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v5, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 1781
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_0

    .line 1782
    const/4 v9, 0x0

    move v0, v3

    move v1, v9

    .line 1783
    goto :goto_2

    .line 1767
    :cond_5
    :try_start_5
    const-string v5, "row"

    const/4 v6, 0x0

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v13, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1768
    const-string v5, "pos_x"

    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v13, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 1769
    const-string v5, "pos_y"

    const/4 v6, -0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v13, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    goto/16 :goto_1

    .line 1789
    :catchall_0
    move-exception v0

    :try_start_6
    monitor-exit p0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    throw v0

    .line 1804
    :cond_6
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    const/4 v2, 0x2

    invoke-static {v0, v2}, Lcom/nokia/homescreen/utils/HomescreenSettings;->SetHomeCustomizationState(Landroid/content/Context;I)V

    .line 1807
    invoke-direct {p0, v12}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->addVariantWidgets(Ljava/util/ArrayList;)I

    move-result v0

    .line 1808
    add-int/2addr v0, v1

    .line 1810
    const/16 v1, 0x8

    const/4 v2, -0x1

    invoke-virtual {p0, v1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    goto :goto_4

    :cond_7
    move v0, v8

    move v1, v9

    goto/16 :goto_2

    :cond_8
    move v1, v8

    move v0, v9

    goto/16 :goto_3
.end method

.method public updateItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V
    .locals 7
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "notify"    # Z

    .prologue
    .line 665
    monitor-enter p0

    .line 666
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 667
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getValues(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)Landroid/content/ContentValues;

    move-result-object v1

    .line 669
    .local v1, "row":Landroid/content/ContentValues;
    const-string v2, "content"

    const-string v3, "_id =? "

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    iget v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 672
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 674
    if-eqz p2, :cond_0

    .line 675
    const/4 v2, 0x3

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v2, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 677
    :cond_0
    return-void

    .line 672
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v1    # "row":Landroid/content/ContentValues;
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method

.method public updateItemUserColor(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;Z)V
    .locals 7
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "notify"    # Z

    .prologue
    .line 650
    monitor-enter p0

    .line 651
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 652
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 653
    .local v1, "row":Landroid/content/ContentValues;
    const-string v2, "color"

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 654
    const-string v2, "content"

    const-string v3, "_id =? "

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    iget v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v0, v2, v1, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 657
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 658
    if-eqz p2, :cond_0

    .line 659
    const/16 v2, 0xa

    iget v3, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v2, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 661
    :cond_0
    return-void

    .line 657
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v1    # "row":Landroid/content/ContentValues;
    :catchall_0
    move-exception v2

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v2
.end method

.method public updateItems(Ljava/util/ArrayList;Z)V
    .locals 13
    .param p2, "notify"    # Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;Z)V"
        }
    .end annotation

    .prologue
    .local p1, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v12, 0x3

    const/4 v11, 0x1

    const/4 v10, -0x1

    const/4 v9, 0x0

    .line 2072
    monitor-enter p0

    .line 2073
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 2074
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 2076
    .local v3, "row":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2078
    :try_start_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 2079
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const-string v4, "type"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2080
    const-string v4, "source"

    iget-object v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2081
    const-string v4, "name"

    iget-object v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2082
    const-string v4, "tlit_name"

    iget-object v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2083
    const-string v4, "activity"

    iget-object v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 2084
    const-string v4, "parent"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2085
    const-string v4, "row"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2086
    const-string v4, "pos_x"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2087
    const-string v4, "pos_y"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2088
    const-string v4, "w"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2089
    const-string v4, "h"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2090
    const-string v4, "content"

    const-string v5, "_id =? "

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    iget v8, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-virtual {v0, v4, v3, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto/16 :goto_0

    .line 2096
    .end local v1    # "i$":Ljava/util/Iterator;
    .end local v2    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :catchall_0
    move-exception v4

    :try_start_2
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v4

    .line 2098
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v3    # "row":Landroid/content/ContentValues;
    :catchall_1
    move-exception v4

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v4

    .line 2094
    .restart local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v1    # "i$":Ljava/util/Iterator;
    .restart local v3    # "row":Landroid/content/ContentValues;
    :cond_0
    :try_start_3
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2096
    :try_start_4
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 2098
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 2099
    if-eqz p2, :cond_1

    .line 2100
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ne v4, v11, :cond_2

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    if-eq v4, v10, :cond_2

    .line 2101
    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v4, v4, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, v12, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 2106
    :cond_1
    :goto_1
    return-void

    .line 2103
    :cond_2
    invoke-virtual {p0, v12, v10}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    goto :goto_1
.end method

.method public updateItems(Ljava/util/ArrayList;ZI)V
    .locals 3
    .param p2, "notify"    # Z
    .param p3, "reason"    # I
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;ZI)V"
        }
    .end annotation

    .prologue
    .local p1, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    const/4 v2, 0x0

    .line 2061
    invoke-virtual {p0, p1, v2}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->updateItems(Ljava/util/ArrayList;Z)V

    .line 2062
    if-eqz p2, :cond_0

    .line 2063
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 2064
    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v0, v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-virtual {p0, p3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 2069
    :cond_0
    :goto_0
    return-void

    .line 2066
    :cond_1
    const/4 v0, -0x1

    invoke-virtual {p0, p3, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    goto :goto_0
.end method

.method public updatePackages(Z)V
    .locals 11

    .prologue
    const/4 v10, 0x3

    const/4 v3, 0x1

    const/4 v1, 0x0

    .line 1583
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v8

    .line 1584
    new-instance v9, Landroid/content/ContentValues;

    invoke-direct {v9}, Landroid/content/ContentValues;-><init>()V

    .line 1586
    const/4 v0, 0x6

    new-array v2, v0, [Ljava/lang/String;

    const-string v0, "_id"

    aput-object v0, v2, v1

    const-string v0, "type"

    aput-object v0, v2, v3

    const/4 v0, 0x2

    const-string v1, "source"

    aput-object v1, v2, v0

    const-string v0, "name"

    aput-object v0, v2, v10

    const/4 v0, 0x4

    const-string v1, "overriding_name"

    aput-object v1, v2, v0

    const/4 v0, 0x5

    const-string v1, "activity"

    aput-object v1, v2, v0

    .line 1595
    monitor-enter p0

    .line 1596
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1597
    const-string v1, "content"

    const-string v3, "type = 1"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    .line 1600
    if-eqz v2, :cond_4

    .line 1601
    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v1

    if-eqz v1, :cond_3

    .line 1604
    :cond_0
    :try_start_1
    const-string v1, "name"

    invoke-static {v2, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1605
    new-instance v3, Landroid/content/ComponentName;

    const-string v4, "source"

    invoke-static {v2, v4}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v5, "activity"

    invoke-static {v2, v5}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1609
    const/4 v4, 0x0

    invoke-virtual {v8, v3, v4}, Landroid/content/pm/PackageManager;->getActivityInfo(Landroid/content/ComponentName;I)Landroid/content/pm/ActivityInfo;

    move-result-object v3

    .line 1610
    invoke-virtual {v3, v8}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v3

    .line 1612
    if-eqz v3, :cond_2

    invoke-virtual {v3, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    .line 1613
    const-string v1, "name"

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v1, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1614
    const-string v1, "overriding_name"

    invoke-static {v2, v1}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 1615
    if-nez v1, :cond_1

    .line 1618
    const-string v1, "tlit_name"

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v9, v1, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 1620
    :cond_1
    const-string v1, "content"

    const-string v3, "_id =? "

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v6, "_id"

    invoke-static {v2, v6}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v6

    invoke-static {v6}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v0, v1, v9, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 1623
    invoke-virtual {v9}, Landroid/content/ContentValues;->clear()V
    :try_end_1
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1628
    :cond_2
    :goto_0
    :try_start_2
    invoke-interface {v2}, Landroid/database/Cursor;->moveToNext()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1630
    :cond_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    .line 1631
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/database/sqlite/SQLiteDatabase;->setLocale(Ljava/util/Locale;)V

    .line 1633
    :cond_4
    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1635
    if-eqz p1, :cond_5

    const/4 v0, -0x1

    invoke-virtual {p0, v10, v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 1636
    :cond_5
    return-void

    .line 1625
    :catch_0
    move-exception v1

    .line 1626
    :try_start_3
    invoke-virtual {v1}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 1633
    :catchall_0
    move-exception v0

    monitor-exit p0
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0
.end method

.method public updatePositions(Ljava/util/ArrayList;)V
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList",
            "<",
            "Lcom/nokia/homescreen/apps_menu/items/ItemStructure;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 2109
    .local p1, "items":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/items/ItemStructure;>;"
    monitor-enter p0

    .line 2110
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 2111
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    new-instance v3, Landroid/content/ContentValues;

    invoke-direct {v3}, Landroid/content/ContentValues;-><init>()V

    .line 2112
    .local v3, "row":Landroid/content/ContentValues;
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    .line 2114
    :try_start_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .line 2115
    .local v2, "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    const-string v4, "row"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2116
    const-string v4, "pos_x"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2117
    const-string v4, "pos_y"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2118
    const-string v4, "w"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2119
    const-string v4, "h"

    iget v5, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 2120
    const-string v4, "content"

    const-string v5, "_id =? "

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    iget v8, v2, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v6, v7

    invoke-virtual {v0, v4, v3, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_0

    .line 2126
    .end local v1    # "i$":Ljava/util/Iterator;
    .end local v2    # "item":Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    :catchall_0
    move-exception v4

    :try_start_2
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v4

    .line 2128
    .end local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v3    # "row":Landroid/content/ContentValues;
    :catchall_1
    move-exception v4

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v4

    .line 2124
    .restart local v0    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v1    # "i$":Ljava/util/Iterator;
    .restart local v3    # "row":Landroid/content/ContentValues;
    :cond_0
    :try_start_3
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 2126
    :try_start_4
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    .line 2128
    monitor-exit p0
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 2129
    return-void
.end method

.method public validateFull()V
    .locals 10

    .prologue
    const/4 v9, 0x1

    .line 1348
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->readyToValidate()Z

    move-result v0

    if-ne v9, v0, :cond_1

    .line 1349
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1350
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validateShortcutDBEntries()Z

    move-result v2

    .line 1351
    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->validateWidgetDBEntries()Z

    move-result v3

    .line 1352
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    .line 1353
    const-string v6, "AppsMenuContent"

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "validateFull("

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    sub-long v0, v4, v0

    invoke-virtual {v7, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 1355
    if-eq v9, v2, :cond_0

    if-ne v9, v3, :cond_1

    .line 1356
    :cond_0
    const/4 v0, 0x3

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    .line 1359
    :cond_1
    return-void
.end method

.method public validatePackages([Ljava/lang/String;)Z
    .locals 24
    .param p1, "packages"    # [Ljava/lang/String;

    .prologue
    .line 1276
    invoke-direct/range {p0 .. p0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->readyToValidate()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1278
    const/4 v11, 0x0

    .line 1337
    :cond_0
    :goto_0
    return v11

    .line 1281
    :cond_1
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 1282
    .local v13, "databaseItems":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;>;"
    new-instance v21, Ljava/util/ArrayList;

    invoke-direct/range {v21 .. v21}, Ljava/util/ArrayList;-><init>()V

    .line 1284
    .local v21, "packageItems":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;>;"
    new-instance v23, Ljava/lang/StringBuilder;

    invoke-direct/range {v23 .. v23}, Ljava/lang/StringBuilder;-><init>()V

    .line 1285
    .local v23, "selection":Ljava/lang/StringBuilder;
    const-string v3, "type=1"

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1286
    const-string v3, " AND ("

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1287
    const-string v3, "source=?"

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1288
    const/4 v14, 0x1

    .local v14, "i":I
    :goto_1
    move-object/from16 v0, p1

    array-length v3, v0

    if-ge v14, v3, :cond_2

    .line 1289
    const-string v3, " OR "

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1290
    const-string v3, "source=?"

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1288
    add-int/lit8 v14, v14, 0x1

    goto :goto_1

    .line 1292
    :cond_2
    const-string v3, ")"

    move-object/from16 v0, v23

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1294
    monitor-enter p0

    .line 1295
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v2

    .line 1297
    .local v2, "db":Landroid/database/sqlite/SQLiteDatabase;
    const-string v3, "content"

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_PROJECTION:[Ljava/lang/String;

    invoke-virtual/range {v23 .. v23}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    move-object/from16 v6, p1

    invoke-virtual/range {v2 .. v9}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v12

    .line 1300
    .local v12, "cursor":Landroid/database/Cursor;
    if-eqz v12, :cond_5

    .line 1301
    invoke-interface {v12}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 1302
    invoke-interface {v12}, Landroid/database/Cursor;->getCount()I

    move-result v3

    invoke-virtual {v13, v3}, Ljava/util/ArrayList;->ensureCapacity(I)V

    .line 1304
    :cond_3
    new-instance v18, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;

    const-string v3, "_id"

    invoke-static {v12, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    const-string v4, "source"

    invoke-static {v12, v4}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-string v6, "activity"

    invoke-static {v12, v6}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move-object/from16 v0, v18

    move-object/from16 v1, p0

    invoke-direct {v0, v1, v3, v4, v6}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;ILjava/lang/String;Ljava/lang/String;)V

    .line 1309
    .local v18, "item":Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;
    move-object/from16 v0, v18

    invoke-virtual {v13, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 1310
    invoke-interface {v12}, Landroid/database/Cursor;->moveToNext()Z

    move-result v3

    if-nez v3, :cond_3

    .line 1312
    .end local v18    # "item":Lcom/nokia/homescreen/apps_menu/AppsMenuContent$DatabaseItem;
    :cond_4
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    .line 1314
    :cond_5
    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1316
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v22

    .line 1317
    .local v22, "pm":Landroid/content/pm/PackageManager;
    move-object/from16 v10, p1

    .local v10, "arr$":[Ljava/lang/String;
    array-length v0, v10

    move/from16 v19, v0

    .local v19, "len$":I
    const/4 v15, 0x0

    .local v15, "i$":I
    move/from16 v16, v15

    .end local v15    # "i$":I
    .local v16, "i$":I
    :goto_2
    move/from16 v0, v16

    move/from16 v1, v19

    if-ge v0, v1, :cond_7

    aget-object v5, v10, v16

    .line 1318
    .local v5, "pkg":Ljava/lang/String;
    sget-object v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->HIDDEN_PACKAGES:Ljava/util/ArrayList;

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_6

    .line 1319
    move-object/from16 v0, p0

    iget-object v3, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v3, v5}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->findActivitiesForPackage(Landroid/content/Context;Ljava/lang/String;)Ljava/util/List;

    move-result-object v20

    .line 1320
    .local v20, "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->size()I

    move-result v3

    if-lez v3, :cond_6

    .line 1321
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    .end local v16    # "i$":I
    .local v15, "i$":Ljava/util/Iterator;
    :goto_3
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    check-cast v17, Landroid/content/pm/ResolveInfo;

    .line 1322
    .local v17, "info":Landroid/content/pm/ResolveInfo;
    new-instance v3, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;

    move-object/from16 v0, v17

    iget-object v4, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    move-object/from16 v0, v22

    invoke-virtual {v4, v0}, Landroid/content/pm/ComponentInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v6

    move-object/from16 v0, v17

    iget-object v4, v0, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    iget-object v7, v4, Landroid/content/pm/PackageItemInfo;->name:Ljava/lang/String;

    move-object/from16 v0, p0

    iget-object v4, v0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v4, v5}, Lcom/nokia/homescreen/utils/Utils;->getBackgroundColor(Landroid/content/Context;Ljava/lang/String;)I

    move-result v8

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v8}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent$PackageItem;-><init>(Lcom/nokia/homescreen/apps_menu/AppsMenuContent;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)V

    move-object/from16 v0, v21

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 1314
    .end local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .end local v5    # "pkg":Ljava/lang/String;
    .end local v10    # "arr$":[Ljava/lang/String;
    .end local v12    # "cursor":Landroid/database/Cursor;
    .end local v15    # "i$":Ljava/util/Iterator;
    .end local v17    # "info":Landroid/content/pm/ResolveInfo;
    .end local v19    # "len$":I
    .end local v20    # "matches":Ljava/util/List;, "Ljava/util/List<Landroid/content/pm/ResolveInfo;>;"
    .end local v22    # "pm":Landroid/content/pm/PackageManager;
    :catchall_0
    move-exception v3

    :try_start_1
    monitor-exit p0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw v3

    .line 1317
    .restart local v2    # "db":Landroid/database/sqlite/SQLiteDatabase;
    .restart local v5    # "pkg":Ljava/lang/String;
    .restart local v10    # "arr$":[Ljava/lang/String;
    .restart local v12    # "cursor":Landroid/database/Cursor;
    .restart local v19    # "len$":I
    .restart local v22    # "pm":Landroid/content/pm/PackageManager;
    :cond_6
    add-int/lit8 v15, v16, 0x1

    .local v15, "i$":I
    move/from16 v16, v15

    .end local v15    # "i$":I
    .restart local v16    # "i$":I
    goto :goto_2

    .line 1329
    .end local v5    # "pkg":Ljava/lang/String;
    :cond_7
    move-object/from16 v0, p0

    move-object/from16 v1, v21

    invoke-direct {v0, v1, v13}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mergePackageLists(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result v11

    .line 1331
    .local v11, "changed":Z
    if-eqz v11, :cond_0

    .line 1332
    const/4 v3, 0x3

    const/4 v4, -0x1

    move-object/from16 v0, p0

    invoke-virtual {v0, v3, v4}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    goto/16 :goto_0
.end method

.method public validateWidgetDBEntries()Z
    .locals 9

    .prologue
    .line 1426
    const/4 v8, 0x0

    .line 1429
    monitor-enter p0

    .line 1430
    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 1431
    const-string v1, "content"

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->VALIDATE_WIDGET_PROJECTION:[Ljava/lang/String;

    const-string v3, "type = 2"

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-result-object v1

    .line 1433
    if-eqz v1, :cond_3

    .line 1435
    :try_start_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 1437
    :cond_0
    const-string v2, "source"

    invoke-static {v1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 1438
    const-string v3, "activity"

    invoke-static {v1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 1440
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->mContext:Landroid/content/Context;

    invoke-static {v2, v3, v4}, Lcom/nokia/homescreen/widgets/WidgetsManager;->findProvider(Ljava/lang/String;Ljava/lang/String;Landroid/content/Context;)Landroid/appwidget/AppWidgetProviderInfo;

    move-result-object v3

    .line 1441
    if-nez v3, :cond_1

    .line 1442
    const-string v3, "_id"

    invoke-static {v1, v3}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v3

    .line 1443
    const-string v4, "widget"

    invoke-static {v1, v4}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v4

    .line 1444
    const-string v5, "AppsMenuContent"

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "Remove wgt:"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 1445
    const/4 v8, 0x1

    .line 1446
    invoke-direct {p0, v0, v4, v3}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->deleteOrInvalidateWidget(Landroid/database/sqlite/SQLiteDatabase;II)V

    .line 1448
    :cond_1
    invoke-interface {v1}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v2

    if-nez v2, :cond_0

    :cond_2
    move v0, v8

    .line 1451
    :try_start_2
    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    .line 1454
    :goto_0
    monitor-exit p0

    .line 1456
    return v0

    .line 1451
    :catchall_0
    move-exception v0

    invoke-interface {v1}, Landroid/database/Cursor;->close()V

    throw v0

    .line 1454
    :catchall_1
    move-exception v0

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    throw v0

    :cond_3
    move v0, v8

    goto :goto_0
.end method

.method public mergeIntoFolder(IIILjava/lang/String;)I
    .locals 10
    .param p1, "dragId"    # I
    .param p2, "targetId"    # I
    .param p3, "targetType"    # I
    .param p4, "defaultName"    # Ljava/lang/String;

    .prologue
    if-lez p1, :cond_invalid

    if-lez p2, :cond_invalid

    if-eq p1, p2, :cond_invalid

    if-nez p4, :cond_name_ok

    const-string p4, "Folder"

    :cond_name_ok
    const/4 v5, -0x1

    const/4 v2, 0x0

    monitor-enter p0

    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_outer
    .catchall {:try_start_0 .. :try_end_0} :catchall_outer

    :try_start_1
    # Safety check: dragged item must exist and be a shortcut (type = 1)
    const-string v3, "SELECT type FROM content WHERE _id = ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    invoke-virtual {v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_end_tx_only

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_end_tx_only

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-eq v3, v4, :cond_drag_type_ok

    const/4 v5, -0x1

    goto/16 :goto_end_tx

    :cond_drag_type_ok
    const/4 v3, 0x5

    if-ne p3, v3, :cond_check_shortcut

    # Verify target folder exists and is type 5
    const-string v3, "SELECT type FROM content WHERE _id = ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    invoke-virtual {v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_end_tx_only

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_end_tx_only

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    const/4 v4, 0x5

    if-eq v3, v4, :cond_folder_ok

    const/4 v5, -0x1

    goto/16 :goto_end_tx

    :cond_folder_ok
    # Case A: drop app onto existing AppsMenuFolder (type = 5)
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "folder_id"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "app_id"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "folderitems"

    const/4 v4, 0x0

    const/4 v6, 0x4

    invoke-virtual {v0, v3, v4, v1, v6}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    # Hide dragged app from home screen grid (pos_x = -1, pos_y = -1)
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "pos_x"

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "pos_y"

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "content"

    const-string v4, "_id = ?"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    aput-object p4, v6, v7

    invoke-virtual {v0, v3, v1, v4, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    move v5, p2

    goto/16 :goto_end_tx

    :cond_check_shortcut
    const/4 v3, 0x1

    if-ne p3, v3, :cond_end_tx_only

    # Case B: drop app onto another AppsMenuShortcut (type = 1) -> create new folder
    const-string v3, "SELECT parent, pos_x, pos_y, row, color FROM content WHERE _id = ?"

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v4, v6

    invoke-virtual {v0, v3, v4}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    if-eqz v2, :cond_end_tx_only

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_end_tx_only

    const/4 v3, 0x0

    invoke-interface {v2, v3}, Landroid/database/Cursor;->getInt(I)I

    move-result v3

    const/4 v4, 0x1

    invoke-interface {v2, v4}, Landroid/database/Cursor;->getInt(I)I

    move-result v4

    const/4 v6, 0x2

    invoke-interface {v2, v6}, Landroid/database/Cursor;->getInt(I)I

    move-result v6

    const/4 v7, 0x3

    invoke-interface {v2, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    const/4 v5, 0x4

    invoke-interface {v2, v5}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    const/4 v1, -0x1

    if-ne v4, v1, :cond_create_new

    const/4 v5, -0x1

    goto/16 :goto_end_tx

    :cond_create_new
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v8, "type"

    const/4 v9, 0x5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v1, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v8, "name"

    invoke-virtual {v1, v8, p4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "tlit_name"

    invoke-static {p4}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v1, v8, v9}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    const-string v8, "parent"

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v8, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "pos_x"

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "pos_y"

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "row"

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "color"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "w"

    const/4 v4, 0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "h"

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "available"

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "system_app"

    const/4 v4, 0x0

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "widget"

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "content"

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4, v1}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v8

    const-wide/16 v3, 0x0

    cmp-long v3, v8, v3

    if-lez v3, :cond_insert_fail

    long-to-int v5, v8

    # Add target app (p2) into folderitems
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "folder_id"

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "app_id"

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "folderitems"

    const/4 v4, 0x0

    const/4 v6, 0x4

    invoke-virtual {v0, v3, v4, v1, v6}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    # Add dragged app (p1) into folderitems
    const-string v3, "app_id"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "folderitems"

    const/4 v4, 0x0

    const/4 v6, 0x4

    invoke-virtual {v0, v3, v4, v1, v6}, Landroid/database/sqlite/SQLiteDatabase;->insertWithOnConflict(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;I)J

    # Hide both apps from home screen grid (pos_x = -1, pos_y = -1)
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    const-string v3, "pos_x"

    const/4 v4, -0x1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "pos_y"

    invoke-virtual {v1, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v3, "content"

    const-string v4, "_id = ? OR _id = ?"

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/String;

    const/4 v7, 0x0

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    aput-object p4, v6, v7

    const/4 v7, 0x1

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p4

    aput-object p4, v6, v7

    invoke-virtual {v0, v3, v1, v4, v6}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V

    goto :goto_end_tx

    :cond_insert_fail
    const/4 v5, -0x1

    goto :goto_end_tx

    :cond_end_tx_only
    const/4 v5, -0x1

    :goto_end_tx
    if-eqz v2, :cond_no_cur_close

    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_tx
    .catchall {:try_start_1 .. :try_end_1} :catchall_tx

    :cond_no_cur_close
    :try_start_2
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_outer
    .catchall {:try_start_2 .. :try_end_2} :catchall_outer

    monitor-exit p0

    return v5

    :catch_tx
    move-exception v3

    const/4 v5, -0x1

    if-eqz v2, :cond_tx_err_end

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_ignore_1

    :catch_ignore_1
    :cond_tx_err_end
    :try_start_4
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_outer
    .catchall {:try_start_4 .. :try_end_4} :catchall_outer

    monitor-exit p0

    return v5

    :catchall_tx
    move-exception v3

    if-eqz v2, :cond_tx_fin_end

    :try_start_5
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_5
    .catch Ljava/lang/Throwable; {:try_start_5 .. :try_end_5} :catch_ignore_2

    :catch_ignore_2
    :cond_tx_fin_end
    :try_start_6
    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    throw v3
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_outer
    .catchall {:try_start_6 .. :try_end_6} :catchall_outer

    :catch_outer
    move-exception v3

    :try_start_7
    const-string v4, "AppsMenuContent"

    const-string v6, "mergeIntoFolder failed"

    invoke-static {v4, v6, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_outer

    monitor-exit p0

    const/4 v5, -0x1

    return v5

    :catchall_outer
    move-exception v3

    monitor-exit p0

    throw v3

    :cond_invalid
    const/4 v5, -0x1

    return v5
.end method

.method public extractFromFolderToHome(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;I)Z
    .locals 12
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
    .param p2, "folderId"    # I

    .prologue
    const/4 v11, 0x0

    if-eqz p1, :cond_ret_false

    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    if-lez v0, :cond_ret_false

    if-lez p2, :cond_ret_false

    const/4 v0, 0x1

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iput v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->setPositionForPinnedItem(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V

    monitor-enter p0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :try_start_0
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    if-nez v1, :cond_db_ok

    monitor-exit p0

    return v11

    :cond_db_ok
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->beginTransaction()V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_outer
    .catchall {:try_start_0 .. :try_end_0} :catchall_outer

    :try_start_1
    # 1. Remove extracted app from folderitems
    const-string v4, "folderitems"

    const-string v5, "app_id = ?"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    iget v7, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v7}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v11

    invoke-virtual {v1, v4, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    # 2. Place extracted app onto home screen DB row (persisted across reboot)
    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const-string v5, "pos_x"

    iget v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "pos_y"

    iget v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "row"

    iget v6, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "w"

    const/4 v6, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "h"

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "parent"

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v5, "content"

    const-string v6, "_id = ?"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/String;

    iget v8, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    invoke-static {v8}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    aput-object v8, v7, v11

    invoke-virtual {v1, v5, v4, v6, v7}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    # 3. Check how many apps remain in this folder
    const-string v4, "SELECT app_id FROM folderitems WHERE folder_id = ?"

    const/4 v5, 0x1

    new-array v5, v5, [Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    aput-object v6, v5, v11

    invoke-virtual {v1, v4, v5}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v2

    const/4 v4, 0x0

    const/4 v5, -0x1

    if-eqz v2, :cond_after_remain

    invoke-interface {v2}, Landroid/database/Cursor;->getCount()I

    move-result v4

    const/4 v6, 0x1

    if-ne v4, v6, :cond_close_rem

    invoke-interface {v2}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v6

    if-eqz v6, :cond_close_rem

    invoke-interface {v2, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    :cond_close_rem
    invoke-interface {v2}, Landroid/database/Cursor;->close()V

    const/4 v2, 0x0

    :cond_after_remain
    const/4 v6, 0x1

    if-gt v4, v6, :cond_tx_done

    # Dissolve folder when 0 or 1 app remains
    if-lez v5, :cond_del_folder

    const-string v4, "SELECT parent, pos_x, pos_y, row FROM content WHERE _id = ?"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v11

    invoke-virtual {v1, v4, v6}, Landroid/database/sqlite/SQLiteDatabase;->rawQuery(Ljava/lang/String;[Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v3

    if-eqz v3, :cond_del_folder

    invoke-interface {v3}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v4

    if-eqz v4, :cond_close_fpos

    new-instance v4, Landroid/content/ContentValues;

    invoke-direct {v4}, Landroid/content/ContentValues;-><init>()V

    const-string v6, "parent"

    invoke-interface {v3, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v6, "pos_x"

    const/4 v7, 0x1

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v6, "pos_y"

    const/4 v7, 0x2

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v6, "row"

    const/4 v7, 0x3

    invoke-interface {v3, v7}, Landroid/database/Cursor;->getInt(I)I

    move-result v7

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v6, "w"

    const/4 v7, 0x1

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v6, "h"

    invoke-virtual {v4, v6, v7}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    const-string v6, "content"

    const-string v7, "_id = ?"

    const/4 v8, 0x1

    new-array v8, v8, [Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v9

    aput-object v9, v8, v11

    invoke-virtual {v1, v6, v4, v7, v8}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_close_fpos
    invoke-interface {v3}, Landroid/database/Cursor;->close()V

    const/4 v3, 0x0

    :cond_del_folder
    const-string v4, "folderitems"

    const-string v5, "folder_id = ?"

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v6, v11

    invoke-virtual {v1, v4, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    const-string v4, "content"

    const-string v5, "_id = ?"

    invoke-virtual {v1, v4, v5, v6}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    :cond_tx_done
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->setTransactionSuccessful()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_tx
    .catchall {:try_start_1 .. :try_end_1} :catchall_tx

    :try_start_2
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V

    monitor-exit p0
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_outer

    const/4 v0, 0x3

    const/4 v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->notifyChanged(II)V

    const/4 v0, 0x1

    return v0

    :catch_tx
    move-exception v4

    if-eqz v2, :cond_e1

    :try_start_3
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_3
    .catch Ljava/lang/Throwable; {:try_start_3 .. :try_end_3} :catch_i1

    :catch_i1
    :cond_e1
    if-eqz v3, :cond_e2

    :try_start_4
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_4
    .catch Ljava/lang/Throwable; {:try_start_4 .. :try_end_4} :catch_i2

    :catch_i2
    :cond_e2
    :try_start_5
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_outer
    .catchall {:try_start_5 .. :try_end_5} :catchall_outer

    monitor-exit p0

    return v11

    :catchall_tx
    move-exception v4

    if-eqz v2, :cond_e3

    :try_start_6
    invoke-interface {v2}, Landroid/database/Cursor;->close()V
    :try_end_6
    .catch Ljava/lang/Throwable; {:try_start_6 .. :try_end_6} :catch_i3

    :catch_i3
    :cond_e3
    if-eqz v3, :cond_e4

    :try_start_7
    invoke-interface {v3}, Landroid/database/Cursor;->close()V
    :try_end_7
    .catch Ljava/lang/Throwable; {:try_start_7 .. :try_end_7} :catch_i4

    :catch_i4
    :cond_e4
    :try_start_8
    invoke-virtual {v1}, Landroid/database/sqlite/SQLiteDatabase;->endTransaction()V
    :try_end_8
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_8} :catch_outer
    .catchall {:try_start_8 .. :try_end_8} :catchall_outer

    throw v4

    :catch_outer
    move-exception v4

    :try_start_9
    const-string v5, "AppsMenuContent"

    const-string v6, "extractFromFolderToHome failed"

    invoke-static {v5, v6, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    monitor-exit p0

    return v11

    :catchall_outer
    move-exception v4

    monitor-exit p0

    throw v4
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_outer

    :cond_ret_false
    return v11
.end method
