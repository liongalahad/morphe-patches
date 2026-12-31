.class Lapp/sensibo/morphe/key/LogView$1Viewer;
.super Ljava/lang/Object;
.source "LogView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/sensibo/morphe/key/LogView;->show(Landroid/app/Activity;Landroid/app/AlertDialog$Builder;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "Viewer"
.end annotation


# instance fields
.field content:Ljava/lang/String;

.field final synthetic val$actions:Landroid/widget/LinearLayout;

.field final synthetic val$app:Landroid/app/Activity;

.field final synthetic val$ctx:Landroid/content/Context;

.field final synthetic val$dialog:Landroid/app/AlertDialog;

.field final synthetic val$log:Landroid/widget/TextView;

.field final synthetic val$scroll:Landroid/widget/ScrollView;


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ScrollView;Landroid/content/Context;Landroid/widget/LinearLayout;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 30
    iput-object p1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$app:Landroid/app/Activity;

    iput-object p2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$dialog:Landroid/app/AlertDialog;

    iput-object p3, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$log:Landroid/widget/TextView;

    iput-object p4, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$scroll:Landroid/widget/ScrollView;

    iput-object p5, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$ctx:Landroid/content/Context;

    iput-object p6, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$actions:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    const-string p1, ""

    iput-object p1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->content:Ljava/lang/String;

    return-void
.end method

.method static synthetic lambda$add$3(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 53
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$update$0(Landroid/widget/ScrollView;)V
    .registers 2

    .line 47
    const/16 v0, 0x82

    invoke-virtual {p0, v0}, Landroid/widget/ScrollView;->fullScroll(I)Z

    return-void
.end method


# virtual methods
.method add(Ljava/lang/String;Ljava/lang/Runnable;)V
    .registers 7

    .line 51
    new-instance v0, Landroid/widget/Button;

    iget-object v1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/Button;-><init>(Landroid/content/Context;)V

    .line 52
    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setAllCaps(Z)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setTextSize(F)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinWidth(I)V

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setMinimumWidth(I)V

    .line 53
    new-instance v1, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda3;

    invoke-direct {v1, p2}, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda3;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 54
    iget-object p2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$actions:Landroid/widget/LinearLayout;

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-direct {v1, p1, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {p2, v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    return-void
.end method

.method synthetic lambda$update$1$app-sensibo-morphe-key-LogView$1Viewer(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/ScrollView;)V
    .registers 5

    .line 44
    invoke-virtual {p1}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p1

    if-nez p1, :cond_7

    return-void

    .line 45
    :cond_7
    iput-object p2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->content:Ljava/lang/String;

    .line 46
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 47
    new-instance p1, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda2;

    invoke-direct {p1, p4}, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda2;-><init>(Landroid/widget/ScrollView;)V

    invoke-virtual {p4, p1}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 48
    return-void
.end method

.method synthetic lambda$update$2$app-sensibo-morphe-key-LogView$1Viewer(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ScrollView;Ljava/lang/String;)V
    .registers 12

    .line 43
    new-instance v0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;

    move-object v1, p0

    move-object v2, p2

    move-object v4, p3

    move-object v5, p4

    move-object v3, p5

    invoke-direct/range {v0 .. v5}, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;-><init>(Lapp/sensibo/morphe/key/LogView$1Viewer;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/ScrollView;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method update(Z)V
    .registers 10

    .line 33
    const-string v0, ""

    iput-object v0, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->content:Ljava/lang/String;

    .line 34
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "API key: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    new-instance v1, Lapp/sensibo/morphe/key/CredentialStore;

    iget-object v2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$app:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lapp/sensibo/morphe/key/CredentialStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result v1

    if-eqz v1, :cond_1b

    const-string v1, "set"

    goto :goto_1d

    :cond_1b
    const-string v1, "not set"

    :goto_1d
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    .line 35
    nop

    .line 36
    iget-object v1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$app:Landroid/app/Activity;

    invoke-static {v1}, Lapp/sensibo/morphe/key/PowerBridge;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_35
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_93

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 37
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Lapp/sensibo/morphe/key/PowerBridge;->valid(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_92

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    instance-of v4, v4, Ljava/lang/Long;

    if-eqz v4, :cond_92

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-lez v4, :cond_92

    .line 38
    const-string v4, "\n"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->tag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, " \u2022 sync ON since "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-interface {v3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    invoke-static {v5, v6}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 39
    add-int/lit8 v2, v2, 0x1

    .line 41
    :cond_92
    goto :goto_35

    .line 42
    :cond_93
    if-nez v2, :cond_9a

    const-string v1, " \u2022 local sync OFF for all devices"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 43
    :cond_9a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v3, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$app:Landroid/app/Activity;

    iget-object v4, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$dialog:Landroid/app/AlertDialog;

    iget-object v5, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$log:Landroid/widget/TextView;

    iget-object v6, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->val$scroll:Landroid/widget/ScrollView;

    new-instance v1, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;

    move-object v2, p0

    invoke-direct/range {v1 .. v6}, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;-><init>(Lapp/sensibo/morphe/key/LogView$1Viewer;Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ScrollView;)V

    invoke-static {v0, p1, v1}, Lapp/sensibo/morphe/key/SyncLog;->snapshot(Ljava/lang/String;ZLjava/util/function/Consumer;)V

    .line 49
    return-void
.end method
