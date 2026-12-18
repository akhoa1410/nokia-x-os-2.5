.class Lcom/android/settings/DefaultRingtonePreference$1;
.super Ljava/lang/Object;
.source "DefaultRingtonePreference.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/DefaultRingtonePreference;->onClick()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/DefaultRingtonePreference;


# direct methods
.method constructor <init>(Lcom/android/settings/DefaultRingtonePreference;)V
    .locals 0

    .prologue
    .line 58
    iput-object p1, p0, Lcom/android/settings/DefaultRingtonePreference$1;->this$0:Lcom/android/settings/DefaultRingtonePreference;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 61
    iget-object v0, p0, Lcom/android/settings/DefaultRingtonePreference$1;->this$0:Lcom/android/settings/DefaultRingtonePreference;

    invoke-static {v0, p2}, Lcom/android/settings/DefaultRingtonePreference;->access$002(Lcom/android/settings/DefaultRingtonePreference;I)I

    .line 62
    iget-object v0, p0, Lcom/android/settings/DefaultRingtonePreference$1;->this$0:Lcom/android/settings/DefaultRingtonePreference;

    invoke-static {v0}, Lcom/android/settings/DefaultRingtonePreference;->access$101(Lcom/android/settings/DefaultRingtonePreference;)V

    .line 63
    return-void
.end method
