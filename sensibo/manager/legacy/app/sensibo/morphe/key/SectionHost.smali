.class final Lapp/sensibo/morphe/key/SectionHost;
.super Landroid/widget/LinearLayout;
.source "SectionHost.java"


# instance fields
.field final bar:Landroid/widget/FrameLayout;

.field final flutter:Landroid/view/View;

.field full:I

.field hidden:I

.field final initial:I

.field final m:Lapp/sensibo/morphe/key/Morphe;

.field final section:Landroid/widget/LinearLayout;

.field final slop:I

.field startX:F

.field startY:F

.field top:I

.field tracking:Z


# direct methods
.method constructor <init>(Landroid/app/Activity;Landroid/view/View;Lapp/sensibo/morphe/key/Morphe;)V
    .registers 9

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lapp/sensibo/morphe/key/SectionHost;->flutter:Landroid/view/View;

    iput-object p3, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    .line 20
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p2

    check-cast p2, Landroid/widget/FrameLayout$LayoutParams;

    iget p2, p2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput p2, p0, Lapp/sensibo/morphe/key/SectionHost;->initial:I

    .line 21
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p2

    iput p2, p0, Lapp/sensibo/morphe/key/SectionHost;->slop:I

    .line 22
    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Lapp/sensibo/morphe/key/SectionHost;->setOrientation(I)V

    .line 23
    iget-object p3, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    iget p3, p3, Lapp/sensibo/morphe/key/Morphe;->bg:I

    invoke-virtual {p0, p3}, Lapp/sensibo/morphe/key/SectionHost;->setBackgroundColor(I)V

    .line 24
    new-instance p3, Landroid/widget/FrameLayout;

    invoke-direct {p3, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    iput-object p3, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    .line 25
    iget-object p3, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    iget-object v0, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    iget v0, v0, Lapp/sensibo/morphe/key/Morphe;->bg:I

    const v1, -0x50506

    if-ne v0, v1, :cond_3c

    const v0, -0xdf405d

    goto :goto_3f

    :cond_3c
    const v0, -0xe3cacd

    :goto_3f
    invoke-virtual {p3, v0}, Landroid/widget/FrameLayout;->setBackgroundColor(I)V

    .line 26
    iget-object p3, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    const-string v0, "Settings"

    const/16 v1, 0x14

    const/4 v2, -0x1

    invoke-virtual {p3, v0, v1, v2, p2}, Lapp/sensibo/morphe/key/Morphe;->label(Ljava/lang/String;IIZ)Landroid/widget/TextView;

    move-result-object p2

    .line 27
    const/16 p3, 0x11

    invoke-virtual {p2, p3}, Landroid/widget/TextView;->setGravity(I)V

    .line 28
    iget-object p3, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v1, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    const/16 v3, 0x38

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    const/16 v4, 0x50

    invoke-direct {v0, v2, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p3, p2, v0}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 29
    new-instance p2, Lapp/sensibo/morphe/key/SectionHost$1;

    invoke-direct {p2, p0, p1}, Lapp/sensibo/morphe/key/SectionHost$1;-><init>(Lapp/sensibo/morphe/key/SectionHost;Landroid/content/Context;)V

    .line 36
    const-string p3, "Back"

    invoke-virtual {p2, p3}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    new-instance p3, Lapp/sensibo/morphe/key/SectionHost$$ExternalSyntheticLambda0;

    invoke-direct {p3, p1}, Lapp/sensibo/morphe/key/SectionHost$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 37
    iget-object p1, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    new-instance p3, Landroid/widget/FrameLayout$LayoutParams;

    iget-object v0, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {v0, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v0

    iget-object v1, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    const v4, 0x800053

    invoke-direct {p3, v0, v1, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p1, p2, p3}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 38
    iget-object p1, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    iget-object p2, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {p2, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result p2

    invoke-virtual {p0, p1, v2, p2}, Lapp/sensibo/morphe/key/SectionHost;->addView(Landroid/view/View;II)V

    .line 39
    iget-object p1, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {p1}, Lapp/sensibo/morphe/key/Morphe;->section()Landroid/widget/LinearLayout;

    move-result-object p1

    iput-object p1, p0, Lapp/sensibo/morphe/key/SectionHost;->section:Landroid/widget/LinearLayout;

    iget-object p1, p0, Lapp/sensibo/morphe/key/SectionHost;->section:Landroid/widget/LinearLayout;

    const/4 p2, -0x2

    invoke-virtual {p0, p1, v2, p2}, Lapp/sensibo/morphe/key/SectionHost;->addView(Landroid/view/View;II)V

    .line 40
    iget-object p1, p0, Lapp/sensibo/morphe/key/SectionHost;->section:Landroid/widget/LinearLayout;

    new-instance p2, Lapp/sensibo/morphe/key/SectionHost$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lapp/sensibo/morphe/key/SectionHost$$ExternalSyntheticLambda1;-><init>(Lapp/sensibo/morphe/key/SectionHost;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->addOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    .line 43
    new-instance p1, Lapp/sensibo/morphe/key/SectionHost$$ExternalSyntheticLambda2;

    invoke-direct {p1, p0}, Lapp/sensibo/morphe/key/SectionHost$$ExternalSyntheticLambda2;-><init>(Lapp/sensibo/morphe/key/SectionHost;)V

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/SectionHost;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V

    .line 49
    return-void
.end method

.method static synthetic lambda$new$0(Landroid/app/Activity;Landroid/view/View;)V
    .registers 2

    .line 36
    invoke-virtual {p0}, Landroid/app/Activity;->onBackPressed()V

    return-void
.end method


# virtual methods
.method apply()V
    .registers 6

    .line 51
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    .line 52
    :cond_7
    iget-object v0, p0, Lapp/sensibo/morphe/key/SectionHost;->flutter:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    .line 53
    iget v1, p0, Lapp/sensibo/morphe/key/SectionHost;->full:I

    iget v2, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    sub-int/2addr v1, v2

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 54
    iget v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget v4, p0, Lapp/sensibo/morphe/key/SectionHost;->initial:I

    add-int/2addr v4, v1

    if-eq v3, v4, :cond_2a

    iget v3, p0, Lapp/sensibo/morphe/key/SectionHost;->initial:I

    add-int/2addr v3, v1

    iput v3, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lapp/sensibo/morphe/key/SectionHost;->flutter:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 55
    :cond_2a
    iget v0, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    neg-int v0, v0

    int-to-float v0, v0

    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/SectionHost;->setTranslationY(F)V

    .line 56
    iget v0, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    iget v1, p0, Lapp/sensibo/morphe/key/SectionHost;->full:I

    if-ne v0, v1, :cond_40

    iget v0, p0, Lapp/sensibo/morphe/key/SectionHost;->full:I

    if-lez v0, :cond_40

    const/4 v0, 0x4

    invoke-virtual {p0, v0}, Lapp/sensibo/morphe/key/SectionHost;->setVisibility(I)V

    goto :goto_43

    :cond_40
    invoke-virtual {p0, v2}, Lapp/sensibo/morphe/key/SectionHost;->setVisibility(I)V

    .line 57
    :goto_43
    iget-object v0, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    iget v1, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setTranslationY(F)V

    iget-object v0, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    iget-object v1, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setElevation(F)V

    .line 58
    return-void
.end method

.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 3

    .line 75
    invoke-super {p0, p1}, Landroid/widget/LinearLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    invoke-virtual {p0, p1}, Lapp/sensibo/morphe/key/SectionHost;->gesture(Landroid/view/MotionEvent;)V

    return v0
.end method

.method gesture(Landroid/view/MotionEvent;)V
    .registers 7

    .line 64
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_15

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lapp/sensibo/morphe/key/SectionHost;->startX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iput v0, p0, Lapp/sensibo/morphe/key/SectionHost;->startY:F

    iput-boolean v1, p0, Lapp/sensibo/morphe/key/SectionHost;->tracking:Z

    .line 65
    :cond_15
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x3

    const/4 v3, 0x0

    if-eq v0, v2, :cond_24

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x5

    if-ne v0, v2, :cond_26

    :cond_24
    iput-boolean v3, p0, Lapp/sensibo/morphe/key/SectionHost;->tracking:Z

    .line 66
    :cond_26
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v1, :cond_83

    iget-boolean v0, p0, Lapp/sensibo/morphe/key/SectionHost;->tracking:Z

    if-eqz v0, :cond_83

    .line 67
    iput-boolean v3, p0, Lapp/sensibo/morphe/key/SectionHost;->tracking:Z

    .line 68
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v1, p0, Lapp/sensibo/morphe/key/SectionHost;->startY:F

    sub-float/2addr v0, v1

    .line 69
    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget-object v2, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    const/16 v4, 0x1a

    invoke-virtual {v2, v4}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    iget v4, p0, Lapp/sensibo/morphe/key/SectionHost;->slop:I

    mul-int/lit8 v4, v4, 0x2

    invoke-static {v2, v4}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    cmpl-float v1, v1, v2

    if-lez v1, :cond_83

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result p1

    iget v2, p0, Lapp/sensibo/morphe/key/SectionHost;->startX:F

    sub-float/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpl-float p1, v1, p1

    if-lez p1, :cond_83

    .line 70
    const/4 p1, 0x0

    cmpg-float v1, v0, p1

    if-gez v1, :cond_76

    iget v1, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    if-nez v1, :cond_76

    iget p1, p0, Lapp/sensibo/morphe/key/SectionHost;->full:I

    iput p1, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost;->apply()V

    goto :goto_83

    .line 71
    :cond_76
    cmpl-float p1, v0, p1

    if-lez p1, :cond_83

    iget p1, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    if-eqz p1, :cond_83

    iput v3, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost;->apply()V

    .line 74
    :cond_83
    :goto_83
    return-void
.end method

.method synthetic lambda$new$1$app-sensibo-morphe-key-SectionHost(Landroid/view/View;IIIIIIII)V
    .registers 10

    .line 41
    sub-int/2addr p5, p3

    iget p1, p0, Lapp/sensibo/morphe/key/SectionHost;->full:I

    if-eq p5, p1, :cond_d

    iput p5, p0, Lapp/sensibo/morphe/key/SectionHost;->full:I

    const/4 p1, 0x0

    iput p1, p0, Lapp/sensibo/morphe/key/SectionHost;->hidden:I

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost;->apply()V

    .line 42
    :cond_d
    return-void
.end method

.method synthetic lambda$new$2$app-sensibo-morphe-key-SectionHost(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 7

    .line 44
    invoke-static {}, Landroid/view/WindowInsets$Type;->statusBars()I

    move-result p1

    invoke-static {}, Landroid/view/WindowInsets$Type;->displayCutout()I

    move-result v0

    or-int/2addr p1, v0

    invoke-virtual {p2, p1}, Landroid/view/WindowInsets;->getInsets(I)Landroid/graphics/Insets;

    move-result-object p1

    iget p1, p1, Landroid/graphics/Insets;->top:I

    iput p1, p0, Lapp/sensibo/morphe/key/SectionHost;->top:I

    .line 45
    iget-object p1, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    .line 46
    iget v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget v1, p0, Lapp/sensibo/morphe/key/SectionHost;->top:I

    iget-object v2, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    const/16 v3, 0x38

    invoke-virtual {v2, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v2

    add-int/2addr v1, v2

    if-eq v0, v1, :cond_36

    iget v0, p0, Lapp/sensibo/morphe/key/SectionHost;->top:I

    iget-object v1, p0, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    invoke-virtual {v1, v3}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    add-int/2addr v0, v1

    iput v0, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    iget-object v0, p0, Lapp/sensibo/morphe/key/SectionHost;->bar:Landroid/widget/FrameLayout;

    invoke-virtual {v0, p1}, Landroid/widget/FrameLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 47
    :cond_36
    return-object p2
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    .line 76
    const/4 p1, 0x1

    return p1
.end method

.method release()V
    .registers 3

    .line 60
    iget-object v0, p0, Lapp/sensibo/morphe/key/SectionHost;->flutter:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout$LayoutParams;

    iget v1, p0, Lapp/sensibo/morphe/key/SectionHost;->initial:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iget-object v1, p0, Lapp/sensibo/morphe/key/SectionHost;->flutter:Landroid/view/View;

    invoke-virtual {v1, v0}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 61
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_22

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0, p0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    .line 62
    :cond_22
    return-void
.end method
