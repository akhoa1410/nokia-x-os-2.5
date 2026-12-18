.class public Lcom/nokia/homescreen/apps_menu/FolderTitle;
.super Landroid/widget/EditText;
.source "FolderTitle.java"


# instance fields
.field private mClearBtn:Landroid/widget/ImageView;

.field private final mFolderTitleViewDefaultWidth:I

.field protected mOldName:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 31
    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/nokia/homescreen/apps_menu/FolderTitle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 32
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;

    .prologue
    .line 35
    const v0, 0x101006e

    invoke-direct {p0, p1, p2, v0}, Lcom/nokia/homescreen/apps_menu/FolderTitle;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 36
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "defStyle"    # I

    .prologue
    .line 39
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/EditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 26
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mClearBtn:Landroid/widget/ImageView;

    .line 41
    invoke-virtual {p0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f07005a

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mFolderTitleViewDefaultWidth:I

    .line 42
    return-void
.end method


# virtual methods
.method public clearTitle()V
    .locals 1

    .prologue
    .line 72
    const-string v0, ""

    invoke-super {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 73
    return-void
.end method

.method public getTitle()Ljava/lang/String;
    .locals 1

    .prologue
    .line 68
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mOldName:Ljava/lang/String;

    return-object v0
.end method

.method public init(Landroid/widget/ImageView;)V
    .locals 3
    .param p1, "btn"    # Landroid/widget/ImageView;

    .prologue
    const/4 v2, 0x0

    .line 85
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mClearBtn:Landroid/widget/ImageView;

    .line 87
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mClearBtn:Landroid/widget/ImageView;

    new-instance v1, Lcom/nokia/homescreen/apps_menu/FolderTitle$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/FolderTitle$1;-><init>(Lcom/nokia/homescreen/apps_menu/FolderTitle;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    invoke-virtual {p0, v2}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setCursorVisiblity(Z)V

    .line 95
    invoke-virtual {p0, v2}, Landroid/view/View;->setLongClickable(Z)V

    .line 97
    new-instance v0, Lcom/nokia/homescreen/apps_menu/FolderTitle$2;

    invoke-direct {v0, p0}, Lcom/nokia/homescreen/apps_menu/FolderTitle$2;-><init>(Lcom/nokia/homescreen/apps_menu/FolderTitle;)V

    invoke-virtual {p0, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    return-void
.end method

.method public onKeyPreIme(ILandroid/view/KeyEvent;)Z
    .locals 2
    .param p1, "keyCode"    # I
    .param p2, "event"    # Landroid/view/KeyEvent;

    .prologue
    const/4 v1, 0x0

    .line 46
    const/4 v0, 0x4

    if-ne p1, v0, :cond_0

    .line 47
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mOldName:Ljava/lang/String;

    invoke-super {p0, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setCursorVisiblity(Z)V

    .line 49
    invoke-virtual {p0, v1}, Lcom/nokia/homescreen/apps_menu/FolderTitle;->setEditMode(Z)V

    .line 52
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onKeyPreIme(ILandroid/view/KeyEvent;)Z

    move-result v0

    return v0
.end method

.method public setCursorVisiblity(Z)V
    .locals 2
    .param p1, "visible"    # Z

    .prologue
    .line 76
    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setCursorVisible(Z)V

    .line 77
    const/4 v0, 0x1

    if-ne v0, p1, :cond_0

    .line 78
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mClearBtn:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 82
    :goto_0
    return-void

    .line 80
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mClearBtn:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0
.end method

.method public setEditMode(Z)V
    .locals 2
    .param p1, "editable"    # Z

    .prologue
    .line 56
    invoke-virtual {p0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    .line 58
    .local v0, "lp":Landroid/view/ViewGroup$LayoutParams;
    if-eqz p1, :cond_0

    iget v1, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mFolderTitleViewDefaultWidth:I

    :goto_0
    iput v1, v0, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 59
    invoke-virtual {p0, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 60
    return-void

    .line 58
    :cond_0
    const/4 v1, -0x1

    goto :goto_0
.end method

.method public setTitle(Ljava/lang/String;)V
    .locals 0
    .param p1, "folderName"    # Ljava/lang/String;

    .prologue
    .line 63
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/FolderTitle;->mOldName:Ljava/lang/String;

    .line 64
    invoke-super {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    return-void
.end method
