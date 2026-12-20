.class Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;
.super Landroid/database/ContentObserver;
.source "KeyguardBackgroundView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardBackgroundView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "FormatChangeObserver"
.end annotation


# instance fields
.field private mBackgroundView:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference",
            "<",
            "Lcom/android/keyguard/KeyguardBackgroundView;",
            ">;"
        }
    .end annotation
.end field

.field private mContext:Landroid/content/Context;


# direct methods
.method public constructor <init>(Lcom/android/keyguard/KeyguardBackgroundView;)V
    .locals 1
    .param p1, "backgroundView"    # Lcom/android/keyguard/KeyguardBackgroundView;

    .prologue
    .line 424
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    invoke-direct {p0, v0}, Landroid/database/ContentObserver;-><init>(Landroid/os/Handler;)V

    .line 425
    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;->mBackgroundView:Ljava/lang/ref/WeakReference;

    .line 426
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;->mContext:Landroid/content/Context;

    .line 427
    return-void
.end method


# virtual methods
.method public onChange(Z)V
    .locals 2
    .param p1, "selfChange"    # Z

    .prologue
    .line 430
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;->mBackgroundView:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/keyguard/KeyguardBackgroundView;

    .line 431
    .local v0, "backgroundView":Lcom/android/keyguard/KeyguardBackgroundView;
    if-eqz v0, :cond_0

    .line 432
    invoke-static {v0}, Lcom/android/keyguard/KeyguardBackgroundView;->access$400(Lcom/android/keyguard/KeyguardBackgroundView;)V

    .line 433
    invoke-static {v0}, Lcom/android/keyguard/KeyguardBackgroundView;->access$200(Lcom/android/keyguard/KeyguardBackgroundView;)V

    .line 441
    :goto_0
    return-void

    .line 436
    :cond_0
    :try_start_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardBackgroundView$FormatChangeObserver;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    invoke-virtual {v1, p0}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 437
    :catch_0
    move-exception v1

    goto :goto_0
.end method
