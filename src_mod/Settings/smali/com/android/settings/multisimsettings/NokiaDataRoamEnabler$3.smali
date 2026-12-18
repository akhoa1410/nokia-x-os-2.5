.class Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$3;
.super Ljava/lang/Object;
.source "NokiaDataRoamEnabler.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->changeRoamStatus(Landroid/content/Context;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;


# direct methods
.method constructor <init>(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;)V
    .locals 0

    .prologue
    .line 201
    iput-object p1, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$3;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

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

    .line 205
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$3;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0, v1}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$300(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)V

    .line 206
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$3;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0, v1}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$002(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)Z

    .line 207
    iget-object v0, p0, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler$3;->this$0:Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;

    invoke-static {v0, v1}, Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;->access$200(Lcom/android/settings/multisimsettings/NokiaDataRoamEnabler;Z)V

    .line 208
    return-void
.end method
