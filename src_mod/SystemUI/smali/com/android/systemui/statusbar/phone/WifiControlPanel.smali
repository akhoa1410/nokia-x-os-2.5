.class public Lcom/android/systemui/statusbar/phone/WifiControlPanel;
.super Lcom/android/systemui/statusbar/phone/ControlPanelItem;
.source "WifiControlPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/statusbar/phone/WifiControlPanel$3;
    }
.end annotation


# static fields
.field private static final mStateIcons:[I

.field private static final mStateTexts:[I


# instance fields
.field private mMSimNetworkController:Lcom/android/systemui/statusbar/policy/MSimNetworkController;

.field private mNetworkController:Lcom/android/systemui/statusbar/policy/NetworkController;

.field private mSSID:Ljava/lang/String;

.field private mScanResults:Z

.field private mSignInUri:Ljava/lang/String;

.field private final mTextButtonClickListener:Landroid/view/View$OnClickListener;

.field private mWiFiToggleControlItem:Landroid/widget/ToggleButton;

.field private final mWifiButtonClickListener:Landroid/view/View$OnClickListener;

.field private mWifiLevel:I

.field private final mWifiManager:Landroid/net/wifi/WifiManager;

.field private mWifiState:I


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    const/4 v1, 0x7

    .line 55
    new-array v0, v1, [I

    fill-array-data v0, :array_0

    sput-object v0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mStateTexts:[I

    .line 64
    new-array v0, v1, [I

    fill-array-data v0, :array_1

    sput-object v0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mStateIcons:[I

    return-void

    .line 55
    :array_0
    .array-data 4
        0x7f0a00e5
        0x7f0a00e6
        0x7f0a00e0
        0x0
        0x7f0a00c8
        0x7f0a00c9
        0x7f0a00de
    .end array-data

    .line 64
    :array_1
    .array-data 4
        0x7f0200fc
        0x7f020318
        0x7f020318
        0x7f020319
        0x7f020108
        0x7f020109
        0x7f02010a
    .end array-data
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "statusBar"    # Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;

    .prologue
    .line 87
    invoke-direct {p0, p1, p2}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;-><init>(Landroid/content/Context;Lcom/android/systemui/statusbar/phone/NokiaBaseStatusBar;)V

    .line 80
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    .line 82
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSignInUri:Ljava/lang/String;

    .line 83
    const-string v0, ""

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSSID:Ljava/lang/String;

    .line 110
    new-instance v0, Lcom/android/systemui/statusbar/phone/WifiControlPanel$1;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/WifiControlPanel$1;-><init>(Lcom/android/systemui/statusbar/phone/WifiControlPanel;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiButtonClickListener:Landroid/view/View$OnClickListener;

    .line 129
    new-instance v0, Lcom/android/systemui/statusbar/phone/WifiControlPanel$2;

    invoke-direct {v0, p0}, Lcom/android/systemui/statusbar/phone/WifiControlPanel$2;-><init>(Lcom/android/systemui/statusbar/phone/WifiControlPanel;)V

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mTextButtonClickListener:Landroid/view/View$OnClickListener;

    .line 90
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mContext:Landroid/content/Context;

    const-string v1, "wifi"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/wifi/WifiManager;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiManager:Landroid/net/wifi/WifiManager;

    .line 91
    return-void
.end method

.method static synthetic access$000(Lcom/android/systemui/statusbar/phone/WifiControlPanel;)Landroid/net/wifi/WifiManager;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/WifiControlPanel;

    .prologue
    .line 35
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiManager:Landroid/net/wifi/WifiManager;

    return-object v0
.end method

.method static synthetic access$100(Lcom/android/systemui/statusbar/phone/WifiControlPanel;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/WifiControlPanel;

    .prologue
    .line 35
    iget v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    return v0
.end method

.method static synthetic access$200(Lcom/android/systemui/statusbar/phone/WifiControlPanel;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/WifiControlPanel;

    .prologue
    .line 35
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSignInUri:Ljava/lang/String;

    return-object v0
.end method

.method static synthetic access$300(Lcom/android/systemui/statusbar/phone/WifiControlPanel;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/systemui/statusbar/phone/WifiControlPanel;
    .param p1, "x1"    # I

    .prologue
    .line 35
    invoke-direct {p0, p1}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    return-void
.end method

.method private setSignalLevel(II)V
    .locals 3
    .param p1, "state"    # I
    .param p2, "newLevel"    # I

    .prologue
    return-void

    .line 271
    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    .line 272
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWiFiToggleControlItem:Landroid/widget/ToggleButton;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const/4 v2, 0x1

    aget-object v0, v1, v2

    check-cast v0, Landroid/graphics/drawable/LevelListDrawable;

    .line 273
    .local v0, "levelList":Landroid/graphics/drawable/LevelListDrawable;
    invoke-virtual {v0, p2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 275
    .end local v0    # "levelList":Landroid/graphics/drawable/LevelListDrawable;
    :cond_0
    return-void
.end method

.method private setWifiState(I)V
    .locals 6
    .param p1, "newState"    # I

    .prologue
    const/4 v5, 0x3

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 245
    if-ne p1, v5, :cond_4

    .line 246
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSSID:Ljava/lang/String;

    invoke-static {v2}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 250
    :goto_0
    iget v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    if-eq p1, v1, :cond_3

    goto :cond_1

    .line 251
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWiFiToggleControlItem:Landroid/widget/ToggleButton;

    sget-object v2, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mStateIcons:[I

    aget v2, v2, p1

    invoke-virtual {v1, v3, v2, v3, v3}, Landroid/widget/TextView;->setCompoundDrawablesWithIntrinsicBounds(IIII)V

    .line 252
    if-eq p1, v4, :cond_0

    const/4 v1, 0x2

    if-ne p1, v1, :cond_5

    .line 253
    :cond_0
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWiFiToggleControlItem:Landroid/widget/ToggleButton;

    invoke-virtual {v1}, Landroid/widget/TextView;->getCompoundDrawables()[Landroid/graphics/drawable/Drawable;

    move-result-object v1

    aget-object v0, v1, v4

    check-cast v0, Landroid/graphics/drawable/AnimationDrawable;

    .line 254
    .local v0, "animation":Landroid/graphics/drawable/AnimationDrawable;
    invoke-virtual {v0}, Landroid/graphics/drawable/AnimationDrawable;->start()V

    .line 259
    .end local v0    # "animation":Landroid/graphics/drawable/AnimationDrawable;
    :cond_1
    :goto_1
    if-nez p1, :cond_6

    .line 260
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWiFiToggleControlItem:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v3}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 261
    invoke-virtual {p0, v3}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->setSelected(Z)V

    .line 266
    :cond_2
    :goto_2
    iput p1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    .line 268
    :cond_3
    return-void

    .line 248
    :cond_4
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    sget-object v2, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mStateTexts:[I

    aget v2, v2, p1

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0

    .line 255
    :cond_5
    if-ne p1, v5, :cond_1

    .line 256
    iget v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiLevel:I

    invoke-direct {p0, p1, v1}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setSignalLevel(II)V

    goto :goto_1

    .line 262
    :cond_6
    iget v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    if-nez v1, :cond_2

    .line 263
    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWiFiToggleControlItem:Landroid/widget/ToggleButton;

    invoke-virtual {v1, v4}, Landroid/widget/ToggleButton;->setChecked(Z)V

    .line 264
    invoke-virtual {p0, v4}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->setSelected(Z)V

    goto :goto_2
.end method

.method static stripQuotes(Ljava/lang/String;)Ljava/lang/String;
    .locals 4
    .param p0, "str"    # Ljava/lang/String;

    .prologue
    .line 278
    const/4 v1, 0x0

    .line 279
    .local v1, "start":I
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    .line 280
    .local v0, "end":I
    const/4 v2, 0x0

    .line 282
    .local v2, "substring":Z
    const-string v3, "\""

    invoke-virtual {p0, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 284
    add-int/lit8 v1, v1, 0x1

    .line 285
    const/4 v2, 0x1

    .line 287
    :cond_0
    const-string v3, "\""

    invoke-virtual {p0, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 289
    add-int/lit8 v0, v0, -0x1

    .line 290
    const/4 v2, 0x1

    .line 292
    :cond_1
    if-eqz v2, :cond_2

    .line 293
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 296
    .end local p0    # "str":Ljava/lang/String;
    :cond_2
    return-object p0
.end method


# virtual methods
.method public initialize(Lcom/android/systemui/statusbar/policy/MSimNetworkController;Lcom/android/systemui/statusbar/policy/NetworkController;)V
    .locals 2
    .param p1, "mSimNetworkController"    # Lcom/android/systemui/statusbar/policy/MSimNetworkController;
    .param p2, "networkController"    # Lcom/android/systemui/statusbar/policy/NetworkController;

    .prologue
    .line 95
    invoke-super {p0}, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->initialize()V

    .line 98
    iput-object p1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mMSimNetworkController:Lcom/android/systemui/statusbar/policy/MSimNetworkController;

    .line 99
    iput-object p2, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mNetworkController:Lcom/android/systemui/statusbar/policy/NetworkController;

    .line 102
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v1, 0x7f07006c

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ToggleButton;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWiFiToggleControlItem:Landroid/widget/ToggleButton;

    .line 103
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWiFiToggleControlItem:Landroid/widget/ToggleButton;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 106
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mPanelBarWindow:Lcom/android/systemui/statusbar/phone/NokiaPanelBarWindowView;

    const v1, 0x7f070070

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    .line 107
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mTextButtonClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 108
    return-void
.end method

.method public onLanguageChanged()V
    .locals 3

    .prologue
    .line 301
    iget v0, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 302
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSSID:Ljava/lang/String;

    invoke-static {v1}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->stripQuotes(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 306
    :goto_0
    return-void

    .line 304
    :cond_0
    iget-object v0, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mTextView:Landroid/widget/TextView;

    sget-object v1, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mStateTexts:[I

    iget v2, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    aget v1, v1, v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(I)V

    goto :goto_0
.end method

.method protected updateWifiState(Landroid/content/Intent;)V
    .locals 13
    .param p1, "intent"    # Landroid/content/Intent;

    .prologue
    const/4 v12, 0x3

    const/4 v11, 0x1

    const/4 v10, 0x5

    const/4 v9, 0x4

    const/4 v8, 0x0

    .line 150
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 151
    .local v0, "action":Ljava/lang/String;
    const-string v6, "android.net.wifi.WIFI_STATE_CHANGED"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 152
    const-string v6, "wifi_state"

    invoke-virtual {p1, v6, v9}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v5

    .line 154
    .local v5, "wifiEnabled":I
    if-eq v5, v11, :cond_0

    if-nez v5, :cond_2

    .line 155
    :cond_0
    invoke-direct {p0, v8}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    .line 241
    .end local v5    # "wifiEnabled":I
    :cond_1
    :goto_0
    return-void

    .line 157
    .restart local v5    # "wifiEnabled":I
    :cond_2
    iget v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    if-nez v6, :cond_1

    .line 159
    invoke-direct {p0, v11}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_0

    .line 162
    .end local v5    # "wifiEnabled":I
    :cond_3
    const-string v6, "android.net.wifi.STATE_CHANGE"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_8

    .line 163
    const-string v6, "networkInfo"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v2

    check-cast v2, Landroid/net/NetworkInfo;

    .line 165
    .local v2, "networkInfo":Landroid/net/NetworkInfo;
    sget-object v6, Lcom/android/systemui/statusbar/phone/WifiControlPanel$3;->$SwitchMap$android$net$NetworkInfo$State:[I

    invoke-virtual {v2}, Landroid/net/NetworkInfo;->getState()Landroid/net/NetworkInfo$State;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Enum;->ordinal()I

    move-result v7

    aget v6, v6, v7

    packed-switch v6, :pswitch_data_0

    goto :goto_0

    .line 168
    :pswitch_0
    const-string v6, ""

    iput-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSSID:Ljava/lang/String;

    .line 169
    iget-boolean v6, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mSelected:Z

    if-eqz v6, :cond_5

    .line 170
    iget-boolean v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mScanResults:Z

    if-eqz v6, :cond_4

    .line 171
    invoke-direct {p0, v9}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_0

    .line 173
    :cond_4
    invoke-direct {p0, v10}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_0

    .line 176
    :cond_5
    invoke-direct {p0, v8}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_0

    .line 181
    :pswitch_1
    const-string v6, ""

    iput-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSSID:Ljava/lang/String;

    .line 182
    const/4 v6, 0x2

    invoke-direct {p0, v6}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_0

    .line 186
    :pswitch_2
    const-string v6, "wifiInfo"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroid/net/wifi/WifiInfo;

    .line 187
    .local v1, "info":Landroid/net/wifi/WifiInfo;
    if-nez v1, :cond_6

    .line 188
    iget-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v6}, Landroid/net/wifi/WifiManager;->getConnectionInfo()Landroid/net/wifi/WifiInfo;

    move-result-object v1

    .line 190
    :cond_6
    if-eqz v1, :cond_7

    .line 191
    invoke-virtual {v1}, Landroid/net/wifi/WifiInfo;->getSSID()Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSSID:Ljava/lang/String;

    .line 193
    :cond_7
    invoke-direct {p0, v12}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_0

    .line 199
    .end local v1    # "info":Landroid/net/wifi/WifiInfo;
    .end local v2    # "networkInfo":Landroid/net/NetworkInfo;
    :cond_8
    const-string v6, "android.net.wifi.SCAN_RESULTS"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_a

    .line 200
    iget-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiManager:Landroid/net/wifi/WifiManager;

    invoke-virtual {v6}, Landroid/net/wifi/WifiManager;->getScanResults()Ljava/util/List;

    move-result-object v4

    .line 202
    .local v4, "scanRes":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    iget v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    const/4 v7, 0x2

    if-eq v6, v7, :cond_1

    iget v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    if-eq v6, v12, :cond_1

    iget v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    const/4 v7, 0x6

    if-eq v6, v7, :cond_1

    .line 205
    if-eqz v4, :cond_9

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v6

    if-lez v6, :cond_9

    .line 206
    iput-boolean v11, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mScanResults:Z

    .line 207
    invoke-direct {p0, v9}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto/16 :goto_0

    .line 209
    :cond_9
    iput-boolean v8, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mScanResults:Z

    .line 210
    invoke-direct {p0, v10}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto/16 :goto_0

    .line 213
    .end local v4    # "scanRes":Ljava/util/List;, "Ljava/util/List<Landroid/net/wifi/ScanResult;>;"
    :cond_a
    const-string v6, "android.net.wifi.RSSI_CHANGED"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_b

    .line 214
    const-string v6, "newRssi"

    const/16 v7, -0xc8

    invoke-virtual {p1, v6, v7}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    .line 215
    .local v3, "rssi":I
    invoke-static {v3, v10}, Landroid/net/wifi/WifiManager;->calculateSignalLevel(II)I

    move-result v6

    iput v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiLevel:I

    .line 218
    iget v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiState:I

    iget v7, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mWifiLevel:I

    invoke-direct {p0, v6, v7}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setSignalLevel(II)V

    goto/16 :goto_0

    .line 220
    .end local v3    # "rssi":I
    :cond_b
    const-string v6, "com.android.server.WifiManager.action.SIGN_IN_REQUIRED"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_c

    .line 222
    const-string v6, "com.android.server.WifiManager.action.SIGN_IN_URI"

    invoke-virtual {p1, v6}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSignInUri:Ljava/lang/String;

    .line 223
    const/4 v6, 0x6

    invoke-direct {p0, v6}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto/16 :goto_0

    .line 224
    :cond_c
    const-string v6, "com.android.server.WifiManager.action.SIGN_IN_NOT_REQUIRED"

    invoke-virtual {v6, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    .line 226
    iget-boolean v6, p0, Lcom/android/systemui/statusbar/phone/ControlPanelItem;->mSelected:Z

    if-eqz v6, :cond_f

    .line 227
    iget-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSSID:Ljava/lang/String;

    const-string v7, ""

    if-eq v6, v7, :cond_d

    .line 228
    invoke-direct {p0, v12}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    .line 239
    :goto_1
    const-string v6, ""

    iput-object v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mSignInUri:Ljava/lang/String;

    goto/16 :goto_0

    .line 230
    :cond_d
    iget-boolean v6, p0, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->mScanResults:Z

    if-eqz v6, :cond_e

    .line 231
    invoke-direct {p0, v9}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_1

    .line 233
    :cond_e
    invoke-direct {p0, v10}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_1

    .line 237
    :cond_f
    invoke-direct {p0, v8}, Lcom/android/systemui/statusbar/phone/WifiControlPanel;->setWifiState(I)V

    goto :goto_1

    .line 165
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method
