.class public Lcom/nokia/homescreen/fastlane/FutureAdapter;
.super Landroid/widget/BaseAdapter;
.source "FutureAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/fastlane/FutureAdapter$EventItemHolder;,
        Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;,
        Lcom/nokia/homescreen/fastlane/FutureAdapter$AlarmItemHolder;,
        Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;,
        Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mAlarmEnabled:Z

.field private mContext:Landroid/content/Context;

.field private mData:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder",
            "<*>;>;"
        }
    .end annotation
.end field

.field private mEventsEnabled:Z

.field private mFutureEvents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;"
        }
    .end annotation
.end field

.field private mInflater:Landroid/view/LayoutInflater;

.field private mNextAlarm:Lcom/nokia/homescreen/future/FutureAlarmData;

.field private mScrollInfoCallback:Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;ZZ)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "cb"    # Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;
    .param p3, "alarmEnabled"    # Z
    .param p4, "eventsEnabled"    # Z

    .prologue
    .line 244
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 245
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mContext:Landroid/content/Context;

    .line 246
    iput-object p2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mScrollInfoCallback:Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;

    .line 247
    const-string v0, "layout_inflater"

    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/LayoutInflater;

    iput-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 249
    iput-boolean p3, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mAlarmEnabled:Z

    .line 250
    iput-boolean p4, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mEventsEnabled:Z

    .line 251
    return-void
.end method

