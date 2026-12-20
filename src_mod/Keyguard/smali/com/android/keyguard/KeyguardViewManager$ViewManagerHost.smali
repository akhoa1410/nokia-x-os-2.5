.class Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;
.super Landroid/widget/FrameLayout;
.source "KeyguardViewManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/keyguard/KeyguardViewManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewManagerHost"
.end annotation


# instance fields
.field private mCustomBackground:Landroid/graphics/drawable/Drawable;

.field private mPreviousOrientation:I

.field final synthetic this$0:Lcom/android/keyguard/KeyguardViewManager;


# direct methods
.method public constructor <init>(Lcom/android/keyguard/KeyguardViewManager;Landroid/content/Context;)V
    .locals 5
    .param p2, "context"    # Landroid/content/Context;

    .prologue
    .line 165
    iput-object p1, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    .line 166
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 161
    const/4 v3, 0x0

    iput v3, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mPreviousOrientation:I

    .line 167
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v3}, Landroid/app/WallpaperManager;->getInstance(Landroid/content/Context;)Landroid/app/WallpaperManager;

    move-result-object v2

    .line 168
    .local v2, "wallpaperMgr":Landroid/app/WallpaperManager;
    iget-object v3, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-static {v3}, Lcom/android/keyguard/KeyguardUpdateMonitor;->getInstance(Landroid/content/Context;)Lcom/android/keyguard/KeyguardUpdateMonitor;

    move-result-object v1

    .line 169
    .local v1, "inst":Lcom/android/keyguard/KeyguardUpdateMonitor;
    invoke-virtual {v2}, Landroid/app/WallpaperManager;->getLockScreenDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v1, v3}, Lcom/android/keyguard/KeyguardUpdateMonitor;->createBitmapWithGradientAndScaling(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 170
    .local v0, "bmap":Landroid/graphics/Bitmap;
    new-instance v3, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, p0, Landroid/view/View;->mContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v3, v4, v0}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iput-object v3, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    .line 171
    return-void
.end method

.method private computeCustomBackgroundBounds()V
    .locals 9

    .prologue
    const/4 v8, 0x0

    .line 189
    iget-object v6, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    if-nez v6, :cond_0

    .line 204
    :goto_0
    return-void

    .line 191
    :cond_0
    iget-object v6, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v2

    .line 192
    .local v2, "bgWidth":I
    iget-object v6, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v6}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I

    move-result v1

    .line 193
    .local v1, "bgHeight":I
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result v5

    .line 194
    .local v5, "vWidth":I
    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v4

    .line 196
    .local v4, "vHeight":I
    int-to-float v6, v2

    int-to-float v7, v1

    div-float v0, v6, v7

    .line 197
    .local v0, "bgAspect":F
    int-to-float v6, v5

    int-to-float v7, v4

    div-float v3, v6, v7

    .line 199
    .local v3, "vAspect":F
    cmpl-float v6, v0, v3

    if-lez v6, :cond_1

    .line 200
    iget-object v6, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    int-to-float v7, v4

    mul-float/2addr v7, v0

    float-to-int v7, v7

    invoke-virtual {v6, v8, v8, v7, v4}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_0

    .line 202
    :cond_1
    iget-object v6, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    int-to-float v7, v5

    div-float/2addr v7, v0

    float-to-int v7, v7

    invoke-virtual {v6, v8, v8, v5, v7}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    goto :goto_0
.end method


# virtual methods
.method public checkInputConnectionProxy(Landroid/view/View;)Z
    .locals 1
    .param p1, "view"    # Landroid/view/View;

    .prologue
    .line 179
    const/4 v0, 0x1

    return v0
.end method

