.class final Lapp/sensibo/morphe/key/Morphe;
.super Ljava/lang/Object;
.source "Morphe.java"


# static fields
.field static final pink:I = -0x47d1ad


# instance fields
.field final a:Landroid/app/Activity;

.field private editor:Landroid/app/AlertDialog;

.field final bg:I

.field final bold:Landroid/graphics/Typeface;

.field final fg:I

.field inline:Lapp/sensibo/morphe/key/InlineReact;

.field final light:Landroid/graphics/Typeface;

.field final line:I

.field final teal:I

.field final theme:I


# direct methods
.method constructor <init>(Landroid/app/Activity;Z)V
    .registers 3

    .line 17
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 18
    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    if-eqz p2, :cond_b

    const p1, -0xe6e1e0

    goto :goto_e

    :cond_b
    const p1, -0x50506

    :goto_e
    iput p1, p0, Lapp/sensibo/morphe/key/Morphe;->bg:I

    if-eqz p2, :cond_16

    const p1, -0xb0a0a

    goto :goto_19

    :cond_16
    const p1, -0xddddde

    :goto_19
    iput p1, p0, Lapp/sensibo/morphe/key/Morphe;->fg:I

    .line 19
    if-eqz p2, :cond_21

    const p1, -0xc12c48

    goto :goto_24

    :cond_21
    const p1, -0xed7387

    :goto_24
    iput p1, p0, Lapp/sensibo/morphe/key/Morphe;->teal:I

    .line 20
    if-eqz p2, :cond_2c

    const p1, -0xc6bdbd

    goto :goto_2f

    :cond_2c
    const p1, -0x171718

    :goto_2f
    iput p1, p0, Lapp/sensibo/morphe/key/Morphe;->line:I

    .line 21
    if-eqz p2, :cond_37

    const p1, 0x1030226

    goto :goto_3a

    :cond_37
    const p1, 0x103023a

    :goto_3a
    iput p1, p0, Lapp/sensibo/morphe/key/Morphe;->theme:I

    .line 22
    const-string p1, "Light"

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->font(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe;->light:Landroid/graphics/Typeface;

    const-string p1, "SemiBold"

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->font(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe;->bold:Landroid/graphics/Typeface;

    .line 23
    return-void
.end method

.method static synthetic lambda$click$0(Ljava/lang/Runnable;Landroid/view/View;)V
    .registers 2

    .line 35
    invoke-interface {p0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$edit$13([IILjava/lang/Runnable;Landroid/view/View;)V
    .registers 5

    .line 136
    const/4 p3, 0x0

    aget v0, p0, p3

    xor-int/2addr p1, v0

    aput p1, p0, p3

    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method static synthetic lambda$edit$14(Landroid/widget/Switch;Landroid/widget/CompoundButton;Z)V
    .registers 4

    .line 141
    invoke-static {p2}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Climate React  "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$edit$19(Landroid/app/AlertDialog;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/TextView;[ILorg/json/JSONObject;Lapp/sensibo/morphe/key/InlineReact;)V
    .registers 11

    .line 177
    invoke-virtual {p0}, Landroid/app/AlertDialog;->isShowing()Z

    move-result p0

    if-nez p0, :cond_7

    return-void

    .line 178
    :cond_7
    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_f
    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p1, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {p3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f

    .line 179
    :cond_2e
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p0

    const-string p1, "  \u203a"

    const/4 v0, 0x0

    if-eqz p0, :cond_3a

    const-string p0, "No rooms \u00b7 check API key"

    goto :goto_53

    :cond_3a
    aget p0, p5, v0

    invoke-virtual {p3, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_53
    invoke-virtual {p4, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 180
    if-nez p6, :cond_a2

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p0

    const/4 p2, 0x1

    if-le p0, p2, :cond_a2

    .line 181
    nop

    .line 182
    const/4 p0, -0x1

    if-eqz p7, :cond_81

    move p6, p0

    move p2, v0

    :goto_65
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge p2, v1, :cond_80

    invoke-virtual {p3, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p7, Lapp/sensibo/morphe/key/InlineReact;->room:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_7d

    if-ltz p6, :cond_7c

    goto :goto_81

    :cond_7c
    move p6, p2

    :cond_7d
    add-int/lit8 p2, p2, 0x1

    goto :goto_65

    :cond_80
    move p0, p6

    .line 183
    :cond_81
    :goto_81
    aput p0, p5, v0

    if-gez p0, :cond_88

    const-string p0, "Choose room  \u203a"

    goto :goto_9f

    :cond_88
    invoke-virtual {p3, p0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :goto_9f
    invoke-virtual {p4, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 185
    :cond_a2
    return-void
.end method

.method static synthetic lambda$edit$8([ILandroid/widget/TextView;Ljava/util/ArrayList;Landroid/content/DialogInterface;I)V
    .registers 5

    .line 116
    const/4 p3, 0x0

    aput p4, p0, p3

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, "  \u203a"

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method static synthetic lambda$section$1()V
    .registers 0

    .line 44
    return-void
.end method

.method static synthetic lambda$section$4(Landroid/widget/LinearLayout;Landroid/widget/TextView;Landroid/view/View;)V
    .registers 4

    .line 66
    invoke-virtual {p0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result p2

    const/4 v0, 0x0

    if-eqz p2, :cond_9

    const/4 p2, 0x1

    goto :goto_a

    :cond_9
    move p2, v0

    :goto_a
    if-eqz p2, :cond_d

    goto :goto_f

    :cond_d
    const/16 v0, 0x8

    :goto_f
    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    if-eqz p2, :cond_17

    const/high16 p0, 0x42b40000    # 90.0f

    goto :goto_18

    :cond_17
    const/4 p0, 0x0

    :goto_18
    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setRotation(F)V

    return-void
.end method


# virtual methods
.method click(Landroid/view/View;Ljava/lang/Runnable;)V
    .registers 7

    .line 33
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-virtual {v1}, Landroid/app/Activity;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v1

    const v2, 0x101030e

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v0, v3}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 34
    iget v1, v0, Landroid/util/TypedValue;->resourceId:I

    if-eqz v1, :cond_1b

    iget v0, v0, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual {p1, v0}, Landroid/view/View;->setBackgroundResource(I)V

    .line 35
    :cond_1b
    invoke-virtual {p1, v3}, Landroid/view/View;->setFocusable(Z)V

    new-instance v0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda0;

    invoke-direct {v0, p2}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda0;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 36
    return-void
.end method

.method clock(I)Ljava/lang/String;
    .registers 4

    .line 76
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-int/lit8 v1, p1, 0x3c

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    rem-int/lit8 p1, p1, 0x3c

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    filled-new-array {v1, p1}, [Ljava/lang/Object;

    move-result-object p1

    const-string v1, "%02d:%02d"

    invoke-static {v0, v1, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method col()Landroid/widget/LinearLayout;
    .registers 3

    .line 27
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    iget v1, p0, Lapp/sensibo/morphe/key/Morphe;->bg:I

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundColor(I)V

    return-object v0
.end method

.method days(I)Ljava/lang/String;
    .registers 6

    .line 70
    const/16 v0, 0x7f

    if-ne p1, v0, :cond_7

    const-string p1, "Every day"

    return-object p1

    .line 71
    :cond_7
    if-nez p1, :cond_c

    const-string p1, "Once"

    return-object p1

    .line 72
    :cond_c
    new-instance v0, Ljava/util/StringJoiner;

    const-string v1, " "

    invoke-direct {v0, v1}, Ljava/util/StringJoiner;-><init>(Ljava/lang/CharSequence;)V

    .line 73
    const/4 v2, 0x0

    :goto_14
    const/4 v3, 0x7

    if-ge v2, v3, :cond_2a

    const/4 v3, 0x1

    shl-int/2addr v3, v2

    and-int/2addr v3, p1

    if-eqz v3, :cond_27

    const-string v3, "Mon Tue Wed Thu Fri Sat Sun"

    invoke-virtual {v3, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    aget-object v3, v3, v2

    invoke-virtual {v0, v3}, Ljava/util/StringJoiner;->add(Ljava/lang/CharSequence;)Ljava/util/StringJoiner;

    :cond_27
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    .line 74
    :cond_2a
    invoke-virtual {v0}, Ljava/util/StringJoiner;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method dialog()Landroid/app/AlertDialog$Builder;
    .registers 4

    .line 26
    new-instance v0, Landroid/app/AlertDialog$Builder;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    iget v2, p0, Lapp/sensibo/morphe/key/Morphe;->theme:I

    invoke-direct {v0, v1, v2}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;I)V

    return-object v0
.end method

.method divider(Landroid/widget/LinearLayout;)V
    .registers 5

    .line 31
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    iget v1, p0, Lapp/sensibo/morphe/key/Morphe;->line:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    const/4 v2, -0x1

    invoke-virtual {p1, v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;II)V

    return-void
.end method

.method dp(I)I
    .registers 3

    .line 25
    int-to-float p1, p1

    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    return p1
.end method

.method edit(Lorg/json/JSONObject;)V
    .registers 23

    .line 105
    move-object/from16 v1, p0

    move-object/from16 v7, p1

    iget-object v8, v1, Lapp/sensibo/morphe/key/Morphe;->inline:Lapp/sensibo/morphe/key/InlineReact;

    .line 106
    invoke-virtual {v1}, Lapp/sensibo/morphe/key/Morphe;->col()Landroid/widget/LinearLayout;

    move-result-object v6

    const/16 v0, 0x10

    invoke-virtual {v1, v0}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    const/16 v9, 0xa

    invoke-virtual {v1, v9}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    invoke-virtual {v1, v0}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v4

    const/16 v5, 0xc

    invoke-virtual {v1, v5}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v5

    invoke-virtual {v6, v2, v3, v4, v5}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 107
    const/4 v10, 0x0

    if-eqz v8, :cond_33

    const/16 v2, 0xe

    iget v3, v1, Lapp/sensibo/morphe/key/Morphe;->fg:I

    const-string v4, "Runs from this phone. Confirm room, time and days. Saves separately from AC changes."

    invoke-virtual {v1, v4, v2, v3, v10}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 108
    :cond_33
    new-instance v11, Landroid/widget/EditText;

    iget-object v2, v1, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v11, v2}, Landroid/widget/EditText;-><init>(Landroid/content/Context;)V

    const-string v2, "Name (optional)"

    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V

    iget v2, v1, Lapp/sensibo/morphe/key/Morphe;->fg:I

    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setTextColor(I)V

    const v2, -0x777778

    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setHintTextColor(I)V

    iget-object v2, v1, Lapp/sensibo/morphe/key/Morphe;->light:Landroid/graphics/Typeface;

    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v11}, Landroid/widget/EditText;->setSingleLine()V

    const/4 v12, 0x1

    new-array v2, v12, [Landroid/text/InputFilter;

    new-instance v3, Landroid/text/InputFilter$LengthFilter;

    const/16 v4, 0x1e

    invoke-direct {v3, v4}, Landroid/text/InputFilter$LengthFilter;-><init>(I)V

    aput-object v3, v2, v10

    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setFilters([Landroid/text/InputFilter;)V

    .line 109
    if-eqz v7, :cond_6c

    const-string v2, "name"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v11, v2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    :cond_6c
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 110
    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    .line 111
    if-eqz v7, :cond_8d

    const-string v2, "id"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-string v2, "room"

    invoke-virtual {v7, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 112
    :cond_8d
    filled-new-array {v10}, [I

    move-result-object v15

    .line 113
    if-nez v7, :cond_96

    const-string v2, "Loading rooms\u2026"

    goto :goto_af

    :cond_96
    invoke-virtual {v14, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "  \u203a"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_af
    iget v3, v1, Lapp/sensibo/morphe/key/Morphe;->teal:I

    invoke-virtual {v1, v2, v0, v3, v12}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v2

    const/16 v3, 0x32

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v6, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 114
    new-instance v3, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;

    invoke-direct {v3, v1, v14, v15, v2}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;-><init>(Lapp/sensibo/morphe/key/Morphe;Ljava/util/ArrayList;[ILandroid/widget/TextView;)V

    invoke-virtual {v1, v2, v3}, Lapp/sensibo/morphe/key/Morphe;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 118
    if-nez v7, :cond_d3

    if-nez v8, :cond_d0

    const/16 v3, 0x1c2

    goto :goto_d9

    :cond_d0
    iget v3, v8, Lapp/sensibo/morphe/key/InlineReact;->minute:I

    goto :goto_d9

    :cond_d3
    const-string v3, "minute"

    invoke-virtual {v7, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v3

    :goto_d9
    filled-new-array {v3}, [I

    move-result-object v3

    .line 119
    invoke-virtual {v1, v6}, Lapp/sensibo/morphe/key/Morphe;->divider(Landroid/widget/LinearLayout;)V

    .line 120
    aget v4, v3, v10

    if-gez v4, :cond_e7

    const-string v4, "Choose time  \u203a"

    goto :goto_100

    :cond_e7
    aget v4, v3, v10

    invoke-virtual {v1, v4}, Lapp/sensibo/morphe/key/Morphe;->clock(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Run at      "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_100
    iget v5, v1, Lapp/sensibo/morphe/key/Morphe;->fg:I

    const/16 v9, 0x11

    invoke-virtual {v1, v4, v9, v5, v10}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v4

    const/16 v5, 0x36

    invoke-virtual {v1, v5}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 121
    new-instance v5, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda5;

    invoke-direct {v5, v1, v3, v4}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda5;-><init>(Lapp/sensibo/morphe/key/Morphe;[ILandroid/widget/TextView;)V

    invoke-virtual {v1, v4, v5}, Lapp/sensibo/morphe/key/Morphe;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    .line 122
    invoke-virtual {v1, v6}, Lapp/sensibo/morphe/key/Morphe;->divider(Landroid/widget/LinearLayout;)V

    .line 123
    const-string v4, "Repeat on"

    iget v5, v1, Lapp/sensibo/morphe/key/Morphe;->fg:I

    invoke-virtual {v1, v4, v0, v5, v10}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v5

    const/16 v0, 0x2c

    invoke-virtual {v1, v0}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v0

    invoke-virtual {v5, v0}, Landroid/widget/TextView;->setMinHeight(I)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 124
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 125
    if-nez v7, :cond_14a

    if-nez v8, :cond_143

    move v4, v10

    goto :goto_150

    :cond_143
    iget v4, v8, Lapp/sensibo/morphe/key/InlineReact;->days:I

    invoke-static {v10, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    goto :goto_150

    :cond_14a
    const-string v4, "days"

    invoke-virtual {v7, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v4

    :goto_150
    filled-new-array {v4}, [I

    move-result-object v4

    .line 126
    nop

    :goto_155
    const/4 v9, 0x7

    if-ge v10, v9, :cond_1d3

    .line 127
    move-object v9, v3

    shl-int v3, v12, v10

    .line 128
    add-int/lit8 v12, v10, 0x1

    move-object/from16 v18, v0

    const-string v0, "MTWTFSS"

    invoke-virtual {v0, v10, v12}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const/16 v10, 0xd

    move-object/from16 v19, v2

    iget v2, v1, Lapp/sensibo/morphe/key/Morphe;->fg:I

    move/from16 v20, v3

    const/4 v3, 0x1

    invoke-virtual {v1, v0, v10, v2, v3}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object v0

    const/16 v10, 0x11

    invoke-virtual {v0, v10}, Landroid/widget/TextView;->setGravity(I)V

    .line 129
    invoke-static {v12}, Ljava/time/DayOfWeek;->of(I)Ljava/time/DayOfWeek;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/DayOfWeek;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 130
    move-object v2, v4

    move-object v4, v0

    new-instance v0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda6;

    move-object/from16 v10, v18

    move/from16 v3, v20

    invoke-direct/range {v0 .. v5}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda6;-><init>(Lapp/sensibo/morphe/key/Morphe;[IILandroid/widget/TextView;Landroid/widget/TextView;)V

    .line 136
    move-object/from16 v18, v5

    new-instance v5, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;

    invoke-direct {v5, v2, v3, v0}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;-><init>([IILjava/lang/Runnable;)V

    invoke-virtual {v4, v5}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 137
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v3, 0x22

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    const/high16 v5, 0x3f800000    # 1.0f

    move-object/from16 v20, v2

    const/4 v2, 0x0

    invoke-direct {v0, v2, v3, v5}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v5

    move-object/from16 v17, v9

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v9

    move-object/from16 v16, v11

    const/16 v3, 0xa

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v11

    invoke-virtual {v0, v5, v2, v9, v11}, Landroid/widget/LinearLayout$LayoutParams;->setMargins(IIII)V

    invoke-virtual {v10, v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 126
    move-object v0, v10

    move v10, v12

    move-object/from16 v11, v16

    move-object/from16 v3, v17

    move-object/from16 v5, v18

    move-object/from16 v2, v19

    move-object/from16 v4, v20

    const/16 v9, 0x11

    const/4 v12, 0x1

    goto :goto_155

    .line 139
    :cond_1d3
    move-object/from16 v19, v2

    move-object/from16 v17, v3

    move-object/from16 v20, v4

    move-object/from16 v16, v11

    const/4 v2, 0x0

    invoke-virtual {v1, v6}, Lapp/sensibo/morphe/key/Morphe;->divider(Landroid/widget/LinearLayout;)V

    .line 140
    new-instance v10, Landroid/widget/Switch;

    iget-object v0, v1, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v10, v0}, Landroid/widget/Switch;-><init>(Landroid/content/Context;)V

    iget-object v0, v1, Lapp/sensibo/morphe/key/Morphe;->light:Landroid/graphics/Typeface;

    invoke-virtual {v10, v0}, Landroid/widget/Switch;->setTypeface(Landroid/graphics/Typeface;)V

    const/high16 v0, 0x41800000    # 16.0f

    invoke-virtual {v10, v0}, Landroid/widget/Switch;->setTextSize(F)V

    iget v0, v1, Lapp/sensibo/morphe/key/Morphe;->fg:I

    invoke-virtual {v10, v0}, Landroid/widget/Switch;->setTextColor(I)V

    const/16 v0, 0x38

    invoke-virtual {v1, v0}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v0

    invoke-virtual {v10, v0}, Landroid/widget/Switch;->setMinHeight(I)V

    if-eqz v7, :cond_20b

    const-string v0, "on"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_209

    goto :goto_20b

    :cond_209
    move v3, v2

    goto :goto_20c

    :cond_20b
    :goto_20b
    const/4 v3, 0x1

    :goto_20c
    invoke-virtual {v10, v3}, Landroid/widget/Switch;->setChecked(Z)V

    .line 141
    invoke-virtual {v10}, Landroid/widget/Switch;->isChecked()Z

    move-result v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Climate React  "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v10, v0}, Landroid/widget/Switch;->setText(Ljava/lang/CharSequence;)V

    new-instance v0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda8;

    invoke-direct {v0, v10}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda8;-><init>(Landroid/widget/Switch;)V

    invoke-virtual {v10, v0}, Landroid/widget/Switch;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 142
    new-instance v5, Landroid/widget/CheckBox;

    iget-object v0, v1, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v5, v0}, Landroid/widget/CheckBox;-><init>(Landroid/content/Context;)V

    const-string v0, "Schedule enabled"

    invoke-virtual {v5, v0}, Landroid/widget/CheckBox;->setText(Ljava/lang/CharSequence;)V

    iget v0, v1, Lapp/sensibo/morphe/key/Morphe;->fg:I

    invoke-virtual {v5, v0}, Landroid/widget/CheckBox;->setTextColor(I)V

    iget-object v0, v1, Lapp/sensibo/morphe/key/Morphe;->light:Landroid/graphics/Typeface;

    invoke-virtual {v5, v0}, Landroid/widget/CheckBox;->setTypeface(Landroid/graphics/Typeface;)V

    if-nez v8, :cond_25a

    if-eqz v7, :cond_25a

    const-string v0, "active"

    invoke-virtual {v7, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_25b

    :cond_25a
    const/4 v2, 0x1

    :cond_25b
    invoke-virtual {v5, v2}, Landroid/widget/CheckBox;->setChecked(Z)V

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 143
    invoke-virtual {v1}, Lapp/sensibo/morphe/key/Morphe;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Schedule Climate React"

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    invoke-virtual {v1, v6}, Lapp/sensibo/morphe/key/Morphe;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v2, "Save"

    const/4 v3, 0x0

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda9;

    invoke-direct {v2, v1, v8}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda9;-><init>(Lapp/sensibo/morphe/key/Morphe;Lapp/sensibo/morphe/key/InlineReact;)V

    const-string v4, "Cancel"

    invoke-virtual {v0, v4, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 144
    if-eqz v7, :cond_28c

    const-string v2, "Delete"

    invoke-virtual {v0, v2, v3}, Landroid/app/AlertDialog$Builder;->setNeutralButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 145
    :cond_28c
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/AlertDialog;->show()V

    iput-object v2, v1, Lapp/sensibo/morphe/key/Morphe;->editor:Landroid/app/AlertDialog;

    invoke-static {v5, v2, v7}, Lapp/sensibo/morphe/key/SettingsBridge;->watchLegacySwitch(Landroid/widget/CheckBox;Landroid/app/AlertDialog;Lorg/json/JSONObject;)V

    .line 146
    if-eqz v7, :cond_2a2

    const/4 v0, -0x3

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v3, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda10;

    invoke-direct {v3, v1, v7, v2, v8}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda10;-><init>(Lapp/sensibo/morphe/key/Morphe;Lorg/json/JSONObject;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;)V

    invoke-virtual {v0, v3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 147
    :cond_2a2
    const/4 v0, -0x1

    invoke-virtual {v2, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    move-object v3, v0

    new-instance v0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda11;

    move-object v4, v13

    move-object v13, v3

    move-object v3, v4

    move-object v11, v2

    move-object v9, v7

    move-object v12, v8

    move-object v7, v14

    move-object v4, v15

    move-object/from16 v6, v16

    move-object/from16 v2, v17

    move-object/from16 v8, v20

    invoke-direct/range {v0 .. v12}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda11;-><init>(Lapp/sensibo/morphe/key/Morphe;[ILjava/util/ArrayList;[ILandroid/widget/CheckBox;Landroid/widget/EditText;Ljava/util/ArrayList;[ILorg/json/JSONObject;Landroid/widget/Switch;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;)V

    move-object v6, v4

    move-object v4, v7

    move-object v2, v11

    move-object v8, v12

    invoke-virtual {v13, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 162
    new-instance v9, Ljava/lang/Thread;

    new-instance v0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda12;

    move-object/from16 v1, p0

    move-object/from16 v7, p1

    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v8}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda12;-><init>(Lapp/sensibo/morphe/key/Morphe;Landroid/app/AlertDialog;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/TextView;[ILorg/json/JSONObject;Lapp/sensibo/morphe/key/InlineReact;)V

    const-string v1, "MorpheRooms"

    invoke-direct {v9, v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 186
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    .line 187
    return-void
.end method

.method error(Ljava/lang/String;)V
    .registers 4

    .line 79
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    const/4 v1, 0x1

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method font(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 5

    .line 24
    :try_start_0
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "flutter_assets/lib/assets/fonts/Montserrat-"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, ".ttf"

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_23} :catch_24

    return-object p1

    :catch_24
    move-exception p1

    sget-object p1, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    return-object p1
.end method

.method info(Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .registers 7

    .line 77
    iget v0, p0, Lapp/sensibo/morphe/key/Morphe;->fg:I

    const/4 v1, 0x0

    const/16 v2, 0xe

    invoke-virtual {p0, p2, v2, v0, v1}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    const/16 v0, 0x12

    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    const/16 v2, 0xc

    invoke-virtual {p0, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v0

    invoke-virtual {p0, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    invoke-virtual {p2, v1, v3, v0, v2}, Landroid/widget/TextView;->setPadding(IIII)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void
.end method

.method label(Ljava/lang/String;IIZ)Landroid/widget/TextView;
    .registers 7

    .line 29
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    if-eqz p4, :cond_f

    iget-object p1, p0, Lapp/sensibo/morphe/key/Morphe;->bold:Landroid/graphics/Typeface;

    goto :goto_11

    :cond_f
    iget-object p1, p0, Lapp/sensibo/morphe/key/Morphe;->light:Landroid/graphics/Typeface;

    :goto_11
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    int-to-float p1, p2

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTextSize(F)V

    invoke-virtual {v0, p3}, Landroid/widget/TextView;->setTextColor(I)V

    const/16 p1, 0x10

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setGravity(I)V

    return-object v0
.end method

.method synthetic lambda$edit$10$app-sensibo-morphe-key-Morphe([ILandroid/widget/TextView;Landroid/widget/TimePicker;II)V
    .registers 6

    .line 121
    mul-int/lit8 p4, p4, 0x3c

    add-int/2addr p4, p5

    const/4 p3, 0x0

    aput p4, p1, p3

    aget p1, p1, p3

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->clock(I)Ljava/lang/String;

    move-result-object p1

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "Run at      "

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method synthetic lambda$edit$11$app-sensibo-morphe-key-Morphe([ILandroid/widget/TextView;)V
    .registers 10

    .line 121
    new-instance v0, Landroid/app/TimePickerDialog;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    iget v2, p0, Lapp/sensibo/morphe/key/Morphe;->theme:I

    new-instance v3, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;

    invoke-direct {v3, p0, p1, p2}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;-><init>(Lapp/sensibo/morphe/key/Morphe;[ILandroid/widget/TextView;)V

    const/4 p2, 0x0

    aget v4, p1, p2

    div-int/lit8 v4, v4, 0x3c

    aget p1, p1, p2

    invoke-static {p2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    rem-int/lit8 v5, p1, 0x3c

    const/4 v6, 0x1

    invoke-direct/range {v0 .. v6}, Landroid/app/TimePickerDialog;-><init>(Landroid/content/Context;ILandroid/app/TimePickerDialog$OnTimeSetListener;IIZ)V

    invoke-virtual {v0}, Landroid/app/TimePickerDialog;->show()V

    return-void
.end method

.method synthetic lambda$edit$12$app-sensibo-morphe-key-Morphe([IILandroid/widget/TextView;Landroid/widget/TextView;)V
    .registers 8

    .line 131
    const/4 v0, 0x0

    aget v1, p1, v0

    and-int/2addr p2, v1

    const/4 v1, 0x1

    if-eqz p2, :cond_9

    move p2, v1

    goto :goto_a

    :cond_9
    move p2, v0

    :goto_a
    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setSelected(Z)V

    if-eqz p2, :cond_11

    const/4 v2, -0x1

    goto :goto_13

    :cond_11
    iget v2, p0, Lapp/sensibo/morphe/key/Morphe;->fg:I

    :goto_13
    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 132
    new-instance v2, Landroid/graphics/drawable/GradientDrawable;

    invoke-direct {v2}, Landroid/graphics/drawable/GradientDrawable;-><init>()V

    .line 133
    invoke-virtual {v2, v1}, Landroid/graphics/drawable/GradientDrawable;->setShape(I)V

    if-eqz p2, :cond_24

    const p2, -0x47d1ad

    goto :goto_25

    :cond_24
    move p2, v0

    :goto_25
    invoke-virtual {v2, p2}, Landroid/graphics/drawable/GradientDrawable;->setColor(I)V

    invoke-virtual {p3, v2}, Landroid/widget/TextView;->setBackground(Landroid/graphics/drawable/Drawable;)V

    .line 134
    aget p1, p1, v0

    if-nez p1, :cond_32

    const-string p1, "Run once \u00b7 next occurrence"

    goto :goto_34

    :cond_32
    const-string p1, "Repeat on"

    :goto_34
    invoke-virtual {p4, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 135
    return-void
.end method

.method synthetic lambda$edit$15$app-sensibo-morphe-key-Morphe(Lapp/sensibo/morphe/key/InlineReact;Landroid/content/DialogInterface;I)V
    .registers 4

    .line 143
    if-nez p1, :cond_5

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->schedules()V

    :cond_5
    return-void
.end method

.method synthetic lambda$edit$16$app-sensibo-morphe-key-Morphe(Lorg/json/JSONObject;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;Landroid/content/DialogInterface;I)V
    .registers 6

    .line 146
    iget-object p4, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    const-string p5, "key"

    invoke-virtual {p1, p5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p4, p1}, Lapp/sensibo/morphe/key/ReactAlarm;->remove(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {p2}, Landroid/app/AlertDialog;->dismiss()V

    if-eqz p3, :cond_16

    const-string p1, ""

    invoke-virtual {p3, p1}, Lapp/sensibo/morphe/key/InlineReact;->saved(Ljava/lang/String;)V

    goto :goto_19

    :cond_16
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->schedules()V

    :goto_19
    return-void
.end method

.method synthetic lambda$edit$17$app-sensibo-morphe-key-Morphe(Lorg/json/JSONObject;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;Landroid/view/View;)V
    .registers 6

    .line 146
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object p4

    const-string v0, "Delete this schedule?"

    invoke-virtual {p4, v0}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object p4

    new-instance v0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;

    invoke-direct {v0, p0, p1, p2, p3}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;-><init>(Lapp/sensibo/morphe/key/Morphe;Lorg/json/JSONObject;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;)V

    const-string p1, "Delete"

    invoke-virtual {p4, p1, v0}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    const-string p2, "Cancel"

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method synthetic lambda$edit$18$app-sensibo-morphe-key-Morphe([ILjava/util/ArrayList;[ILandroid/widget/CheckBox;Landroid/widget/EditText;Ljava/util/ArrayList;[ILorg/json/JSONObject;Landroid/widget/Switch;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;Landroid/view/View;)V
    .registers 25

    .line 148
    move-object/from16 v0, p8

    move-object/from16 v1, p11

    const-string v2, "active"

    const-string v3, "minute"

    const-string v4, "days"

    const-string v5, "id"

    const/4 v6, 0x0

    invoke-virtual/range {p4 .. p4}, Landroid/widget/CheckBox;->isChecked()Z
    move-result v7
    if-eqz v7, :check_time
    move-object/from16 v8, p4
    move-object/from16 v7, p10
    invoke-static {v8, v7, v0}, Lapp/sensibo/morphe/key/SettingsBridge;->requireLegacy(Landroid/widget/CheckBox;Landroid/app/AlertDialog;Lorg/json/JSONObject;)Z
    move-result v7
    if-nez v7, :check_time
    return-void
    :check_time
    aget v7, p1, v6

    if-gez v7, :cond_17

    const-string p1, "Choose a time first."

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    return-void

    .line 149
    :cond_17
    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_13c

    aget v7, p3, v6

    if-gez v7, :cond_23

    goto/16 :goto_13c

    .line 152
    :cond_23
    :try_start_3c
    new-instance v7, Lorg/json/JSONObject;

    invoke-direct {v7}, Lorg/json/JSONObject;-><init>()V

    const-string v8, "name"

    invoke-virtual/range {p5 .. p5}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v8, v9}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object v7

    aget v8, p3, v6

    invoke-virtual {p2, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    invoke-virtual {v7, v5, p2}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    const-string v7, "room"

    aget v8, p3, v6

    move-object/from16 v9, p6

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    invoke-virtual {p2, v7, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    aget v7, p7, v6

    invoke-virtual {p2, v4, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2

    aget v7, p1, v6

    invoke-virtual {p2, v3, v7}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    move-result-object p2
    :try_end_77
    .catch Ljava/lang/Exception; {:try_start_3c .. :try_end_77} :catch_135

    const-string v7, "key"

    if-nez v0, :cond_84

    :try_start_7b
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_88

    :cond_84
    invoke-virtual {v0, v7}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_88
    invoke-virtual {p2, v7, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    move-result-object p2

    invoke-virtual/range {p4 .. p4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v0

    invoke-virtual {p2, v2, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    const-string v0, "on"

    invoke-virtual/range {p9 .. p9}, Landroid/widget/Switch;->isChecked()Z

    move-result v8

    invoke-virtual {p2, v0, v8}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    move-result-object p2

    .line 153
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/sensibo/morphe/key/ReactAlarm;->list(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a8
    :goto_a8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    const/4 v9, 0x1

    if-eqz v8, :cond_11f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lorg/json/JSONObject;

    .line 154
    invoke-virtual/range {p4 .. p4}, Landroid/widget/CheckBox;->isChecked()Z

    move-result v10

    if-eqz v10, :cond_a8

    invoke-virtual {v8, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_a8

    invoke-virtual {v8, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_a8

    invoke-virtual {v8, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {p2, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a8

    aget v10, p1, v6

    invoke-virtual {v8, v3}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v11

    if-eq v10, v11, :cond_e6

    goto :goto_a8

    .line 155
    :cond_e6
    invoke-virtual {v8, v4}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    .line 156
    aget v10, p1, v6

    invoke-static {}, Ljava/time/ZonedDateTime;->now()Ljava/time/ZonedDateTime;

    move-result-object v11

    invoke-static {v10, v6, v11}, Lapp/sensibo/morphe/key/ReactAlarm;->next(IILjava/time/ZonedDateTime;)J

    move-result-wide v10

    invoke-static {v10, v11}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v10

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/ZonedDateTime;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v10

    invoke-virtual {v10}, Ljava/time/DayOfWeek;->getValue()I

    move-result v10

    sub-int/2addr v10, v9

    shl-int/2addr v9, v10

    .line 157
    aget v10, p7, v6

    if-nez v10, :cond_110

    move v10, v9

    goto :goto_112

    :cond_110
    aget v10, p7, v6

    :goto_112
    if-nez v8, :cond_115

    move v8, v9

    :cond_115
    and-int/2addr v8, v10

    if-eqz v8, :cond_11e

    const-string p1, "A schedule already exists for this room and time."

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    return-void

    .line 158
    :cond_11e
    goto :goto_a8

    .line 159
    :cond_11f
    iget-object p1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-static {p1, p2, v9}, Lapp/sensibo/morphe/key/ReactAlarm;->arm(Landroid/content/Context;Lorg/json/JSONObject;Z)V

    invoke-virtual/range {p10 .. p10}, Landroid/app/AlertDialog;->dismiss()V

    if-eqz v1, :cond_131

    invoke-virtual {p2, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Lapp/sensibo/morphe/key/InlineReact;->saved(Ljava/lang/String;)V

    goto :goto_134

    :cond_131
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->schedules()V
    :try_end_134
    .catch Ljava/lang/Exception; {:try_start_7b .. :try_end_134} :catch_135

    .line 160
    :goto_134
    goto :goto_13b

    :catch_135
    move-exception v0

    const-string p1, "Could not save schedule."

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    .line 161
    :goto_13b
    return-void

    .line 149
    :cond_13c
    :goto_13c
    const-string p1, "Choose a room first."

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$edit$20$app-sensibo-morphe-key-Morphe(Landroid/app/AlertDialog;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/TextView;[ILorg/json/JSONObject;Lapp/sensibo/morphe/key/InlineReact;)V
    .registers 19

    .line 163
    const-string v0, ""

    const-string v1, "result"

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4}, Ljava/util/LinkedHashMap;-><init>()V

    .line 165
    :try_start_9
    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    const-string v3, "/users/me/pods?fields=id,room"

    const/4 v5, 0x0

    invoke-static {v2, v3, v5}, Lapp/sensibo/morphe/key/ReactAlarm;->api(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;

    move-result-object v2

    .line 166
    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 167
    if-nez v3, :cond_28

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v5

    if-eqz v5, :cond_28

    invoke-virtual {v2, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    const-string v2, "pods"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v3

    .line 168
    :cond_28
    if-eqz v3, :cond_62

    const/4 v1, 0x0

    :goto_2b
    invoke-virtual {v3}, Lorg/json/JSONArray;->length()I

    move-result v2

    if-ge v1, v2, :cond_62

    .line 169
    invoke-virtual {v3, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v2

    const-string v5, "id"

    invoke-virtual {v2, v5, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 170
    invoke-static {v5}, Lapp/sensibo/morphe/key/PowerBridge;->valid(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_42

    goto :goto_5f

    .line 171
    :cond_42
    const-string v6, "room"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    .line 172
    if-nez v2, :cond_4c

    move-object v2, v0

    goto :goto_52

    :cond_4c
    const-string v6, "name"

    invoke-virtual {v2, v6, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 173
    :goto_52
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_5c

    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->tag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_5c
    invoke-virtual {v4, v5, v2}, Ljava/util/LinkedHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_5f} :catch_63

    .line 168
    :goto_5f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2b

    .line 175
    :cond_62
    goto :goto_7e

    :catch_63
    move-exception v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->error(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Room lookup failed "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 176
    :goto_7e
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    new-instance v2, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda18;

    move-object v3, p1

    move-object v5, p2

    move-object v6, p3

    move-object v7, p4

    move-object/from16 v8, p5

    move-object/from16 v9, p6

    move-object/from16 v10, p7

    invoke-direct/range {v2 .. v10}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda18;-><init>(Landroid/app/AlertDialog;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;Ljava/util/ArrayList;Landroid/widget/TextView;[ILorg/json/JSONObject;Lapp/sensibo/morphe/key/InlineReact;)V

    invoke-virtual {v0, v2}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 186
    return-void
.end method

.method synthetic lambda$edit$9$app-sensibo-morphe-key-Morphe(Ljava/util/ArrayList;[ILandroid/widget/TextView;)V
    .registers 7

    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;
    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->editor:Landroid/app/AlertDialog;
    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/ApiKeyRequirement;->require(Landroid/content/Context;Landroid/app/AlertDialog;)Z
    move-result v0
    if-nez v0, :check_rooms
    return-void
    :check_rooms
    .line 115
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_c

    const-string p1, "No rooms loaded. Check the API key and network."

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    return-void

    .line 116
    :cond_c
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const-string v1, "Room"

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/CharSequence;

    new-instance v2, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda21;

    invoke-direct {v2, p2, p3, p1}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda21;-><init>([ILandroid/widget/TextView;Ljava/util/ArrayList;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 117
    return-void
.end method

.method synthetic lambda$schedules$5$app-sensibo-morphe-key-Morphe(Landroid/app/AlertDialog;)V
    .registers 8

    .line 86
    :try_start_0
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.REQUEST_SCHEDULE_EXACT_ALARM"

    iget-object v3, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-virtual {v3}, Landroid/app/Activity;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "package:"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2c} :catch_2d

    goto :goto_33

    :catch_2d
    move-exception p1

    const-string p1, "Open Alarms & reminders in Android settings."

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->error(Ljava/lang/String;)V

    :goto_33
    return-void
.end method

.method synthetic lambda$schedules$6$app-sensibo-morphe-key-Morphe(Landroid/app/AlertDialog;Lorg/json/JSONObject;)V
    .registers 3

    .line 96
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    invoke-virtual {p0, p2}, Lapp/sensibo/morphe/key/Morphe;->edit(Lorg/json/JSONObject;)V

    return-void
.end method

.method synthetic lambda$schedules$7$app-sensibo-morphe-key-Morphe(Landroid/app/AlertDialog;Landroid/view/View;)V
    .registers 4

    .line 99
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;
    invoke-static {v0, p1}, Lapp/sensibo/morphe/key/ApiKeyRequirement;->require(Landroid/content/Context;Landroid/app/AlertDialog;)Z
    move-result p2
    if-nez p2, :cond_13
    return-void

    :cond_13
    invoke-virtual {p1}, Landroid/app/AlertDialog;->dismiss()V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/Morphe;->edit(Lorg/json/JSONObject;)V

    .line 101
    return-void
.end method

.method synthetic lambda$section$2$app-sensibo-morphe-key-Morphe()V
    .registers 2

    .line 62
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-static {v0}, Lapp/sensibo/morphe/key/SettingsBridge;->showDialog(Landroid/app/Activity;)V

    return-void
.end method

.method synthetic lambda$section$3$app-sensibo-morphe-key-Morphe()V
    .registers 3

    .line 62
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/LogView;->show(Landroid/app/Activity;Landroid/app/AlertDialog$Builder;)V

    return-void
.end method

.method row(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;
    .registers 9

    .line 38
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 v1, 0x10

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    const/16 v2, 0x38

    invoke-virtual {p0, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setMinimumHeight(I)V

    const/16 v2, 0x12

    invoke-virtual {p0, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    const/4 v4, 0x6

    invoke-virtual {p0, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v5

    invoke-virtual {p0, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    invoke-virtual {p0, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v4

    invoke-virtual {v0, v3, v5, v2, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 39
    iget v2, p0, Lapp/sensibo/morphe/key/Morphe;->fg:I

    const/4 v3, 0x0

    invoke-virtual {p0, p1, v1, v2, v3}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v1, v3, v2, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(IIF)V

    invoke-virtual {v0, p1, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 40
    const/16 p1, 0x19

    iget v1, p0, Lapp/sensibo/morphe/key/Morphe;->teal:I

    const-string v2, "\u203a"

    invoke-virtual {p0, v2, p1, v1, v3}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0, p2}, Lapp/sensibo/morphe/key/Morphe;->click(Landroid/view/View;Ljava/lang/Runnable;)V

    return-object v0
.end method

.method schedules()V
    .registers 13

    .line 81
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 82
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->dialog()Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Schedule Climate React"

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/Morphe;->scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Close"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    const-string v2, "Add"

    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v1

    .line 83
    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Runs from this phone in "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, ". Internet required. Independent of AC power sync."

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v0, v2}, Lapp/sensibo/morphe/key/Morphe;->info(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 84
    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    const-class v3, Landroid/app/AlarmManager;

    invoke-virtual {v2, v3}, Landroid/app/Activity;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlarmManager;

    invoke-virtual {v2}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v2

    if-nez v2, :cond_6e

    .line 85
    const-string v2, "Timing may be delayed. Allow exact alarms for precise timing."

    invoke-virtual {p0, v0, v2}, Lapp/sensibo/morphe/key/Morphe;->info(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 86
    new-instance v2, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v1}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda1;-><init>(Lapp/sensibo/morphe/key/Morphe;Landroid/app/AlertDialog;)V

    const-string v3, "Alarms & reminders"

    invoke-virtual {p0, v3, v2}, Lapp/sensibo/morphe/key/Morphe;->row(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 88
    :cond_6e
    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-static {v2}, Lapp/sensibo/morphe/key/ReactAlarm;->list(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v2

    .line 89
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_7f

    const-string v3, "Add an On or Off time for a room. Use two schedules for a time window."

    invoke-virtual {p0, v0, v3}, Lapp/sensibo/morphe/key/Morphe;->info(Landroid/widget/LinearLayout;Ljava/lang/String;)V

    .line 90
    :cond_7f
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_83
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_149

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lorg/json/JSONObject;

    .line 91
    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/Morphe;->divider(Landroid/widget/LinearLayout;)V

    .line 92
    const-string v4, "name"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 93
    const-string v5, "days"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {p0, v6}, Lapp/sensibo/morphe/key/Morphe;->days(I)Ljava/lang/String;

    move-result-object v6

    .line 94
    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v5

    const-string v7, "active"

    if-nez v5, :cond_ca

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ca

    const-string v5, "due"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v5

    invoke-static {v5, v6}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object v5

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v5

    invoke-virtual {v5}, Ljava/time/LocalDate;->toString()Ljava/lang/String;

    move-result-object v6

    .line 95
    :cond_ca
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    const-string v8, ""

    const-string v9, " \u00b7 "

    if-eqz v5, :cond_d6

    move-object v4, v8

    goto :goto_e7

    :cond_d6
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_e7
    const-string v5, "room"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v10, "minute"

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {p0, v10}, Lapp/sensibo/morphe/key/Morphe;->clock(I)Ljava/lang/String;

    move-result-object v10

    const-string v11, "on"

    invoke-virtual {v3, v11}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v11

    invoke-static {v11}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v3, v7}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_108

    goto :goto_10a

    :cond_108
    const-string v8, " \u00b7 Disabled"

    :goto_10a
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "\n"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "   "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 96
    new-instance v5, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0, v1, v3}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;-><init>(Lapp/sensibo/morphe/key/Morphe;Landroid/app/AlertDialog;Lorg/json/JSONObject;)V

    invoke-virtual {p0, v4, v5}, Lapp/sensibo/morphe/key/Morphe;->row(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 97
    goto/16 :goto_83

    .line 98
    :cond_149
    invoke-virtual {v1}, Landroid/app/AlertDialog;->show()V

    const/4 v0, -0x1

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object v0

    new-instance v2, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda3;

    invoke-direct {v2, p0, v1}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda3;-><init>(Lapp/sensibo/morphe/key/Morphe;Landroid/app/AlertDialog;)V

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    return-void
.end method

.method scroll(Landroid/widget/LinearLayout;)Landroid/widget/ScrollView;
    .registers 4

    .line 78
    new-instance v0, Landroid/widget/ScrollView;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v0, v1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, p1}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method section()Landroid/widget/LinearLayout;
    .registers 11

    .line 43
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->col()Landroid/widget/LinearLayout;

    move-result-object v0

    .line 44
    new-instance v1, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda13;

    invoke-direct {v1}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda13;-><init>()V

    const-string v2, "Morphe"

    invoke-virtual {p0, v2, v1}, Lapp/sensibo/morphe/key/Morphe;->row(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v1

    .line 45
    new-instance v2, Lapp/sensibo/morphe/key/Morphe$1;

    iget-object v3, p0, Lapp/sensibo/morphe/key/Morphe;->a:Landroid/app/Activity;

    invoke-direct {v2, p0, v3}, Lapp/sensibo/morphe/key/Morphe$1;-><init>(Lapp/sensibo/morphe/key/Morphe;Landroid/content/Context;)V

    .line 58
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x1b

    invoke-virtual {p0, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v5

    invoke-virtual {p0, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v4

    invoke-direct {v3, v5, v4}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v4, 0x10

    invoke-virtual {p0, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v4

    iput v4, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 59
    const/4 v4, 0x0

    invoke-virtual {v1, v2, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 60
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe;->col()Landroid/widget/LinearLayout;

    move-result-object v2

    const/16 v3, 0x2b

    invoke-virtual {p0, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v3

    invoke-virtual {v2, v3, v4, v4, v4}, Landroid/widget/LinearLayout;->setPadding(IIII)V

    .line 61
    const-string v3, "Phone schedules"

    const-string v5, "Power sync log"

    const-string v6, "Sensibo API key"

    filled-new-array {v6, v3, v5}, [Ljava/lang/String;

    move-result-object v3

    .line 62
    const/4 v5, 0x3

    new-array v6, v5, [Ljava/lang/Runnable;

    new-instance v7, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda14;

    invoke-direct {v7, p0}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda14;-><init>(Lapp/sensibo/morphe/key/Morphe;)V

    aput-object v7, v6, v4

    new-instance v7, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda15;

    invoke-direct {v7, p0}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda15;-><init>(Lapp/sensibo/morphe/key/Morphe;)V

    const/4 v8, 0x1

    aput-object v7, v6, v8

    new-instance v7, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda16;

    invoke-direct {v7, p0}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda16;-><init>(Lapp/sensibo/morphe/key/Morphe;)V

    const/4 v8, 0x2

    aput-object v7, v6, v8

    .line 63
    nop

    :goto_66
    if-ge v4, v5, :cond_79

    invoke-virtual {p0, v2}, Lapp/sensibo/morphe/key/Morphe;->divider(Landroid/widget/LinearLayout;)V

    aget-object v7, v3, v4

    aget-object v9, v6, v4

    invoke-virtual {p0, v7, v9}, Lapp/sensibo/morphe/key/Morphe;->row(Ljava/lang/String;Ljava/lang/Runnable;)Landroid/widget/LinearLayout;

    move-result-object v7

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_66

    .line 64
    :cond_79
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/Morphe;->divider(Landroid/widget/LinearLayout;)V

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 65
    invoke-virtual {v1, v8}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    .line 66
    new-instance v4, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda17;

    invoke-direct {v4, v2, v3}, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda17;-><init>(Landroid/widget/LinearLayout;Landroid/widget/TextView;)V

    invoke-virtual {v1, v4}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 67
    return-object v0
.end method
