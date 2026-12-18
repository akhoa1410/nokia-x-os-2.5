.class public Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;
.super Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;
.source "AppsMenuShortcutPhone.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$4;,
        Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;,
        Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

.field private mGlanceOn:Z

.field private mHandler:Landroid/os/Handler;

.field private mIsRegistered:Z

.field private final mRunnable:Ljava/lang/Runnable;

.field private mScreenOn:Z

.field private mScreenStateReceiver:Landroid/content/BroadcastReceiver;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 38
    const-class v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    const/4 v1, 0x0

    .line 58
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;-><init>(Landroid/content/Context;)V

    .line 42
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mHandler:Landroid/os/Handler;

    .line 46
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 47
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenOn:Z

    .line 48
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mGlanceOn:Z

    .line 49
    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mIsRegistered:Z

    .line 50
    new-instance v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$1;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$1;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mRunnable:Ljava/lang/Runnable;

    .line 59
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->initialize()V

    .line 60
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateLabels()V

    return-void
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    .prologue
    .line 37
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    return-object v0
.end method

.method static synthetic access$200(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;I)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;
    .param p1, "x1"    # I

    .prologue
    .line 37
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateTimer(I)V

    return-void
.end method

.method static synthetic access$300(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    .prologue
    .line 37
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mGlanceOn:Z

    return v0
.end method

.method static synthetic access$302(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;
    .param p1, "x1"    # Z

    .prologue
    .line 37
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mGlanceOn:Z

    return p1
.end method

.method static synthetic access$400(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    .prologue
    .line 37
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->screenStateChanged()V

    return-void
.end method

.method static synthetic access$500(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;

    .prologue
    .line 37
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenOn:Z

    return v0
.end method

.method static synthetic access$502(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;
    .param p1, "x1"    # Z

    .prologue
    .line 37
    iput-boolean p1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenOn:Z

    return p1
.end method

.method private alternateLabels()Z
    .locals 3

    .prologue
    .line 261
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    invoke-virtual {v2}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetAppShortcutLabelAlternateFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 262
    .local v0, "alternateFlag":Z
    if-eqz v0, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    sget-object v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    if-ne v1, v2, :cond_0

    iget-object v1, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v1, v1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_0

    iget-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenOn:Z

    if-eqz v1, :cond_0

    iget-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mGlanceOn:Z

    if-nez v1, :cond_0

    iget-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-nez v1, :cond_0

    .line 264
    const/4 v1, 0x1

    .line 266
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method

.method private clearAnimations()V
    .locals 1

    .prologue
    .line 255
    const v0, 0x7f080031

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 256
    const v0, 0x7f080035

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 257
    const v0, 0x7f080030

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->clearAnimation()V

    .line 258
    return-void
.end method

.method private createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V
    .locals 6
    .param p1, "view"    # Landroid/view/View;
    .param p2, "direction"    # Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;
    .param p3, "delayAfterAnimationInMs"    # I
    .param p4, "lastAnim"    # Z

    .prologue
    const/4 v5, 0x0

    const/4 v4, 0x1

    const/4 v3, 0x0

    .line 209
    const v2, 0x7f08002e

    invoke-virtual {p0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v0

    .line 211
    .local v0, "contentBoxHeight":I
    sget-object v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_OUT:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    if-ne p2, v2, :cond_0

    .line 212
    new-instance v1, Landroid/view/animation/TranslateAnimation;

    neg-int v2, v0

    int-to-float v2, v2

    invoke-direct {v1, v3, v3, v3, v2}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 213
    .local v1, "viewAnim":Landroid/view/animation/Animation;
    invoke-virtual {v1, v4}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    .line 214
    invoke-virtual {v1, v5}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    .line 215
    invoke-virtual {v1, v4}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    .line 222
    :goto_0
    const-wide/16 v2, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setStartOffset(J)V

    .line 223
    const-wide/16 v2, 0x1f4

    invoke-virtual {v1, v2, v3}, Landroid/view/animation/Animation;->setDuration(J)V

    .line 224
    new-instance v2, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v2}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setInterpolator(Landroid/view/animation/Interpolator;)V

    .line 225
    new-instance v2, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;

    invoke-direct {v2, p0, p4, p3}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$2;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;ZI)V

    invoke-virtual {v1, v2}, Landroid/view/animation/Animation;->setAnimationListener(Landroid/view/animation/Animation$AnimationListener;)V

    .line 250
    invoke-virtual {p1, v1}, Landroid/view/View;->startAnimation(Landroid/view/animation/Animation;)V

    .line 251
    return-void

    .line 217
    .end local v1    # "viewAnim":Landroid/view/animation/Animation;
    :cond_0
    new-instance v1, Landroid/view/animation/TranslateAnimation;

    int-to-float v2, v0

    invoke-direct {v1, v3, v3, v2, v3}, Landroid/view/animation/TranslateAnimation;-><init>(FFFF)V

    .line 218
    .restart local v1    # "viewAnim":Landroid/view/animation/Animation;
    invoke-virtual {v1, v4}, Landroid/view/animation/Animation;->setFillEnabled(Z)V

    .line 219
    invoke-virtual {v1, v4}, Landroid/view/animation/Animation;->setFillBefore(Z)V

    .line 220
    invoke-virtual {v1, v5}, Landroid/view/animation/Animation;->setFillAfter(Z)V

    goto :goto_0
.end method

.method private createScreenStateReceiver()V
    .locals 3

    .prologue
    .line 272
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 273
    .local v0, "screenStateIntentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.SCREEN_ON"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 274
    const-string v1, "android.intent.action.SCREEN_OFF"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 275
    const-string v1, "android.intent.action.DREAMING_STARTED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 276
    const-string v1, "android.intent.action.DREAMING_STOPPED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 278
    new-instance v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$3;-><init>(Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;)V

    iput-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenStateReceiver:Landroid/content/BroadcastReceiver;

    .line 309
    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 310
    const/4 v1, 0x1

    iput-boolean v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mIsRegistered:Z

    .line 311
    return-void
.end method

.method private getCurrentScreenStates()V
    .locals 4

    .prologue
    .line 332
    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    const-string v3, "power"

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/PowerManager;

    .line 333
    .local v1, "pm":Landroid/os/PowerManager;
    if-eqz v1, :cond_0

    .line 334
    invoke-virtual {v1}, Landroid/os/PowerManager;->isScreenOn()Z

    move-result v2

    iput-boolean v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenOn:Z

    .line 338
    :cond_0
    const-string v2, "dreams"

    invoke-static {v2}, Landroid/os/ServiceManager;->checkService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v2

    invoke-static {v2}, Landroid/service/dreams/IDreamManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/service/dreams/IDreamManager;

    move-result-object v0

    .line 339
    .local v0, "dreamManager":Landroid/service/dreams/IDreamManager;
    if-eqz v0, :cond_1

    .line 341
    :try_start_0
    invoke-interface {v0}, Landroid/service/dreams/IDreamManager;->isGlanceDreaming()Z

    move-result v2

    iput-boolean v2, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mGlanceOn:Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 346
    :cond_1
    :goto_0
    return-void

    .line 342
    :catch_0
    move-exception v2

    goto :goto_0
.end method

.method private initialize()V
    .locals 1

    .prologue
    .line 131
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mHandler:Landroid/os/Handler;

    .line 132
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->getCurrentScreenStates()V

    .line 133
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createScreenStateReceiver()V

    .line 134
    return-void
.end method

.method private screenStateChanged()V
    .locals 1

    .prologue
    .line 314
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenOn:Z

    if-eqz v0, :cond_1

    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mGlanceOn:Z

    if-nez v0, :cond_1

    .line 315
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->alternateLabels()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 316
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 317
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateLabels()V

    .line 322
    :cond_0
    :goto_0
    return-void

    .line 320
    :cond_1
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->stopAlternateTimerAndAnimations()V

    goto :goto_0
.end method

.method private startAlternateLabels()V
    .locals 8

    .prologue
    const/16 v7, 0x1388

    const/4 v6, 0x0

    .line 160
    iget-object v4, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    sget-object v5, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    invoke-virtual {v5}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetAppShortcutLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 161
    .local v1, "labelString":Ljava/lang/String;
    const v4, 0x7f080031

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 162
    .local v2, "labelView":Landroid/widget/TextView;
    const v4, 0x7f080035

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 163
    .local v3, "labelViewAlternative":Landroid/widget/TextView;
    const v4, 0x7f080030

    invoke-virtual {p0, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 165
    .local v0, "iconView":Landroid/widget/ImageView;
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$4;->$SwitchMap$com$nokia$homescreen$apps_menu$items$AppsMenuShortcutPhone$mAnimationStates:[I

    iget-object v5, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    invoke-virtual {v5}, Ljava/lang/Enum;->ordinal()I

    move-result v5

    aget v4, v4, v5

    packed-switch v4, :pswitch_data_0

    .line 203
    :goto_0
    return-void

    .line 168
    :pswitch_0
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_MAIN_TO_SECOND_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 169
    invoke-direct {p0, v7}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateTimer(I)V

    goto :goto_0

    .line 174
    :pswitch_1
    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 175
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 176
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_OUT:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    invoke-direct {p0, v0, v4, v6, v6}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V

    .line 177
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_OUT:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    invoke-direct {p0, v2, v4, v6, v6}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V

    .line 178
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_IN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    invoke-direct {p0, v3, v4, v7, v6}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V

    .line 179
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_SECOND_TO_MAIN_SCREEN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    goto :goto_0

    .line 184
    :pswitch_2
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_OUT:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    invoke-direct {p0, v3, v4, v6, v6}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V

    .line 185
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_IN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    invoke-direct {p0, v0, v4, v6, v6}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V

    .line 186
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;->DIRECTION_IN:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;

    const/4 v5, 0x1

    invoke-direct {p0, v2, v4, v6, v5}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createAnimation(Landroid/view/View;Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationDirection;IZ)V

    .line 187
    const/16 v4, 0x8

    invoke-virtual {v3, v4}, Landroid/view/View;->setVisibility(I)V

    .line 188
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_END:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    goto :goto_0

    .line 193
    :pswitch_3
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->clearAnimations()V

    .line 194
    sget-object v4, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v4, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 195
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateLabels()V

    goto :goto_0

    .line 165
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
        :pswitch_2
        :pswitch_3
    .end packed-switch
.end method

.method private startAlternateTimer(I)V
    .locals 4
    .param p1, "delayInMs"    # I

    .prologue
    .line 138
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 139
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mRunnable:Ljava/lang/Runnable;

    int-to-long v2, p1

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 140
    return-void
.end method

.method private stopAlternateTimerAndAnimations()V
    .locals 2

    .prologue
    .line 144
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    sget-object v1, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    if-eq v0, v1, :cond_0

    .line 146
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_NONE:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 147
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 148
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->clearAnimations()V

    .line 149
    const v0, 0x7f080035

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 150
    const v0, 0x7f080031

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 152
    invoke-super {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->updateLayout()V

    .line 156
    :cond_0
    return-void
.end method

.method private unregisterScreenStateReceiver()V
    .locals 2

    .prologue
    .line 326
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mScreenStateReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 327
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mIsRegistered:Z

    .line 328
    return-void
.end method


# virtual methods
.method protected onWindowVisibilityChanged(I)V
    .locals 1
    .param p1, "visibility"    # I

    .prologue
    .line 109
    if-nez p1, :cond_2

    .line 111
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mIsRegistered:Z

    if-nez v0, :cond_0

    .line 112
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->getCurrentScreenStates()V

    .line 113
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->createScreenStateReceiver()V

    .line 115
    :cond_0
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->alternateLabels()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 116
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 117
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateLabels()V

    .line 126
    :cond_1
    :goto_0
    invoke-super {p0, p1}, Landroid/view/View;->onWindowVisibilityChanged(I)V

    .line 127
    return-void

    .line 121
    :cond_2
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mIsRegistered:Z

    if-eqz v0, :cond_3

    .line 122
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->unregisterScreenStateReceiver()V

    .line 124
    :cond_3
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->stopAlternateTimerAndAnimations()V

    goto :goto_0
.end method

.method public setEditMode(Z)V
    .locals 1
    .param p1, "bEnable"    # Z

    .prologue
    .line 95
    invoke-super {p0, p1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setEditMode(Z)V

    .line 96
    iget-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuItem;->mEditMode:Z

    if-eqz v0, :cond_1

    .line 97
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->stopAlternateTimerAndAnimations()V

    .line 104
    :cond_0
    :goto_0
    return-void

    .line 99
    :cond_1
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->alternateLabels()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 100
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 101
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateLabels()V

    goto :goto_0
.end method

.method protected updateLayout()V
    .locals 5

    .prologue
    .line 65
    invoke-super {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->updateLayout()V

    .line 66
    iget-object v3, p0, Lcom/nokia/homescreen/views/ContentItemView;->mData:Ljava/lang/Object;

    check-cast v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    iget v3, v3, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    const/4 v4, 0x2

    if-ne v3, v4, :cond_0

    .line 67
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetAppShortcutLabel(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 68
    .local v1, "labelString":Ljava/lang/String;
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    sget-object v4, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->APP_PHONE:Landroid/content/ComponentName;

    invoke-virtual {v4}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/nokia/homescreen/utils/HomescreenSettings;->GetAppShortcutLabelAlternateFlag(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    .line 69
    .local v0, "alternateFlag":Z
    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-nez v3, :cond_2

    .line 71
    if-eqz v0, :cond_1

    .line 72
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->alternateLabels()Z

    move-result v3

    if-eqz v3, :cond_0

    .line 73
    sget-object v3, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;->STATE_START:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    iput-object v3, p0, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->mAnimState:Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone$mAnimationStates;

    .line 74
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->startAlternateLabels()V

    .line 90
    .end local v0    # "alternateFlag":Z
    .end local v1    # "labelString":Ljava/lang/String;
    :cond_0
    :goto_0
    return-void

    .line 77
    .restart local v0    # "alternateFlag":Z
    .restart local v1    # "labelString":Ljava/lang/String;
    :cond_1
    const v3, 0x7f080031

    invoke-virtual {p0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/TextView;

    .line 78
    .local v2, "labelView":Landroid/widget/TextView;
    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 79
    invoke-virtual {p0, v2, v1}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcut;->setEllipsize(Landroid/widget/TextView;Ljava/lang/String;)V

    goto :goto_0

    .line 87
    .end local v2    # "labelView":Landroid/widget/TextView;
    :cond_2
    invoke-direct {p0}, Lcom/nokia/homescreen/apps_menu/items/AppsMenuShortcutPhone;->stopAlternateTimerAndAnimations()V

    goto :goto_0
.end method
