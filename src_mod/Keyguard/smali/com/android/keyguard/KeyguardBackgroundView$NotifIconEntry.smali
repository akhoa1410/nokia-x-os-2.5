.class Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
.super Ljava/lang/Object;
.source "KeyguardBackgroundView.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardBackgroundView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "NotifIconEntry"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Comparable",
        "<",
        "Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;",
        ">;"
    }
.end annotation


# static fields
.field static final synthetic $assertionsDisabled:Z


# instance fields
.field public mCount:I

.field public mIcon:I

.field public mIconLevel:I

.field public mPkg:Ljava/lang/String;

.field public mWhen:J


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 330
    const-class v0, Lcom/android/keyguard/KeyguardBackgroundView;

    invoke-virtual {v0}, Ljava/lang/Class;->desiredAssertionStatus()Z

    move-result v0

    if-nez v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    sput-boolean v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->$assertionsDisabled:Z

    return-void

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public constructor <init>(Ljava/lang/String;IJI)V
    .locals 1
    .param p1, "pkg"    # Ljava/lang/String;
    .param p2, "icon"    # I
    .param p3, "when"    # J
    .param p5, "level"    # I

    .prologue
    .line 337
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 338
    iput-object p1, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    .line 339
    iput p2, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIcon:I

    .line 340
    iput-wide p3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mWhen:J

    .line 341
    const/4 v0, 0x1

    iput v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mCount:I

    .line 342
    iput p5, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIconLevel:I

    .line 343
    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;)I
    .locals 5
    .param p1, "another"    # Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    .prologue
    const/4 v0, 0x0

    .line 368
    if-ne p0, p1, :cond_1

    .line 371
    :cond_0
    :goto_0
    return v0

    .line 369
    :cond_1
    iget-wide v1, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mWhen:J

    iget-wide v3, p1, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mWhen:J

    cmp-long v1, v1, v3

    if-eqz v1, :cond_0

    .line 370
    iget-wide v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mWhen:J

    iget-wide v2, p1, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mWhen:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    .line 371
    :cond_2
    const/4 v0, -0x1

    goto :goto_0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 1
    .param p1, "x0"    # Ljava/lang/Object;

    .prologue
    .line 330
    check-cast p1, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    .end local p1    # "x0":Ljava/lang/Object;
    invoke-virtual {p0, p1}, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->compareTo(Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;)I

    move-result v0

    return v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 5
    .param p1, "obj"    # Ljava/lang/Object;

    .prologue
    const/4 v1, 0x1

    const/4 v2, 0x0

    .line 346
    if-ne p0, p1, :cond_1

    .line 355
    :cond_0
    :goto_0
    return v1

    .line 347
    :cond_1
    instance-of v3, p1, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    if-nez v3, :cond_2

    move v1, v2

    goto :goto_0

    :cond_2
    move-object v0, p1

    .line 349
    check-cast v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;

    .line 350
    .local v0, "another":Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;
    iget-object v3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    if-nez v3, :cond_4

    iget-object v3, v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    if-nez v3, :cond_4

    .line 351
    iget v3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIcon:I

    iget v4, v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIcon:I

    if-ne v3, v4, :cond_3

    iget v3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIconLevel:I

    iget v4, v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIconLevel:I

    if-eq v3, v4, :cond_0

    :cond_3
    move v1, v2

    goto :goto_0

    .line 354
    :cond_4
    iget-object v3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    if-eqz v3, :cond_5

    iget-object v3, v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    if-nez v3, :cond_6

    :cond_5
    move v1, v2

    goto :goto_0

    .line 355
    :cond_6
    iget-object v3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    iget-object v4, v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mPkg:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_7

    iget v3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIcon:I

    iget v4, v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIcon:I

    if-ne v3, v4, :cond_7

    iget v3, p0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIconLevel:I

    iget v4, v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->mIconLevel:I

    if-eq v3, v4, :cond_0

    :cond_7
    move v1, v2

    goto :goto_0
.end method

.method public hashCode()I
    .locals 2

    .prologue
    .line 362
    sget-boolean v0, Lcom/android/keyguard/KeyguardBackgroundView$NotifIconEntry;->$assertionsDisabled:Z

    if-nez v0, :cond_0

    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "hashCode not implemented!"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    .line 363
    :cond_0
    const v0, -0x21523f22

    return v0
.end method
