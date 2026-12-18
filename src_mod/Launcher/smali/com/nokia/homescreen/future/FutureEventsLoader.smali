.class public Lcom/nokia/homescreen/future/FutureEventsLoader;
.super Lcom/nokia/homescreen/utils/BaseLoaderTemplate;
.source "FutureEventsLoader.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/future/FutureEventsLoader$1;,
        Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lcom/nokia/homescreen/utils/BaseLoaderTemplate",
        "<",
        "Ljava/util/List",
        "<",
        "Lcom/nokia/homescreen/future/FutureEventData;",
        ">;>;"
    }
.end annotation


# instance fields
.field private mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/support/v4/content/Loader",
            "<",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;>.Force",
            "LoadContentObserver;"
        }
    .end annotation
.end field

.field private mUpdateReceiver:Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 57
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/utils/BaseLoaderTemplate;-><init>(Landroid/content/Context;)V

    .line 58
    return-void
.end method

.method private getAttendeeId(JLjava/lang/String;)J
    .locals 12
    .param p1, "eventId"    # J
    .param p3, "email"    # Ljava/lang/String;

    .prologue
    const/4 v5, 0x1

    const/4 v3, 0x0

    .line 156
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 157
    .local v0, "cr":Landroid/content/ContentResolver;
    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const-string v1, "_id"

    aput-object v1, v2, v3

    const-string v1, "attendeeEmail"

    aput-object v1, v2, v5

    .line 161
    .local v2, "projection":[Ljava/lang/String;
    new-array v4, v5, [Ljava/lang/String;

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v1

    aput-object v1, v4, v3

    .line 162
    .local v4, "args":[Ljava/lang/String;
    const/4 v6, 0x0

    .line 164
    .local v6, "c":Landroid/database/Cursor;
    :try_start_0
    sget-object v1, Landroid/provider/CalendarContract$Attendees;->CONTENT_URI:Landroid/net/Uri;

    const-string v3, "event_id=?"

    const/4 v5, 0x0

    invoke-virtual/range {v0 .. v5}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v6

    .line 169
    :goto_0
    if-eqz v6, :cond_3

    .line 171
    :try_start_1
    invoke-interface {v6}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v1

    if-eqz v1, :cond_2

    .line 172
    const-string v1, "attendeeEmail"

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v8

    .line 173
    .local v8, "emailIndex":I
    const-string v1, "_id"

    invoke-interface {v6, v1}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v9

    .line 175
    .local v9, "idIndex":I
    :cond_0
    invoke-interface {v6, v8}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p3, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 176
    invoke-interface {v6, v9}, Landroid/database/Cursor;->getLong(I)J
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result-wide v10

    .line 182
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 185
    .end local v8    # "emailIndex":I
    .end local v9    # "idIndex":I
    :goto_1
    return-wide v10

    .line 166
    :catch_0
    move-exception v7

    .line 167
    .local v7, "e":Ljava/lang/Exception;
    const-string v1, "FutureEventsLoader"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Error querying attendees id: "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    .line 178
    .end local v7    # "e":Ljava/lang/Exception;
    .restart local v8    # "emailIndex":I
    .restart local v9    # "idIndex":I
    :cond_1
    :try_start_2
    invoke-interface {v6}, Landroid/database/Cursor;->moveToNext()Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    move-result v1

    if-nez v1, :cond_0

    .line 182
    .end local v8    # "emailIndex":I
    .end local v9    # "idIndex":I
    :cond_2
    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    .line 185
    :cond_3
    const-wide/16 v10, -0x1

    goto :goto_1

    .line 182
    :catchall_0
    move-exception v1

    invoke-interface {v6}, Landroid/database/Cursor;->close()V

    throw v1
.end method


# virtual methods
.method public bridge synthetic loadInBackground()Ljava/lang/Object;
    .locals 1

    .prologue
    .line 34
    invoke-virtual {p0}, Lcom/nokia/homescreen/future/FutureEventsLoader;->loadInBackground()Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

.method public loadInBackground()Ljava/util/List;
    .locals 39
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/nokia/homescreen/future/FutureEventData;",
            ">;"
        }
    .end annotation

    .prologue
    .line 64
    new-instance v18, Ljava/util/ArrayList;

    const/4 v5, 0x3

    move-object/from16 v0, v18

    invoke-direct {v0, v5}, Ljava/util/ArrayList;-><init>(I)V

    .line 66
    .local v18, "data":Ljava/util/List;, "Ljava/util/List<Lcom/nokia/homescreen/future/FutureEventData;>;"
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    .line 67
    .local v12, "begin":J
    const-wide v35, 0x134fd9000L

    add-long v20, v12, v35

    .line 68
    .local v20, "end":J
    invoke-virtual/range {p0 .. p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v4

    .line 69
    .local v4, "cr":Landroid/content/ContentResolver;
    const/16 v5, 0xb

    new-array v6, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    const-string v7, "event_id"

    aput-object v7, v6, v5

    const/4 v5, 0x1

    const-string v7, "begin"

    aput-object v7, v6, v5

    const/4 v5, 0x2

    const-string v7, "end"

    aput-object v7, v6, v5

    const/4 v5, 0x3

    const-string v7, "title"

    aput-object v7, v6, v5

    const/4 v5, 0x4

    const-string v7, "allDay"

    aput-object v7, v6, v5

    const/4 v5, 0x5

    const-string v7, "selfAttendeeStatus"

    aput-object v7, v6, v5

    const/4 v5, 0x6

    const-string v7, "ownerAccount"

    aput-object v7, v6, v5

    const/4 v5, 0x7

    const-string v7, "organizer"

    aput-object v7, v6, v5

    const/16 v5, 0x8

    const-string v7, "canOrganizerRespond"

    aput-object v7, v6, v5

    const/16 v5, 0x9

    const-string v7, "calendar_access_level"

    aput-object v7, v6, v5

    const/16 v5, 0xa

    const-string v7, "eventStatus"

    aput-object v7, v6, v5

    .line 82
    .local v6, "projection":[Ljava/lang/String;
    sget-object v5, Landroid/provider/CalendarContract$Instances;->CONTENT_URI:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v15

    .line 84
    .local v15, "builder":Landroid/net/Uri$Builder;
    invoke-static {v15, v12, v13}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 85
    move-wide/from16 v0, v20

    invoke-static {v15, v0, v1}, Landroid/content/ContentUris;->appendId(Landroid/net/Uri$Builder;J)Landroid/net/Uri$Builder;

    .line 86
    const/4 v5, 0x1

    new-array v8, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-static {v12, v13}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v7

    aput-object v7, v8, v5

    .line 87
    .local v8, "args":[Ljava/lang/String;
    const/16 v16, 0x0

    .line 89
    .local v16, "c":Landroid/database/Cursor;
    :try_start_0
    invoke-virtual {v15}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    const-string v7, "visible=1 AND selfAttendeeStatus!=2 AND begin >= ?"

    const-string v9, "begin ASC"

    invoke-virtual/range {v4 .. v9}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-result-object v16

    .line 96
    :goto_0
    if-eqz v16, :cond_4

    .line 98
    :try_start_1
    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v5

    if-eqz v5, :cond_3

    .line 99
    const-string v5, "event_id"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v24

    .line 101
    .local v24, "eventIdIndex":I
    const-string v5, "begin"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v14

    .line 103
    .local v14, "beginIndex":I
    const-string v5, "end"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v22

    .line 105
    .local v22, "endIndex":I
    const-string v5, "title"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v34

    .line 107
    .local v34, "titleIndex":I
    const-string v5, "selfAttendeeStatus"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v33

    .line 109
    .local v33, "statusIndex":I
    const-string v5, "calendar_access_level"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v10

    .line 110
    .local v10, "accessLevelIndex":I
    const-string v5, "canOrganizerRespond"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v17

    .line 111
    .local v17, "canOrganizerRespondIndex":I
    const-string v5, "organizer"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v29

    .line 112
    .local v29, "organizerIndex":I
    const-string v5, "ownerAccount"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v31

    .line 113
    .local v31, "ownerIndex":I
    const-string v5, "allDay"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v11

    .line 114
    .local v11, "alldayIndex":I
    const-string v5, "eventStatus"

    move-object/from16 v0, v16

    invoke-interface {v0, v5}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v25

    .line 116
    .local v25, "eventStatusIndex":I
    :cond_0
    new-instance v23, Lcom/nokia/homescreen/future/FutureEventData;

    invoke-direct/range {v23 .. v23}, Lcom/nokia/homescreen/future/FutureEventData;-><init>()V

    .line 117
    .local v23, "event":Lcom/nokia/homescreen/future/FutureEventData;
    move-object/from16 v0, v16

    move/from16 v1, v24

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v35

    move-wide/from16 v0, v35

    move-object/from16 v2, v23

    iput-wide v0, v2, Lcom/nokia/homescreen/future/FutureEventData;->eventId:J

    .line 118
    move-object/from16 v0, v16

    invoke-interface {v0, v14}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v35

    move-wide/from16 v0, v35

    move-object/from16 v2, v23

    iput-wide v0, v2, Lcom/nokia/homescreen/future/FutureEventData;->start:J

    .line 119
    move-object/from16 v0, v16

    move/from16 v1, v22

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v35

    move-wide/from16 v0, v35

    move-object/from16 v2, v23

    iput-wide v0, v2, Lcom/nokia/homescreen/future/FutureEventData;->end:J

    .line 120
    move-object/from16 v0, v16

    move/from16 v1, v34

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object/from16 v0, v23

    iput-object v5, v0, Lcom/nokia/homescreen/future/FutureEventData;->name:Ljava/lang/String;

    .line 121
    move-object/from16 v0, v16

    invoke-interface {v0, v11}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_5

    .line 122
    const/4 v5, 0x1

    move-object/from16 v0, v23

    iput-boolean v5, v0, Lcom/nokia/homescreen/future/FutureEventData;->allday:Z

    .line 126
    :goto_1
    move-object/from16 v0, v16

    move/from16 v1, v33

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v32

    .line 127
    .local v32, "status":I
    move-object/from16 v0, v16

    invoke-interface {v0, v10}, Landroid/database/Cursor;->getInt(I)I

    move-result v26

    .line 128
    .local v26, "level":I
    if-nez v32, :cond_6

    const/16 v5, 0x1f4

    move/from16 v0, v26

    if-lt v0, v5, :cond_6

    move-object/from16 v0, v16

    move/from16 v1, v25

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    const/4 v7, 0x2

    if-eq v5, v7, :cond_6

    const/16 v27, 0x1

    .line 131
    .local v27, "needRespond":Z
    :goto_2
    if-eqz v27, :cond_2

    .line 132
    move-object/from16 v0, v16

    move/from16 v1, v31

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v30

    .line 133
    .local v30, "owner":Ljava/lang/String;
    move-object/from16 v0, v16

    move/from16 v1, v29

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v28

    .line 134
    .local v28, "organizer":Ljava/lang/String;
    if-eqz v28, :cond_1

    move-object/from16 v0, v28

    move-object/from16 v1, v30

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    .line 135
    invoke-interface/range {v16 .. v17}, Landroid/database/Cursor;->getInt(I)I

    move-result v5

    if-eqz v5, :cond_7

    const/16 v27, 0x1

    .line 137
    :cond_1
    :goto_3
    if-eqz v27, :cond_8

    if-eqz v30, :cond_8

    move-object/from16 v0, v23

    iget-wide v0, v0, Lcom/nokia/homescreen/future/FutureEventData;->eventId:J

    move-wide/from16 v35, v0

    move-object/from16 v0, p0

    move-wide/from16 v1, v35

    move-object/from16 v3, v30

    invoke-direct {v0, v1, v2, v3}, Lcom/nokia/homescreen/future/FutureEventsLoader;->getAttendeeId(JLjava/lang/String;)J

    move-result-wide v35

    :goto_4
    move-wide/from16 v0, v35

    move-object/from16 v2, v23

    iput-wide v0, v2, Lcom/nokia/homescreen/future/FutureEventData;->attendeeId:J

    .line 139
    move-object/from16 v0, v30

    move-object/from16 v1, v23

    iput-object v0, v1, Lcom/nokia/homescreen/future/FutureEventData;->email:Ljava/lang/String;

    .line 140
    if-eqz v27, :cond_9

    move-object/from16 v0, v23

    iget-wide v0, v0, Lcom/nokia/homescreen/future/FutureEventData;->attendeeId:J

    move-wide/from16 v35, v0

    const-wide/16 v37, -0x1

    cmp-long v5, v35, v37

    if-eqz v5, :cond_9

    const/16 v27, 0x1

    .line 142
    .end local v28    # "organizer":Ljava/lang/String;
    .end local v30    # "owner":Ljava/lang/String;
    :cond_2
    :goto_5
    move/from16 v0, v27

    move-object/from16 v1, v23

    iput-boolean v0, v1, Lcom/nokia/homescreen/future/FutureEventData;->needRespond:Z

    .line 143
    move-object/from16 v0, v18

    move-object/from16 v1, v23

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 145
    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->moveToNext()Z

    move-result v5

    if-eqz v5, :cond_3

    invoke-interface/range {v18 .. v18}, Ljava/util/List;->size()I
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-result v5

    const/4 v7, 0x3

    if-lt v5, v7, :cond_0

    .line 149
    .end local v10    # "accessLevelIndex":I
    .end local v11    # "alldayIndex":I
    .end local v14    # "beginIndex":I
    .end local v17    # "canOrganizerRespondIndex":I
    .end local v22    # "endIndex":I
    .end local v23    # "event":Lcom/nokia/homescreen/future/FutureEventData;
    .end local v24    # "eventIdIndex":I
    .end local v25    # "eventStatusIndex":I
    .end local v26    # "level":I
    .end local v27    # "needRespond":Z
    .end local v29    # "organizerIndex":I
    .end local v31    # "ownerIndex":I
    .end local v32    # "status":I
    .end local v33    # "statusIndex":I
    .end local v34    # "titleIndex":I
    :cond_3
    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->close()V

    .line 152
    :cond_4
    return-object v18

    .line 91
    :catch_0
    move-exception v19

    .line 93
    .local v19, "e":Ljava/lang/Exception;
    invoke-virtual/range {v19 .. v19}, Ljava/lang/Throwable;->printStackTrace()V

    goto/16 :goto_0

    .line 124
    .end local v19    # "e":Ljava/lang/Exception;
    .restart local v10    # "accessLevelIndex":I
    .restart local v11    # "alldayIndex":I
    .restart local v14    # "beginIndex":I
    .restart local v17    # "canOrganizerRespondIndex":I
    .restart local v22    # "endIndex":I
    .restart local v23    # "event":Lcom/nokia/homescreen/future/FutureEventData;
    .restart local v24    # "eventIdIndex":I
    .restart local v25    # "eventStatusIndex":I
    .restart local v29    # "organizerIndex":I
    .restart local v31    # "ownerIndex":I
    .restart local v33    # "statusIndex":I
    .restart local v34    # "titleIndex":I
    :cond_5
    const/4 v5, 0x0

    :try_start_2
    move-object/from16 v0, v23

    iput-boolean v5, v0, Lcom/nokia/homescreen/future/FutureEventData;->allday:Z
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto/16 :goto_1

    .line 149
    .end local v10    # "accessLevelIndex":I
    .end local v11    # "alldayIndex":I
    .end local v14    # "beginIndex":I
    .end local v17    # "canOrganizerRespondIndex":I
    .end local v22    # "endIndex":I
    .end local v23    # "event":Lcom/nokia/homescreen/future/FutureEventData;
    .end local v24    # "eventIdIndex":I
    .end local v25    # "eventStatusIndex":I
    .end local v29    # "organizerIndex":I
    .end local v31    # "ownerIndex":I
    .end local v33    # "statusIndex":I
    .end local v34    # "titleIndex":I
    :catchall_0
    move-exception v5

    invoke-interface/range {v16 .. v16}, Landroid/database/Cursor;->close()V

    throw v5

    .line 128
    .restart local v10    # "accessLevelIndex":I
    .restart local v11    # "alldayIndex":I
    .restart local v14    # "beginIndex":I
    .restart local v17    # "canOrganizerRespondIndex":I
    .restart local v22    # "endIndex":I
    .restart local v23    # "event":Lcom/nokia/homescreen/future/FutureEventData;
    .restart local v24    # "eventIdIndex":I
    .restart local v25    # "eventStatusIndex":I
    .restart local v26    # "level":I
    .restart local v29    # "organizerIndex":I
    .restart local v31    # "ownerIndex":I
    .restart local v32    # "status":I
    .restart local v33    # "statusIndex":I
    .restart local v34    # "titleIndex":I
    :cond_6
    const/16 v27, 0x0

    goto/16 :goto_2

    .line 135
    .restart local v27    # "needRespond":Z
    .restart local v28    # "organizer":Ljava/lang/String;
    .restart local v30    # "owner":Ljava/lang/String;
    :cond_7
    const/16 v27, 0x0

    goto :goto_3

    .line 137
    :cond_8
    const-wide/16 v35, -0x1

    goto :goto_4

    .line 140
    :cond_9
    const/16 v27, 0x0

    goto :goto_5
.end method

.method protected registerObservers()V
    .locals 5

    .prologue
    .line 191
    iget-object v1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-nez v1, :cond_0

    .line 192
    new-instance v1, Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-direct {v1, p0}, Landroid/support/v4/content/Loader$ForceLoadContentObserver;-><init>(Landroid/support/v4/content/Loader;)V

    iput-object v1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 193
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    sget-object v2, Landroid/provider/CalendarContract$Events;->CONTENT_URI:Landroid/net/Uri;

    const/4 v3, 0x1

    iget-object v4, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/ContentResolver;->registerContentObserver(Landroid/net/Uri;ZLandroid/database/ContentObserver;)V

    .line 196
    :cond_0
    iget-object v1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mUpdateReceiver:Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;

    if-nez v1, :cond_1

    .line 197
    new-instance v1, Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;-><init>(Lcom/nokia/homescreen/future/FutureEventsLoader;Lcom/nokia/homescreen/future/FutureEventsLoader$1;)V

    iput-object v1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mUpdateReceiver:Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;

    .line 198
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.intent.action.TIME_SET"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 199
    .local v0, "filter":Landroid/content/IntentFilter;
    const-string v1, "com.nokia.homescreen.future.ACTION_EVENT_ALERT"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 200
    const-string v1, "android.accounts.LOGIN_ACCOUNTS_CHANGED"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 201
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mUpdateReceiver:Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 203
    .end local v0    # "filter":Landroid/content/IntentFilter;
    :cond_1
    return-void
.end method

.method protected unregisterObservers()V
    .locals 4

    .prologue
    const/4 v3, 0x0

    .line 207
    invoke-virtual {p0}, Landroid/support/v4/content/Loader;->getContext()Landroid/content/Context;

    move-result-object v0

    .line 208
    .local v0, "context":Landroid/content/Context;
    iget-object v1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    if-eqz v1, :cond_0

    .line 209
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    iget-object v2, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    invoke-virtual {v1, v2}, Landroid/content/ContentResolver;->unregisterContentObserver(Landroid/database/ContentObserver;)V

    .line 210
    iput-object v3, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mObserver:Landroid/support/v4/content/Loader$ForceLoadContentObserver;

    .line 212
    :cond_0
    iget-object v1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mUpdateReceiver:Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;

    if-eqz v1, :cond_1

    .line 213
    iget-object v1, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mUpdateReceiver:Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 214
    iput-object v3, p0, Lcom/nokia/homescreen/future/FutureEventsLoader;->mUpdateReceiver:Lcom/nokia/homescreen/future/FutureEventsLoader$UpdateReceiver;

    .line 216
    :cond_1
    return-void
.end method
