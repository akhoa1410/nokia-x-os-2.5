.class public Lcom/nokia/homescreen/future/LastEventSequence;
.super Ljava/lang/Object;
.source "LastEventSequence.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;,
        Lcom/nokia/homescreen/future/LastEventSequence$EventData;,
        Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
    }
.end annotation


# static fields
.field private static final WHERE_CALENDARS_ARGS:[Ljava/lang/String;


# instance fields
.field private mBegin:J

.field private mContext:Landroid/content/Context;

.field private mEnd:J

.field private mEvents:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/LastEventSequence$EventData;",
            ">;"
        }
    .end annotation
.end field

.field private mLastEventDb:Lcom/nokia/homescreen/future/LastEventDb;


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 346
    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "1"

    aput-object v2, v0, v1

    sput-object v0, Lcom/nokia/homescreen/future/LastEventSequence;->WHERE_CALENDARS_ARGS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 125
    iput-object p1, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mContext:Landroid/content/Context;

    .line 126
    new-instance v0, Lcom/nokia/homescreen/future/LastEventDb;

    invoke-direct {v0, p1}, Lcom/nokia/homescreen/future/LastEventDb;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mLastEventDb:Lcom/nokia/homescreen/future/LastEventDb;

    .line 127
    return-void
.end method

.method private loadCalendarEvents(JJ)Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
    .locals 9
    .param p1, "begin"    # J
    .param p3, "end"    # J

    .prologue
    .line 350
    iget-object v1, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 351
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v1, 0x6

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v3, "event_id"

    aput-object v3, v2, v1

    const/4 v1, 0x1

    const-string v3, "begin"

    aput-object v3, v2, v1

    const/4 v1, 0x2

    const-string v3, "end"

    aput-object v3, v2, v1

    const/4 v1, 0x3

    const-string v3, "title"

    aput-object v3, v2, v1

    const/4 v1, 0x4

    const-string v3, "description"

    aput-object v3, v2, v1

    const/4 v1, 0x5

    const-string v3, "eventLocation"

    aput-object v3, v2, v1

    .line 358
    .local v2, "projection":[Ljava/lang/String;
    sget-object v1, Landroid/provider/CalendarContract$Instances;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v6

    .line 360
    .local v6, "builder":Landroid/net/Uri$Builder;
    invoke-static {v6, p1, p2}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 361
    invoke-static {v6, p3, p4}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 363
    const/4 v7, 0x0

    .line 365
    .local v7, "c":Landroid/database/Cursor;
    :try_start_0
    invoke-virtual {v6}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    const-string v3, "visible=?"

    sget-object v4, Lcom/nokia/homescreen/future/LastEventSequence;->WHERE_CALENDARS_ARGS:[Ljava/lang/String;

    const-string v5, "begin DESC"

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v7

    .line 373
    :goto_0
    if-eqz v7, :cond_0

    new-instance v1, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;

    invoke-direct {v1, v7}, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;-><init>(Landroid/database/Cursor;)V

    :goto_1
    return-object v1

    .line 368
    :catch_0
    move-exception v8

    .line 370
    .local v8, "e":Ljava/lang/Exception;
    const-string v1, "LastEventService"

    const-string v3, "Calendar query failed"

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 371
    invoke-virtual {v8}, Ljava/lang/Throwable;->printStackTrace()V

    goto :goto_0

    .line 373
    .end local v8    # "e":Ljava/lang/Exception;
    :cond_0
    const/4 v1, 0x0

    goto :goto_1
.end method

.method private loadEventsData()V
    .locals 5

    .prologue
    .line 316
    iget-object v3, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    if-eqz v3, :cond_0

    .line 342
    :goto_0
    return-void

    .line 323
    :cond_0
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iput-object v3, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    .line 324
    iget-object v3, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mLastEventDb:Lcom/nokia/homescreen/future/LastEventDb;

    invoke-virtual {v3}, Lcom/nokia/homescreen/future/LastEventDb;->loadEventSequence()Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;

    move-result-object v0

    .line 325
    .local v0, "cw":Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
    const/4 v1, 0x0

    .line 326
    .local v1, "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    if-eqz v0, :cond_3

    .line 328
    :try_start_0
    invoke-virtual {v0}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->moveToFirst()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    move-object v2, v1

    .line 330
    .end local v1    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .local v2, "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :try_start_1
    new-instance v1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;

    invoke-direct {v1, v0}, Lcom/nokia/homescreen/future/LastEventSequence$EventData;-><init>(Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    .line 331
    .end local v2    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .restart local v1    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :try_start_2
    iget-object v3, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 333
    invoke-virtual {v0}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->moveToNext()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v3

    if-nez v3, :cond_1

    .line 337
    :cond_2
    invoke-virtual {v0}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->close()V

    .line 341
    :cond_3
    if-eqz v1, :cond_4

    iget-wide v3, v1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->begin:J

    :goto_1
    iput-wide v3, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mBegin:J

    goto :goto_0

    .line 337
    :catchall_0
    move-exception v3

    :goto_2
    invoke-virtual {v0}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->close()V

    throw v3

    .line 341
    :cond_4
    const-wide v3, 0x7fffffffffffffffL

    goto :goto_1

    .line 337
    .end local v1    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .restart local v2    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :catchall_1
    move-exception v3

    move-object v1, v2

    .end local v2    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .restart local v1    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    goto :goto_2
.end method


# virtual methods
.method public closeDb()V
    .locals 1

    .prologue
    .line 377
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence;->mLastEventDb:Lcom/nokia/homescreen/future/LastEventDb;

    invoke-virtual {v0}, Landroid/database/sqlite/SQLiteOpenHelper;->close()V

    .line 378
    return-void
.end method

.method public sync(IJJ)V
    .locals 21
    .param p1, "maxEvents"    # I
    .param p2, "alarmTime"    # J
    .param p4, "now"    # J

    .prologue
    .line 187
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v15

    .line 192
    .local v15, "t":J
    invoke-direct/range {p0 .. p0}, Lcom/nokia/homescreen/future/LastEventSequence;->loadEventsData()V

    .line 198
    const-wide/16 v17, -0x1

    cmp-long v17, p2, v17

    if-eqz v17, :cond_0

    .line 200
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mBegin:J

    move-wide/from16 v17, v0

    move-wide/from16 v0, v17

    move-wide/from16 v2, p2

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v17

    move-wide/from16 v0, v17

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/nokia/homescreen/future/LastEventSequence;->mBegin:J

    .line 202
    :cond_0
    move-wide/from16 v0, p4

    move-object/from16 v2, p0

    iput-wide v0, v2, Lcom/nokia/homescreen/future/LastEventSequence;->mEnd:J

    .line 207
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    .local v13, "i$":Ljava/util/Iterator;
    :goto_0
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_1

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;

    .line 210
    .local v9, "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    const/16 v17, 0x1

    move/from16 v0, v17

    iput-boolean v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needDelete:Z

    .line 213
    const/16 v17, 0x0

    move/from16 v0, v17

    iput-boolean v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needUpdate:Z

    goto :goto_0

    .line 216
    .end local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :cond_1
    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mBegin:J

    move-wide/from16 v17, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEnd:J

    move-wide/from16 v19, v0

    cmp-long v17, v17, v19

    if-gtz v17, :cond_6

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mBegin:J

    move-wide/from16 v17, v0

    move-object/from16 v0, p0

    iget-wide v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEnd:J

    move-wide/from16 v19, v0

    move-object/from16 v0, p0

    move-wide/from16 v1, v17

    move-wide/from16 v3, v19

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/nokia/homescreen/future/LastEventSequence;->loadCalendarEvents(JJ)Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;

    move-result-object v8

    .line 219
    .local v8, "cw":Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
    :goto_1
    if-eqz v8, :cond_4

    .line 226
    :try_start_0
    invoke-virtual {v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->moveToFirst()Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move-result v17

    if-eqz v17, :cond_3

    .line 227
    const/4 v7, 0x0

    .line 230
    .local v7, "counter":I
    :cond_2
    add-int/lit8 v7, v7, 0x1

    move/from16 v0, p1

    if-le v7, v0, :cond_7

    .line 284
    .end local v7    # "counter":I
    :cond_3
    :goto_2
    invoke-virtual {v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->close()V

    .line 288
    :cond_4
    const/4 v12, 0x0

    .line 289
    .local v12, "i":I
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v14

    .line 290
    .local v14, "size":I
    add-int/lit8 v12, v14, -0x1

    :goto_3
    if-ltz v12, :cond_c

    .line 291
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;

    .line 292
    .restart local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    iget-boolean v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needDelete:Z

    move/from16 v17, v0

    if-eqz v17, :cond_5

    .line 296
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v12}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 297
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mLastEventDb:Lcom/nokia/homescreen/future/LastEventDb;

    move-object/from16 v17, v0

    iget-wide v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->key:J

    move-wide/from16 v18, v0

    invoke-virtual/range {v17 .. v19}, Lcom/nokia/homescreen/future/LastEventDb;->removeEvent(J)V

    .line 290
    :cond_5
    add-int/lit8 v12, v12, -0x1

    goto :goto_3

    .line 216
    .end local v8    # "cw":Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
    .end local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .end local v12    # "i":I
    .end local v14    # "size":I
    :cond_6
    const/4 v8, 0x0

    goto :goto_1

    .line 237
    .restart local v7    # "counter":I
    .restart local v8    # "cw":Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
    :cond_7
    const/4 v11, 0x0

    .line 238
    .local v11, "found":Z
    const/4 v12, 0x0

    .line 239
    .restart local v12    # "i":I
    :try_start_1
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->size()I

    move-result v14

    .line 240
    .restart local v14    # "size":I
    invoke-virtual {v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getBegin()J

    move-result-wide v5

    .line 241
    .local v5, "begin":J
    invoke-virtual {v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->getEventId()I

    move-result v10

    .line 242
    .local v10, "eventId":I
    const/4 v12, 0x0

    :goto_4
    if-ge v12, v14, :cond_8

    .line 243
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v12}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;

    .line 244
    .restart local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    iget-wide v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->begin:J

    move-wide/from16 v17, v0

    cmp-long v17, v17, v5

    if-gez v17, :cond_a

    .line 267
    .end local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :cond_8
    :goto_5
    if-nez v11, :cond_9

    .line 268
    new-instance v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;

    invoke-direct {v9, v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventData;-><init>(Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;)V

    .line 269
    .restart local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    const/16 v17, 0x0

    move/from16 v0, v17

    iput-boolean v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needDelete:Z

    .line 270
    const/16 v17, 0x1

    move/from16 v0, v17

    iput-boolean v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needUpdate:Z

    .line 271
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-interface {v0, v12, v9}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 280
    .end local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :cond_9
    invoke-virtual {v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->moveToNext()Z

    move-result v17

    if-nez v17, :cond_2

    goto/16 :goto_2

    .line 248
    .restart local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :cond_a
    iget-wide v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->begin:J

    move-wide/from16 v17, v0

    cmp-long v17, v17, v5

    if-nez v17, :cond_b

    .line 249
    iget v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->eventId:I

    move/from16 v17, v0

    move/from16 v0, v17

    if-ne v0, v10, :cond_b

    .line 251
    const/4 v11, 0x1

    .line 252
    invoke-virtual {v9, v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->checkUpdate(Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;)V

    .line 254
    const/16 v17, 0x0

    move/from16 v0, v17

    iput-boolean v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needDelete:Z
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_5

    .line 284
    .end local v5    # "begin":J
    .end local v7    # "counter":I
    .end local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .end local v10    # "eventId":I
    .end local v11    # "found":Z
    .end local v12    # "i":I
    .end local v14    # "size":I
    :catchall_0
    move-exception v17

    invoke-virtual {v8}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->close()V

    throw v17

    .line 242
    .restart local v5    # "begin":J
    .restart local v7    # "counter":I
    .restart local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .restart local v10    # "eventId":I
    .restart local v11    # "found":Z
    .restart local v12    # "i":I
    .restart local v14    # "size":I
    :cond_b
    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    .line 301
    .end local v5    # "begin":J
    .end local v7    # "counter":I
    .end local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    .end local v10    # "eventId":I
    .end local v11    # "found":Z
    :cond_c
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mEvents:Ljava/util/List;

    move-object/from16 v17, v0

    invoke-interface/range {v17 .. v17}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v13

    :cond_d
    :goto_6
    invoke-interface {v13}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_e

    invoke-interface {v13}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;

    .line 302
    .restart local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    iget-boolean v0, v9, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->needUpdate:Z

    move/from16 v17, v0

    if-eqz v17, :cond_d

    .line 306
    move-object/from16 v0, p0

    iget-object v0, v0, Lcom/nokia/homescreen/future/LastEventSequence;->mLastEventDb:Lcom/nokia/homescreen/future/LastEventDb;

    move-object/from16 v17, v0

    move-object/from16 v0, v17

    invoke-virtual {v0, v9}, Lcom/nokia/homescreen/future/LastEventDb;->updateEvent(Lcom/nokia/homescreen/future/LastEventSequence$EventData;)V

    goto :goto_6

    .line 313
    .end local v9    # "event":Lcom/nokia/homescreen/future/LastEventSequence$EventData;
    :cond_e
    return-void
.end method
