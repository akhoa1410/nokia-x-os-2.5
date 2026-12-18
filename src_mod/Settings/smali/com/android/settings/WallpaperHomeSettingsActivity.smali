.class public Lcom/android/settings/WallpaperHomeSettingsActivity;
.super Landroid/preference/PreferenceActivity;
.source "WallpaperHomeSettingsActivity.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 16
    invoke-direct {p0}, Landroid/preference/PreferenceActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public onBackPressed()V
    .locals 1

    .prologue
    .line 30
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setResult(I)V

    .line 31
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 32
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 3
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    .line 20
    invoke-super {p0, p1}, Landroid/preference/PreferenceActivity;->onCreate(Landroid/os/Bundle;)V

    .line 22
    new-instance v0, Lcom/android/settings/WallpaperHomeTypeSettings;

    invoke-direct {v0}, Lcom/android/settings/WallpaperHomeTypeSettings;-><init>()V

    .line 23
    .local v0, "fragment":Lcom/android/settings/WallpaperHomeTypeSettings;
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/android/settings/WallpaperHomeTypeSettings;->setExitWhenDone(Z)V

    .line 24
    invoke-virtual {p0}, Landroid/app/Activity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentManager;->beginTransaction()Landroid/app/FragmentTransaction;

    move-result-object v1

    const v2, 0x1020002

    invoke-virtual {v1, v2, v0}, Landroid/app/FragmentTransaction;->replace(ILandroid/app/Fragment;)Landroid/app/FragmentTransaction;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/FragmentTransaction;->commit()I

    .line 26
    return-void
.end method
