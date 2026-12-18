.class public Lcom/android/settings/DataUsageSummary$WaitFragment;
.super Landroid/app/DialogFragment;
.source "DataUsageSummary.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/settings/DataUsageSummary;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "WaitFragment"
.end annotation


# static fields
.field private static sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 2556
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    return-void
.end method

.method public static close()V
    .locals 1

    .prologue
    .line 2582
    sget-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    if-eqz v0, :cond_0

    sget-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    invoke-virtual {v0}, Landroid/app/Fragment;->isAdded()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2583
    sget-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    invoke-virtual {v0}, Landroid/app/DialogFragment;->dismiss()V

    .line 2584
    const/4 v0, 0x0

    sput-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    .line 2586
    :cond_0
    return-void
.end method

.method public static show(Lcom/android/settings/DataUsageSummary;)V
    .locals 3
    .param p0, "parent"    # Lcom/android/settings/DataUsageSummary;

    .prologue
    .line 2560
    invoke-virtual {p0}, Landroid/app/Fragment;->isAdded()Z

    move-result v0

    if-nez v0, :cond_0

    .line 2567
    :goto_0
    return-void

    .line 2562
    :cond_0
    sget-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    if-nez v0, :cond_1

    .line 2563
    new-instance v0, Lcom/android/settings/DataUsageSummary$WaitFragment;

    invoke-direct {v0}, Lcom/android/settings/DataUsageSummary$WaitFragment;-><init>()V

    sput-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    .line 2565
    :cond_1
    sget-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    const/4 v1, 0x0

    invoke-virtual {v0, p0, v1}, Landroid/app/Fragment;->setTargetFragment(Landroid/app/Fragment;I)V

    .line 2566
    sget-object v0, Lcom/android/settings/DataUsageSummary$WaitFragment;->sWaitFragment:Lcom/android/settings/DataUsageSummary$WaitFragment;

    invoke-virtual {p0}, Landroid/app/Fragment;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v2, "confirmDataDisable"

    invoke-virtual {v0, v1, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    goto :goto_0
.end method


# virtual methods
.method public onCreateDialog(Landroid/os/Bundle;)Landroid/app/Dialog;
    .locals 4
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v3, 0x0

    .line 2571
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 2572
    .local v0, "dialog":Landroid/app/ProgressDialog;
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/Activity;->getTitle()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 2573
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setIndeterminate(Z)V

    .line 2574
    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setCancelable(Z)V

    .line 2575
    invoke-virtual {p0}, Landroid/app/Fragment;->getActivity()Landroid/app/Activity;

    move-result-object v1

    const v2, 0x7f0b080b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 2576
    invoke-virtual {v0, v3}, Landroid/app/Dialog;->setCanceledOnTouchOutside(Z)V

    .line 2578
    return-object v0
.end method
