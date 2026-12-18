.class public Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;
.super Landroid/app/Activity;
.source "AddShortcutActivity.java"


# instance fields
.field private mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

.field private mContext:Landroid/content/Context;

.field private mList:Landroid/widget/ExpandableListView;

.field private mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;


# direct methods
.method public constructor <init>()V
    .locals 0

    .prologue
    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;

    .prologue
    .line 40
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method private toggleListGroups(Landroid/widget/ExpandableListView;I)V
    .locals 4
    .param p1, "v"    # Landroid/widget/ExpandableListView;
    .param p2, "groupPosition"    # I

    .prologue
    .line 131
    if-ltz p2, :cond_0

    invoke-virtual {p1, p2}, Landroid/widget/ExpandableListView;->isGroupExpanded(I)Z

    move-result v1

    .line 134
    .local v1, "expanded":Z
    :goto_0
    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    invoke-virtual {v3}, Landroid/widget/CursorTreeAdapter;->getGroupCount()I

    move-result v0

    .line 135
    .local v0, "count":I
    const/4 v2, 0x0

    .local v2, "i":I
    :goto_1
    if-ge v2, v0, :cond_2

    .line 136
    if-eqz v1, :cond_1

    .line 137
    invoke-virtual {p1, v2}, Landroid/widget/ExpandableListView;->collapseGroup(I)Z

    .line 135
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 131
    .end local v0    # "count":I
    .end local v1    # "expanded":Z
    .end local v2    # "i":I
    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    .line 139
    .restart local v0    # "count":I
    .restart local v1    # "expanded":Z
    .restart local v2    # "i":I
    :cond_1
    invoke-virtual {p1, v2}, Landroid/widget/ExpandableListView;->expandGroup(I)Z

    goto :goto_2

    .line 142
    :cond_2
    return-void
.end method


# virtual methods
.method public moveToAlphabet(Ljava/lang/String;)V
    .locals 5
    .param p1, "s"    # Ljava/lang/String;

    .prologue
    .line 177
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    invoke-virtual {v4}, Landroid/widget/CursorTreeAdapter;->getGroupCount()I

    move-result v1

    .line 179
    .local v1, "count":I
    const/4 v3, 0x0

    .local v3, "position":I
    :goto_0
    if-ge v3, v1, :cond_2

    .line 180
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    invoke-virtual {v4, v3}, Landroid/widget/CursorTreeAdapter;->getGroup(I)Landroid/database/Cursor;

    move-result-object v2

    .line 181
    .local v2, "groupData":Landroid/database/Cursor;
    const-string v4, "alphabet"

    invoke-static {v2, v4}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 183
    .local v0, "alphabet":Ljava/lang/String;
    if-eqz v0, :cond_3

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    invoke-virtual {v0, v4}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-static {v4}, Ljava/lang/Character;->isLetter(C)Z

    move-result v4

    if-nez v4, :cond_3

    :cond_0
    const/16 v4, 0x23

    invoke-static {v4}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 185
    :cond_1
    iget-object v4, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mList:Landroid/widget/ExpandableListView;

    invoke-virtual {v4, v3}, Landroid/widget/ExpandableListView;->setSelectedGroup(I)V

    .line 189
    .end local v0    # "alphabet":Ljava/lang/String;
    .end local v2    # "groupData":Landroid/database/Cursor;
    :cond_2
    return-void

    .line 179
    .restart local v0    # "alphabet":Ljava/lang/String;
    .restart local v2    # "groupData":Landroid/database/Cursor;
    :cond_3
    add-int/lit8 v3, v3, 0x1

    goto :goto_0
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 3
    .param p1, "requestCode"    # I
    .param p2, "resultCode"    # I
    .param p3, "data"    # Landroid/content/Intent;

    .prologue
    .line 161
    const/4 v2, -0x1

    if-ne p2, v2, :cond_0

    .line 162
    packed-switch p1, :pswitch_data_0

    .line 174
    :cond_0
    :goto_0
    return-void

    .line 164
    :pswitch_0
    invoke-virtual {p3}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object v1

    .line 165
    .local v1, "params":Landroid/os/Bundle;
    if-eqz v1, :cond_0

    .line 166
    const-string v2, "grid_return"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 167
    .local v0, "alphabetClicked":Ljava/lang/String;
    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {p0, v0}, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->moveToAlphabet(Ljava/lang/String;)V

    goto :goto_0

    .line 162
    nop

    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
    .end packed-switch
