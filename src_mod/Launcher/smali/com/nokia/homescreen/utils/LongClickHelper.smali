.class public Lcom/nokia/homescreen/utils/LongClickHelper;
.super Ljava/lang/Object;
.source "LongClickHelper.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;
    }
.end annotation


# static fields
.field private static final LONG_PRESS_TIMEOUT:J


# instance fields
.field private mHasPerformedLongPress:Z

.field private mPendingCheckForLongPress:Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

.field private final mView:Landroid/view/View;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .prologue
    .line 18
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    int-to-long v0, v0

    sput-wide v0, Lcom/nokia/homescreen/utils/LongClickHelper;->LONG_PRESS_TIMEOUT:J

    return-void
.end method

.method public constructor <init>(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mView:Landroid/view/View;

    .line 37
    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/utils/LongClickHelper;)Landroid/view/View;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/utils/LongClickHelper;

    .prologue
    .line 17
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mView:Landroid/view/View;

    return-object v0
.end method

.method static synthetic access$100(Lcom/nokia/homescreen/utils/LongClickHelper;)Z
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/utils/LongClickHelper;

    .prologue
    .line 17
    iget-boolean v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mHasPerformedLongPress:Z

    return v0
.end method

.method static synthetic access$102(Lcom/nokia/homescreen/utils/LongClickHelper;Z)Z
    .locals 0
    .param p0, "x0"    # Lcom/nokia/homescreen/utils/LongClickHelper;
    .param p1, "x1"    # Z

    .prologue
    .line 17
    iput-boolean p1, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mHasPerformedLongPress:Z

    return p1
.end method


# virtual methods
.method public cancelLongPress()V
    .locals 2

    .prologue
    .line 49
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mHasPerformedLongPress:Z

    .line 50
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mPendingCheckForLongPress:Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

    if-eqz v0, :cond_0

    .line 51
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mPendingCheckForLongPress:Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

    invoke-virtual {v0, v1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 52
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mPendingCheckForLongPress:Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

    .line 54
    :cond_0
    return-void
.end method

.method public hasPerformedLongPress()Z
    .locals 1

    .prologue
    .line 57
    iget-boolean v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mHasPerformedLongPress:Z

    return v0
.end method

.method public postCheckForLongPress()V
    .locals 4

    .prologue
    .line 40
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mHasPerformedLongPress:Z

    .line 42
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mPendingCheckForLongPress:Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

    if-nez v0, :cond_0

    .line 43
    new-instance v0, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;-><init>(Lcom/nokia/homescreen/utils/LongClickHelper;)V

    iput-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mPendingCheckForLongPress:Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

    .line 45
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mView:Landroid/view/View;

    iget-object v1, p0, Lcom/nokia/homescreen/utils/LongClickHelper;->mPendingCheckForLongPress:Lcom/nokia/homescreen/utils/LongClickHelper$CheckForLongPress;

    sget-wide v2, Lcom/nokia/homescreen/utils/LongClickHelper;->LONG_PRESS_TIMEOUT:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 46
    return-void
.end method
