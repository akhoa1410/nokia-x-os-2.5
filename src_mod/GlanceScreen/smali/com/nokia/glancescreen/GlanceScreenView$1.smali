.class Lcom/nokia/glancescreen/GlanceScreenView$1;
.super Landroid/content/BroadcastReceiver;
.source "GlanceScreenView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/nokia/glancescreen/GlanceScreenView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/nokia/glancescreen/GlanceScreenView;


# direct methods
.method constructor <init>(Lcom/nokia/glancescreen/GlanceScreenView;)V
    .locals 0

    .prologue
    .line 313
    iput-object p1, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;
    .param p2, "intent"    # Landroid/content/Intent;

    .prologue
    const/16 v6, 0x8

    const/4 v5, 0x0

    .line 316
    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    .line 317
    .local v0, "action":Ljava/lang/String;
    const-string v3, "android.intent.action.BATTERY_CHANGED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 318
    const-string v3, "status"

    const/4 v4, 0x1

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    .line 319
    .local v2, "status":I
    const-string v3, "level"

    const/16 v4, 0x64

    invoke-virtual {p2, v3, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    .line 321
    .local v1, "level":I
    packed-switch v2, :pswitch_data_0

    .line 339
    :pswitch_0
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    .line 343
    .end local v1    # "level":I
    .end local v2    # "status":I
    :cond_0
    :goto_0
    const-string v3, "android.media.RINGER_MODE_CHANGED"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 344
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$700(Lcom/nokia/glancescreen/GlanceScreenView;)V

    .line 346
    :cond_1
    return-void

    .line 323
    .restart local v1    # "level":I
    .restart local v2    # "status":I
    :pswitch_1
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    const v4, 0x7f020003

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundResource(I)V

    .line 324
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 327
    :pswitch_2
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    const v4, 0x7f020004

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundResource(I)V

    .line 328
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 331
    :pswitch_3
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$600(Lcom/nokia/glancescreen/GlanceScreenView;)I

    move-result v3

    if-gt v1, v3, :cond_2

    .line 332
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    const v4, 0x7f020002

    invoke-virtual {v3, v4}, Landroid/view/View;->setBackgroundResource(I)V

    .line 333
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 335
    :cond_2
    iget-object v3, p0, Lcom/nokia/glancescreen/GlanceScreenView$1;->this$0:Lcom/nokia/glancescreen/GlanceScreenView;

    invoke-static {v3}, Lcom/nokia/glancescreen/GlanceScreenView;->access$500(Lcom/nokia/glancescreen/GlanceScreenView;)Landroid/widget/TextView;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_0

    .line 321
    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_1
        :pswitch_3
        :pswitch_0
        :pswitch_2
    .end packed-switch
.end method
