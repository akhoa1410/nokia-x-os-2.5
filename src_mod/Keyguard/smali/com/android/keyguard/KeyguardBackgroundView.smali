.class public Lcom/android/keyguard/KeyguardBackgroundView;
.super Landroid/widget/LinearLayout;
.source "KeyguardBackgroundView.java"

# interfaces
.implements Lcom/android/keyguard/CommandQueue$Callbacks;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;,
        Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;,
        Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    }
.end annotation


# instance fields
.field private mBackgroundDrawable:Landroid/graphics/drawable/BitmapDrawable;

.field private mBackgroundRect:Landroid/graphics/Rect;

.field private mCalendar:Ljava/util/Calendar;

.field private mCommandQueue:Lcom/android/keyguard/CommandQueue;

.field private mDeleteButtonView:Landroid/widget/ImageView;

.field private mDeleteButtonVisible:Z

.field private mFormat:Ljava/lang/String;

.field private mFormatChangeObserver:Landroid/database/ContentObserver;

.field private mGridAdapterIcons:Lcom/android/keyguard/GridAdapterIcon;

.field private mHandler:Landroid/os/Handler;

.field private mIntentReceiver:Landroid/content/BroadcastReceiver;

.field private mKeyguardViewManager:Lcom/android/keyguard/KeyguardViewManager;

.field private mKeyguardWidgetPager:Lcom/android/keyguard/KeyguardWidgetPager;

.field private mNotifCounts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mNotifIcons:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList",
            "<",
            "Landroid/graphics/drawable/Drawable;",
            ">;"
        }
    .end annotation
.end field

.field private mOperatorLabel:Lcom/android/keyguard/KeyguardOperatorLabel;

.field private mOperatorLabelVisible:Z

.field private mSmallClockTextView:Landroid/widget/TextView;

.field private mSmallClockVisible:Z

.field private mUseStaticImage:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 86
    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-direct {p0, p1, v0, v1}, Lcom/android/keyguard/KeyguardBackgroundView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 87
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 90
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/KeyguardBackgroundView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 91
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v1, 0x0

    .line 94
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 58
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mBackgroundRect:Landroid/graphics/Rect;

    .line 64
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifIcons:Ljava/util/ArrayList;

    .line 65
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifCounts:Ljava/util/ArrayList;

    .line 66
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mGridAdapterIcons:Lcom/android/keyguard/GridAdapterIcon;

    .line 74
    iput-boolean v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockVisible:Z

    .line 75
    iput-boolean v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabelVisible:Z

    .line 78
    iput-boolean v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mDeleteButtonVisible:Z

    .line 83
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mHandler:Landroid/os/Handler;

    .line 95
    const-string v0, "KeyguardBackGroundView"

    const-string v1, "KeyguardBackgroundView()"

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    .line 96
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardBackgroundView;)Lcom/android/keyguard/KeyguardWidgetPager;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardBackgroundView;

    .prologue
    .line 53
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mKeyguardWidgetPager:Lcom/android/keyguard/KeyguardWidgetPager;

    return-object v0
.end method

.method static synthetic access$102(Lcom/android/keyguard/KeyguardBackgroundView;Ljava/util/Calendar;)Ljava/util/Calendar;
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardBackgroundView;
    .param p1, "x1"    # Ljava/util/Calendar;

    .prologue
    .line 53
    iput-object p1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mCalendar:Ljava/util/Calendar;

    return-object p1
.end method

