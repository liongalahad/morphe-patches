.class final Lapp/sensibo/morphe/key/InlineReact;
.super Ljava/lang/Object;
.source "InlineReact.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/sensibo/morphe/key/InlineReact$Node;
    }
.end annotation


# static fields
.field private static current:Lapp/sensibo/morphe/key/InlineReact;


# instance fields
.field final a:Landroid/app/Activity;

.field attached:Z

.field bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

.field days:I

.field enabledHere:Z

.field engine:Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;

.field final manager:Landroid/view/accessibility/AccessibilityManager;

.field minute:I

.field reported:Z

.field room:Ljava/lang/String;

.field final root:Landroid/widget/FrameLayout;

.field row:Landroid/widget/LinearLayout;

.field savedKey:Ljava/lang/String;

.field scans:I

.field final style:Lapp/sensibo/morphe/key/Morphe;

.field subtitle:Landroid/widget/TextView;

.field tick:Landroid/widget/CheckBox;


# direct methods
.method constructor <init>(Landroid/app/Activity;)V
    .registers 5

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    const-string v0, ""

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->room:Ljava/lang/String;

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->savedKey:Ljava/lang/String;

    .line 27
    const/4 v0, -0x1

    iput v0, p0, Lapp/sensibo/morphe/key/InlineReact;->minute:I

    iput v0, p0, Lapp/sensibo/morphe/key/InlineReact;->days:I

    .line 30
    iput-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    const v0, 0x1020002

    invoke-virtual {p1, v0}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    .line 31
    const-class v0, Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {p1, v0}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->manager:Landroid/view/accessibility/AccessibilityManager;

    .line 32
    new-instance v0, Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {p1}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->uiMode:I

    and-int/lit8 v1, v1, 0x30

    const/16 v2, 0x20

    if-ne v1, v2, :cond_39

    const/4 v1, 0x1

    goto :goto_3a

    :cond_39
    const/4 v1, 0x0

    :goto_3a
    invoke-direct {v0, p1, v1}, Lapp/sensibo/morphe/key/Morphe;-><init>(Landroid/app/Activity;Z)V

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    .line 33
    const-string p1, "Schedule editor opened \u2022 local control"

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 34
    return-void
.end method

