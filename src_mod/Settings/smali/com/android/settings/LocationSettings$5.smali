.class Lcom/android/settings/LocationSettings$5;
.super Ljava/lang/Object;
.source "LocationSettings.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/LocationSettings;->onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/LocationSettings;

.field final synthetic val$chooseValue:Z


# direct methods
.method constructor <init>(Lcom/android/settings/LocationSettings;Z)V
    .locals 0

    .prologue
    .line 454
    iput-object p1, p0, Lcom/android/settings/LocationSettings$5;->this$0:Lcom/android/settings/LocationSettings;

    iput-boolean p2, p0, Lcom/android/settings/LocationSettings$5;->val$chooseValue:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 2
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    const/4 v1, 0x1

    .line 456
    iget-object v0, p0, Lcom/android/settings/LocationSettings$5;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v0, v1}, Lcom/android/settings/LocationSettings;->access$600(Lcom/android/settings/LocationSettings;Z)V

    .line 457
    iget-object v0, p0, Lcom/android/settings/LocationSettings$5;->this$0:Lcom/android/settings/LocationSettings;

    invoke-static {v0}, Lcom/android/settings/LocationSettings;->access$700(Lcom/android/settings/LocationSettings;)Landroid/preference/SwitchPreference;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/preference/TwoStatePreference;->setChecked(Z)V

    .line 458
    iget-object v0, p0, Lcom/android/settings/LocationSettings$5;->this$0:Lcom/android/settings/LocationSettings;

    iget-boolean v1, p0, Lcom/android/settings/LocationSettings$5;->val$chooseValue:Z

    invoke-static {v0, v1}, Lcom/android/settings/LocationSettings;->access$800(Lcom/android/settings/LocationSettings;Z)V

    .line 459
    return-void
.end method