.method static synthetic access$200(Lcom/android/keyguard/KeyguardBackgroundView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardBackgroundView;

    .prologue
    .line 53
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->updateTime()V

    return-void
.end method

.method static synthetic access$300(Lcom/android/keyguard/KeyguardBackgroundView;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardBackgroundView;

    .prologue
    .line 53
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$400(Lcom/android/keyguard/KeyguardBackgroundView;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardBackgroundView;

    .prologue
    .line 53
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->setDateFormat()V

    return-void
.end method

.method private createDrawableFromBitmap(Landroid/graphics/Bitmap;Z)Landroid/graphics/drawable/BitmapDrawable;
    .locals 30
    .param p1, "bmap"    # Landroid/graphics/Bitmap;
    .param p2, "gradient"    # Z

    .prologue
    .line 165
    if-nez p1, :cond_0

    .line 166
    const/4 v5, 0x0

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mUseStaticImage:Z

    .line 167
    const/4 v5, 0x0

    .line 213
    :goto_0
    return-object v5

    .line 169
    :cond_0
    move-object/from16 v0, p0

    iget-object v5, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v22

    .line 171
    .local v22, "res":Landroid/content/res/Resources;
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-double v15, v5

    .line 172
    .local v15, "bgWidth":D
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-double v13, v5

    .line 173
    .local v13, "bgHeight":D
    invoke-virtual/range {v22 .. v22}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v5

    iget v0, v5, Landroid/content/res/Configuration;->orientation:I

    move/from16 v20, v0

    .line 177
    .local v20, "orient":I
    const/4 v5, 0x2

    move/from16 v0, v20

    if-ne v0, v5, :cond_1

    .line 178
    invoke-virtual/range {v22 .. v22}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v0, v5

    move-wide/from16 v24, v0

    .line 179
    .local v24, "vHeight":D
    invoke-virtual/range {v22 .. v22}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v0, v5

    move-wide/from16 v26, v0

    .line 186
    .local v26, "vWidth":D
    :goto_1
    move-wide/from16 v0, v24

    double-to-float v5, v0

    double-to-float v6, v13

    div-float v19, v5, v6

    .line 190
    .local v19, "fScale":F
    move-wide/from16 v0, v26

    double-to-int v5, v0

    move-wide/from16 v0, v24

    double-to-int v6, v0

    sget-object v7, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v5, v6, v7}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v12

    .line 192
    .local v12, "bBackBit":Landroid/graphics/Bitmap;
    new-instance v17, Landroid/graphics/Canvas;

    move-object/from16 v0, v17

    invoke-direct {v0, v12}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 194
    .local v17, "c":Landroid/graphics/Canvas;
    new-instance v18, Landroid/graphics/RectF;

    const/4 v5, 0x0

    const/4 v6, 0x0

    move-wide/from16 v0, v26

    double-to-int v7, v0

    int-to-float v7, v7

    move-wide/from16 v0, v24

    double-to-int v8, v0

    int-to-float v8, v8

    move-object/from16 v0, v18

    invoke-direct {v0, v5, v6, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 195
    .local v18, "dstRect":Landroid/graphics/RectF;
    new-instance v23, Landroid/graphics/Rect;

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double v5, v15, v5

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double v7, v26, v7

    move/from16 v0, v19

    float-to-double v9, v0

    div-double/2addr v7, v9

    sub-double/2addr v5, v7

    double-to-int v5, v5

    const/4 v6, 0x0

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double v7, v15, v7

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    div-double v9, v26, v9

    move/from16 v0, v19

    float-to-double v0, v0

    move-wide/from16 v28, v0

    div-double v9, v9, v28

    add-double/2addr v7, v9

    double-to-int v7, v7

    double-to-int v8, v13

    move-object/from16 v0, v23

    invoke-direct {v0, v5, v6, v7, v8}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 199
    .local v23, "srcRect":Landroid/graphics/Rect;
    if-eqz p2, :cond_2

    .line 200
    new-instance v4, Landroid/graphics/LinearGradient;

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    div-double v5, v26, v5

    double-to-int v5, v5

    int-to-float v5, v5

    const/4 v6, 0x0

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    div-double v7, v26, v7

    double-to-int v7, v7

    int-to-float v7, v7

    move-wide/from16 v0, v24

    double-to-int v8, v0

    int-to-float v8, v8

    const/high16 v9, 0x66000000

    const/high16 v10, 0x1a000000

    sget-object v11, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v4 .. v11}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    .line 201
    .local v4, "linGrad":Landroid/graphics/LinearGradient;
    new-instance v21, Landroid/graphics/Paint;

    invoke-direct/range {v21 .. v21}, Landroid/graphics/Paint;-><init>()V

    .line 202
    .local v21, "p":Landroid/graphics/Paint;
    const/4 v5, 0x1

    move-object/from16 v0, v21

    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setDither(Z)V

    .line 203
    move-object/from16 v0, v21

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 205
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x2

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    move-object/from16 v2, v23

    move-object/from16 v3, v18

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 206
    move-object/from16 v0, v17

    move-object/from16 v1, v21

    invoke-virtual {v0, v1}, Landroid/graphics/Canvas;->drawPaint(Landroid/graphics/Paint;)V

    .line 211
    .end local v4    # "linGrad":Landroid/graphics/LinearGradient;
    .end local v21    # "p":Landroid/graphics/Paint;
    :goto_2
    const/4 v5, 0x1

    move-object/from16 v0, p0

    iput-boolean v5, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mUseStaticImage:Z

    .line 213
    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    move-object/from16 v0, p0

    iget-object v6, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v6}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-direct {v5, v6, v12}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    goto/16 :goto_0

    .line 182
    .end local v12    # "bBackBit":Landroid/graphics/Bitmap;
    .end local v17    # "c":Landroid/graphics/Canvas;
    .end local v18    # "dstRect":Landroid/graphics/RectF;
    .end local v19    # "fScale":F
    .end local v23    # "srcRect":Landroid/graphics/Rect;
    .end local v24    # "vHeight":D
    .end local v26    # "vWidth":D
    :cond_1
    invoke-virtual/range {v22 .. v22}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v0, v5

    move-wide/from16 v26, v0

    .line 183
    .restart local v26    # "vWidth":D
    invoke-virtual/range {v22 .. v22}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v5

    iget v5, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v0, v5

    move-wide/from16 v24, v0

    .restart local v24    # "vHeight":D
    goto/16 :goto_1

    .line 209
    .restart local v12    # "bBackBit":Landroid/graphics/Bitmap;
    .restart local v17    # "c":Landroid/graphics/Canvas;
    .restart local v18    # "dstRect":Landroid/graphics/RectF;
    .restart local v19    # "fScale":F
    .restart local v23    # "srcRect":Landroid/graphics/Rect;
    :cond_2
    const/4 v5, 0x0

    move-object/from16 v0, v17

    move-object/from16 v1, p1

    move-object/from16 v2, v23

    move-object/from16 v3, v18

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_2
.end method

.method private initNotificationData()V
    .locals 2

    .prologue
    .line 278
    new-instance v0, Lcom/android/keyguard/CommandQueue;

    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-direct {v0, p0, v1}, Lcom/android/keyguard/CommandQueue;-><init>(Lcom/android/keyguard/CommandQueue$Callbacks;Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mCommandQueue:Lcom/android/keyguard/CommandQueue;

    .line 279
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->refreshNotificationIcons()V

    .line 280
    return-void
.end method

.method private refreshNotificationIcons()V
    .locals 18

    .prologue
    .line 284
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifIcons:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 285
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifCounts:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 287
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 289
    .local v14, "notifIconEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;>;"
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v2

    invoke-virtual {v2}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getNotifications()[Landroid/service/notification/StatusBarNotification;

    move-result-object v7

    .line 290
    .local v7, "activeNotifications":[Landroid/service/notification/StatusBarNotification;
    if-nez v7, :cond_1

    .line 328
    :cond_0
    :goto_0
    return-void

    .line 293
    :cond_1
    new-instance v17, Ljava/util/ArrayList;

    invoke-direct/range {v17 .. v17}, Ljava/util/ArrayList;-><init>()V

    .line 294
    .local v17, "tmpEntries":Ljava/util/ArrayList;, "Ljava/util/ArrayList<Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;>;"
    move-object v8, v7

    .local v8, "arr$":[Landroid/service/notification/StatusBarNotification;
    array-length v13, v8

    .local v13, "len$":I
    const/4 v11, 0x0

    .local v11, "i$":I
    :goto_1
    if-ge v11, v13, :cond_4

    aget-object v16, v8, v11

    .line 295
    .local v16, "statusBarNotification":Landroid/service/notification/StatusBarNotification;
    const/4 v3, 0x0

    .line 296
    .local v3, "icon":I
    invoke-virtual/range {v16 .. v16}, Landroid/service/notification/StatusBarNotification;->getNotification()Landroid/app/Notification;

    move-result-object v15

    .line 297
    .local v15, "notification":Landroid/app/Notification;
    if-eqz v15, :cond_2

    iget v3, v15, Landroid/app/Notification;->icon:I

    .line 298
    :cond_2
    if-eqz v3, :cond_3

    .line 299
    new-instance v1, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    invoke-virtual/range {v16 .. v16}, Landroid/service/notification/StatusBarNotification;->getPackageName()Ljava/lang/String;

    move-result-object v2

    iget-wide v4, v15, Landroid/app/Notification;->when:J

    iget v6, v15, Landroid/app/Notification;->iconLevel:I

    invoke-direct/range {v1 .. v6}, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;-><init>(Ljava/lang/String;IJI)V

    .line 300
    .local v1, "iconEntry":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    move-object/from16 v0, v17

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 294
    .end local v1    # "iconEntry":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    :cond_3
    add-int/lit8 v11, v11, 0x1

    goto :goto_1

    .line 304
    .end local v3    # "icon":I
    .end local v15    # "notification":Landroid/app/Notification;
    .end local v16    # "statusBarNotification":Landroid/service/notification/StatusBarNotification;
    :cond_4
    invoke-static/range {v17 .. v17}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 305
    invoke-virtual/range {v17 .. v17}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    .local v11, "i$":Ljava/util/Iterator;
    :goto_2
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    .line 306
    .local v10, "entry":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    .line 307
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 310
    :cond_5
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v12

    .line 311
    .local v12, "idx":I
    invoke-virtual {v14, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    iget v4, v2, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mCount:I

    add-int/lit8 v4, v4, 0x1

    iput v4, v2, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mCount:I

    goto :goto_2

    .line 315
    .end local v10    # "entry":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    .end local v12    # "idx":I
    :cond_6
    invoke-virtual {v14}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :cond_7
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_8

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    .line 316
    .restart local v10    # "entry":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifIcons:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x7

    if-lt v2, v4, :cond_9

    .line 325
    .end local v10    # "entry":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    :cond_8
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mGridAdapterIcons:Lcom/android/keyguard/GridAdapterIcon;

    if-eqz v2, :cond_0

    .line 326
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mGridAdapterIcons:Lcom/android/keyguard/GridAdapterIcon;

    invoke-virtual {v2}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    goto/16 :goto_0

    .line 317
    .restart local v10    # "entry":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    :cond_9
    move-object/from16 v0, p0

    iget-object v2, v0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v4, v10, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    iget v5, v10, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIcon:I

    invoke-static {v2, v4, v5}, Landroid/app/IconMetaData;->getIcon(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    .line 318
    .local v9, "drawable":Landroid/graphics/drawable/Drawable;
    if-eqz v9, :cond_7

    .line 319
    iget v2, v10, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIconLevel:I

    invoke-virtual {v9, v2}, Landroid/graphics/drawable/Drawable;->setLevel(I)Z

    .line 320
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifIcons:Ljava/util/ArrayList;

    invoke-virtual {v2, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 321
    move-object/from16 v0, p0

    iget-object v2, v0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifCounts:Ljava/util/ArrayList;

    iget v4, v10, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mCount:I

    invoke-static {v4}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3
.end method

.method private setDateFormat()V
    .locals 1

    .prologue
    .line 376
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_24h

    invoke-static {v0}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v0

    if-eqz v0, :cond_0

    :cond_24h
    const-string v0, "HH:mm"

    :goto_0
    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormat:Ljava/lang/String;

    .line 378
    return-void

    .line 376
    :cond_0
    const-string v0, "h:mm"

    goto :goto_0
.end method

.method private updateTime()V
    .locals 4

    .prologue
    .line 381
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockTextView:Landroid/widget/TextView;

    if-nez v1, :cond_tv_ok

    return-void

    :cond_tv_ok
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mCalendar:Ljava/util/Calendar;

    if-nez v1, :cond_cal_ok

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mCalendar:Ljava/util/Calendar;

    :cond_cal_ok
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, Ljava/util/Calendar;->setTimeInMillis(J)V

    .line 382
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormat:Ljava/lang/String;

    if-nez v1, :cond_fmt_ok

    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->setDateFormat()V

    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormat:Ljava/lang/String;

    if-nez v1, :cond_fmt_ok

    const-string v1, "HH:mm"

    :cond_fmt_ok
    iget-object v2, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mCalendar:Ljava/util/Calendar;

    invoke-static {v1, v2}, Landroid/text/format/DateFormat;->format(Ljava/lang/CharSequence;Ljava/util/Calendar;)Ljava/lang/CharSequence;

    move-result-object v0

    .line 383
    .local v0, "newTime":Ljava/lang/CharSequence;
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockTextView:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 384
    return-void
.end method


# virtual methods
.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .locals 2
    .param p1, "canvas"    # Landroid/graphics/Canvas;

    .prologue
    .line 223
    const/4 v0, 0x0

    .line 224
    .local v0, "bg":Landroid/graphics/drawable/Drawable;
    iget-boolean v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mUseStaticImage:Z

    if-eqz v1, :cond_1

    .line 225
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mBackgroundDrawable:Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v1, :cond_0

    .line 226
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mBackgroundDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 234
    :cond_0
    :goto_0
    if-nez v0, :cond_2

    .line 238
    :goto_1
    return-void

    .line 230
    :cond_1
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mKeyguardViewManager:Lcom/android/keyguard/KeyguardViewManager;

    if-eqz v1, :cond_0

    .line 231
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mKeyguardViewManager:Lcom/android/keyguard/KeyguardViewManager;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardViewManager;->getBackground()Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_0

    .line 235
    :cond_2
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mBackgroundRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 236
    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 237
    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchDraw(Landroid/graphics/Canvas;)V

    goto :goto_1
.end method

.method public notificationAdded()V
    .locals 0

    .prologue
    .line 477
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->refreshNotificationIcons()V

    .line 478
    return-void
.end method

.method public notificationRemoved()V
    .locals 0

    .prologue
    .line 482
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->refreshNotificationIcons()V

    .line 483
    return-void
.end method

.method protected onAttachedToWindow()V
    .locals 6

    .prologue
    const/4 v4, 0x0

    .line 110
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 113
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-nez v0, :cond_0

    .line 114
    new-instance v0, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardBackgroundView$TimeChangedReceiver;-><init>(Lcom/android/keyguard/KeyguardBackgroundView;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 115
    new-instance v3, Landroid/content/IntentFilter;

    invoke-direct {v3}, Landroid/content/IntentFilter;-><init>()V

    .line 116
    .local v3, "filter":Landroid/content/IntentFilter;
    const-string v0, "android.intent.action.TIME_TICK"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 117
    const-string v0, "android.intent.action.TIME_SET"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 118
    const-string v0, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {v3, v0}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 119
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    sget-object v2, Landroid/os/UserHandle;->OWNER:Landroid/os/UserHandle;

    move-object v5, v4

    invoke-virtual/range {v0 .. v5}, Landroid/content/Context;->registerReceiverAsUser(Landroid/content/BroadcastReceiver;Landroid/os/UserHandle;Landroid/content/IntentFilter;Ljava/lang/String;Landroid/os/Handler;)Landroid/content/Intent;

    .line 123
    .end local v3    # "filter":Landroid/content/IntentFilter;
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    if-nez v0, :cond_1

    .line 124
    new-instance v0, Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;-><init>(Lcom/android/keyguard/KeyguardBackgroundView;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    .line 125
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    sget-object v1, Landroid/provider/Settings$System;->CONTENT_URI:Landroid/net/Uri;

    const/4 v2, 0x1

    iget-object v4, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1, v2, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 129
    :cond_1
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->updateTime()V

    .line 130
    return-void
.end method

.method protected onDetachedFromWindow()V
    .locals 3

    .prologue
    const/4 v2, 0x0

    .line 134
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 135
    iput-object v2, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mKeyguardViewManager:Lcom/android/keyguard/KeyguardViewManager;

    .line 137
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mCommandQueue:Lcom/android/keyguard/CommandQueue;

    invoke-virtual {v0}, Lcom/android/keyguard/CommandQueue;->unRegister()V

    .line 139
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    if-eqz v0, :cond_0

    .line 140
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 142
    :cond_0
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    if-eqz v0, :cond_1

    .line 143
    iget-object v0, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    invoke-virtual {v0, v1}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 147
    :cond_1
    iput-object v2, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mFormatChangeObserver:Landroid/database/ContentObserver;

    .line 148
    iput-object v2, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mIntentReceiver:Landroid/content/BroadcastReceiver;

    .line 149
    return-void
.end method

.method protected onFinishInflate()V
    .locals 4

    .prologue
    .line 242
    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    .line 244
    const v1, 0x7f080026

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockTextView:Landroid/widget/TextView;

    .line 245
    const v1, 0x7f080027

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/android/keyguard/KeyguardOperatorLabel;

    iput-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabel:Lcom/android/keyguard/KeyguardOperatorLabel;

    .line 246
    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object v1

    iput-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mCalendar:Ljava/util/Calendar;

    .line 247
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->setDateFormat()V

    .line 249
    const v1, 0x7f080028

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    iput-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mDeleteButtonView:Landroid/widget/ImageView;

    .line 250
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mDeleteButtonView:Landroid/widget/ImageView;

    new-instance v2, Lcom/android/keyguard/KeyguardBackgroundView$1;

    invoke-direct {v2, p0}, Lcom/android/keyguard/KeyguardBackgroundView$1;-><init>(Lcom/android/keyguard/KeyguardBackgroundView;)V

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 267
    new-instance v1, Lcom/android/keyguard/GridAdapterIcon;

    iget-object v2, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mNotifIcons:Ljava/util/ArrayList;

    invoke-direct {v1, v2, v3}, Lcom/android/keyguard/GridAdapterIcon;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mGridAdapterIcons:Lcom/android/keyguard/GridAdapterIcon;

    .line 268
    const v1, 0x7f080024

    invoke-virtual {p0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/GridView;

    .line 269
    .local v0, "gridViewIcons":Landroid/widget/GridView;
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mGridAdapterIcons:Lcom/android/keyguard/GridAdapterIcon;

    invoke-virtual {v0, v1}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 272
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/AdapterView;->setFocusable(Z)V

    .line 274
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardBackgroundView;->initNotificationData()V

    .line 275
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 2
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    const/4 v1, 0x0

    .line 153
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 154
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mBackgroundRect:Landroid/graphics/Rect;

    invoke-virtual {v0, v1, v1, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 155
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 156
    return-void
.end method

.method public resetBackground()V
    .locals 1

    .prologue
    .line 217
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mUseStaticImage:Z

    .line 218
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 219
    return-void
.end method

.method public setBackgroundImage(Landroid/graphics/Bitmap;Z)V
    .locals 3
    .param p1, "bmap"    # Landroid/graphics/Bitmap;
    .param p2, "gradient"    # Z

    .prologue
    .line 159
    invoke-direct {p0, p1, p2}, Lcom/android/keyguard/KeyguardBackgroundView;->createDrawableFromBitmap(Landroid/graphics/Bitmap;Z)Landroid/graphics/drawable/BitmapDrawable;

    move-result-object v0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mBackgroundDrawable:Landroid/graphics/drawable/BitmapDrawable;

    .line 160
    const-string v0, "KeyguardBackGroundView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setBackgroundImage(Bitmap) : ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ") "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-object v2, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mBackgroundDrawable:Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 162
    return-void
.end method

.method public setDeleteButtonVisibility(Z)V
    .locals 2
    .param p1, "show"    # Z

    .prologue
    .line 469
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mDeleteButtonVisible:Z

    if-eq p1, v0, :cond_0

    .line 470
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mDeleteButtonVisible:Z

    .line 471
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mDeleteButtonView:Landroid/widget/ImageView;

    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mDeleteButtonVisible:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 473
    :cond_0
    return-void

    .line 471
    :cond_1
    const/16 v0, 0x8

    goto :goto_0
.end method

.method public setOperatorLabelAlpha(F)V
    .locals 1
    .param p1, "alpha"    # F

    .prologue
    .line 460
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabel:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 461
    return-void
.end method

.method public setOperatorLabelVisibility(Z)V
    .locals 2
    .param p1, "show"    # Z

    .prologue
    .line 453
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabel:Lcom/android/keyguard/KeyguardOperatorLabel;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardOperatorLabel;->isKeyguardOperatorLabelEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabelVisible:Z

    if-eq p1, v0, :cond_0

    .line 454
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabelVisible:Z

    .line 455
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabel:Lcom/android/keyguard/KeyguardOperatorLabel;

    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mOperatorLabelVisible:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 457
    :cond_0
    return-void

    .line 455
    :cond_1
    const/16 v0, 0x8

    goto :goto_0
.end method

.method public setPagedView(Lcom/android/keyguard/KeyguardWidgetPager;)V
    .locals 3
    .param p1, "pagedView"    # Lcom/android/keyguard/KeyguardWidgetPager;

    .prologue
    .line 104
    const-string v0, "KeyguardBackGroundView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setPagedView("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 105
    iput-object p1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mKeyguardWidgetPager:Lcom/android/keyguard/KeyguardWidgetPager;

    .line 106
    return-void
.end method

.method public setSmallClockAlpha(F)V
    .locals 1
    .param p1, "alpha"    # F

    .prologue
    .line 464
    iget-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockTextView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/view/View;->setAlpha(F)V

    .line 465
    return-void
.end method

.method public setSmallClockVisibility(Z)V
    .locals 2
    .param p1, "show"    # Z

    .prologue
    .line 446
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockVisible:Z

    if-eq p1, v0, :cond_0

    .line 447
    iput-boolean p1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockVisible:Z

    .line 448
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockTextView:Landroid/widget/TextView;

    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mSmallClockVisible:Z

    if-eqz v0, :cond_1

    const/4 v0, 0x0

    :goto_0
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 450
    :cond_0
    return-void

    .line 448
    :cond_1
    const/16 v0, 0x8

    goto :goto_0
.end method

.method public setViewManager(Lcom/android/keyguard/KeyguardViewManager;)V
    .locals 3
    .param p1, "viewMgr"    # Lcom/android/keyguard/KeyguardViewManager;

    .prologue
    .line 99
    const-string v0, "KeyguardBackGroundView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setViewManager("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ")"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 100
    iput-object p1, p0, Lcom/android/keyguard/KeyguardBackgroundView;->mKeyguardViewManager:Lcom/android/keyguard/KeyguardViewManager;

    .line 101
    return-void
.end method
