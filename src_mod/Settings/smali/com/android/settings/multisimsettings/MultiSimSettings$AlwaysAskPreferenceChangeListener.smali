.class Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;
.super Ljava/lang/Object;
.source "MultiSimSettings.java"

# interfaces
.implements Landroid/preference/Preference$OnPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/multisimsettings/MultiSimSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "AlwaysAskPreferenceChangeListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;


# direct methods
.method private constructor <init>(Lcom/android/settings/multisimsettings/MultiSimSettings;)V
    .locals 0

    .prologue
    .line 79
    iput-object p1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/android/settings/multisimsettings/MultiSimSettings;Lcom/android/settings/multisimsettings/MultiSimSettings$1;)V
    .locals 0
    .param p1, "x0"    # Lcom/android/settings/multisimsettings/MultiSimSettings;
    .param p2, "x1"    # Lcom/android/settings/multisimsettings/MultiSimSettings$1;

    .prologue
    .line 79
    invoke-direct {p0, p1}, Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;-><init>(Lcom/android/settings/multisimsettings/MultiSimSettings;)V

    return-void
.end method


# virtual methods
.method public onPreferenceChange(Landroid/preference/Preference;Ljava/lang/Object;)Z
    .locals 5
    .param p1, "preference"    # Landroid/preference/Preference;
    .param p2, "newValue"    # Ljava/lang/Object;

    .prologue
    const/4 v4, 0x1

    .line 83
    move-object v1, p2

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    .line 85
    .local v0, "flag":Z
    const-string v1, "MultiSimSettings"

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "AlwaysAsk onPreferenceChange "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 86
    if-ne v0, v4, :cond_0

    .line 87
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$000(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/preference/Preference;

    move-result-object v1

    const v2, 0x7f0b073f

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setSummary(I)V

    .line 92
    :goto_0
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$100(Lcom/android/settings/multisimsettings/MultiSimSettings;)Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/android/settings/multisimsettings/MultiSimSwitchPreference;->handleAlwaysAskChange(Z)V

    .line 93
    return v4

    .line 89
    :cond_0
    iget-object v1, p0, Lcom/android/settings/multisimsettings/MultiSimSettings$AlwaysAskPreferenceChangeListener;->this$0:Lcom/android/settings/multisimsettings/MultiSimSettings;

    invoke-static {v1}, Lcom/android/settings/multisimsettings/MultiSimSettings;->access$000(Lcom/android/settings/multisimsettings/MultiSimSettings;)Landroid/preference/Preference;

    move-result-object v1

    const v2, 0x7f0b073e

    invoke-virtual {v1, v2}, Landroid/preference/Preference;->setSummary(I)V

    goto :goto_0
.end method
