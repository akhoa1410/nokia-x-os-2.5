.class public Lcom/android/keyguard/KeyguardTransportControlView;
.super Landroid/widget/FrameLayout;
.source "KeyguardTransportControlView.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/keyguard/KeyguardTransportControlView$Metadata;,
        Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;
    }
.end annotation


# instance fields
.field private mArtistAlbum:Landroid/widget/TextView;

.field private mAttached:Z

.field private mAudioManager:Landroid/media/AudioManager;

.field private mBackgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

.field private mBtnPlay:Landroid/widget/ImageView;

.field private mClientGeneration:I

.field private mClientIntent:Landroid/app/PendingIntent;

.field private mCurrentPlayState:I

.field private mFrameNext:Landroid/view/View;

.field private mFramePlay:Landroid/view/View;

.field private mFramePrev:Landroid/view/View;

.field private mHandler:Landroid/os/Handler;

.field private mIRCD:Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;

.field private mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

.field private mPopulateMetadataWhenAttached:Landroid/os/Bundle;

.field private mStatusView:Lcom/android/keyguard/KeyguardStatusView;

.field private mTrackTitle:Landroid/widget/TextView;

.field private mTransportControlFlags:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 192
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 78
    new-instance v0, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;-><init>(Lcom/android/keyguard/KeyguardTransportControlView;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    .line 89
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mPopulateMetadataWhenAttached:Landroid/os/Bundle;

    .line 93
    new-instance v0, Lcom/android/keyguard/KeyguardTransportControlView$1;

    invoke-direct {v0, p0}, Lcom/android/keyguard/KeyguardTransportControlView$1;-><init>(Lcom/android/keyguard/KeyguardTransportControlView;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mHandler:Landroid/os/Handler;

    .line 194
    new-instance v0, Landroid/media/AudioManager;

    iget-object v1, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/media/AudioManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAudioManager:Landroid/media/AudioManager;

    .line 195
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mCurrentPlayState:I

    .line 196
    new-instance v0, Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mHandler:Landroid/os/Handler;

    invoke-direct {v0, v1}, Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;-><init>(Landroid/os/Handler;)V

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mIRCD:Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;

    .line 197
    return-void
.end method

.method static synthetic access$000(Lcom/android/keyguard/KeyguardTransportControlView;)I
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;

    .prologue
    .line 58
    iget v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientGeneration:I

    return v0
.end method

.method static synthetic access$002(Lcom/android/keyguard/KeyguardTransportControlView;I)I
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;
    .param p1, "x1"    # I

    .prologue
    .line 58
    iput p1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientGeneration:I

    return p1
.end method

.method static synthetic access$100(Lcom/android/keyguard/KeyguardTransportControlView;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;
    .param p1, "x1"    # I

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardTransportControlView;->updatePlayPauseState(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/android/keyguard/KeyguardTransportControlView;Landroid/os/Bundle;)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;
    .param p1, "x1"    # Landroid/os/Bundle;

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardTransportControlView;->updateMetadata(Landroid/os/Bundle;)V

    return-void
.end method

.method static synthetic access$300(Lcom/android/keyguard/KeyguardTransportControlView;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;
    .param p1, "x1"    # I

    .prologue
    .line 58
    invoke-direct {p0, p1}, Lcom/android/keyguard/KeyguardTransportControlView;->updateTransportControls(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/keyguard/KeyguardTransportControlView;)Lcom/android/keyguard/KeyguardTransportControlView$Metadata;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    return-object v0
.end method

.method static synthetic access$600(Lcom/android/keyguard/KeyguardTransportControlView;)Lcom/android/keyguard/KeyguardBackgroundView;
    .locals 1
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;

    .prologue
    .line 58
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mBackgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

    return-object v0
.end method

.method static synthetic access$702(Lcom/android/keyguard/KeyguardTransportControlView;Landroid/app/PendingIntent;)Landroid/app/PendingIntent;
    .locals 0
    .param p0, "x0"    # Lcom/android/keyguard/KeyguardTransportControlView;
    .param p1, "x1"    # Landroid/app/PendingIntent;

    .prologue
    .line 58
    iput-object p1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientIntent:Landroid/app/PendingIntent;

    return-object p1
.end method

.method private getBufferingDrawable()I
    .locals 2

    .prologue
    .line 362
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientIntent:Landroid/app/PendingIntent;

    if-eqz v0, :cond_0

    .line 363
    const-string v0, "com.caf.fmradio"

    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientIntent:Landroid/app/PendingIntent;

    invoke-virtual {v1}, Landroid/app/PendingIntent;->getCreatorPackage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 364
    const v0, 0x7f02001a

    .line 367
    :goto_0
    return v0

    :cond_0
    const v0, 0x7f02001b

    goto :goto_0
.end method

.method private getMdString(Landroid/os/Bundle;I)Ljava/lang/String;
    .locals 1
    .param p1, "data"    # Landroid/os/Bundle;
    .param p2, "id"    # I

    .prologue
    .line 277
    invoke-static {p2}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private populateMetadata()V
    .locals 4

    .prologue
    const/4 v3, 0x1

    .line 296
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mTrackTitle:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$1000(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 297
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    invoke-static {v1}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$800(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_1

    .line 298
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mArtistAlbum:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$800(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 303
    :cond_0
    :goto_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mBackgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$500(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v1, v2, v3}, Lcom/android/keyguard/KeyguardBackgroundView;->setBackgroundImage(Landroid/graphics/Bitmap;Z)V

    .line 304
    iget v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mTransportControlFlags:I

    .line 305
    .local v0, "flags":I
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePrev:Landroid/view/View;

    invoke-static {v1, v0, v3}, Lcom/android/keyguard/KeyguardTransportControlView;->setVisibilityBasedOnFlag(Landroid/view/View;II)V

    .line 306
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFrameNext:Landroid/view/View;

    const/16 v2, 0x80

    invoke-static {v1, v0, v2}, Lcom/android/keyguard/KeyguardTransportControlView;->setVisibilityBasedOnFlag(Landroid/view/View;II)V

    .line 307
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePlay:Landroid/view/View;

    const/16 v2, 0x3c

    invoke-static {v1, v0, v2}, Lcom/android/keyguard/KeyguardTransportControlView;->setVisibilityBasedOnFlag(Landroid/view/View;II)V

    .line 313
    iget v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mCurrentPlayState:I

    invoke-direct {p0, v1}, Lcom/android/keyguard/KeyguardTransportControlView;->updatePlayPauseState(I)V

    .line 314
    return-void

    .line 300
    .end local v0    # "flags":I
    :cond_1
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    invoke-static {v1}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$900(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_0

    .line 301
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mArtistAlbum:Landroid/widget/TextView;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$900(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private sendMediaButtonClick(I)V
    .locals 6
    .param p1, "keyCode"    # I

    .prologue
    const/4 v4, 0x0

    .line 419
    iget-object v3, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientIntent:Landroid/app/PendingIntent;

    if-nez v3, :cond_0

    .line 421
    const-string v3, "TransportControlView"

    const-string v4, "sendMediaButtonClick(): No client is currently registered"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 445
    :goto_0
    return-void

    .line 426
    :cond_0
    new-instance v2, Landroid/view/KeyEvent;

    invoke-direct {v2, v4, p1}, Landroid/view/KeyEvent;-><init>(II)V

    .line 427
    .local v2, "keyEvent":Landroid/view/KeyEvent;
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 428
    .local v1, "intent":Landroid/content/Intent;
    const-string v3, "android.intent.extra.KEY_EVENT"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 430
    :try_start_0
    iget-object v3, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientIntent:Landroid/app/PendingIntent;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_0
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_0 .. :try_end_0} :catch_1

    .line 436
    :goto_1
    new-instance v2, Landroid/view/KeyEvent;

    .end local v2    # "keyEvent":Landroid/view/KeyEvent;
    const/4 v3, 0x1

    invoke-direct {v2, v3, p1}, Landroid/view/KeyEvent;-><init>(II)V

    .line 437
    .restart local v2    # "keyEvent":Landroid/view/KeyEvent;
    new-instance v1, Landroid/content/Intent;

    .end local v1    # "intent":Landroid/content/Intent;
    const-string v3, "android.intent.action.MEDIA_BUTTON"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 438
    .restart local v1    # "intent":Landroid/content/Intent;
    const-string v3, "android.intent.extra.KEY_EVENT"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 440
    :try_start_1
    iget-object v3, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mClientIntent:Landroid/app/PendingIntent;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v5, v1}, Landroid/app/PendingIntent;->send(Landroid/content/Context;ILandroid/content/Intent;)V
    :try_end_1
    .catch Landroid/app/PendingIntent$CanceledException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_0

    .line 441
    :catch_0
    move-exception v0

    .line 442
    .local v0, "e":Landroid/app/PendingIntent$CanceledException;
    const-string v3, "TransportControlView"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error sending intent for media button up: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 443
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 431
    .end local v0    # "e":Landroid/app/PendingIntent$CanceledException;
    :catch_1
    move-exception v0

    .line 432
    .restart local v0    # "e":Landroid/app/PendingIntent$CanceledException;
    const-string v3, "TransportControlView"

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error sending intent for media button down: "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 433
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_1
.end method

.method private static setVisibilityBasedOnFlag(Landroid/view/View;II)V
    .locals 1
    .param p0, "view"    # Landroid/view/View;
    .param p1, "flags"    # I
    .param p2, "flag"    # I

    .prologue
    .line 317
    and-int v0, p1, p2

    if-eqz v0, :cond_0

    .line 318
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    .line 322
    :goto_0
    return-void

    .line 320
    :cond_0
    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method private updateMetadata(Landroid/os/Bundle;)V
    .locals 2
    .param p1, "data"    # Landroid/os/Bundle;

    .prologue
    .line 281
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAttached:Z

    if-eqz v0, :cond_0

    .line 282
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    const/4 v1, 0x2

    invoke-direct {p0, p1, v1}, Lcom/android/keyguard/KeyguardTransportControlView;->getMdString(Landroid/os/Bundle;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$802(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;Ljava/lang/String;)Ljava/lang/String;

    .line 283
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    const/16 v1, 0xd

    invoke-direct {p0, p1, v1}, Lcom/android/keyguard/KeyguardTransportControlView;->getMdString(Landroid/os/Bundle;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$902(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;Ljava/lang/String;)Ljava/lang/String;

    .line 284
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    const/4 v1, 0x7

    invoke-direct {p0, p1, v1}, Lcom/android/keyguard/KeyguardTransportControlView;->getMdString(Landroid/os/Bundle;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$1002(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;Ljava/lang/String;)Ljava/lang/String;

    .line 285
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mMetadata:Lcom/android/keyguard/KeyguardTransportControlView$Metadata;

    const/4 v1, 0x1

    invoke-direct {p0, p1, v1}, Lcom/android/keyguard/KeyguardTransportControlView;->getMdString(Landroid/os/Bundle;I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/android/keyguard/KeyguardTransportControlView$Metadata;->access$1102(Lcom/android/keyguard/KeyguardTransportControlView$Metadata;Ljava/lang/String;)Ljava/lang/String;

    .line 286
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardTransportControlView;->populateMetadata()V

    .line 290
    :goto_0
    return-void

    .line 288
    :cond_0
    iput-object p1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mPopulateMetadataWhenAttached:Landroid/os/Bundle;

    goto :goto_0
.end method

.method private updatePlayPauseState(I)V
    .locals 4
    .param p1, "state"    # I

    .prologue
    .line 327
    iget v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mCurrentPlayState:I

    if-ne p1, v2, :cond_0

    .line 359
    :goto_0
    return-void

    .line 332
    :cond_0
    sparse-switch p1, :sswitch_data_0

    .line 352
    const v1, 0x7f020017

    .line 353
    .local v1, "imageResId":I
    const v0, 0x7f050035

    .line 356
    .local v0, "imageDescId":I
    :goto_1
    iget-object v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mBtnPlay:Landroid/widget/ImageView;

    invoke-virtual {v2, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 357
    iget-object v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mBtnPlay:Landroid/widget/ImageView;

    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 358
    iput p1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mCurrentPlayState:I

    goto :goto_0

    .line 334
    .end local v0    # "imageDescId":I
    .end local v1    # "imageResId":I
    :sswitch_0
    const v1, 0x7f020025

    .line 337
    .restart local v1    # "imageResId":I
    const v0, 0x7f050035

    .line 338
    .restart local v0    # "imageDescId":I
    goto :goto_1

    .line 341
    .end local v0    # "imageDescId":I
    .end local v1    # "imageResId":I
    :sswitch_1
    const v1, 0x7f020016

    .line 342
    .restart local v1    # "imageResId":I
    const v0, 0x7f050034

    .line 343
    .restart local v0    # "imageDescId":I
    goto :goto_1

    .line 346
    .end local v0    # "imageDescId":I
    .end local v1    # "imageResId":I
    :sswitch_2
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardTransportControlView;->getBufferingDrawable()I

    move-result v1

    .line 347
    .restart local v1    # "imageResId":I
    const v0, 0x7f050036

    .line 348
    .restart local v0    # "imageDescId":I
    goto :goto_1

    .line 332
    nop

    :sswitch_data_0
    .sparse-switch
        0x3 -> :sswitch_1
        0x8 -> :sswitch_2
        0x9 -> :sswitch_0
    .end sparse-switch
.end method

.method private updateTransportControls(I)V
    .locals 0
    .param p1, "transportControlFlags"    # I

    .prologue
    .line 200
    iput p1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mTransportControlFlags:I

    .line 201
    return-void
.end method


# virtual methods
.method public onAttachedToWindow()V
    .locals 2

    .prologue
    .line 230
    invoke-super {p0}, Landroid/view/View;->onAttachedToWindow()V

    .line 232
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mPopulateMetadataWhenAttached:Landroid/os/Bundle;

    if-eqz v0, :cond_0

    .line 233
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mPopulateMetadataWhenAttached:Landroid/os/Bundle;

    invoke-direct {p0, v0}, Lcom/android/keyguard/KeyguardTransportControlView;->updateMetadata(Landroid/os/Bundle;)V

    .line 234
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mPopulateMetadataWhenAttached:Landroid/os/Bundle;

    .line 236
    :cond_0
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAttached:Z

    if-nez v0, :cond_1

    .line 238
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mIRCD:Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->registerRemoteControlDisplay(Landroid/media/IRemoteControlDisplay;)V

    .line 240
    :cond_1
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAttached:Z

    .line 241
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 401
    const/4 v0, -0x1

    .line 402
    .local v0, "keyCode":I
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mStatusView:Lcom/android/keyguard/KeyguardStatusView;

    if-eqz v1, :cond_0

    .line 403
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mStatusView:Lcom/android/keyguard/KeyguardStatusView;

    invoke-virtual {v1}, Lcom/android/keyguard/KeyguardStatusView;->userActivity()V

    .line 405
    :cond_0
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePrev:Landroid/view/View;

    if-ne p1, v1, :cond_3

    .line 406
    const/16 v0, 0x58

    .line 413
    :cond_1
    :goto_0
    const/4 v1, -0x1

    if-eq v0, v1, :cond_2

    .line 414
    invoke-direct {p0, v0}, Lcom/android/keyguard/KeyguardTransportControlView;->sendMediaButtonClick(I)V

    .line 416
    :cond_2
    return-void

    .line 407
    :cond_3
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFrameNext:Landroid/view/View;

    if-ne p1, v1, :cond_4

    .line 408
    const/16 v0, 0x57

    goto :goto_0

    .line 409
    :cond_4
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePlay:Landroid/view/View;

    if-ne p1, v1, :cond_1

    .line 410
    const/16 v0, 0x55

    goto :goto_0
.end method

.method public onDetachedFromWindow()V
    .locals 2

    .prologue
    .line 256
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 257
    iget-boolean v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAttached:Z

    if-eqz v0, :cond_0

    .line 259
    iget-object v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAudioManager:Landroid/media/AudioManager;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mIRCD:Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;

    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->unregisterRemoteControlDisplay(Landroid/media/IRemoteControlDisplay;)V

    .line 261
    :cond_0
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAttached:Z

    .line 262
    return-void
.end method

.method public onFinishInflate()V
    .locals 8

    .prologue
    const/4 v7, 0x1

    .line 205
    invoke-super {p0}, Landroid/view/View;->onFinishInflate()V

    .line 206
    const v5, 0x7f080058

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mTrackTitle:Landroid/widget/TextView;

    .line 207
    iget-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mTrackTitle:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSelected(Z)V

    .line 208
    const v5, 0x7f080059

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/TextView;

    iput-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mArtistAlbum:Landroid/widget/TextView;

    .line 209
    iget-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mArtistAlbum:Landroid/widget/TextView;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setSelected(Z)V

    .line 210
    const v5, 0x7f08005e

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageView;

    iput-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mBtnPlay:Landroid/widget/ImageView;

    .line 211
    const v5, 0x7f08005b

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePrev:Landroid/view/View;

    .line 212
    const v5, 0x7f08005d

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePlay:Landroid/view/View;

    .line 213
    const v5, 0x7f08005f

    invoke-virtual {p0, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v5

    iput-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFrameNext:Landroid/view/View;

    .line 214
    const/4 v5, 0x3

    new-array v1, v5, [Landroid/view/View;

    const/4 v5, 0x0

    iget-object v6, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePrev:Landroid/view/View;

    aput-object v6, v1, v5

    iget-object v5, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFramePlay:Landroid/view/View;

    aput-object v5, v1, v7

    const/4 v5, 0x2

    iget-object v6, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mFrameNext:Landroid/view/View;

    aput-object v6, v1, v5

    .line 215
    .local v1, "buttons":[Landroid/view/View;
    move-object v0, v1

    .local v0, "arr$":[Landroid/view/View;
    array-length v3, v0

    .local v3, "len$":I
    const/4 v2, 0x0

    .local v2, "i$":I
    :goto_0
    if-ge v2, v3, :cond_0

    aget-object v4, v0, v2

    .line 216
    .local v4, "view":Landroid/view/View;
    invoke-virtual {v4, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 218
    .end local v4    # "view":Landroid/view/View;
    :cond_0
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 3
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 245
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 246
    iget-boolean v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAttached:Z

    if-eqz v1, :cond_0

    .line 247
    const/16 v1, 0x320

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 249
    .local v0, "dim":I
    iget-object v1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mAudioManager:Landroid/media/AudioManager;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mIRCD:Lcom/android/keyguard/KeyguardTransportControlView$IRemoteControlDisplayWeak;

    invoke-virtual {v1, v2, v0, v0}, Landroid/media/AudioManager;->remoteControlDisplayUsesBitmapSize(Landroid/media/IRemoteControlDisplay;II)V

    .line 251
    .end local v0    # "dim":I
    :cond_0
    return-void
.end method

.method public setBackgroundView(Lcom/android/keyguard/KeyguardBackgroundView;)V
    .locals 0
    .param p1, "backgroundView"    # Lcom/android/keyguard/KeyguardBackgroundView;

    .prologue
    .line 225
    iput-object p1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mBackgroundView:Lcom/android/keyguard/KeyguardBackgroundView;

    .line 226
    return-void
.end method

.method public setStatusView(Lcom/android/keyguard/KeyguardStatusView;)V
    .locals 0
    .param p1, "statusView"    # Lcom/android/keyguard/KeyguardStatusView;

    .prologue
    .line 221
    iput-object p1, p0, Lcom/android/keyguard/KeyguardTransportControlView;->mStatusView:Lcom/android/keyguard/KeyguardStatusView;

    .line 222
    return-void
.end method