.method static synthetic access$000(JJLandroid/content/Context;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # J
    .param p2, "x1"    # J
    .param p4, "x2"    # Landroid/content/Context;

    .prologue
    .line 44
    invoke-static {p0, p1, p2, p3, p4}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->getDisplayedDate(JJLandroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static checkOnMainThread()V
    .locals 2

    .prologue
    .line 308
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-virtual {v1}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v1

    if-eq v0, v1, :cond_0

    .line 309
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "This method should be called from the Main Thread"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 312
    :cond_0
    return-void
.end method

.method private static getDisplayedDate(JJLandroid/content/Context;)Ljava/lang/String;
    .locals 9
    .param p0, "startMillis"    # J
    .param p2, "endMillis"    # J
    .param p4, "context"    # Landroid/content/Context;

    .prologue
    .line 175
    const/16 v6, 0x10

    .line 177
    .local v6, "flagsDate":I
    new-instance v1, Ljava/util/Formatter;

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v2, 0x32

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(I)V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    .line 179
    .local v1, "f":Ljava/util/Formatter;
    const-string v7, "UTC"

    move-object v0, p4

    move-wide v2, p0

    move-wide v4, p2

    invoke-static/range {v0 .. v7}, Landroid/text/format/DateUtils;->formatDateRange(Landroid/content/Context;Ljava/util/Formatter;JJILjava/lang/String;)Ljava/util/Formatter;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object v8

    .line 181
    .local v8, "dateString":Ljava/lang/String;
    return-object v8
.end method

.method private refresh()V
    .locals 6

    .prologue
    const/4 v5, 0x3

    .line 275
    invoke-static {}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->checkOnMainThread()V

    .line 276
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    if-nez v2, :cond_4

    .line 277
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    .line 283
    :goto_0
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mNextAlarm:Lcom/nokia/homescreen/future/FutureAlarmData;

    if-eqz v2, :cond_0

    iget-boolean v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mAlarmEnabled:Z

    if-eqz v2, :cond_0

    .line 284
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mNextAlarm:Lcom/nokia/homescreen/future/FutureAlarmData;

    iget-boolean v2, v2, Lcom/nokia/homescreen/future/FutureAlarmData;->isOn:Z

    if-eqz v2, :cond_0

    .line 285
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    new-instance v3, Lcom/nokia/homescreen/fastlane/FutureAdapter$AlarmItemHolder;

    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mNextAlarm:Lcom/nokia/homescreen/future/FutureAlarmData;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/fastlane/FutureAdapter$AlarmItemHolder;-><init>(Lcom/nokia/homescreen/future/FutureAlarmData;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 289
    :cond_0
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mFutureEvents:Ljava/util/List;

    if-eqz v2, :cond_2

    iget-boolean v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mEventsEnabled:Z

    if-eqz v2, :cond_2

    .line 290
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mFutureEvents:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v1, "i$":Ljava/util/Iterator;
    :cond_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/future/FutureEventData;

    .line 291
    .local v0, "event":Lcom/nokia/homescreen/future/FutureEventData;
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    new-instance v3, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventItemHolder;

    invoke-direct {v3, v0}, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventItemHolder;-><init>(Lcom/nokia/homescreen/future/FutureEventData;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 292
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-lt v2, v5, :cond_1

    .line 298
    .end local v0    # "event":Lcom/nokia/homescreen/future/FutureEventData;
    .end local v1    # "i$":Ljava/util/Iterator;
    :cond_2
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mNextAlarm:Lcom/nokia/homescreen/future/FutureAlarmData;

    if-eqz v2, :cond_3

    iget-boolean v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mAlarmEnabled:Z

    if-eqz v2, :cond_3

    .line 299
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    new-instance v3, Lcom/nokia/homescreen/fastlane/FutureAdapter$AlarmItemHolder;

    iget-object v4, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mNextAlarm:Lcom/nokia/homescreen/future/FutureAlarmData;

    invoke-direct {v3, v4}, Lcom/nokia/homescreen/fastlane/FutureAdapter$AlarmItemHolder;-><init>(Lcom/nokia/homescreen/future/FutureAlarmData;)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 302
    :cond_3
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    sget-object v3, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->sComparator:Ljava/util/Comparator;

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 304
    invoke-virtual {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    .line 305
    return-void

    .line 280
    :cond_4
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    goto :goto_0
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .prologue
    .line 316
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 1
    .param p1, "position"    # I

    .prologue
    .line 321
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    if-eqz v0, :cond_0

    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;

    :goto_0
    return-object v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public getItemId(I)J
    .locals 2
    .param p1, "position"    # I

    .prologue
    .line 326
    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 3
    .param p1, "position"    # I
    .param p2, "convertView"    # Landroid/view/View;
    .param p3, "parent"    # Landroid/view/ViewGroup;

    .prologue
    .line 331
    if-nez p2, :cond_0

    .line 332
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v1, 0x7f030009

    const/4 v2, 0x0

    invoke-virtual {v0, v1, p3, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 334
    new-instance v0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;

    invoke-direct {v0, p2}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ViewHolder;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 335
    instance-of v0, p2, Lcom/nokia/homescreen/fastlane/FutureListViewItem;

    if-eqz v0, :cond_0

    move-object v0, p2

    .line 336
    check-cast v0, Lcom/nokia/homescreen/fastlane/FutureListViewItem;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mScrollInfoCallback:Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;

    invoke-virtual {v0, v1}, Lcom/nokia/homescreen/fastlane/FutureListViewItem;->setScrollInfoCallback(Lcom/nokia/homescreen/fastlane/FastlanePage$FastlaneScrollInfo;)V

    .line 339
    :cond_0
    iget-object v0, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mData:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;

    iget-object v1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {v0, v1, p2}, Lcom/nokia/homescreen/fastlane/FutureAdapter$ItemHolder;->refreshView(Landroid/content/Context;Landroid/view/View;)V

    .line 340
    return-object p2
.end method

.method public setEnabled(ZZ)Z
    .locals 2
    .param p1, "alarmEnabled"    # Z
    .param p2, "eventsEnabled"    # Z

    .prologue
    .line 264
    iget-boolean v1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mAlarmEnabled:Z

    if-ne v1, p1, :cond_0

    iget-boolean v1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mEventsEnabled:Z

    if-eq v1, p2, :cond_2

    :cond_0
    const/4 v0, 0x1

    .line 266
    .local v0, "refresh":Z
    :goto_0
    iput-boolean p1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mAlarmEnabled:Z

    .line 267
    iput-boolean p2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mEventsEnabled:Z

    .line 268
    if-eqz v0, :cond_1

    .line 269
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->refresh()V

    .line 271
    :cond_1
    return v0

    .line 264
    .end local v0    # "refresh":Z
    :cond_2
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public setFutureEvents(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;)V"
        }
    .end annotation

    .prologue
    .line 259
    .local p1, "events":Ljava/util/List;, "Ljava/util/List<Lcom/nokia/homescreen/future/FutureEventData;>;"
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mFutureEvents:Ljava/util/List;

    .line 260
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->refresh()V

    .line 261
    return-void
.end method

.method public setNextAlarm(Lcom/nokia/homescreen/future/FutureAlarmData;)V
    .locals 0
    .param p1, "alarm"    # Lcom/nokia/homescreen/future/FutureAlarmData;

    .prologue
    .line 254
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter;->mNextAlarm:Lcom/nokia/homescreen/future/FutureAlarmData;

    .line 255
    invoke-direct {p0}, Lcom/nokia/homescreen/fastlane/FutureAdapter;->refresh()V

    .line 256
    return-void
.end method