.method public dispatchKeyEvent(Landroid/view/KeyEvent;)Z
    .locals 8
    .param p1, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v7, 0x4

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 233
    const/4 v1, 0x0

    .line 234
    .local v1, "handled":Z
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getAction()I

    move-result v5

    if-nez v5, :cond_5

    move v0, v3

    .line 235
    .local v0, "downAction":Z
    :goto_0
    invoke-virtual {p1}, Landroid/view/KeyEvent;->getKeyCode()I

    move-result v2

    .line 240
    .local v2, "keyCode":I
    if-eqz v0, :cond_0

    .line 241
    sparse-switch v2, :sswitch_data_0

    .line 250
    :cond_0
    :goto_1
    if-nez v1, :cond_2

    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v5}, Lcom/android/keyguard/KeyguardViewManager;->access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;

    move-result-object v5

    if-eqz v5, :cond_2

    .line 252
    if-eqz v0, :cond_7

    .line 253
    if-ne v2, v7, :cond_6

    .line 254
    const/4 v1, 0x1

    .line 267
    :cond_1
    :goto_2
    if-nez v1, :cond_2

    .line 268
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v5}, Lcom/android/keyguard/KeyguardViewManager;->access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;

    move-result-object v5

    invoke-virtual {v5, p1}, Lcom/android/keyguard/KeyguardHostView;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v1

    .line 272
    :cond_2
    if-nez v1, :cond_3

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchKeyEvent(Landroid/view/KeyEvent;)Z

    move-result v5

    if-eqz v5, :cond_4

    :cond_3
    move v4, v3

    :cond_4
    return v4

    .end local v0    # "downAction":Z
    .end local v2    # "keyCode":I
    :cond_5
    move v0, v4

    .line 234
    goto :goto_0

    .line 244
    .restart local v0    # "downAction":Z
    .restart local v2    # "keyCode":I
    :sswitch_0
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    iget-object v6, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v6}, Lcom/android/keyguard/KeyguardViewManager;->access$500(Lcom/android/keyguard/KeyguardViewManager;)I

    move-result v6

    invoke-virtual {v5, v6, p1}, Lcom/android/keyguard/KeyguardViewManager;->routeKeyEventToStatusBar(ILandroid/view/KeyEvent;)Z

    move-result v1

    goto :goto_1

    .line 255
    :cond_6
    const/16 v5, 0x52

    if-ne v2, v5, :cond_1

    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v5}, Lcom/android/keyguard/KeyguardViewManager;->access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/keyguard/KeyguardHostView;->handleMenuKey()Z

    move-result v5

    if-eqz v5, :cond_1

    .line 256
    const/4 v1, 0x1

    goto :goto_2

    .line 259
    :cond_7
    if-ne v2, v7, :cond_8

    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v5}, Lcom/android/keyguard/KeyguardViewManager;->access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/keyguard/KeyguardHostView;->handleBackKey()Z

    move-result v5

    if-eqz v5, :cond_8

    .line 260
    const/4 v1, 0x1

    goto :goto_2

    .line 261
    :cond_8
    const/4 v5, 0x3

    if-ne v2, v5, :cond_1

    .line 262
    iget-object v5, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v5}, Lcom/android/keyguard/KeyguardViewManager;->access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;

    move-result-object v5

    invoke-virtual {v5}, Lcom/android/keyguard/KeyguardHostView;->handleBackKey()Z

    goto :goto_2

    .line 241
    nop

    :sswitch_data_0
    .sparse-switch
        0x4 -> :sswitch_0
        0x1a -> :sswitch_0
    .end sparse-switch
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 3
    .param p1, "event"    # Landroid/view/MotionEvent;

    .prologue
    .line 277
    const/4 v0, 0x0

    .line 281
    .local v0, "handled":Z
    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    iget-object v2, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v2}, Lcom/android/keyguard/KeyguardViewManager;->access$500(Lcom/android/keyguard/KeyguardViewManager;)I

    move-result v2

    invoke-virtual {v1, v2, p1}, Lcom/android/keyguard/KeyguardViewManager;->routeTouchEventToStatusBar(ILandroid/view/MotionEvent;)Z

    move-result v0

    .line 282
    if-nez v0, :cond_0

    invoke-super {p0, p1}, Landroid/view/ViewGroup;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v1

    if-eqz v1, :cond_1

    :cond_0
    const/4 v1, 0x1

    :goto_0
    return v1

    :cond_1
    const/4 v1, 0x0

    goto :goto_0
.end method

.method public getCustomBackground()Landroid/graphics/drawable/Drawable;
    .locals 1

    .prologue
    .line 174
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method protected onConfigurationChanged(Landroid/content/res/Configuration;)V
    .locals 4
    .param p1, "newConfig"    # Landroid/content/res/Configuration;

    .prologue
    .line 214
    invoke-super {p0, p1}, Landroid/view/View;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    .line 215
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardViewManager;->access$100(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_0

    .line 221
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardViewManager;->access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v0}, Lcom/android/keyguard/KeyguardViewManager;->access$200(Lcom/android/keyguard/KeyguardViewManager;)Lcom/android/keyguard/KeyguardHostView;

    move-result-object v0

    invoke-virtual {v0}, Lcom/android/keyguard/KeyguardHostView;->securityModeSim()Z

    move-result v0

    if-nez v0, :cond_0

    iget v0, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mPreviousOrientation:I

    if-eqz v0, :cond_0

    .line 223
    iget-object v0, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    iget-object v1, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->this$0:Lcom/android/keyguard/KeyguardViewManager;

    invoke-static {v1}, Lcom/android/keyguard/KeyguardViewManager;->access$300(Lcom/android/keyguard/KeyguardViewManager;)Z

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {v0, v1, v2, v3}, Lcom/android/keyguard/KeyguardViewManager;->access$400(Lcom/android/keyguard/KeyguardViewManager;ZZLandroid/os/Bundle;)V

    .line 228
    :cond_0
    iget v0, p1, Landroid/content/res/Configuration;->orientation:I

    iput v0, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mPreviousOrientation:I

    .line 229
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .locals 0
    .param p1, "w"    # I
    .param p2, "h"    # I
    .param p3, "oldw"    # I
    .param p4, "oldh"    # I

    .prologue
    .line 208
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 209
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->computeCustomBackgroundBounds()V

    .line 210
    return-void
.end method

.method public setCustomBackground(Landroid/graphics/drawable/Drawable;)V
    .locals 0
    .param p1, "d"    # Landroid/graphics/drawable/Drawable;

    .prologue
    .line 183
    iput-object p1, p0, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->mCustomBackground:Landroid/graphics/drawable/Drawable;

    .line 184
    invoke-direct {p0}, Lcom/android/keyguard/KeyguardViewManager$ViewManagerHost;->computeCustomBackgroundBounds()V

    .line 185
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    .line 186
    return-void
.end method
