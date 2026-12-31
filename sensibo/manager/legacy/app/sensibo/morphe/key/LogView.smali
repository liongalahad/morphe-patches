.class final Lapp/sensibo/morphe/key/LogView;
.super Ljava/lang/Object;
.source "LogView.java"


# direct methods
.method constructor <init>()V
    .registers 1

    .line 8
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$show$0(Lapp/sensibo/morphe/key/LogView$1Viewer;)V
    .registers 2

    .line 58
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/LogView$1Viewer;->update(Z)V

    return-void
.end method

.method static synthetic lambda$show$1(Lapp/sensibo/morphe/key/LogView$1Viewer;Landroid/app/Activity;)V
    .registers 5

    .line 60
    iget-object v0, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->content:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 62
    :cond_9
    :try_start_9
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "text/plain"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.SUBJECT"

    const-string v2, "Sensibo power sync log"

    .line 63
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "android.intent.extra.TEXT"

    iget-object p0, p0, Lapp/sensibo/morphe/key/LogView$1Viewer;->content:Ljava/lang/String;

    .line 64
    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    .line 65
    const-string v0, "Share power sync log"

    invoke-static {p0, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_2f
    .catch Ljava/lang/RuntimeException; {:try_start_9 .. :try_end_2f} :catch_30

    .line 66
    goto :goto_36

    :catch_30
    move-exception p0

    const-string p0, "Could not open sharing. Select text to copy."

    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerBridge;->notice(Ljava/lang/String;)V

    .line 67
    :goto_36
    return-void
.end method

.method static synthetic lambda$show$2(Lapp/sensibo/morphe/key/LogView$1Viewer;Landroid/content/DialogInterface;I)V
    .registers 3

    .line 69
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/LogView$1Viewer;->update(Z)V

    return-void
.end method

.method static synthetic lambda$show$3(Landroid/app/Activity;Lapp/sensibo/morphe/key/LogView$1Viewer;)V
    .registers 4

    .line 68
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string p0, "Delete the saved power sync log?"

    invoke-virtual {v0, p0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    .line 69
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    new-instance v0, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda3;

    invoke-direct {v0, p1}, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda3;-><init>(Lapp/sensibo/morphe/key/LogView$1Viewer;)V

    const-string p1, "Clear"

    invoke-virtual {p0, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p0

    invoke-virtual {p0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 68
    return-void
.end method

.method static show(Landroid/app/Activity;Landroid/app/AlertDialog$Builder;)V
    .registers 14

    .line 10
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->getContext()Landroid/content/Context;

    move-result-object v5

    .line 11
    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    const/high16 v1, 0x41800000    # 16.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    .line 12
    new-instance v1, Landroid/widget/LinearLayout;

    invoke-direct {v1, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 13
    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 14
    const/4 v7, 0x0

    invoke-virtual {v1, v0, v7, v0, v7}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 15
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 16
    const-string v3, "Saved on this phone. Sharing includes power activity and times, not the API key or raw device IDs."

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 17
    const/high16 v3, 0x41500000    # 13.0f

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setTextSize(F)V

    .line 18
    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 19
    new-instance v6, Landroid/widget/LinearLayout;

    invoke-direct {v6, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 20
    invoke-virtual {v1, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 21
    new-instance v4, Landroid/widget/ScrollView;

    invoke-direct {v4, v5}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance v3, Landroid/widget/TextView;

    invoke-direct {v3, v5}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 23
    sget-object v0, Landroid/graphics/Typeface;->MONOSPACE:Landroid/graphics/Typeface;

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 24
    const/high16 v0, 0x41400000    # 12.0f

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setTextSize(F)V

    .line 25
    invoke-virtual {v3, v2}, Landroid/widget/TextView;->setTextIsSelectable(Z)V

    .line 26
    const/16 v0, 0x8

    invoke-virtual {v3, v7, v0, v7, v0}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 27
    invoke-virtual {v4, v3}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 28
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v5}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-double v8, v2

    const-wide v10, 0x3fdf5c28f5c28f5cL    # 0.49

    mul-double/2addr v8, v10

    double-to-int v2, v8

    const/4 v8, -0x1

    invoke-direct {v0, v8, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    const-string v0, "Power sync log"

    invoke-virtual {p1, v0}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v0, "Close"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    .line 57
    new-instance v0, Lapp/sensibo/morphe/key/LogView$1Viewer;

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lapp/sensibo/morphe/key/LogView$1Viewer;-><init>(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ScrollView;Landroid/content/Context;Landroid/widget/LinearLayout;)V

    .line 58
    new-instance p0, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda0;

    invoke-direct {p0, v0}, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda0;-><init>(Lapp/sensibo/morphe/key/LogView$1Viewer;)V

    const-string p1, "Refresh"

    invoke-virtual {v0, p1, p0}, Lapp/sensibo/morphe/key/LogView$1Viewer;->add(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 59
    new-instance p0, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda1;

    invoke-direct {p0, v0, v1}, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda1;-><init>(Lapp/sensibo/morphe/key/LogView$1Viewer;Landroid/app/Activity;)V

    const-string p1, "Share"

    invoke-virtual {v0, p1, p0}, Lapp/sensibo/morphe/key/LogView$1Viewer;->add(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 68
    new-instance p0, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda2;

    invoke-direct {p0, v1, v0}, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda2;-><init>(Landroid/app/Activity;Lapp/sensibo/morphe/key/LogView$1Viewer;)V

    const-string p1, "Clear"

    invoke-virtual {v0, p1, p0}, Lapp/sensibo/morphe/key/LogView$1Viewer;->add(Ljava/lang/String;Ljava/lang/Runnable;)V

    .line 70
    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    .line 71
    invoke-virtual {v0, v7}, Lapp/sensibo/morphe/key/LogView$1Viewer;->update(Z)V

    .line 72
    return-void
.end method
