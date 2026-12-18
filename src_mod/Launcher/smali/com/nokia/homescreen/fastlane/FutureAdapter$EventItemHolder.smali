.class Lcom/nokia/homescreen/fastlane/FutureAdapter$EventItemHolder;
.super Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;
.source "FutureAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FutureAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EventItemHolder"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder",
        "<",
        "Lcom/nokia/homescreen/future/FutureEventData;",
        ">;"
    }
.end annotation


# direct methods
.method constructor <init>(Lcom/nokia/homescreen/future/FutureEventData;)V
    .locals 0
    .param p1, "data"    # Lcom/nokia/homescreen/future/FutureEventData;

    .prologue
    .line 187
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;-><init>(Ljava/lang/Object;)V

    .line 188
    return-void
.end method


# virtual methods
.method getStart()J
    .locals 2

    .prologue
    .line 223
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/future/FutureEventData;

    iget-wide v0, v0, Lcom/nokia/homescreen/future/FutureEventData;->start:J

    return-wide v0
.end method

.method onItemClick(Landroid/content/Context;)V
    .locals 6
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 228
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->getData()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/future/FutureEventData;

    .line 229
    .local v0, "data":Lcom/nokia/homescreen/future/FutureEventData;
    new-instance v1, Landroid/content/Intent;

    const-string v3, "android.intent.action.VIEW"

    invoke-direct {v1, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 230
    .local v1, "intent":Landroid/content/Intent;
    sget-object v3, Landroid/provider/CalendarContract;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v3}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    .line 231
    .local v2, "uriBuilder":Landroid/net/Uri$Builder;
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "events/"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    iget-wide v4, v0, Lcom/nokia/homescreen/future/FutureEventData;->eventId:J

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    .line 232
    invoke-virtual {v2}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 233
    const-string v3, "beginTime"

    iget-wide v4, v0, Lcom/nokia/homescreen/future/FutureEventData;->start:J

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 234
    const-string v3, "endTime"

    iget-wide v4, v0, Lcom/nokia/homescreen/future/FutureEventData;->end:J

    invoke-virtual {v1, v3, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 236
    :try_start_0
    invoke-virtual {p1, v1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 240
    :goto_0
    return-void

    .line 237
    :catch_0
    move-exception v3

    goto :goto_0
.end method

.method refreshView(Landroid/content/Context;Landroid/view/View;)V
    .locals 13
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "v"    # Landroid/view/View;

    .prologue
    const/16 v11, 0x8

    const/4 v10, 0x0

    .line 192
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;

    .line 193
    .local v8, "holder":Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;
    invoke-virtual {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->getData()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/nokia/homescreen/future/FutureEventData;

    .line 194
    .local v6, "data":Lcom/nokia/homescreen/future/FutureEventData;
    iget-object v0, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mIcon:Landroid/widget/ImageView;

    const v1, 0x7f02001b

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 196
    iget-boolean v0, v6, Lcom/nokia/homescreen/future/FutureEventData;->allday:Z

    if-nez v0, :cond_1

    .line 197
    invoke-static {p1}, Landroid/text/format/DateFormat;->is24HourFormat(Landroid/content/Context;)Z

    move-result v9

    .line 198
    .local v9, "is24Hour":Z
    iget-object v12, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine1:Landroid/widget/TextView;

    iget-wide v1, v6, Lcom/nokia/homescreen/future/FutureEventData;->start:J

    iget-wide v3, v6, Lcom/nokia/homescreen/future/FutureEventData;->end:J

    const v5, 0x80011

    if-eqz v9, :cond_0

    const/16 v0, 0x80

    :goto_0
    or-int/2addr v5, v0

    move-object v0, p1

    invoke-static/range {v0 .. v5}, Landroid/text/format/DateUtils;->formatDateRange(Landroid/content/Context;JJI)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v12, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 208
    .end local v9    # "is24Hour":Z
    :goto_1
    iget-object v0, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine2:Landroid/widget/TextView;

    iget-object v1, v6, Lcom/nokia/homescreen/future/FutureEventData;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 209
    iget-object v1, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine2:Landroid/widget/TextView;

    iget-object v0, v6, Lcom/nokia/homescreen/future/FutureEventData;->name:Ljava/lang/String;

    if-eqz v0, :cond_2

    iget-object v0, v6, Lcom/nokia/homescreen/future/FutureEventData;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-eqz v0, :cond_2

    move v0, v10

    :goto_2
    invoke-virtual {v1, v0}, Landroid/view/View;->setVisibility(I)V

    .line 211
    iget-object v0, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mButtonHolder:Landroid/view/View;

    iget-boolean v1, v6, Lcom/nokia/homescreen/future/FutureEventData;->needRespond:Z

    if-eqz v1, :cond_3

    :goto_3
    invoke-virtual {v0, v10}, Landroid/view/View;->setVisibility(I)V

    .line 213
    iget-object v0, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mJoin:Landroid/widget/TextView;

    new-instance v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;

    const/4 v2, 0x1

    invoke-direct {v1, p1, v6, v2}, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;-><init>(Landroid/content/Context;Lcom/nokia/homescreen/future/FutureEventData;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 215
    iget-object v0, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mMaybe:Landroid/widget/TextView;

    new-instance v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;

    const/4 v2, 0x4

    invoke-direct {v1, p1, v6, v2}, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;-><init>(Landroid/content/Context;Lcom/nokia/homescreen/future/FutureEventData;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 217
    iget-object v0, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mDecline:Landroid/widget/TextView;

    new-instance v1, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v6, v2}, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;-><init>(Landroid/content/Context;Lcom/nokia/homescreen/future/FutureEventData;I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 219
    return-void

    .line 198
    .restart local v9    # "is24Hour":Z
    :cond_0
    const/16 v0, 0x40

    goto :goto_0

    .line 204
    .end local v9    # "is24Hour":Z
    :cond_1
    iget-wide v0, v6, Lcom/nokia/homescreen/future/FutureEventData;->start:J

    iget-wide v2, v6, Lcom/nokia/homescreen/future/FutureEventData;->end:J

    invoke-static {v0, v1, v2, v3, p1}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->access$000(JJLandroid/content/Context;)Ljava/lang/String;

    move-result-object v7

    .line 205
    .local v7, "displayedDate":Ljava/lang/String;
    iget-object v0, v8, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;->mLine1:Landroid/widget/TextView;

    invoke-virtual {v0, v7}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .end local v7    # "displayedDate":Ljava/lang/String;
    :cond_2
    move v0, v11

    .line 209
    goto :goto_2

    :cond_3
    move v10, v11

    .line 211
    goto :goto_3
.end method
