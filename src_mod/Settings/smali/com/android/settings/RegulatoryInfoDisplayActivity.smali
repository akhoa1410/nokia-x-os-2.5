.class public Lcom/android/settings/RegulatoryInfoDisplayActivity;
.super Landroid/app/Activity;
.source "RegulatoryInfoDisplayActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnDismissListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/settings/RegulatoryInfoDisplayActivity$1;,
        Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    }
.end annotation


# static fields
.field private static final TAG:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 45
    const-class v0, Lcom/android/settings/RegulatoryInfoDisplayActivity;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/settings/RegulatoryInfoDisplayActivity;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .prologue
    .line 42
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 113
    return-void
.end method

.method private getRegulatorySarText()Ljava/lang/CharSequence;
    .locals 5

    .prologue
    .line 94
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 95
    .local v1, "resources":Landroid/content/res/Resources;
    invoke-direct {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->getSarValues()Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;

    move-result-object v2

    .line 96
    .local v2, "values":Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const v4, 0x7f0b07a8

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v4, 0x7f0b07a9

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;->access$000(Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v4, 0x7f0b07aa

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "\n"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v4, 0x7f0b07ab

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-static {v2}, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;->access$100(Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const v4, 0x7f0b07ac

    invoke-virtual {v1, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 101
    .local v0, "regulatorySarString":Ljava/lang/String;
    return-object v0
.end method

.method private getSarValues()Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    .locals 11

    .prologue
    const/4 v10, 0x0

    const v9, 0x7f0b041a

    .line 124
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v5

    .line 125
    .local v5, "res":Landroid/content/res/Resources;
    new-instance v6, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;

    invoke-virtual {v5, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v9}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, p0, v8, v9, v10}, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;-><init>(Lcom/android/settings/RegulatoryInfoDisplayActivity;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/RegulatoryInfoDisplayActivity$1;)V

    .line 126
    .local v6, "values":Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    const v8, 0x7f070052

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    .line 127
    .local v4, "products":Ljava/util/List;, "Ljava/util/List<Ljava/lang/String;>;"
    const v8, 0x7f070053

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 128
    .local v2, "maxSarIcnirp":[Ljava/lang/String;
    const v8, 0x7f070054

    invoke-virtual {v5, v8}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    .line 130
    .local v3, "maxSarIndia":[Ljava/lang/String;
    :try_start_0
    const-string v8, "ro.product.name"

    invoke-static {v8}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v1

    .line 131
    .local v1, "i":I
    new-instance v7, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;

    aget-object v8, v2, v1

    aget-object v9, v3, v1

    const/4 v10, 0x0

    invoke-direct {v7, p0, v8, v9, v10}, Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;-><init>(Lcom/android/settings/RegulatoryInfoDisplayActivity;Ljava/lang/String;Ljava/lang/String;Lcom/android/settings/RegulatoryInfoDisplayActivity$1;)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    .end local v6    # "values":Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    .local v7, "values":Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    move-object v6, v7

    .line 137
    .end local v1    # "i":I
    .end local v7    # "values":Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    .restart local v6    # "values":Lcom/android/settings/RegulatoryInfoDisplayActivity$SarValues;
    :goto_0
    return-object v6

    .line 132
    :catch_0
    move-exception v0

    .line 133
    .local v0, "e":Ljava/lang/IndexOutOfBoundsException;
    sget-object v8, Lcom/android/settings/RegulatoryInfoDisplayActivity;->TAG:Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Failed to get SAR values for product \'"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "ro.product.name"

    invoke-static {v10}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, "\', check packages/apps/Settings/res/values/config.xml."

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0
.end method

.method private isSarInfoEnabled()Z
    .locals 4

    .prologue
    .line 105
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const-string v2, "com.android.settings"

    const-string v3, "sar-value-display"

    invoke-static {v1, v2, v3}, Lcom/nokia/variantsettings/VariantSettings;->getString(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 107
    .local v0, "sarInfoEnabled":Ljava/lang/String;
    if-eqz v0, :cond_0

    const-string v1, "true"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 108
    const/4 v1, 0x1

    .line 110
    :goto_0
    return v1

    :cond_0
    const/4 v1, 0x0

    goto :goto_0
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 10
    .param p1, "savedInstanceState"    # Landroid/os/Bundle;

    .prologue
    const/4 v8, 0x2

    .line 52
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 53
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    .line 55
    .local v6, "resources":Landroid/content/res/Resources;
    invoke-direct {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->isSarInfoEnabled()Z

    move-result v7

    if-nez v7, :cond_0

    .line 56
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->finish()V

    .line 59
    :cond_0
    new-instance v7, Landroid/app/AlertDialog$Builder;

    invoke-direct {v7, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, p0}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 64
    .local v0, "builder":Landroid/app/AlertDialog$Builder;
    const v7, 0x7f0200ea

    :try_start_0
    invoke-virtual {v6, v7}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    .line 67
    .local v1, "d":Landroid/graphics/drawable/Drawable;
    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicWidth()I

    move-result v7

    if-le v7, v8, :cond_1

    invoke-virtual {v1}, Landroid/graphics/drawable/Drawable;->getIntrinsicHeight()I
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    move-result v7

    if-le v7, v8, :cond_1

    const/4 v4, 0x1

    .line 73
    .end local v1    # "d":Landroid/graphics/drawable/Drawable;
    .local v4, "regulatoryInfoDrawableExists":Z
    :goto_0
    invoke-direct {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->getRegulatorySarText()Ljava/lang/CharSequence;

    move-result-object v5

    .line 75
    .local v5, "regulatoryText":Ljava/lang/CharSequence;
    if-eqz v4, :cond_2

    .line 76
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v7

    const v8, 0x7f040075

    const/4 v9, 0x0

    invoke-virtual {v7, v8, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v7

    invoke-virtual {v0, v7}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    .line 77
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 86
    :goto_1
    return-void

    .line 67
    .end local v4    # "regulatoryInfoDrawableExists":Z
    .end local v5    # "regulatoryText":Ljava/lang/CharSequence;
    .restart local v1    # "d":Landroid/graphics/drawable/Drawable;
    :cond_1
    const/4 v4, 0x0

    goto :goto_0

    .line 69
    .end local v1    # "d":Landroid/graphics/drawable/Drawable;
    :catch_0
    move-exception v3

    .line 70
    .local v3, "ignored":Landroid/content/res/Resources$NotFoundException;
    const/4 v4, 0x0

    .restart local v4    # "regulatoryInfoDrawableExists":Z
    goto :goto_0

    .line 78
    .end local v3    # "ignored":Landroid/content/res/Resources$NotFoundException;
    .restart local v5    # "regulatoryText":Ljava/lang/CharSequence;
    :cond_2
    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-lez v7, :cond_3

    .line 79
    invoke-virtual {v0, v5}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 80
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    move-result-object v2

    .line 81
    .local v2, "dialog":Landroid/app/AlertDialog;
    const v7, 0x102000b

    invoke-virtual {v2, v7}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    goto :goto_1

    .line 84
    .end local v2    # "dialog":Landroid/app/AlertDialog;
    :cond_3
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->finish()V

    goto :goto_1
.end method

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0
    .param p1, "dialog"    # Landroid/content/DialogInterface;

    .prologue
    .line 90
    invoke-virtual {p0}, Lcom/android/settings/RegulatoryInfoDisplayActivity;->finish()V

    .line 91
    return-void
.end method
