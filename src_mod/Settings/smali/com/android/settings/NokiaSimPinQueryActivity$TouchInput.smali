.class public Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;
.super Ljava/lang/Object;
.source "NokiaSimPinQueryActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/NokiaSimPinQueryActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4
    name = "TouchInput"
.end annotation


# instance fields
.field protected mEight:Landroid/widget/TextView;

.field protected mFive:Landroid/widget/TextView;

.field protected mFour:Landroid/widget/TextView;

.field protected mNine:Landroid/widget/TextView;

.field protected mOne:Landroid/widget/TextView;

.field protected mSeven:Landroid/widget/TextView;

.field protected mSix:Landroid/widget/TextView;

.field protected mThree:Landroid/widget/TextView;

.field protected mTwo:Landroid/widget/TextView;

.field protected mZero:Landroid/widget/TextView;

.field final synthetic this$0:Lcom/android/settings/NokiaSimPinQueryActivity;


# direct methods
.method protected constructor <init>(Lcom/android/settings/NokiaSimPinQueryActivity;Landroid/view/View;)V
    .locals 2
    .param p2, "view"    # Landroid/view/View;

    .prologue
    .line 353
    iput-object p1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 354
    const v0, 0x7f080165

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mZero:Landroid/widget/TextView;

    .line 355
    const v0, 0x7f08015b

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mOne:Landroid/widget/TextView;

    .line 356
    const v0, 0x7f08015c

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mTwo:Landroid/widget/TextView;

    .line 357
    const v0, 0x7f08015d

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mThree:Landroid/widget/TextView;

    .line 358
    const v0, 0x7f08015e

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFour:Landroid/widget/TextView;

    .line 359
    const v0, 0x7f08015f

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFive:Landroid/widget/TextView;

    .line 360
    const v0, 0x7f080160

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSix:Landroid/widget/TextView;

    .line 361
    const v0, 0x7f080161

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSeven:Landroid/widget/TextView;

    .line 362
    const v0, 0x7f080162

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mEight:Landroid/widget/TextView;

    .line 363
    const v0, 0x7f080163

    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mNine:Landroid/widget/TextView;

    .line 365
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mZero:Landroid/widget/TextView;

    const-string v1, "0"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 366
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mOne:Landroid/widget/TextView;

    const-string v1, "1"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 367
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mTwo:Landroid/widget/TextView;

    const-string v1, "2"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 368
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mThree:Landroid/widget/TextView;

    const-string v1, "3"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 369
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFour:Landroid/widget/TextView;

    const-string v1, "4"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 370
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFive:Landroid/widget/TextView;

    const-string v1, "5"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 371
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSix:Landroid/widget/TextView;

    const-string v1, "6"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 372
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSeven:Landroid/widget/TextView;

    const-string v1, "7"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 373
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mEight:Landroid/widget/TextView;

    const-string v1, "8"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 374
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mNine:Landroid/widget/TextView;

    const-string v1, "9"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 376
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mZero:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 377
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mOne:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 378
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mTwo:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 379
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mThree:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 380
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFour:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 381
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFive:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 382
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSix:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 383
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSeven:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 384
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mEight:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 385
    iget-object v0, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mNine:Landroid/widget/TextView;

    invoke-virtual {v0, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 386
    return-void
.end method


# virtual methods
.method protected checkDigit(Landroid/view/View;)I
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 397
    const/4 v0, -0x1

    .line 398
    .local v0, "digit":I
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mZero:Landroid/widget/TextView;

    if-ne p1, v1, :cond_1

    .line 399
    const/4 v0, 0x0

    .line 419
    :cond_0
    :goto_0
    return v0

    .line 400
    :cond_1
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mOne:Landroid/widget/TextView;

    if-ne p1, v1, :cond_2

    .line 401
    const/4 v0, 0x1

    goto :goto_0

    .line 402
    :cond_2
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mTwo:Landroid/widget/TextView;

    if-ne p1, v1, :cond_3

    .line 403
    const/4 v0, 0x2

    goto :goto_0

    .line 404
    :cond_3
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mThree:Landroid/widget/TextView;

    if-ne p1, v1, :cond_4

    .line 405
    const/4 v0, 0x3

    goto :goto_0

    .line 406
    :cond_4
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFour:Landroid/widget/TextView;

    if-ne p1, v1, :cond_5

    .line 407
    const/4 v0, 0x4

    goto :goto_0

    .line 408
    :cond_5
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mFive:Landroid/widget/TextView;

    if-ne p1, v1, :cond_6

    .line 409
    const/4 v0, 0x5

    goto :goto_0

    .line 410
    :cond_6
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSix:Landroid/widget/TextView;

    if-ne p1, v1, :cond_7

    .line 411
    const/4 v0, 0x6

    goto :goto_0

    .line 412
    :cond_7
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mSeven:Landroid/widget/TextView;

    if-ne p1, v1, :cond_8

    .line 413
    const/4 v0, 0x7

    goto :goto_0

    .line 414
    :cond_8
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mEight:Landroid/widget/TextView;

    if-ne p1, v1, :cond_9

    .line 415
    const/16 v0, 0x8

    goto :goto_0

    .line 416
    :cond_9
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->mNine:Landroid/widget/TextView;

    if-ne p1, v1, :cond_0

    .line 417
    const/16 v0, 0x9

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 389
    invoke-virtual {p0, p1}, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->checkDigit(Landroid/view/View;)I

    move-result v0

    .line 390
    .local v0, "digit":I
    if-ltz v0, :cond_0

    .line 391
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-virtual {v1, v0}, Lcom/android/settings/NokiaSimPinQueryActivity;->reportDigit(I)V

    .line 392
    iget-object v1, p0, Lcom/android/settings/NokiaSimPinQueryActivity$TouchInput;->this$0:Lcom/android/settings/NokiaSimPinQueryActivity;

    invoke-virtual {v1, p1}, Lcom/android/settings/NokiaSimPinQueryActivity;->doHapticKeyClick(Landroid/view/View;)V

    .line 394
    :cond_0
    return-void
.end method
