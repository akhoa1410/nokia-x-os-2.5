.class Lcom/android/settings/wifi/WapiCertMgmtDialog$1;
.super Ljava/lang/Object;
.source "WapiCertMgmtDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/android/settings/wifi/WapiCertMgmtDialog;->handleInstall()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/settings/wifi/WapiCertMgmtDialog;


# direct methods
.method constructor <init>(Lcom/android/settings/wifi/WapiCertMgmtDialog;)V
    .locals 0

    .prologue
    .line 197
    iput-object p1, p0, Lcom/android/settings/wifi/WapiCertMgmtDialog$1;->this$0:Lcom/android/settings/wifi/WapiCertMgmtDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .locals 1
    .param p1, "dialog"    # Landroid/content/DialogInterface;
    .param p2, "which"    # I

    .prologue
    .line 200
    iget-object v0, p0, Lcom/android/settings/wifi/WapiCertMgmtDialog$1;->this$0:Lcom/android/settings/wifi/WapiCertMgmtDialog;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 201
    return-void
.end method
