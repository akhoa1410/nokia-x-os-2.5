.class final Lcom/android/settings/applications/CanBeOnSdCardChecker;
.super Ljava/lang/Object;
.source "ManageApplications.java"


# instance fields
.field mInstallLocation:I

.field final mPm:Landroid/content/pm/IPackageManager;


# direct methods
.method constructor <init>()V
    .locals 1

    .prologue
    .line 92
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 93
    const-string v0, "package"

    invoke-static {v0}, Landroid/os/ServiceManager;->getService(Ljava/lang/String;)Landroid/os/IBinder;

    move-result-object v0

    invoke-static {v0}, Landroid/content/pm/IPackageManager$Stub;->asInterface(Landroid/os/IBinder;)Landroid/content/pm/IPackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/settings/applications/CanBeOnSdCardChecker;->mPm:Landroid/content/pm/IPackageManager;

    .line 95
    return-void
.end method


# virtual methods
.method check(Landroid/content/pm/ApplicationInfo;)Z
    .locals 6
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;

    .prologue
    const/4 v5, 0x2

    .line 107
    const/4 v0, 0x0

    .line 108
    .local v0, "canBe":Z
    const/4 v2, 0x0

    .line 110
    .local v2, "isPreloaded":Z
    :try_start_0
    iget-object v3, p0, Lcom/android/settings/applications/CanBeOnSdCardChecker;->mPm:Landroid/content/pm/IPackageManager;

    iget-object v4, p1, Landroid/content/pm/PackageItemInfo;->packageName:Ljava/lang/String;

    invoke-interface {v3, v4}, Landroid/content/pm/IPackageManager;->isPreloaded(Ljava/lang/String;)Z
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v2

    .line 114
    :goto_0
    if-eqz v2, :cond_1

    .line 134
    :cond_0
    :goto_1
    return v0

    .line 111
    :catch_0
    move-exception v1

    .line 112
    .local v1, "e":Landroid/os/RemoteException;
    const-string v3, "CanBeOnSdCardChecker"

    const-string v4, "Failed to get preloaded info - is Package Manager running?"

    invoke-static {v3, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 117
    .end local v1    # "e":Landroid/os/RemoteException;
    :cond_1
    iget v3, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v4, 0x40000

    and-int/2addr v3, v4

    if-eqz v3, :cond_2

    .line 118
    const/4 v0, 0x1

    goto :goto_1

    .line 120
    :cond_2
    iget v3, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    and-int/lit8 v3, v3, 0x1

    if-nez v3, :cond_0

    .line 121
    iget v3, p1, Landroid/content/pm/ApplicationInfo;->installLocation:I

    if-eq v3, v5, :cond_3

    iget v3, p1, Landroid/content/pm/ApplicationInfo;->installLocation:I

    if-nez v3, :cond_4

    .line 123
    :cond_3
    const/4 v0, 0x1

    goto :goto_1

    .line 124
    :cond_4
    iget v3, p1, Landroid/content/pm/ApplicationInfo;->installLocation:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_0

    .line 126
    iget v3, p0, Lcom/android/settings/applications/CanBeOnSdCardChecker;->mInstallLocation:I

    if-ne v3, v5, :cond_0

    .line 129
    const/4 v0, 0x1

    goto :goto_1
.end method

.method existsOnSdCard(Landroid/content/pm/ApplicationInfo;)Z
    .locals 7
    .param p1, "info"    # Landroid/content/pm/ApplicationInfo;

    .prologue
    .line 138
    const/4 v0, 0x0

    .line 140
    .local v0, "exists":Z
    iget v3, p1, Landroid/content/pm/ApplicationInfo;->flags:I

    const/high16 v4, 0x40000

    and-int/2addr v3, v4

    if-eqz v3, :cond_0

    .line 142
    const-string v3, "SECONDARY_STORAGE"

    invoke-static {v3}, Ljava/lang/System;->getenv(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 143
    .local v1, "sdPath":Ljava/lang/String;
    if-eqz v1, :cond_0

    .line 144
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 145
    .local v2, "stats":Ljava/io/File;
    invoke-virtual {v2}, Ljava/io/File;->getTotalSpace()J

    move-result-wide v3

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    .line 147
    const/4 v0, 0x1

    .line 151
    .end local v1    # "sdPath":Ljava/lang/String;
    .end local v2    # "stats":Ljava/io/File;
    :cond_0
    return v0
.end method

.method init()V
    .locals 3

    .prologue
    .line 99
    :try_start_0
    iget-object v1, p0, Lcom/android/settings/applications/CanBeOnSdCardChecker;->mPm:Landroid/content/pm/IPackageManager;

    invoke-interface {v1}, Landroid/content/pm/IPackageManager;->getInstallLocation()I

    move-result v1

    iput v1, p0, Lcom/android/settings/applications/CanBeOnSdCardChecker;->mInstallLocation:I
    :try_end_0
    .catch Landroid/os/RemoteException; {:try_start_0 .. :try_end_0} :catch_0

    .line 104
    :goto_0
    return-void

    .line 100
    :catch_0
    move-exception v0

    .line 101
    .local v0, "e":Landroid/os/RemoteException;
    const-string v1, "CanBeOnSdCardChecker"

    const-string v2, "Is Package Manager running?"

    invoke-static {v1, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method
