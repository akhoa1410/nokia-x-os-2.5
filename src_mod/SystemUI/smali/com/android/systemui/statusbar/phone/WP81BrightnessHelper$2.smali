.class final Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper$2;
.super Ljava/lang/Object;
.source "WP81BrightnessHelper.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# direct methods
.method constructor <init>()V
    .locals 0

    .prologue
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 0
    .param p1, "v"    # Landroid/view/View;

    .prologue
    invoke-static {}, Lcom/android/systemui/statusbar/phone/WP81BrightnessHelper;->toggleAuto()V

    return-void
.end method