.end method

.method public onBackPressed()V
    .locals 1

    .prologue
    .line 155
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setResult(I)V

    .line 156
    invoke-super {p0}, Landroid/app/Activity;->onBackPressed()V

    .line 157
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .prologue
    .line 49
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    .line 50
    iput-object p0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContext:Landroid/content/Context;

    .line 51
    const/high16 v0, 0x7f030000

    invoke-virtual {p0, v0}, Landroid/app/Activity;->setContentView(I)V

    .line 52
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContext:Landroid/content/Context;

    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getInstance(Landroid/content/Context;)Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    .line 56
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-virtual {v0}, Lcom/nokia/homescreen/apps_menu/AppsMenuContent;->getAlphabetsNonVisible()Landroid/database/Cursor;

    move-result-object v0

    .line 60
    invoke-interface {v0}, Landroid/database/Cursor;->getCount()I

    move-result v1

    if-eqz v1, :cond_1

    .line 61
    new-instance v1, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lcom/nokia/homescreen/apps_list/AppsListCursorWrapper;-><init>(Landroid/database/Cursor;Z)V

    .line 63
    new-instance v0, Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    iget-object v2, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContext:Landroid/content/Context;

    iget-object v3, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContent:Lcom/nokia/homescreen/apps_menu/AppsMenuContent;

    invoke-direct {v0, v2, v1, v3}, Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;-><init>(Landroid/content/Context;Landroid/database/Cursor;Lcom/nokia/homescreen/apps_menu/AppsMenuContent;)V

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    .line 64
    const v0, 0x7f080002

    invoke-virtual {p0, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mList:Landroid/widget/ExpandableListView;

    .line 66
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mList:Landroid/widget/ExpandableListView;

    if-eqz v0, :cond_0

    .line 67
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mList:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 68
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mList:Landroid/widget/ExpandableListView;

    new-instance v1, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$1;-><init>(Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 96
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mList:Landroid/widget/ExpandableListView;

    new-instance v1, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$2;

    invoke-direct {v1, p0}, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity$2;-><init>(Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ExpandableListView;->setOnGroupClickListener(Landroid/widget/ExpandableListView$OnGroupClickListener;)V

    .line 108
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mList:Landroid/widget/ExpandableListView;

    const/4 v1, -0x1

    invoke-direct {p0, v0, v1}, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->toggleListGroups(Landroid/widget/ExpandableListView;I)V

    .line 122
    :cond_0
    :goto_0
    return-void

    .line 112
    :cond_1
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    .line 114
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mContext:Landroid/content/Context;

    const-class v2, Lcom/nokia/homescreen/LauncherActivity;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 115
    const/4 v1, 0x2

    invoke-virtual {p0, v1, v0}, Landroid/app/Activity;->setResult(ILandroid/content/Intent;)V

    .line 120
    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0
.end method

.method protected onDestroy()V
    .locals 2

    .prologue
    .line 146
    invoke-super {p0}, Landroid/app/Activity;->onDestroy()V

    .line 148
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    if-eqz v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/nokia/homescreen/apps_menu/AddShortcutActivity;->mShortcutListAdapter:Lcom/nokia/homescreen/apps_list/AddShortcutListAdapter;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CursorTreeAdapter;->changeCursor(Landroid/database/Cursor;)V

    .line 151
    :cond_0
    return-void
.end method
