.class Lapp/sensibo/morphe/key/InlineReact$Node;
.super Ljava/lang/Object;
.source "InlineReact.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/sensibo/morphe/key/InlineReact;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x8
    name = "Node"
.end annotation


# instance fields
.field check:Z

.field marked:Z

.field r:Landroid/graphics/Rect;

.field s:Ljava/lang/String;


# direct methods
.method constructor <init>(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 3

    .line 76
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 75
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    .line 77
    iget-object v0, p0, Lapp/sensibo/morphe/key/InlineReact$Node;->r:Landroid/graphics/Rect;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->getBoundsInScreen(Landroid/graphics/Rect;)V

    .line 78
    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    if-nez v0, :cond_19

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    .line 79
    :cond_19
    if-nez v0, :cond_1e

    const-string v0, ""

    goto :goto_26

    :cond_1e
    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    :goto_26
    iput-object v0, p0, Lapp/sensibo/morphe/key/InlineReact$Node;->s:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isCheckable()Z

    move-result v0

    iput-boolean v0, p0, Lapp/sensibo/morphe/key/InlineReact$Node;->check:Z

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isChecked()Z

    move-result v0

    if-nez v0, :cond_3d

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityNodeInfo;->isSelected()Z

    move-result p1

    if-eqz p1, :cond_3b

    goto :goto_3d

    :cond_3b
    const/4 p1, 0x0

    goto :goto_3e

    :cond_3d
    :goto_3d
    const/4 p1, 0x1

    :goto_3e
    iput-boolean p1, p0, Lapp/sensibo/morphe/key/InlineReact$Node;->marked:Z

    .line 80
    return-void
.end method
