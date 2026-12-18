.class Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;
.super Ljava/lang/Object;
.source "FutureAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/homescreen/fastlane/FutureAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "EventAction"
.end annotation


# instance fields
.field private final mContext:Landroid/content/Context;

.field private final mData:Lcom/nokia/homescreen/future/FutureEventData;

.field private final mStatus:I


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/nokia/homescreen/future/FutureEventData;I)V
    .locals 0
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "data"    # Lcom/nokia/homescreen/future/FutureEventData;
    .param p3, "status"    # I

    .prologue
    .line 148
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 149
    iput-object p2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mData:Lcom/nokia/homescreen/future/FutureEventData;

    .line 150
    iput p3, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mStatus:I

    .line 151
    iput-object p1, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mContext:Landroid/content/Context;

    .line 152
    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 6
    .param p1, "v"    # Landroid/view/View;

    .prologue
    const/4 v5, 0x0

    .line 158
    new-instance v1, Landroid/content/ContentValues;

    invoke-direct {v1}, Landroid/content/ContentValues;-><init>()V

    .line 161
    .local v1, "values":Landroid/content/ContentValues;
    const-string v2, "attendeeEmail"

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mData:Lcom/nokia/homescreen/future/FutureEventData;

    iget-object v3, v3, Lcom/nokia/homescreen/future/FutureEventData;->email:Ljava/lang/String;

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/String;)V

    .line 162
    const-string v2, "attendeeStatus"

    iget v3, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mStatus:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    .line 163
    const-string v2, "event_id"

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mData:Lcom/nokia/homescreen/future/FutureEventData;

    iget-wide v3, v3, Lcom/nokia/homescreen/future/FutureEventData;->eventId:J

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    .line 164
    sget-object v2, Landroid/provider/CalendarContract$Attendees;->CONTENT_URI:Landroid/net/Uri;

    iget-object v3, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mData:Lcom/nokia/homescreen/future/FutureEventData;

    iget-wide v3, v3, Lcom/nokia/homescreen/future/FutureEventData;->attendeeId:J

    invoke-static {v2, v3, v4}, Landroid/content/ContentUris;->withAppendedId(Landroid/net/Uri;J)Landroid/net/Uri;

    move-result-object v0

    .line 169
    .local v0, "uri":Landroid/net/Uri;
    iget-object v2, p0, Lcom/nokia/homescreen/fastlane/FutureAdapter$EventAction;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    invoke-virtual {v2, v0, v1, v5, v5}, Landroid/content/ContentResolver;->update(Landroid/net/Uri;Landroid/content/ContentValues;Ljava/lang/String;[Ljava/lang/String;)I

    .line 170
    return-void
.end method