.method static field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 36
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object p1

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    invoke-virtual {p1, p0}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method static find(Landroid/view/View;)Landroid/view/View;
    .registers 3

    .line 39
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "s71"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    return-object p0

    .line 40
    :cond_11
    instance-of v0, p0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_2c

    .line 41
    check-cast p0, Landroid/view/ViewGroup;

    .line 42
    const/4 v0, 0x0

    :goto_18
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_2c

    invoke-virtual {p0, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/InlineReact;->find(Landroid/view/View;)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_29

    return-object v1

    :cond_29
    add-int/lit8 v0, v0, 0x1

    goto :goto_18

    .line 44
    :cond_2c
    const/4 p0, 0x0

    return-object p0
.end method

.method static synthetic lambda$scan$0(Lapp/sensibo/morphe/key/InlineReact$Node;)I
    .registers 1

    .line 113
    iget-object p0, p0, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {p0}, Landroid/graphics/Rect;->centerX()I

    move-result p0

    return p0
.end method

.method static route(Landroid/app/Activity;Z)V
    .registers 4

    .line 16
    sget-object v0, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    if-eqz v0, :cond_14

    if-eqz p1, :cond_c

    sget-object v0, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    iget-object v0, v0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    if-eq v0, p0, :cond_14

    :cond_c
    sget-object v0, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    invoke-virtual {v0}, Lapp/sensibo/morphe/key/InlineReact;->stop()V

    const/4 v0, 0x0

    sput-object v0, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    .line 17
    :cond_14
    if-eqz p1, :cond_34

    if-eqz p0, :cond_34

    sget-object p1, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    if-nez p1, :cond_34

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result p1

    if-nez p1, :cond_34

    .line 18
    new-instance p1, Lapp/sensibo/morphe/key/InlineReact;

    invoke-direct {p1, p0}, Lapp/sensibo/morphe/key/InlineReact;-><init>(Landroid/app/Activity;)V

    sput-object p1, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    sget-object p0, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    iget-object p0, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    sget-object p1, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    const-wide/16 v0, 0xb4

    invoke-virtual {p0, p1, v0, v1}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 20
    :cond_34
    return-void
.end method


# virtual methods
.method create()V
    .registers 8

    .line 149
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    iget v2, v2, Lapp/sensibo/morphe/key/Morphe;->bg:I

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    .line 150
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {v0}, Lapp/sensibo/morphe/key/Morphe;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 151
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    iget-object v3, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    iget v3, v3, Lapp/sensibo/morphe/key/Morphe;->fg:I

    const-string v4, "Schedule Climate React"

    const/16 v5, 0xf

    invoke-virtual {v2, v4, v5, v3, v1}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 152
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    iget-object v3, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    iget v3, v3, Lapp/sensibo/morphe/key/Morphe;->teal:I

    const/4 v4, 0x1

    const-string v5, ""

    const/16 v6, 0xb

    invoke-virtual {v2, v5, v6, v3, v4}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    iput-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->subtitle:Landroid/widget/TextView;

    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 153
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, -0x2

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-direct {v3, v1, v4, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v2, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 154
    new-instance v0, Landroid/widget/CheckBox;

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->tick:Landroid/widget/CheckBox;

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->tick:Landroid/widget/CheckBox;

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    iget v1, v1, Lapp/sensibo/morphe/key/Morphe;->teal:I

    invoke-static {v1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setButtonTintList(Landroid/content/res/ColorStateList;)V

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->tick:Landroid/widget/CheckBox;

    const-string v1, "Schedule Climate React on this phone"

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 155
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->tick:Landroid/widget/CheckBox;

    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v3, 0x30

    invoke-virtual {v2, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    iget-object v4, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {v4, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    .line 156
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    new-instance v1, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda1;-><init>(Lapp/sensibo/morphe/key/InlineReact;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->tick:Landroid/widget/CheckBox;

    new-instance v1, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda2;-><init>(Lapp/sensibo/morphe/key/InlineReact;)V

    invoke-virtual {v0, v1}, Landroid/widget/CheckBox;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v3, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v4, 0x34

    invoke-virtual {v3, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    const/16 v4, 0x33

    const/4 v5, -0x1

    invoke-direct {v2, v5, v3, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {v0, v1, v2}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 158
    return-void
.end method

.method synthetic lambda$create$1$app-sensibo-morphe-key-InlineReact(Landroid/view/View;)V
    .registers 2

    .line 156
    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/InlineReact;->open(Z)V

    return-void
.end method

.method synthetic lambda$create$2$app-sensibo-morphe-key-InlineReact(Landroid/view/View;)V
    .registers 2

    .line 156
    const/4 p1, 0x1

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/InlineReact;->open(Z)V

    return-void
.end method

.method synthetic lambda$open$3$app-sensibo-morphe-key-InlineReact(Lorg/json/JSONObject;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 164
    :try_start_0
    const-string p2, "active"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    iget-object p2, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-static {p2, p1, p3}, Lapp/sensibo/morphe/key/ReactAlarm;->arm(Landroid/content/Context;Lorg/json/JSONObject;Z)V

    const-string p2, "key"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->savedKey:Ljava/lang/String;

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/InlineReact;->refresh()V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    goto :goto_1f

    :catch_17
    move-exception p1

    iget-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const-string p2, "Could not disable schedule."

    invoke-virtual {p1, p2}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    :goto_1f
    return-void
.end method

.method match()Lorg/json/JSONObject;
    .registers 6

    .line 134
    nop

    .line 135
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/sensibo/morphe/key/ReactAlarm;->list(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :cond_c
    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;

    .line 136
    const-string v3, "key"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lapp/sensibo/morphe/key/InlineReact;->savedKey:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_27

    return-object v2

    .line 137
    :cond_27
    const-string v3, "active"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_c

    iget-object v3, p0, Lapp/sensibo/morphe/key/InlineReact;->room:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_c

    iget v3, p0, Lapp/sensibo/morphe/key/InlineReact;->minute:I

    if-ltz v3, :cond_c

    iget v3, p0, Lapp/sensibo/morphe/key/InlineReact;->days:I

    if-gez v3, :cond_40

    goto :goto_c

    .line 138
    :cond_40
    iget-object v3, p0, Lapp/sensibo/morphe/key/InlineReact;->room:Ljava/lang/String;

    const-string v4, "room"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_63

    iget v3, p0, Lapp/sensibo/morphe/key/InlineReact;->minute:I

    const-string v4, "minute"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-ne v3, v4, :cond_63

    iget v3, p0, Lapp/sensibo/morphe/key/InlineReact;->days:I

    const-string v4, "days"

    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    if-ne v3, v4, :cond_63

    move-object v1, v2

    .line 139
    :cond_63
    goto :goto_c

    .line 140
    :cond_64
    return-object v1
.end method

.method open(Z)V
    .registers 6

    .line 160
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/InlineReact;->match()Lorg/json/JSONObject;

    move-result-object v0

    .line 161
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/InlineReact;->refresh()V

    .line 162
    if-eqz p1, :cond_52

    if-eqz v0, :cond_52

    const-string p1, "active"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_52

    .line 163
    iget-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {p1}, Lapp/sensibo/morphe/key/Morphe;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string v1, "room"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Disable this phone schedule for "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "?"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    new-instance v1, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda3;-><init>(Lapp/sensibo/morphe/key/InlineReact;Lorg/json/JSONObject;)V

    .line 164
    const-string v0, "Disable"

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 165
    const-string v0, "Cancel"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 167
    :cond_52
    new-instance p1, Lapp/sensibo/morphe/key/CredentialStore;

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-direct {p1, v1}, Lapp/sensibo/morphe/key/CredentialStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result p1

    if-nez p1, :cond_65

    iget-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-static {p1}, Lapp/sensibo/morphe/key/SettingsBridge;->showDialog(Landroid/app/Activity;)V

    return-void

    .line 168
    :cond_65
    iget-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    iput-object p0, p1, Lapp/sensibo/morphe/key/Morphe;->inline:Lapp/sensibo/morphe/key/InlineReact;

    .line 169
    iget-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {p1, v0}, Lapp/sensibo/morphe/key/Morphe;->edit(Lorg/json/JSONObject;)V

    .line 170
    return-void
.end method

.method refresh()V
    .registers 5

    .line 143
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/InlineReact;->match()Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_10

    const-string v1, "active"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_10

    const/4 v1, 0x1

    goto :goto_11

    :cond_10
    const/4 v1, 0x0

    .line 144
    :goto_11
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->tick:Landroid/widget/CheckBox;

    invoke-virtual {v2, v1}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 145
    if-eqz v1, :cond_4c

    const-string v1, "on"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const-string v3, "minute"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {v2, v0}, Lapp/sensibo/morphe/key/Morphe;->clock(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Phone \u00b7 "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u00b7 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4e

    :cond_4c
    const-string v0, "Phone \u00b7 API"

    .line 146
    :goto_4e
    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_5f

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->subtitle:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 147
    :cond_5f
    return-void
.end method

.method public run()V
    .registers 5

    .line 52
    sget-object v0, Lapp/sensibo/morphe/key/InlineReact;->current:Lapp/sensibo/morphe/key/InlineReact;

    if-eq p0, v0, :cond_5

    return-void

    .line 53
    :cond_5
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isDestroyed()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_c2

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-eqz v0, :cond_18

    goto/16 :goto_c2

    .line 54
    :cond_18
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->hasWindowFocus()Z

    move-result v0

    if-nez v0, :cond_28

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    .line 56
    :cond_28
    const/4 v0, 0x1

    :try_start_29
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    if-nez v2, :cond_5e

    .line 57
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    invoke-static {v2}, Lapp/sensibo/morphe/key/InlineReact;->find(Landroid/view/View;)Landroid/view/View;

    move-result-object v2

    .line 58
    if-eqz v2, :cond_5e

    .line 59
    const-string v3, "q"

    invoke-static {v2, v3}, Lapp/sensibo/morphe/key/InlineReact;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityNodeProvider;

    iput-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    .line 60
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    if-eqz v2, :cond_5e

    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->manager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v2}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v2

    if-nez v2, :cond_5e

    .line 61
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    const-string v3, "v"

    invoke-static {v2, v3}, Lapp/sensibo/morphe/key/InlineReact;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;

    iput-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->engine:Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;

    .line 62
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->engine:Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;

    invoke-interface {v2, v0}, Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;->onAccessibilityStateChanged(Z)V

    iput-boolean v0, p0, Lapp/sensibo/morphe/key/InlineReact;->enabledHere:Z

    .line 66
    :cond_5e
    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    if-eqz v2, :cond_65

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/InlineReact;->scan()V

    .line 67
    :cond_65
    iget v2, p0, Lapp/sensibo/morphe/key/InlineReact;->scans:I

    add-int/2addr v2, v0

    iput v2, p0, Lapp/sensibo/morphe/key/InlineReact;->scans:I

    const/16 v3, 0xf

    if-ne v2, v3, :cond_8d

    iget-boolean v2, p0, Lapp/sensibo/morphe/key/InlineReact;->attached:Z

    if-nez v2, :cond_8d

    iget-object v2, p0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    if-eqz v2, :cond_77

    move v1, v0

    :cond_77
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Schedule row unavailable \u2022 Flutter bridge="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_8d
    .catch Ljava/lang/Exception; {:try_start_29 .. :try_end_8d} :catch_8e

    .line 71
    :cond_8d
    goto :goto_ba

    .line 68
    :catch_8e
    move-exception v1

    .line 69
    iget-boolean v2, p0, Lapp/sensibo/morphe/key/InlineReact;->reported:Z

    if-nez v2, :cond_af

    iput-boolean v0, p0, Lapp/sensibo/morphe/key/InlineReact;->reported:Z

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->error(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Schedule view "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 70
    :cond_af
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_ba

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 72
    :cond_ba
    :goto_ba
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, p0, v1, v2}, Landroid/widget/FrameLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 73
    return-void

    .line 53
    :cond_c2
    :goto_c2
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->a:Landroid/app/Activity;

    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/InlineReact;->route(Landroid/app/Activity;Z)V

    return-void
.end method

.method saved(Ljava/lang/String;)V
    .registers 3

    .line 172
    iput-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->savedKey:Ljava/lang/String;

    .line 173
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/InlineReact;->refresh()V

    .line 174
    :cond_9
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_16

    iget-object p1, p0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const-string v0, "Phone schedule saved. AC changes use the main Save button."

    invoke-virtual {p1, v0}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    .line 175
    :cond_16
    return-void
.end method

.method scan()V
    .registers 27
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 83
    move-object/from16 v0, p0

    iget-object v1, v0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    const-string v2, "g"

    invoke-static {v1, v2}, Lapp/sensibo/morphe/key/InlineReact;->field(Ljava/lang/Object;Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    .line 84
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 85
    const/4 v3, 0x2

    new-array v4, v3, [I

    iget-object v5, v0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v5, v4}, Landroid/widget/FrameLayout;->getLocationOnScreen([I)V

    .line 86
    iget-object v5, v0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v5}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v5

    iget-object v6, v0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v6}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v6

    .line 87
    if-lez v5, :cond_2aa

    if-gtz v6, :cond_2b

    goto/16 :goto_2aa

    .line 88
    :cond_2b
    invoke-interface {v1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->toArray()[Ljava/lang/Object;

    move-result-object v1

    array-length v7, v1

    const/4 v8, 0x0

    const/4 v9, 0x0

    move v10, v8

    :goto_37
    if-ge v10, v7, :cond_b0

    aget-object v11, v1, v10

    .line 89
    instance-of v12, v11, Ljava/lang/Integer;

    if-eqz v12, :cond_ad

    check-cast v11, Ljava/lang/Integer;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v12

    if-ltz v12, :cond_ad

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v12

    const/high16 v13, 0x10000

    if-lt v12, v13, :cond_50

    goto :goto_ad

    .line 90
    :cond_50
    iget-object v12, v0, Lapp/sensibo/morphe/key/InlineReact;->bridge:Landroid/view/accessibility/AccessibilityNodeProvider;

    invoke-virtual {v11}, Ljava/lang/Integer;->intValue()I

    move-result v11

    invoke-virtual {v12, v11}, Landroid/view/accessibility/AccessibilityNodeProvider;->createAccessibilityNodeInfo(I)Landroid/view/accessibility/AccessibilityNodeInfo;

    move-result-object v11

    .line 91
    if-nez v11, :cond_5d

    goto :goto_ad

    .line 93
    :cond_5d
    :try_start_5d
    invoke-virtual {v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->isPassword()Z

    move-result v12

    if-nez v12, :cond_a4

    invoke-virtual {v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->isEditable()Z

    move-result v12

    if-eqz v12, :cond_6a

    goto :goto_a4

    .line 94
    :cond_6a
    new-instance v12, Lapp/sensibo/morphe/key/InlineReact$Node;

    invoke-direct {v12, v11}, Lapp/sensibo/morphe/key/InlineReact$Node;-><init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    .line 95
    iget-object v13, v12, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {v13}, Landroid/graphics/Rect;->isEmpty()Z

    move-result v13

    if-nez v13, :cond_a0

    iget-object v13, v12, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {v13}, Landroid/graphics/Rect;->height()I

    move-result v13

    iget-object v14, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v15, 0x78

    invoke-virtual {v14, v15}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v14

    if-le v13, v14, :cond_88

    goto :goto_a0

    .line 96
    :cond_88
    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 97
    iget-object v13, v12, Lapp/sensibo/morphe/key/InlineReact$Node;->s:Ljava/lang/String;

    sget-object v14, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v13, v14}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    const-string v14, "schedule climate react"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13
    :try_end_99
    .catchall {:try_start_5d .. :try_end_99} :catchall_a8

    if-eqz v13, :cond_9c

    move-object v9, v12

    .line 98
    :cond_9c
    invoke-virtual {v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    goto :goto_ad

    :cond_a0
    :goto_a0
    invoke-virtual {v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 95
    goto :goto_ad

    .line 98
    :cond_a4
    :goto_a4
    invoke-virtual {v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    .line 93
    goto :goto_ad

    .line 98
    :catchall_a8
    move-exception v0

    invoke-virtual {v11}, Landroid/view/accessibility/AccessibilityNodeInfo;->recycle()V

    throw v0

    .line 88
    :cond_ad
    :goto_ad
    add-int/lit8 v10, v10, 0x1

    goto :goto_37

    .line 100
    :cond_b0
    const/16 v1, 0x8

    if-nez v9, :cond_be

    iget-object v2, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    if-eqz v2, :cond_bd

    iget-object v0, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_bd
    return-void

    .line 101
    :cond_be
    iget-object v7, v9, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/graphics/Rect;->centerY()I

    move-result v7

    const/4 v10, 0x1

    aget v11, v4, v10

    sub-int v11, v7, v11

    aget v12, v4, v8

    add-int/2addr v12, v5

    iget-object v13, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v14, 0x23

    invoke-virtual {v13, v14}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v13

    sub-int/2addr v12, v13

    .line 102
    nop

    .line 103
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 104
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-string v14, ""

    const/4 v15, -0x1

    move/from16 v16, v3

    move-object v3, v14

    :goto_e5
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v17

    if-eqz v17, :cond_179

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v1, v17

    check-cast v1, Lapp/sensibo/morphe/key/InlineReact$Node;

    .line 105
    move/from16 v17, v8

    iget-boolean v8, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->check:Z

    if-eqz v8, :cond_134

    iget-object v8, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {v8}, Landroid/graphics/Rect;->centerY()I

    move-result v8

    sub-int/2addr v8, v7

    invoke-static {v8}, Ljava/lang/Math;->abs(I)I

    move-result v8

    move/from16 v18, v10

    iget-object v10, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    move-object/from16 v19, v2

    const/16 v2, 0x12

    invoke-virtual {v10, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    if-ge v8, v2, :cond_138

    iget-object v2, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    move-object v10, v9

    int-to-double v8, v2

    aget v2, v4, v17

    move-wide/from16 v20, v8

    int-to-double v8, v2

    move-wide/from16 v22, v8

    int-to-double v8, v5

    const-wide/high16 v24, 0x3fe8000000000000L    # 0.75

    mul-double v8, v8, v24

    add-double v8, v22, v8

    cmpl-double v2, v20, v8

    if-lez v2, :cond_139

    iget-object v2, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    move v12, v2

    goto :goto_139

    :cond_134
    move-object/from16 v19, v2

    move/from16 v18, v10

    :cond_138
    move-object v10, v9

    .line 106
    :cond_139
    :goto_139
    iget-object v2, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->s:Ljava/lang/String;

    invoke-static {v2}, Lapp/sensibo/morphe/key/ScheduleFields;->room(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 107
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_146

    move-object v3, v2

    .line 108
    :cond_146
    iget-object v2, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    if-lt v2, v7, :cond_158

    move-object v9, v10

    move/from16 v8, v17

    move/from16 v10, v18

    move-object/from16 v2, v19

    const/16 v1, 0x8

    goto :goto_e5

    .line 109
    :cond_158
    iget-object v2, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->s:Ljava/lang/String;

    invoke-static {v2}, Lapp/sensibo/morphe/key/ScheduleFields;->minute(Ljava/lang/String;)I

    move-result v2

    .line 110
    if-ltz v2, :cond_161

    move v15, v2

    .line 111
    :cond_161
    iget-object v2, v1, Lapp/sensibo/morphe/key/InlineReact$Node;->s:Ljava/lang/String;

    const-string v8, "[MTWFS]"

    invoke-virtual {v2, v8}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_16e

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    :cond_16e
    move-object v9, v10

    move/from16 v8, v17

    move/from16 v10, v18

    move-object/from16 v2, v19

    const/16 v1, 0x8

    goto/16 :goto_e5

    .line 113
    :cond_179
    move/from16 v17, v8

    move/from16 v18, v10

    move-object v10, v9

    new-instance v1, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda0;

    invoke-direct {v1}, Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v1}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object v1

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 114
    nop

    .line 115
    invoke-virtual {v13}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    move/from16 v2, v17

    :goto_191
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1bc

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lapp/sensibo/morphe/key/InlineReact$Node;

    iget-boolean v8, v7, Lapp/sensibo/morphe/key/InlineReact$Node;->marked:Z

    if-eqz v8, :cond_1a8

    invoke-virtual {v14}, Ljava/lang/String;->length()I

    move-result v8

    shl-int v8, v18, v8

    or-int/2addr v2, v8

    :cond_1a8
    iget-object v7, v7, Lapp/sensibo/morphe/key/InlineReact$Node;->s:Ljava/lang/String;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_191

    .line 116
    :cond_1bc
    iput v15, v0, Lapp/sensibo/morphe/key/InlineReact;->minute:I

    invoke-static {v14, v2}, Lapp/sensibo/morphe/key/ScheduleFields;->mask(Ljava/lang/String;I)I

    move-result v1

    iput v1, v0, Lapp/sensibo/morphe/key/InlineReact;->days:I

    iput-object v3, v0, Lapp/sensibo/morphe/key/InlineReact;->room:Ljava/lang/String;

    .line 117
    iget-object v1, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v2, 0x34

    invoke-virtual {v1, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    .line 118
    div-int/lit8 v1, v1, 0x2

    iget-object v2, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v3, 0x3a

    invoke-virtual {v2, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    add-int/2addr v2, v1

    if-lt v11, v2, :cond_29e

    sub-int/2addr v6, v1

    if-le v11, v6, :cond_1e0

    goto/16 :goto_29e

    .line 119
    :cond_1e0
    iget-object v2, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    if-nez v2, :cond_1e7

    invoke-virtual {v0}, Lapp/sensibo/morphe/key/InlineReact;->create()V

    .line 120
    :cond_1e7
    iget-boolean v2, v0, Lapp/sensibo/morphe/key/InlineReact;->attached:Z

    if-nez v2, :cond_22f

    .line 121
    move/from16 v2, v18

    iput-boolean v2, v0, Lapp/sensibo/morphe/key/InlineReact;->attached:Z

    iget-object v3, v0, Lapp/sensibo/morphe/key/InlineReact;->room:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    xor-int/2addr v3, v2

    iget v6, v0, Lapp/sensibo/morphe/key/InlineReact;->minute:I

    if-ltz v6, :cond_1fc

    move v6, v2

    goto :goto_1fe

    :cond_1fc
    move/from16 v6, v17

    :goto_1fe
    iget v7, v0, Lapp/sensibo/morphe/key/InlineReact;->days:I

    if-ltz v7, :cond_203

    goto :goto_205

    :cond_203
    move/from16 v2, v17

    :goto_205
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Schedule row found \u2022 room="

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " time="

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v6, " selected days="

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 123
    :cond_22f
    iget-object v2, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v3, 0x42

    invoke-virtual {v2, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    iget-object v3, v10, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    iget v3, v3, Landroid/graphics/Rect;->left:I

    aget v6, v4, v17

    sub-int/2addr v3, v6

    iget-object v6, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/4 v7, 0x4

    invoke-virtual {v6, v7}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v6

    sub-int/2addr v3, v6

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    move/from16 v3, v17

    invoke-static {v3, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 124
    iget-object v3, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    check-cast v3, Landroid/widget/FrameLayout$LayoutParams;

    .line 125
    iget v6, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    if-ne v6, v2, :cond_268

    iget v6, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    sub-int v7, v11, v1

    if-ne v6, v7, :cond_268

    iget v6, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    sub-int v7, v5, v2

    if-eq v6, v7, :cond_276

    .line 126
    :cond_268
    sub-int v6, v5, v2

    iput v6, v3, Landroid/widget/FrameLayout$LayoutParams;->width:I

    iput v2, v3, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v11, v1

    iput v11, v3, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v1, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 128
    :cond_276
    const/4 v3, 0x0

    aget v1, v4, v3

    add-int/2addr v1, v5

    sub-int/2addr v1, v12

    iget-object v2, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v4, 0x18

    invoke-virtual {v2, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    sub-int/2addr v1, v2

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 129
    iget-object v2, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    iget-object v4, v0, Lapp/sensibo/morphe/key/InlineReact;->style:Lapp/sensibo/morphe/key/Morphe;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v4

    invoke-virtual {v2, v4, v3, v1, v3}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 130
    iget-object v1, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 131
    invoke-virtual {v0}, Lapp/sensibo/morphe/key/InlineReact;->refresh()V

    .line 132
    return-void

    .line 118
    :cond_29e
    :goto_29e
    iget-object v1, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    if-eqz v1, :cond_2a9

    iget-object v0, v0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    const/16 v5, 0x8

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_2a9
    return-void

    .line 87
    :cond_2aa
    :goto_2aa
    return-void
.end method

.method stop()V
    .registers 3

    .line 47
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p0}, Landroid/widget/FrameLayout;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 48
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->root:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/sensibo/morphe/key/InlineReact;->row:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 49
    :cond_10
    iget-boolean v0, p0, Lapp/sensibo/morphe/key/InlineReact;->enabledHere:Z

    if-eqz v0, :cond_28

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->engine:Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;

    if-eqz v0, :cond_28

    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->manager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-nez v0, :cond_28

    :try_start_20
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact;->engine:Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Landroid/view/accessibility/AccessibilityManager$AccessibilityStateChangeListener;->onAccessibilityStateChanged(Z)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_20 .. :try_end_26} :catch_27

    goto :goto_28

    :catch_27
    move-exception v0

    .line 50
    :cond_28
    :goto_28
    return-void
.end method
