.class public Lcom/nokia/homescreen/apps_menu/items/ItemStructure;
.super Ljava/lang/Object;
.source "ItemStructure.java"


# static fields
.field private static final LANGUAGES_NOT_TRANSLITERATED:[Ljava/lang/String;


# instance fields
.field public activity:Ljava/lang/String;

.field public available:Z

.field public color:I

.field public height:I

.field public id:I

.field public name:Ljava/lang/String;

.field public overriding_name:Ljava/lang/String;

.field public parent:I

.field public posX:I

.field public posY:I

.field public row:I

.field public source:Ljava/lang/String;

.field public system:I

.field public tlit_name:Ljava/lang/String;

.field public type:I

.field public widgetId:I

.field public width:I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .prologue
    .line 49
    const/16 v0, 0xb

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "bg"

    aput-object v2, v0, v1

    const/4 v1, 0x1

    const-string v2, "be"

    aput-object v2, v0, v1

    const/4 v1, 0x2

    const-string v2, "kk"

    aput-object v2, v0, v1

    const/4 v1, 0x3

    const-string v2, "ky"

    aput-object v2, v0, v1

    const/4 v1, 0x4

    const-string v2, "mk"

    aput-object v2, v0, v1

    const/4 v1, 0x5

    const-string v2, "mn"

    aput-object v2, v0, v1

    const/4 v1, 0x6

    const-string v2, "ru"

    aput-object v2, v0, v1

    const/4 v1, 0x7

    const-string v2, "tg"

    aput-object v2, v0, v1

    const/16 v1, 0x8

    const-string v2, "th"

    aput-object v2, v0, v1

    const/16 v1, 0x9

    const-string v2, "uk"

    aput-object v2, v0, v1

    const/16 v1, 0xa

    const-string v2, "uz"

    aput-object v2, v0, v1

    sput-object v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->LANGUAGES_NOT_TRANSLITERATED:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/database/Cursor;)V
    .locals 3
    .param p1, "dataset"    # Landroid/database/Cursor;

    .prologue
    const/4 v0, 0x1

    const/4 v1, 0x0

    .line 142
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 69
    const/4 v2, 0x0

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 70
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 71
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 72
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 73
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 74
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 75
    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 76
    const/4 v2, -0x1

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 77
    const/4 v2, 0x3

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 78
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 79
    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 143
    const-string v2, "_id"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    .line 144
    const-string v2, "type"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 145
    const-string v2, "source"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 146
    const-string v2, "name"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    .line 147
    const-string v2, "tlit_name"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    .line 148
    const-string v2, "overriding_name"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    .line 149
    const-string v2, "activity"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getString(Landroid/database/Cursor;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 150
    const-string v2, "parent"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 151
    const-string v2, "row"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 152
    const-string v2, "pos_x"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 153
    const-string v2, "pos_y"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 154
    const-string v2, "w"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 155
    const-string v2, "h"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 156
    const-string v2, "widget"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 157
    const-string v2, "system_app"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 158
    const-string v2, "color"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 159
    const-string v2, "available"

    invoke-static {p1, v2}, Lcom/nokia/homescreen/utils/CursorHelper;->getInt(Landroid/database/Cursor;Ljava/lang/String;)I

    move-result v2

    if-ne v2, v0, :cond_0

    :goto_0
    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 160
    return-void

    :cond_0
    move v0, v1

    .line 159
    goto :goto_0
.end method

.method public constructor <init>(Lcom/nokia/homescreen/apps_menu/items/ItemStructure;)V
    .locals 3
    .param p1, "item"    # Lcom/nokia/homescreen/apps_menu/items/ItemStructure;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 70
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 71
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 72
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 73
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 74
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 75
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 76
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 77
    const/4 v0, 0x3

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 78
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 79
    iput-boolean v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 123
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->id:I

    .line 124
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 125
    iget-object v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 126
    iget-object v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    .line 127
    iget-object v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    .line 128
    iget-object v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->overriding_name:Ljava/lang/String;

    .line 129
    iget-object v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 130
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 131
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 132
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 133
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 134
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 135
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 136
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 137
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 138
    iget v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 139
    iget-boolean v0, p1, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    iput-boolean v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 140
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 3
    .param p1, "app"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 70
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 71
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 72
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 73
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 74
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 75
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 76
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 77
    const/4 v0, 0x3

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 78
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 79
    iput-boolean v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 82
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 83
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 84
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "app"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 107
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 70
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 71
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 72
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 73
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 74
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 75
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 76
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 77
    const/4 v0, 0x3

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 78
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 79
    iput-boolean v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 108
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 109
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 110
    iput-object p2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    .line 111
    invoke-static {p2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    .line 112
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3
    .param p1, "app"    # Ljava/lang/String;
    .param p2, "label"    # Ljava/lang/String;
    .param p3, "activity"    # Ljava/lang/String;

    .prologue
    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 114
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 64
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 69
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 70
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->parent:I

    .line 71
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->row:I

    .line 72
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posX:I

    .line 73
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->posY:I

    .line 74
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->width:I

    .line 75
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->height:I

    .line 76
    const/4 v0, -0x1

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->widgetId:I

    .line 77
    const/4 v0, 0x3

    iput v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    .line 78
    iput v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->color:I

    .line 79
    iput-boolean v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->available:Z

    .line 115
    iput v2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    .line 116
    iput-object p1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->source:Ljava/lang/String;

    .line 117
    iput-object p2, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->name:Ljava/lang/String;

    .line 118
    invoke-static {p2}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->transliterateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->tlit_name:Ljava/lang/String;

    .line 119
    iput-object p3, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->activity:Ljava/lang/String;

    .line 120
    return-void
.end method

.method private static isNotTransliterated(Ljava/lang/String;)Z
    .locals 5
    .param p0, "langToCheck"    # Ljava/lang/String;

    .prologue
    .line 178
    sget-object v0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->LANGUAGES_NOT_TRANSLITERATED:[Ljava/lang/String;

    .local v0, "arr$":[Ljava/lang/String;
    array-length v3, v0

    .local v3, "len$":I
    const/4 v1, 0x0

    .local v1, "i$":I
    :goto_0
    if-ge v1, v3, :cond_1

    aget-object v2, v0, v1

    .line 179
    .local v2, "lang":Ljava/lang/String;
    invoke-virtual {v2, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    .line 180
    const/4 v4, 0x1

    .line 183
    .end local v2    # "lang":Ljava/lang/String;
    :goto_1
    return v4

    .line 178
    .restart local v2    # "lang":Ljava/lang/String;
    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 183
    .end local v2    # "lang":Ljava/lang/String;
    :cond_1
    const/4 v4, 0x0

    goto :goto_1
.end method

.method public static transliterateName(Ljava/lang/String;)Ljava/lang/String;
    .locals 8
    .param p0, "name"    # Ljava/lang/String;

    .prologue
    .line 87
    if-nez p0, :cond_1

    const/4 p0, 0x0

    .line 104
    .end local p0    # "name":Ljava/lang/String;
    .local v0, "language":Ljava/lang/String;
    :cond_0
    :goto_0
    return-object p0

    .line 88
    .end local v0    # "language":Ljava/lang/String;
    .restart local p0    # "name":Ljava/lang/String;
    :cond_1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 89
    .restart local v0    # "language":Ljava/lang/String;
    invoke-static {v0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->isNotTransliterated(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    .line 90
    new-instance v4, Llibcore/icu/Transliterator;

    const-string v6, "Any-Latin"

    invoke-direct {v4, v6}, Llibcore/icu/Transliterator;-><init>(Ljava/lang/String;)V

    .line 91
    .local v4, "trans":Llibcore/icu/Transliterator;
    invoke-virtual {v4, p0}, Llibcore/icu/Transliterator;->transliterate(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 92
    .local v5, "translittered":Ljava/lang/String;
    sget-object v6, Ljava/text/Normalizer$Form;->NFD:Ljava/text/Normalizer$Form;

    invoke-static {v5, v6}, Ljava/text/Normalizer;->normalize(Ljava/lang/CharSequence;Ljava/text/Normalizer$Form;)Ljava/lang/String;

    move-result-object v3

    .line 93
    .local v3, "normalized":Ljava/lang/String;
    const-string v6, "\\p{InCombiningDiacriticalMarks}+"

    const-string v7, ""

    invoke-virtual {v3, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 95
    .local v2, "nonDiacritic":Ljava/lang/String;
    const-string v6, "\u200f"

    const-string v7, ""

    invoke-virtual {v2, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 97
    .local v1, "noDirectional":Ljava/lang/String;
    const-string v6, "\u200e"

    const-string v7, ""

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 99
    const-string v6, "\u02bf"

    const-string v7, ""

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 101
    const-string v6, "\u02bb"

    const-string v7, ""

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 103
    const-string v6, "\u02bc"

    const-string v7, ""

    invoke-virtual {v1, v6, v7}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object p0, v1

    .line 104
    goto :goto_0
.end method


# virtual methods
.method public hasColorButton()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 172
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->hasCustomBackground()Z

    move-result v1

    if-nez v1, :cond_0

    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v1, v0, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasCustomBackground()Z
    .locals 1

    .prologue
    .line 168
    iget v0, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    and-int/lit8 v0, v0, 0x4

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method

.method public hasUninstallOption()Z
    .locals 2

    .prologue
    const/4 v0, 0x1

    .line 163
    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->system:I

    and-int/lit8 v1, v1, 0x1

    if-eqz v1, :cond_0

    iget v1, p0, Lcom/nokia/homescreen/apps_menu/items/ItemStructure;->type:I

    if-ne v0, v1, :cond_0

    :goto_0
    return v0

    :cond_0
    const/4 v0, 0x0

    goto :goto_0
.end method
