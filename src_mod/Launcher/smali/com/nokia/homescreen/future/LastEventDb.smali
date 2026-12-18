.class public Lcom/nokia/homescreen/future/LastEventDb;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "LastEventDb.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;
    }
.end annotation


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 37
    const-string v0, "events.db"

    const/4 v1, 0x0

    const/4 v2, 0x2

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 38
    return-void
.end method


# virtual methods
.method public loadEventSequence()Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
    .locals 9

    .prologue
    const/4 v3, 0x0

    .line 113
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getReadableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 114
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v1, 0x7

    new-array v2, v1, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v1

    const/4 v1, 0x1

    const-string v4, "event_id"

    aput-object v4, v2, v1

    const/4 v1, 0x2

    const-string v4, "begin"

    aput-object v4, v2, v1

    const/4 v1, 0x3

    const-string v4, "end"

    aput-object v4, v2, v1

    const/4 v1, 0x4

    const-string v4, "title"

    aput-object v4, v2, v1

    const/4 v1, 0x5

    const-string v4, "description"

    aput-object v4, v2, v1

    const/4 v1, 0x6

    const-string v4, "location"

    aput-object v4, v2, v1

    .line 122
    .local v2, "columns":[Ljava/lang/String;
    const-string v1, "events"

    const-string v7, "begin DESC"

    move-object v4, v3

    move-object v5, v3

    move-object v6, v3

    invoke-virtual/range {v0 .. v7}, Landroid/database/sqlite/SQLiteDatabase;->query(Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object v8

    .line 124
    .local v8, "c":Landroid/database/Cursor;
    if-eqz v8, :cond_0

    new-instance v3, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;

    invoke-direct {v3, v8}, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;-><init>(Landroid/database/Cursor;)V

    :cond_0
    return-object v3
.end method

.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 42
    const-string v0, "CREATE TABLE events(_id INTEGER PRIMARY KEY autoincrement,event_id INTEGER,begin INTEGER,end INTEGER,title TEXT,description TEXT,location TEXT)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 48
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 52
    const-string v0, "DROP TABLE IF EXISTS events"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 53
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/future/LastEventDb;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 54
    return-void
.end method

.method public removeEvent(J)V
    .locals 4
    .param p1, "key"    # J

    .prologue
    .line 128
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v0

    .line 129
    .local v0, "db":Landroid/database/sqlite/SQLiteDatabase;
    const/4 v2, 0x1

    new-array v1, v2, [Ljava/lang/String;

    const/4 v2, 0x0

    invoke-static {p1, p2}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v3

    aput-object v3, v1, v2

    .line 130
    .local v1, "selArg":[Ljava/lang/String;
    const-string v2, "events"

    const-string v3, "_id=?"

    invoke-virtual {v0, v2, v3, v1}, Landroid/database/sqlite/SQLiteDatabase;->delete(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;)I

    .line 131
    return-void
.end method

.method public updateEvent(Lcom/nokia/homescreen/future/LastEventSequence$EventData;)V
    .locals 7
    .param p1, "event"    # Lcom/nokia/homescreen/future/LastEventSequence$EventData;

    .prologue
    .line 134
    invoke-virtual {p0}, Landroid/database/sqlite/SQLiteOpenHelper;->getWritableDatabase()Landroid/database/sqlite/SQLiteDatabase;

    move-result-object v1

    .line 135
    .local v1, "db":Landroid/database/sqlite/SQLiteDatabase;
    new-instance v0, Landroid/content/ContentValues;

    const/4 v3, 0x5

    invoke-direct {v0, v3}, Landroid/content/ContentValues;-><init>(I)V

    .line 136
    .local v0, "cv":Landroid/content/ContentValues;
    const-string v3, "event_id"

    iget v4, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->eventId:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 137
    const-string v3, "begin"

    iget-wide v4, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->begin:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 138
    const-string v3, "end"

    iget-wide v4, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->end:J

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 139
    const-string v3, "title"

    iget-object v4, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->title:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 140
    const-string v3, "description"

    iget-object v4, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->description:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 141
    const-string v3, "location"

    iget-object v4, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->location:Ljava/lang/String;

    invoke-virtual {v0, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 142
    iget-wide v3, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->key:J

    const-wide/16 v5, -0x1

    cmp-long v3, v3, v5

    if-eqz v3, :cond_0

    .line 143
    const/4 v3, 0x1

    new-array v2, v3, [Ljava/lang/String;

    const/4 v3, 0x0

    iget-wide v4, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->key:J

    invoke-static {v4, v5}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    .line 144
    .local v2, "selArg":[Ljava/lang/String;
    const-string v3, "events"

    const-string v4, "_id=?"

    invoke-virtual {v1, v3, v0, v4, v2}, Landroid/database/sqlite/SQLiteDatabase;->update(Ljava/lang/String;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 149
    .end local v2    # "selArg":[Ljava/lang/String;
    :goto_0
    return-void

    .line 147
    :cond_0
    const-string v3, "events"

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4, v0}, Landroid/database/sqlite/SQLiteDatabase;->insert(Ljava/lang/String;Ljava/lang/String;Landroid/content/ContentValues;)J

    move-result-wide v3

    iput-wide v3, p1, Lcom/nokia/homescreen/future/LastEventSequence$EventData;->key:J

    goto :goto_0
.end method
