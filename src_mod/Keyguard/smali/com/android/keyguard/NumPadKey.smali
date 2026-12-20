.class public Lcom/android/keyguard/NumPadKey;
.super Landroid/widget/Button;
.source "NumPadKey.java"


# instance fields
.field private mAudioManager:Landroid/media/AudioManager;

.field mDigit:I

.field mEnableHaptics:Z

.field private mListener:Landroid/view/View$OnClickListener;

.field mTextView:Lcom/android/keyguard/KeyguardTextView;

.field mTextViewResId:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 55
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/keyguard/NumPadKey;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 56
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 59
    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lcom/android/keyguard/NumPadKey;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 60
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 4
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    const/4 v3, 0x0

    .line 63
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/Button;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    const/4 v2, -0x1

    iput v2, p0, Lcom/android/keyguard/NumPadKey;->mDigit:I

    .line 38
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/android/keyguard/NumPadKey;->mTextView:Lcom/android/keyguard/KeyguardTextView;

    .line 42
    new-instance v2, Lcom/android/keyguard/NumPadKey$1;

    invoke-direct {v2, p0}, Lcom/android/keyguard/NumPadKey$1;-><init>(Lcom/android/keyguard/NumPadKey;)V

    iput-object v2, p0, Lcom/android/keyguard/NumPadKey;->mListener:Landroid/view/View$OnClickListener;

    .line 65
    sget-object v2, Lcom/android/keyguard/R$styleable;->NumPadKey:[I

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v0

    .line 66
    .local v0, "a":Landroid/content/res/TypedArray;
    iget v2, p0, Lcom/android/keyguard/NumPadKey;->mDigit:I

    invoke-virtual {v0, v3, v2}, Landroid/content/res/TypedArray;->getInt(II)I

    move-result v2

    iput v2, p0, Lcom/android/keyguard/NumPadKey;->mDigit:I

    .line 67
    const/4 v2, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/android/keyguard/NumPadKey;->setTextViewResId(I)V

    .line 69
    iget-object v2, p0, Lcom/android/keyguard/NumPadKey;->mListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 70
    new-instance v2, Lcom/android/keyguard/LiftToActivateListener;

    invoke-direct {v2, p1}, Lcom/android/keyguard/LiftToActivateListener;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    .line 71
    new-instance v2, Lcom/android/keyguard/ObscureSpeechDelegate;

    invoke-direct {v2, p1}, Lcom/android/keyguard/ObscureSpeechDelegate;-><init>(Landroid/content/Context;)V

    invoke-virtual {p0, v2}, Landroid/view/View;->setAccessibilityDelegate(Landroid/view/View$AccessibilityDelegate;)V

    .line 74
    invoke-virtual {p0, v3}, Landroid/view/View;->setSoundEffectsEnabled(Z)V

    .line 75
    const-string v2, "audio"

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/media/AudioManager;

    iput-object v2, p0, Lcom/android/keyguard/NumPadKey;->mAudioManager:Landroid/media/AudioManager;

    .line 77
    new-instance v2, Lcom/android/internal/widget/LockPatternUtils;

    invoke-direct {v2, p1}, Lcom/android/internal/widget/LockPatternUtils;-><init>(Landroid/content/Context;)V

    invoke-virtual {v2}, Lcom/android/internal/widget/LockPatternUtils;->isTactileFeedbackEnabled()Z

    move-result v2

    iput-boolean v2, p0, Lcom/android/keyguard/NumPadKey;->mEnableHaptics:Z

    .line 79
    new-instance v1, Landroid/text/SpannableStringBuilder;

    invoke-direct {v1}, Landroid/text/SpannableStringBuilder;-><init>()V

    .line 80
    .local v1, "builder":Landroid/text/SpannableStringBuilder;
    iget v2, p0, Lcom/android/keyguard/NumPadKey;->mDigit:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    .line 81
    invoke-virtual {p0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 82
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/NumPadKey;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/NumPadKey;

    .prologue
    .line 35
    invoke-direct {p0}, Lcom/android/keyguard/NumPadKey;->findTextView()V

    return-void
.end method

.method private findTextView()V
    .locals 3

    .prologue
    .line 102
    iget-object v1, p0, Lcom/android/keyguard/NumPadKey;->mTextView:Lcom/android/keyguard/KeyguardTextView;

    if-nez v1, :cond_0

    .line 103
    iget v1, p0, Lcom/android/keyguard/NumPadKey;->mTextViewResId:I

    if-lez v1, :cond_0

    .line 104
    invoke-virtual {p0}, Landroid/view/View;->getRootView()Landroid/view/View;

    move-result-object v1

    iget v2, p0, Lcom/android/keyguard/NumPadKey;->mTextViewResId:I

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 105
    .local v0, "v":Landroid/view/View;
    if-eqz v0, :cond_0

    instance-of v1, v0, Landroid/widget/TextView;

    if-eqz v1, :cond_0

    .line 106
    check-cast v0, Lcom/android/keyguard/KeyguardTextView;

    .end local v0    # "v":Landroid/view/View;
    iput-object v0, p0, Lcom/android/keyguard/NumPadKey;->mTextView:Lcom/android/keyguard/KeyguardTextView;

    .line 110
    :cond_0
    return-void
.end method


# virtual methods
.method public doHapticKeyClick()V
    .locals 3

    .prologue
    .line 125
    invoke-static {}, Lcom/android/keyguard/KeyguardViewMediator;->getInstance()Lcom/android/keyguard/KeyguardViewMediator;

    move-result-object v0

    .line 126
    .local v0, "inst":Lcom/android/keyguard/KeyguardViewMediator;
    if-eqz v0, :cond_0

    .line 127
    const-wide/16 v1, 0x1388

    invoke-virtual {v0, v1, v2}, Lcom/android/keyguard/KeyguardViewMediator;->userActivity(J)V

    .line 129
    :cond_0
    iget-boolean v1, p0, Lcom/android/keyguard/NumPadKey;->mEnableHaptics:Z

    if-eqz v1, :cond_1

    .line 130
    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-virtual {p0, v1, v2}, Landroid/view/View;->performHapticFeedback(II)Z

    .line 134
    :cond_1
    return-void
.end method

.method public onDetachedFromWindow()V
    .locals 1

    .prologue
    .line 86
    invoke-super {p0}, Landroid/widget/Button;->onDetachedFromWindow()V

    .line 89
    const/4 v0, 0x0

    sput-boolean v0, Lcom/android/keyguard/ObscureSpeechDelegate;->sAnnouncedHeadset:Z

    .line 90
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 2
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 114
    invoke-direct {p0}, Lcom/android/keyguard/NumPadKey;->findTextView()V

    .line 115
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    if-nez v0, :cond_0

    iget-object v0, p0, Lcom/android/keyguard/NumPadKey;->mTextView:Lcom/android/keyguard/KeyguardTextView;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/keyguard/NumPadKey;->mTextView:Lcom/android/keyguard/KeyguardTextView;

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardTextView;->isSpecialDisable()Z

    move-result v0

    if-nez v0, :cond_0

    .line 117
    iget-object v0, p0, Lcom/android/keyguard/NumPadKey;->mAudioManager:Landroid/media/AudioManager;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->playSoundEffect(I)V

    .line 118
    invoke-virtual {p0}, Lcom/android/keyguard/NumPadKey;->doHapticKeyClick()V

    .line 120
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/TextView;->onTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0
.end method

.method public setTextViewResId(I)V
    .locals 1
    .param p1, "resId"    # I

    .prologue
    .line 97
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/keyguard/NumPadKey;->mTextView:Lcom/android/keyguard/KeyguardTextView;

    .line 98
    iput p1, p0, Lcom/android/keyguard/NumPadKey;->mTextViewResId:I

    .line 99
    return-void
.end method
