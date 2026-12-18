.class Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;
.super Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
.source "LastEventDb.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/future/LastEventDb;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "CursorWrapper"
.end annotation


# instance fields
.field private mBeginIndex:I

.field private mDescriptionIndex:I

.field private mEndIndex:I

.field private mEventIdIndex:I

.field private mKeyIndex:I

.field private mLocationIndex:I

.field private mTitleIndex:I


# direct methods
.method public constructor <init>(Landroid/database/Cursor;)V
    .locals 1
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 66
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;-><init>(Landroid/database/Cursor;)V

    .line 67
    const-string v0, "_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mKeyIndex:I

    .line 68
    const-string v0, "event_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mEventIdIndex:I

    .line 69
    const-string v0, "begin"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mBeginIndex:I

    .line 70
    const-string v0, "end"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mEndIndex:I

    .line 71
    const-string v0, "title"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mTitleIndex:I

    .line 72
    const-string v0, "description"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mDescriptionIndex:I

    .line 73
    const-string v0, "location"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mLocationIndex:I

    .line 74
    return-void
.end method


# virtual methods
.method getBegin()J
    .locals 2

    .prologue
    .line 88
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mBeginIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getDescription()Ljava/lang/String;
    .locals 2

    .prologue
    .line 103
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mDescriptionIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getEnd()J
    .locals 2

    .prologue
    .line 93
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mEndIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getEventId()I
    .locals 2

    .prologue
    .line 83
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mEventIdIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    return v0
.end method

.method getKey()J
    .locals 2

    .prologue
    .line 78
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mKeyIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    int-to-long v0, v0

    return-wide v0
.end method

.method getLocation()Ljava/lang/String;
    .locals 2

    .prologue
    .line 108
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mLocationIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getTitle()Ljava/lang/String;
    .locals 2

    .prologue
    .line 98
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventDb$CursorWrapper;->mTitleIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
