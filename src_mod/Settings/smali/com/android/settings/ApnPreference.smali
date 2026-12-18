.class public Lcom/android/settings/ApnPreference;
.super Landroid/preference/Preference;
.source "ApnPreference.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# static fields
.field private static mCurrentChecked:[Landroid/widget/CompoundButton;

.field private static mSelectedKey:[Ljava/lang/String;


# instance fields
.field private mGroupId:I

.field private mProtectFromCheckedChange:Z

.field private mSelectable:Z

.field private mSubscription:I


# direct methods
.method static constructor <clinit>()V
    .locals 5

    .prologue
    const/4 v4, 0x2

    const/4 v3, 0x1

    const/4 v2, 0x0

    const/4 v1, 0x0

    .line 70
    new-array v0, v4, [Ljava/lang/String;

    aput-object v1, v0, v2

    aput-object v1, v0, v3

    sput-object v0, Lcom/android/settings/ApnPreference;->mSelectedKey:[Ljava/lang/String;

    .line 71
    new-array v0, v4, [Landroid/widget/CompoundButton;

    aput-object v1, v0, v2

    aput-object v1, v0, v3

    sput-object v0, Lcom/android/settings/ApnPreference;->mCurrentChecked:[Landroid/widget/CompoundButton;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "groupId"    # I

    .prologue
    const/4 v1, 0x0

    .line 64
    invoke-direct {p0, p1}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 69
    iput v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    .line 72
    iput-boolean v1, p0, Lcom/android/settings/ApnPreference;->mProtectFromCheckedChange:Z

    .line 73
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/settings/ApnPreference;->mSelectable:Z

    .line 74
    iput v1, p0, Lcom/android/settings/ApnPreference;->mSubscription:I

    .line 65
    iput p2, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    .line 66
    invoke-direct {p0}, Lcom/android/settings/ApnPreference;->init()V

    .line 67
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 2
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "attrs"    # Landroid/util/AttributeSet;
    .param p3, "groupId"    # I

    .prologue
    const/4 v1, 0x0

    .line 55
    invoke-direct {p0, p1, p2}, Landroid/preference/Preference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 69
    iput v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    .line 72
    iput-boolean v1, p0, Lcom/android/settings/ApnPreference;->mProtectFromCheckedChange:Z

    .line 73
    const/4 v0, 0x1

    iput-boolean v0, p0, Lcom/android/settings/ApnPreference;->mSelectable:Z

    .line 74
    iput v1, p0, Lcom/android/settings/ApnPreference;->mSubscription:I

    .line 56
    iput p3, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    .line 57
    invoke-direct {p0}, Lcom/android/settings/ApnPreference;->init()V

    .line 58
    return-void
.end method

.method private init()V
    .locals 1

    .prologue
    .line 109
    const v0, 0x7f040005

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setLayoutResource(I)V

    .line 110
    return-void
.end method


# virtual methods
.method public getGroupId()I
    .locals 1

    .prologue
    .line 166
    iget v0, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    return v0
.end method

.method public getSelectionId()Ljava/lang/String;
    .locals 2

    .prologue
    .line 170
    sget-object v0, Lcom/android/settings/ApnPreference;->mSelectedKey:[Ljava/lang/String;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getView(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 8
    .param p1, "convertView"    # Landroid/view/View;
    .param p2, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 78
    invoke-super {p0, p1, p2}, Landroid/preference/Preference;->getView(Landroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    .line 80
    .local v3, "view":Landroid/view/View;
    const v5, 0x1010001

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    .line 81
    .local v4, "widget":Landroid/view/View;
    if-eqz v4, :cond_1

    instance-of v5, v4, Landroid/widget/RadioButton;

    if-eqz v5, :cond_1

    move-object v1, v4

    .line 82
    check-cast v1, Landroid/widget/RadioButton;

    .line 83
    .local v1, "rb":Landroid/widget/RadioButton;
    iget-boolean v5, p0, Lcom/android/settings/ApnPreference;->mSelectable:Z

    if-eqz v5, :cond_3

    .line 84
    invoke-virtual {v1, p0}, Landroid/widget/CompoundButton;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 86
    invoke-virtual {p0}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lcom/android/settings/ApnPreference;->mSelectedKey:[Ljava/lang/String;

    iget v7, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    .line 87
    .local v0, "isChecked":Z
    if-eqz v0, :cond_0

    .line 88
    sget-object v5, Lcom/android/settings/ApnPreference;->mCurrentChecked:[Landroid/widget/CompoundButton;

    iget v6, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aput-object v1, v5, v6

    .line 89
    sget-object v5, Lcom/android/settings/ApnPreference;->mSelectedKey:[Ljava/lang/String;

    iget v6, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    invoke-virtual {p0}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v5, v6

    .line 92
    :cond_0
    const/4 v5, 0x1

    iput-boolean v5, p0, Lcom/android/settings/ApnPreference;->mProtectFromCheckedChange:Z

    .line 93
    invoke-virtual {v1, v0}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 94
    const/4 v5, 0x0

    iput-boolean v5, p0, Lcom/android/settings/ApnPreference;->mProtectFromCheckedChange:Z

    .line 100
    .end local v0    # "isChecked":Z
    .end local v1    # "rb":Landroid/widget/RadioButton;
    :cond_1
    :goto_0
    const/high16 v5, 0x1010000

    invoke-virtual {v3, v5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 101
    .local v2, "textLayout":Landroid/view/View;
    if-eqz v2, :cond_2

    instance-of v5, v2, Landroid/widget/RelativeLayout;

    if-eqz v5, :cond_2

    .line 102
    invoke-virtual {v2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    :cond_2
    return-object v3

    .line 96
    .end local v2    # "textLayout":Landroid/view/View;
    .restart local v1    # "rb":Landroid/widget/RadioButton;
    :cond_3
    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0
.end method

.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 3
    .param p1, "buttonView"    # Landroid/widget/CompoundButton;
    .param p2, "isChecked"    # Z

    .prologue
    const/4 v2, 0x0

    .line 122
    iget-boolean v0, p0, Lcom/android/settings/ApnPreference;->mProtectFromCheckedChange:Z

    if-eqz v0, :cond_0

    .line 138
    :goto_0
    return-void

    .line 126
    :cond_0
    if-eqz p2, :cond_2

    .line 127
    sget-object v0, Lcom/android/settings/ApnPreference;->mCurrentChecked:[Landroid/widget/CompoundButton;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aget-object v0, v0, v1

    if-eqz v0, :cond_1

    .line 128
    sget-object v0, Lcom/android/settings/ApnPreference;->mCurrentChecked:[Landroid/widget/CompoundButton;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aget-object v0, v0, v1

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/CompoundButton;->setChecked(Z)V

    .line 130
    :cond_1
    sget-object v0, Lcom/android/settings/ApnPreference;->mCurrentChecked:[Landroid/widget/CompoundButton;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aput-object p1, v0, v1

    .line 131
    sget-object v0, Lcom/android/settings/ApnPreference;->mSelectedKey:[Ljava/lang/String;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    invoke-virtual {p0}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 133
    invoke-virtual {p0, p0}, Landroid/preference/Preference;->callChangeListener(Ljava/lang/Object;)Z

    goto :goto_0

    .line 135
    :cond_2
    sget-object v0, Lcom/android/settings/ApnPreference;->mCurrentChecked:[Landroid/widget/CompoundButton;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aput-object v2, v0, v1

    .line 136
    sget-object v0, Lcom/android/settings/ApnPreference;->mSelectedKey:[Ljava/lang/String;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    aput-object v2, v0, v1

    goto :goto_0
.end method

.method public onClick(Landroid/view/View;)V
    .locals 7
    .param p1, "v"    # Landroid/view/View;

    .prologue
    .line 141
    if-eqz p1, :cond_0

    const/high16 v4, 0x1010000

    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v5

    if-ne v4, v5, :cond_0

    .line 142
    invoke-virtual {p0}, Landroid/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 143
    .local v0, "context":Landroid/content/Context;
    if-eqz v0, :cond_0

    .line 144
    invoke-virtual {p0}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    .line 145
    .local v2, "pos":I
    sget-object v4, Landroid/provider/Telephony$Carriers;->CONTENT_URI:Landroid/net/Uri;

    int-to-long v5, v2

    invoke-static {v4, v5, v6}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v3

    .line 146
    .local v3, "url":Landroid/net/Uri;
    new-instance v1, Landroid/content/Intent;

    const-string v4, "android.intent.action.EDIT"

    invoke-direct {v1, v4, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    .line 147
    .local v1, "intent":Landroid/content/Intent;
    const-string v4, "subscription"

    iget v5, p0, Lcom/android/settings/ApnPreference;->mSubscription:I

    invoke-virtual {v1, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 148
    invoke-virtual {v0, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 151
    .end local v0    # "context":Landroid/content/Context;
    .end local v1    # "intent":Landroid/content/Intent;
    .end local v2    # "pos":I
    .end local v3    # "url":Landroid/net/Uri;
    :cond_0
    return-void
.end method

.method public setChecked()V
    .locals 3

    .prologue
    .line 117
    sget-object v0, Lcom/android/settings/ApnPreference;->mSelectedKey:[Ljava/lang/String;

    iget v1, p0, Lcom/android/settings/ApnPreference;->mGroupId:I

    invoke-virtual {p0}, Landroid/preference/Preference;->getKey()Ljava/lang/String;

    move-result-object v2

    aput-object v2, v0, v1

    .line 118
    return-void
.end method

.method public setSelectable(Z)V
    .locals 0
    .param p1, "selectable"    # Z

    .prologue
    .line 154
    iput-boolean p1, p0, Lcom/android/settings/ApnPreference;->mSelectable:Z

    .line 155
    return-void
.end method
