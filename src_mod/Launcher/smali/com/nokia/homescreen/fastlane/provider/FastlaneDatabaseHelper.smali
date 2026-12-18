.class public Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;
.super Landroid/database/sqlite/SQLiteOpenHelper;
.source "FastlaneDatabaseHelper.java"


# static fields
.field public static final CONTENT_URI:Landroid/net/Uri;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 34
    sget-object v0, Lcom/nokia/fastlane/FastlaneContract;->CONTENT_URI:Landroid/net/Uri;

    sput-object v0, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->CONTENT_URI:Landroid/net/Uri;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 3
    .param p1, "context"    # Landroid/content/Context;

    .prologue
    .line 58
    const-string v0, "fastlane.db"

    const/4 v1, 0x0

    const/4 v2, 0x7

    invoke-direct {p0, p1, v0, v1, v2}, Landroid/database/sqlite/SQLiteOpenHelper;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/database/sqlite/SQLiteDatabase$CursorFactory;I)V

    .line 59
    return-void
.end method

.method private createFastlaneTable(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 1
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 71
    const-string v0, "CREATE TABLE fastlane_items(_id INTEGER PRIMARY KEY AUTOINCREMENT, identification TEXT UNIQUE, package TEXT,intent_package TEXT,version TEXT,category INTEGER, timestamp INTEGER, app_available INTEGER NOT NULL DEFAULT 1, fastlane_item BLOB)"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 82
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/database/sqlite/SQLiteDatabase;)V
    .locals 0
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;

    .prologue
    .line 67
    invoke-direct {p0, p1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->createFastlaneTable(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 68
    return-void
.end method

.method public onDowngrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 96
    const-string v0, "DROP TABLE IF EXISTS fastlane_items"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 97
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 98
    return-void
.end method

.method public onUpgrade(Landroid/database/sqlite/SQLiteDatabase;II)V
    .locals 1
    .param p1, "db"    # Landroid/database/sqlite/SQLiteDatabase;
    .param p2, "oldVersion"    # I
    .param p3, "newVersion"    # I

    .prologue
    .line 89
    const-string v0, "DROP TABLE IF EXISTS fastlane_items"

    invoke-virtual {p1, v0}, Landroid/database/sqlite/SQLiteDatabase;->execSQL(Ljava/lang/String;)V

    .line 90
    invoke-virtual {p0, p1}, Lcom/nokia/homescreen/fastlane/provider/FastlaneDatabaseHelper;->onCreate(Landroid/database/sqlite/SQLiteDatabase;)V

    .line 91
    return-void
.end method
