.class public Lcom/android/keyguard/KeyguardSlideView;
.super Landroid/widget/LinearLayout;
.source "KeyguardSlideView.java"

# interfaces
.implements Lcom/android/keyguard/KeyguardSecurityView;


# static fields
.field private static final DEBUG:Z


# instance fields
.field private halfWay:I

.field private mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

.field private final mDismisser:Ljava/lang/Runnable;

.field private final mHandler:Landroid/os/Handler;

.field private pastHalfway:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 23
    sget-boolean v0, Lcom/android/keyguard/KeyguardHostView;->DEBUG:Z

    sput-boolean v0, Lcom/android/keyguard/KeyguardSlideView;->DEBUG:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 44
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/keyguard/KeyguardSlideView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 45
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    const/4 v0, 0x0

    .line 48
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 26
    iput v0, p0, Lcom/android/keyguard/KeyguardSlideView;->halfWay:I

    .line 28
    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardSlideView;->pastHalfway:Z

    .line 29
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardSlideView;->mHandler:Landroid/os/Handler;

    .line 31
    new-instance v0, Lcom/android/keyguard/KeyguardSlideView$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardSlideView$1;-><init>(Lcom/android/keyguard/KeyguardSlideView;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardSlideView;->mDismisser:Ljava/lang/Runnable;

    .line 49
    sget-boolean v0, Lcom/android/keyguard/KeyguardSlideView;->DEBUG:Z

    if-eqz v0, :cond_0

    const-string v0, "KeyguardSlideView"

    const-string v1, "KeyguardSlideView()"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 50
    :cond_0
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardSlideView;)Lcom/android/keyguard/KeyguardSecurityCallback;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardSlideView;

    .prologue
    .line 22
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSlideView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    return-object v0
.end method


# virtual methods
.method public disableInput(Z)V
    .locals 0
    .param p1, "disabled"    # Z

    .prologue
    .line 133
    return-void
.end method

.method public hideBouncer(I)V
    .locals 0
    .param p1, "duration"    # I

    .prologue
    .line 100
    return-void
.end method

.method public hideText(Z)V
    .locals 0
    .param p1, "hide"    # Z

    .prologue
    .line 129
    return-void
.end method

.method public isHideable()Z
    .locals 1

    .prologue
    .line 104
    const/4 v0, 0x1

    return v0
.end method

.method public needsInput()Z
    .locals 1

    .prologue
    .line 82
    const/4 v0, 0x0

    return v0
.end method

.method public onKeyguardScrollFinished(ZZ)Z
    .locals 4
    .param p1, "visible"    # Z
    .param p2, "input"    # Z

    .prologue
    .line 120
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardSlideView;->pastHalfway:Z

    if-eqz v0, :cond_0

    if-eqz p2, :cond_1

    :cond_0
    if-eqz p1, :cond_2

    .line 121
    :cond_1
    iget-object v0, p0, Lcom/android/keyguard/KeyguardSlideView;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardSlideView;->mDismisser:Ljava/lang/Runnable;

    const-wide/16 v2, 0xf

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 123
    :cond_2
    sget-boolean v0, Lcom/android/keyguard/KeyguardSlideView;->DEBUG:Z

    if-eqz v0, :cond_3

    const-string v0, "KeyguardSlideView"

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "onKeyguardScrollFinished("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, ","

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "), pastHalfway = "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    iget-boolean v2, p0, Lcom/android/keyguard/KeyguardSlideView;->pastHalfway:Z

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 124
    :cond_3
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardSlideView;->pastHalfway:Z

    if-nez v0, :cond_4

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_4
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public onKeyguardScrolled(II)V
    .locals 1
    .param p1, "x"    # I
    .param p2, "y"    # I

    .prologue
    .line 109
    iget v0, p0, Lcom/android/keyguard/KeyguardSlideView;->halfWay:I

    if-lt p2, v0, :cond_0

    .line 110
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardSlideView;->pastHalfway:Z

    .line 113
    :cond_0
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardSlideView;->pastHalfway:Z

    if-eqz v0, :cond_1

    iget v0, p0, Lcom/android/keyguard/KeyguardSlideView;->halfWay:I

    if-ge p2, v0, :cond_1

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardSlideView;->pastHalfway:Z

    .line 116
    :cond_1
    return-void
.end method

.method protected onMeasure(II)V
    .locals 3
    .param p1, "widthMeasureSpec"    # I
    .param p2, "heightMeasureSpec"    # I

    .prologue
    .line 54
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    .line 55
    .local v0, "dm":Landroid/util/DisplayMetrics;
    iget v1, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    div-int/lit8 v1, v1, 0x2

    iput v1, p0, Lcom/android/keyguard/KeyguardSlideView;->halfWay:I

    .line 56
    iget v1, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v2, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {p0, v1, v2}, Landroid/view/View;->setMeasuredDimension(II)V

    .line 57
    return-void
.end method

.method public onPause()V
    .locals 0

    .prologue
    .line 74
    return-void
.end method

.method public onResume(I)V
    .locals 0
    .param p1, "reason"    # I

    .prologue
    .line 78
    return-void
.end method

.method public reset()V
    .locals 0

    .prologue
    .line 70
    return-void
.end method

.method public setKeyguardCallback(Lcom/android/keyguard/KeyguardSecurityCallback;)V
    .locals 0
    .param p1, "callback"    # Lcom/android/keyguard/KeyguardSecurityCallback;

    .prologue
    .line 61
    iput-object p1, p0, Lcom/android/keyguard/KeyguardSlideView;->mCallback:Lcom/android/keyguard/KeyguardSecurityCallback;

    .line 62
    return-void
.end method

.method public setLockPatternUtils(Lcom/android/internal/widget/LockPatternUtils;)V
    .locals 0
    .param p1, "utils"    # Lcom/android/internal/widget/LockPatternUtils;

    .prologue
    .line 66
    return-void
.end method

.method public showBouncer(I)V
    .locals 0
    .param p1, "duration"    # I

    .prologue
    .line 96
    return-void
.end method

.method public showUsabilityHint()V
    .locals 0

    .prologue
    .line 92
    return-void
.end method
