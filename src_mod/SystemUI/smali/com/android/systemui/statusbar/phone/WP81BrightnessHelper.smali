.class public Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;
.super Ljava/lang/Object;
.source "WP81BrightnessHelper.java"


# static fields
.field private static sAutoBtn:Landroid/view/View;

.field private static sAutoIcon:Landroid/widget/ImageView;

.field private static sContext:Landroid/content/Context;

.field private static sIsAuto:Z

.field private static sPowerObj:Ljava/lang/Object;

.field private static sResAutoOff:I

.field private static sResAutoOn:I

.field private static sSeekBar:Landroid/widget/SeekBar;

.field private static sSetTempMethod:Ljava/lang/reflect/Method;

.field private static sSyncing:Z


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static applyManualBrightness(I)V
    .locals 0
    .param p0, "progress"    # I

    .prologue
    invoke-static {p0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->commitManualBrightness(I)V

    return-void
.end method

.method public static attach(Landroid/content/Context;Landroid/view/View;)V
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "root"    # Landroid/view/View;

    .prologue
    if-eqz p0, :cond_0

    if-nez p1, :cond_1

    :cond_0
    return-void

    :cond_1
    sput-object p0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sContext:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const-string v1, "ic_wp81_checkbox_on"

    const-string v2, "drawable"

    const-string v3, "com.android.systemui"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    sput v4, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sResAutoOn:I

    const-string v1, "ic_wp81_checkbox_off"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    sput v4, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sResAutoOff:I

    const-string v1, "wp81_brightness_slider"

    const-string v2, "id"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_3

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    instance-of v1, v4, Landroid/widget/SeekBar;

    if-eqz v1, :cond_3

    check-cast v4, Landroid/widget/SeekBar;

    sput-object v4, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSeekBar:Landroid/widget/SeekBar;

    const/16 v1, 0xeb

    invoke-virtual {v4, v1}, Landroid/widget/SeekBar;->setMax(I)V

    new-instance v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper$1;

    invoke-direct {v1}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper$1;-><init>()V

    invoke-virtual {v4, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    :cond_3
    const-string v1, "wp81_brightness_auto_btn"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_4

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    if-eqz v4, :cond_4

    sput-object v4, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sAutoBtn:Landroid/view/View;

    new-instance v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper$2;

    invoke-direct {v1}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper$2;-><init>()V

    invoke-virtual {v4, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4
    const-string v1, "wp81_brightness_auto_icon"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    if-lez v4, :cond_5

    invoke-virtual {p1, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    instance-of v1, v4, Landroid/widget/ImageView;

    if-eqz v1, :cond_5

    check-cast v4, Landroid/widget/ImageView;

    sput-object v4, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sAutoIcon:Landroid/widget/ImageView;

    :cond_5
    invoke-static {}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->initPowerManager()V

    invoke-static {}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sync()V

    return-void
.end method

.method public static commitManualBrightness(I)V
    .locals 4
    .param p0, "progress"    # I

    .prologue
    sget-boolean v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSyncing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    sget-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sContext:Landroid/content/Context;

    if-nez v0, :cond_1

    return-void

    :cond_1
    invoke-static {p0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->progressToBrightness(I)I

    move-result v1

    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    if-eqz v2, :cond_2

    const-string v3, "screen_brightness_mode"

    const/4 v0, 0x0

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    const-string v3, "screen_brightness"

    invoke-static {v2, v3, v1}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    const/4 v0, -0x1

    invoke-static {v0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->setTempBrightness(I)V

    const/4 v0, 0x0

    invoke-static {v0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->updateAutoButton(Z)V

    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method private static initPowerManager()V
    .locals 5

    .prologue
    :try_start_0
    const-string v0, "power"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-static {v0}, Landroid/os/IPowerManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/os/IPowerManager;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    sput-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sPowerObj:Ljava/lang/Object;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v2, "setTemporaryScreenBrightnessSettingOverride"

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Class;

    const/4 v4, 0x0

    sget-object v0, Ljava/lang/Integer;->TYPE:Ljava/lang/Class;

    aput-object v0, v3, v4

    invoke-virtual {v1, v2, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    sput-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSetTempMethod:Ljava/lang/reflect/Method;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static onDragProgress(I)V
    .locals 2
    .param p0, "progress"    # I

    .prologue
    sget-boolean v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSyncing:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    invoke-static {p0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->progressToBrightness(I)I

    move-result v0

    invoke-static {v0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->setTempBrightness(I)V

    sget-boolean v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sIsAuto:Z

    if-eqz v1, :cond_1

    const/4 v1, 0x0

    invoke-static {v1}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->updateAutoButton(Z)V

    :cond_1
    return-void
.end method

.method private static progressToBrightness(I)I
    .locals 3
    .param p0, "progress"    # I

    .prologue
    const/16 v0, 0xeb

    sget-object v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSeekBar:Landroid/widget/SeekBar;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Landroid/widget/SeekBar;->getMax()I

    move-result v1

    if-lez v1, :cond_0

    move v0, v1

    :cond_0
    mul-int/lit16 v1, p0, 0xeb

    div-int/2addr v1, v0

    add-int/lit8 v1, v1, 0x14

    const/16 v2, 0x14

    if-ge v1, v2, :cond_1

    const/16 v1, 0x14

    :cond_1
    const/16 v2, 0xff

    if-le v1, v2, :cond_2

    const/16 v1, 0xff

    :cond_2
    return v1
.end method

.method public static setTempBrightness(I)V
    .locals 5
    .param p0, "brightness"    # I

    .prologue
    sget-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sPowerObj:Ljava/lang/Object;

    sget-object v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSetTempMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_0

    if-nez v1, :cond_1

    :cond_0
    invoke-static {}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->initPowerManager()V

    sget-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sPowerObj:Ljava/lang/Object;

    sget-object v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSetTempMethod:Ljava/lang/reflect/Method;

    if-eqz v0, :cond_2

    if-nez v1, :cond_1

    return-void

    :cond_1
    :try_start_0
    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    aput-object v4, v2, v3

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :cond_2
    :goto_0
    return-void

    :catch_0
    move-exception v0

    goto :goto_0
.end method

.method public static sync()V
    .locals 5

    .prologue
    sget-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v1

    const-string v2, "screen_brightness"

    const/16 v3, 0x8c

    invoke-static {v0, v2, v3}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    add-int/lit8 v2, v2, -0x14

    if-gez v2, :cond_2

    const/4 v2, 0x0

    :cond_2
    const/16 v3, 0xeb

    if-le v2, v3, :cond_3

    const/16 v2, 0xeb

    :cond_3
    sget-object v3, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSeekBar:Landroid/widget/SeekBar;

    if-eqz v3, :cond_5

    invoke-virtual {v3}, Landroid/widget/SeekBar;->getMax()I

    move-result v4

    if-gtz v4, :cond_4

    const/16 v4, 0xeb

    :cond_4
    mul-int/2addr v2, v4

    div-int/lit16 v2, v2, 0xeb

    const/4 v0, 0x1

    sput-boolean v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSyncing:Z

    invoke-virtual {v3, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSyncing:Z

    :cond_5
    const/4 v0, 0x1

    if-ne v1, v0, :cond_6

    :goto_0
    invoke-static {v0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->updateAutoButton(Z)V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-void

    :cond_6
    const/4 v0, 0x0

    goto :goto_0

    :catch_0
    move-exception v0

    const/4 v1, 0x0

    sput-boolean v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sSyncing:Z

    goto :goto_1
.end method

.method public static toggleAuto()V
    .locals 4

    .prologue
    sget-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sContext:Landroid/content/Context;

    if-nez v0, :cond_0

    return-void

    :cond_0
    :try_start_0
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v1, "screen_brightness_mode"

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v3

    const/4 v2, 0x1

    if-ne v3, v2, :cond_2

    const/4 v2, 0x0

    :cond_2
    invoke-static {v0, v1, v2}, Landroid/provider/Settings$System;->putInt(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    const/4 v3, 0x1

    if-ne v2, v3, :cond_3

    const/4 v0, -0x1

    invoke-static {v0}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->setTempBrightness(I)V

    :goto_0
    invoke-static {v3}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->updateAutoButton(Z)V

    invoke-static {}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sync()V
    :try_end_0
    .catch Ljava/lang/Throwable; {:try_start_0 .. :try_end_0} :catch_0

    :goto_1
    return-void

    :cond_3
    const/4 v3, 0x0

    goto :goto_0

    :catch_0
    move-exception v0

    goto :goto_1
.end method

.method public static updateAutoButton(Z)V
    .locals 2
    .param p0, "isAuto"    # Z

    .prologue
    sput-boolean p0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sIsAuto:Z

    sget-object v0, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sAutoIcon:Landroid/widget/ImageView;

    if-nez v0, :cond_0

    return-void

    :cond_0
    if-eqz p0, :cond_1

    sget v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sResAutoOn:I

    if-lez v1, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void

    :cond_1
    sget v1, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->sResAutoOff:I

    if-lez v1, :cond_2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    :cond_2
    return-void
.end method
