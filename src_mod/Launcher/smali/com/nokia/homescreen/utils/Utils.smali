.class public final Lcom/nokia/homescreen/utils/Utils;
.super Ljava/lang/Object;
.source "Utils.java"


# static fields
.field private static final ICON_BG_USER_COLOR:[Ljava/lang/Integer;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 32
    const/4 v0, 0x6

    new-array v0, v0, [Ljava/lang/Integer;

    const/4 v1, 0x0

    const v2, 0x7f05001d

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const v2, 0x7f05001e

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const v2, 0x7f05001f

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const v2, 0x7f050020

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const v2, 0x7f050021

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const v2, 0x7f050022

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    aput-object v2, v0, v1

    sput-object v0, Lcom/nokia/homescreen/utils/Utils;->ICON_BG_USER_COLOR:[Ljava/lang/Integer;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    return-void
.end method

.method public static bitmapToByteArray(Landroid/graphics/Bitmap;)[B
    .locals 5
    .param p0, "bitmap"    # Landroid/graphics/Bitmap;

    .prologue
    .line 131
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    mul-int/2addr v2, v3

    mul-int/lit8 v0, v2, 0x4

    .line 132
    .local v0, "estimation":I
    new-instance v1, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v1, v0}, Ljava/io/ByteArrayOutputStream;-><init>(I)V

    .line 134
    .local v1, "out":Ljava/io/ByteArrayOutputStream;
    :try_start_0
    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {p0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 135
    invoke-virtual {v1}, Ljava/io/OutputStream;->flush()V

    .line 136
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->close()V

    .line 137
    invoke-virtual {v1}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v2

    .line 141
    :goto_0
    return-object v2

    .line 138
    :catch_0
    move-exception v2

    .line 140
    const-string v2, "Utils"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Bitmap can\'t be converted. "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 141
    const/4 v2, 0x0

    goto :goto_0
.end method

.method public static checkHomePageSpace(Landroid/content/Context;Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog;
    .locals 4
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "listener"    # Landroid/content/DialogInterface$OnDismissListener;

    .prologue
    .line 159
    const/4 v0, 0x0

    .line 160
    .local v0, "noSpaceDialog":Landroid/app/AlertDialog;
    invoke-static {p0}, Lcom/nokia/homescreen/utils/HomescreenSettings;->isHomepageFull(Landroid/content/Context;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 161
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f0a0004

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f0a0003

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1, p1}, Landroid/app/AlertDialog$Builder;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x104000a

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 166
    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    .line 168
    :cond_0
    return-object v0
.end method

.method public static getBackgroundColor(Landroid/content/Context;Landroid/content/pm/ApplicationInfo;)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "appInfo"    # Landroid/content/pm/ApplicationInfo;

    .prologue
    .line 49
    invoke-static {p1}, Landroid/app/IconMetaData;->getBackgroundColor(Landroid/content/pm/ApplicationInfo;)I

    move-result v0

    .line 50
    .local v0, "color":I
    if-nez v0, :cond_0

    .line 51
    invoke-static {p0}, Lcom/nokia/homescreen/utils/Utils;->getDefaultBackgroundColor(Landroid/content/Context;)I

    move-result v0

    .line 53
    :cond_0
    return v0
.end method

.method public static getBackgroundColor(Landroid/content/Context;Ljava/lang/String;)I
    .locals 1
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "pkg"    # Ljava/lang/String;

    .prologue
    .line 57
    invoke-static {p0, p1}, Landroid/app/IconMetaData;->getBackgroundColor(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    .line 58
    .local v0, "color":I
    if-nez v0, :cond_0

    .line 59
    invoke-static {p0}, Lcom/nokia/homescreen/utils/Utils;->getDefaultBackgroundColor(Landroid/content/Context;)I

    move-result v0

    .line 61
    :cond_0
    return v0
.end method

.method public static getDefaultBackgroundColor(Landroid/content/Context;)I
    .locals 3
    .param p0, "context"    # Landroid/content/Context;

    .prologue
    .line 45
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    sget-object v1, Lcom/nokia/homescreen/utils/Utils;->ICON_BG_USER_COLOR:[Ljava/lang/Integer;

    const/4 v2, 0x0

    aget-object v1, v1, v2

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getColor(I)I

    move-result v0

    return v0
.end method

.method public static getNextUserBackgroundColor(Landroid/content/Context;I)I
    .locals 6
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "currentColor"    # I

    .prologue
    .line 66
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lcom/nokia/homescreen/utils/Utils;->ICON_BG_USER_COLOR:[Ljava/lang/Integer;

    const/4 v5, 0x0

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 68
    .local v1, "newColor":I
    const/4 v0, 0x0

    .local v0, "nbr":I
    :goto_0
    sget-object v3, Lcom/nokia/homescreen/utils/Utils;->ICON_BG_USER_COLOR:[Ljava/lang/Integer;

    array-length v3, v3

    if-ge v0, v3, :cond_0

    .line 69
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lcom/nokia/homescreen/utils/Utils;->ICON_BG_USER_COLOR:[Ljava/lang/Integer;

    aget-object v4, v4, v0

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v2

    .line 70
    .local v2, "tmpColor":I
    if-ne v2, p1, :cond_1

    .line 71
    sget-object v3, Lcom/nokia/homescreen/utils/Utils;->ICON_BG_USER_COLOR:[Ljava/lang/Integer;

    array-length v3, v3

    add-int/lit8 v3, v3, -0x1

    if-ge v0, v3, :cond_1

    .line 72
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    sget-object v4, Lcom/nokia/homescreen/utils/Utils;->ICON_BG_USER_COLOR:[Ljava/lang/Integer;

    add-int/lit8 v5, v0, 0x1

    aget-object v4, v4, v5

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v1

    .line 77
    .end local v2    # "tmpColor":I
    :cond_0
    return v1

    .line 68
    .restart local v2    # "tmpColor":I
    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0
.end method

.method public static getWidgetHeightCells(Landroid/content/Context;I)I
    .locals 10
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "heightPixels"    # I

    .prologue
    .line 145
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    .line 146
    .local v2, "res":Landroid/content/res/Resources;
    const v4, 0x1050080

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 147
    .local v0, "cellSize":I
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f07001e

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v1

    .line 148
    .local v1, "realCellSize":I
    const v4, 0x7f07004b

    invoke-virtual {v2, v4}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v3

    .line 149
    .local v3, "widgetMaxHeight":I
    int-to-double v4, p1

    int-to-double v6, v0

    div-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    int-to-double v6, v3

    int-to-double v8, v1

    div-double/2addr v6, v8

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v4

    double-to-int v4, v4

    return v4
.end method

.method public static getWidgetWidthCells(Landroid/content/Context;I)I
    .locals 5
    .param p0, "context"    # Landroid/content/Context;
    .param p1, "widthPixels"    # I

    .prologue
    .line 154
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f07001e

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    .line 155
    .local v0, "cellSize":I
    int-to-double v1, p1

    int-to-double v3, v0

    div-double/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    return v1
.end method

.method public static min([I)I
    .locals 3
    .param p0, "array"    # [I

    .prologue
    .line 90
    const/4 v2, 0x0

    aget v0, p0, v2

    .line 91
    .local v0, "min":I
    const/4 v1, 0x1

    .local v1, "n":I
    :goto_0
    array-length v2, p0

    if-ge v1, v2, :cond_1

    .line 92
    aget v2, p0, v1

    if-ge v2, v0, :cond_0

    .line 93
    aget v0, p0, v1

    .line 91
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 96
    :cond_1
    return v0
.end method

.method public static replace([III)[I
    .locals 3
    .param p0, "array"    # [I
    .param p1, "find"    # I
    .param p2, "replace"    # I

    .prologue
    .line 100
    invoke-virtual {p0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [I

    .line 101
    .local v1, "res":[I
    const/4 v0, 0x0

    .local v0, "n":I
    :goto_0
    array-length v2, p0

    if-ge v0, v2, :cond_1

    .line 102
    aget v2, v1, v0

    if-ne v2, p1, :cond_0

    .line 103
    aput p2, v1, v0

    .line 101
    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 105
    :cond_1
    return-object v1
.end method

.method public static setVisibility(Landroid/view/View;IZ)V
    .locals 2
    .param p0, "parent"    # Landroid/view/View;
    .param p1, "id"    # I
    .param p2, "visible"    # Z

    .prologue
    .line 81
    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 82
    .local v0, "view":Landroid/view/View;
    if-eqz v0, :cond_0

    .line 83
    if-eqz p2, :cond_1

    const/4 v1, 0x0

    :goto_0
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 85
    :cond_0
    return-void

    .line 83
    :cond_1
    const/16 v1, 0x8

    goto :goto_0
.end method

.method public static sum([III)I
    .locals 3
    .param p0, "array"    # [I
    .param p1, "start"    # I
    .param p2, "len"    # I

    .prologue
    .line 109
    const/4 v1, 0x0

    .line 110
    .local v1, "sum":I
    move v0, p1

    .local v0, "n":I
    :goto_0
    add-int v2, p1, p2

    if-ge v0, v2, :cond_0

    array-length v2, p0

    if-ge v0, v2, :cond_0

    .line 111
    aget v2, p0, v0

    add-int/2addr v1, v2

    .line 110
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 113
    :cond_0
    return v1
.end method
