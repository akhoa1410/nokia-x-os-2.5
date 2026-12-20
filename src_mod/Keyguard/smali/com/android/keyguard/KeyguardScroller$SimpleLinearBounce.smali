.class public Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;
.super Ljava/lang/Object;
.source "KeyguardScroller.java"

# interfaces
.implements Landroid/view/animation/Interpolator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardScroller;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "SimpleLinearBounce"
.end annotation


# instance fields
.field private final inv_ratio:F

.field private final ratio:F


# direct methods
.method public constructor <init>()V
    .locals 1

    .prologue
    .line 371
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 372
    const/high16 v0, 0x3ed00000    # 0.40625f

    iput v0, p0, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;->ratio:F

    .line 373
    const/high16 v0, 0x3f180000    # 0.59375f

    iput v0, p0, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;->inv_ratio:F

    .line 374
    return-void
.end method

.method public constructor <init>(F)V
    .locals 1
    .param p1, "r"    # F

    .prologue
    .line 376
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 377
    iput p1, p0, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;->ratio:F

    .line 378
    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p1

    iput v0, p0, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;->inv_ratio:F

    .line 379
    return-void
.end method


# virtual methods
.method public getInterpolation(F)F
    .locals 3
    .param p1, "t"    # F

    .prologue
    const/high16 v2, 0x3f800000    # 1.0f

    .line 383
    iget v0, p0, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;->ratio:F

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    .line 384
    iget v0, p0, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;->ratio:F

    div-float v0, v2, v0

    mul-float/2addr v0, p1

    .line 387
    :goto_0
    return v0

    :cond_0
    sub-float v0, v2, p1

    iget v1, p0, Lcom/android/keyguard/KeyguardScroller$SimpleLinearBounce;->inv_ratio:F

    div-float v1, v2, v1

    mul-float/2addr v0, v1

    goto :goto_0
.end method
