.class Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;
.super Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;
.source "LastEventSequence.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/future/LastEventSequence;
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

.field private mLocationIndex:I

.field private mTitleIndex:I


# direct methods
.method constructor <init>(Landroid/database/Cursor;)V
    .locals 1
    .param p1, "c"    # Landroid/database/Cursor;

    .prologue
    .line 138
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;-><init>(Landroid/database/Cursor;)V

    .line 139
    const-string v0, "event_id"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mEventIdIndex:I

    .line 141
    const-string v0, "begin"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mBeginIndex:I

    .line 142
    const-string v0, "end"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mEndIndex:I

    .line 143
    const-string v0, "title"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mTitleIndex:I

    .line 144
    const-string v0, "description"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mDescriptionIndex:I

    .line 146
    const-string v0, "eventLocation"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mLocationIndex:I

    .line 148
    return-void
.end method


# virtual methods
.method getBegin()J
    .locals 2

    .prologue
    .line 162
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mBeginIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getDescription()Ljava/lang/String;
    .locals 2

    .prologue
    .line 177
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mDescriptionIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getEnd()J
    .locals 2

    .prologue
    .line 167
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mEndIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getLong(I)J

    move-result-wide v0

    return-wide v0
.end method

.method getEventId()I
    .locals 2

    .prologue
    .line 157
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mEventIdIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v0

    return v0
.end method

.method getKey()J
    .locals 2

    .prologue
    .line 152
    const-wide/16 v0, -0x1

    return-wide v0
.end method

.method getLocation()Ljava/lang/String;
    .locals 2

    .prologue
    .line 182
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mLocationIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getTitle()Ljava/lang/String;
    .locals 2

    .prologue
    .line 172
    iget-object v0, p0, Lcom/nokia/homescreen/future/LastEventSequence$EventCursor;->mCursor:Landroid/database/Cursor;

    iget v1, p0, Lcom/nokia/homescreen/future/LastEventSequence$CursorWrapper;->mTitleIndex:I

    invoke-interface {v0, v1}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
