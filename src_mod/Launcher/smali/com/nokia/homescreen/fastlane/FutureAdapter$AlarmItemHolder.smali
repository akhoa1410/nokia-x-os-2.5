.class Lcom/nokia/homescreen/fastlane/FutureAdapter$AlarmItemHolder;
.super Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;
.source "FutureAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FutureAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "AlarmItemHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder",
        "<",
        "Lcom/nokia/homescreen/future/FutureAlarmData;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/future/FutureAlarmData;)V
    .locals 0
    .param p1, "data"    # Lcom/nokia/homescreen/future/FutureAlarmData;

    .prologue
    .line 108
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;-><init>(Ljava/lang/Object;)V

    .line 109
    return-void
.end method


# virtual methods
.method getStart()J
    .locals 2

    .prologue
    .line 130
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/future/FutureAlarmData;

    iget-wide v0, v0, Lcom/nokia/homescreen/future/FutureAlarmData;->start:J

    return-wide v0
.end method

.method onItemClick(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 135
    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    const-string v2, "com.nokia.alarmclock"

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 137
    .local v0, "intent":Landroid/content/Intent;
    if-eqz v0, :cond_0

    .line 138
    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    .line 140
    :cond_0
    return-void
.end method

.method refreshView(Landroid/content/Context;Landroid/view/View;)V
    .locals 11
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "v"    # Landroid/view/View;

    .prologue
    const/16 v6, 0x8

    const/4 v4, 0x0

    .line 113
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;

    .line 114
    .local v1, "holder":Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/future/FutureAlarmData;

    .line 115
    .local v0, "data":Lcom/nokia/homescreen/future/FutureAlarmData;
    iget-object v5, v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    const v7, 0x7f02001a

    invoke-virtual {v5, v7}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 116
    invoke-static {p1}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v2

    .line 117
    .local v2, "is24Hour":Z
    iget-wide v7, v0, Lcom/nokia/homescreen/future/FutureAlarmData;->start:J

    invoke-static {v7, v8}, Landroid/text/format/DateUtils;->isToday(J)Z

    move-result v5

    if-eqz v5, :cond_0

    move v3, v4

    .line 119
    .local v3, "today":I
    :goto_0
    iget-object v7, v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine1:Landroid/widget/TextView;

    iget-wide v8, v0, Lcom/nokia/homescreen/future/FutureAlarmData;->start:J

    or-int/lit8 v10, v3, 0x1

    if-eqz v2, :cond_1

    const/16 v5, 0x80

    :goto_1
    or-int/2addr v5, v10

    invoke-static {p1, v8, v9, v5}, Landroid/text/format/DateUtils;->formatDateTime(Landroid/content/Context;JI)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v7, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 122
    iget-object v5, v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine2:Landroid/widget/TextView;

    iget-object v7, v0, Lcom/nokia/homescreen/future/FutureAlarmData;->name:Ljava/lang/String;

    invoke-virtual {v5, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 123
    iget-object v5, v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine2:Landroid/widget/TextView;

    iget-object v7, v0, Lcom/nokia/homescreen/future/FutureAlarmData;->name:Ljava/lang/String;

    if-eqz v7, :cond_2

    iget-object v7, v0, Lcom/nokia/homescreen/future/FutureAlarmData;->name:Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    if-eqz v7, :cond_2

    :goto_2
    invoke-virtual {v5, v4}, Landroid/view/View;->setVisibility(I)V

    .line 125
    iget-object v4, v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mButtonHolder:Landroid/view/View;

    invoke-virtual {v4, v6}, Landroid/view/View;->setVisibility(I)V

    .line 126
    return-void

    .line 117
    .end local v3    # "today":I
    :cond_0
    const/4 v3, 0x2

    goto :goto_0

    .line 119
    .restart local v3    # "today":I
    :cond_1
    const/16 v5, 0x40

    goto :goto_1

    :cond_2
    move v4, v6

    .line 123
    goto :goto_2
.end method
