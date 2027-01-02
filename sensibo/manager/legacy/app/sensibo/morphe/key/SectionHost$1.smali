.class Lapp/sensibo/morphe/key/SectionHost$1;
.super Landroid/view/View;
.source "SectionHost.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/sensibo/morphe/key/SectionHost;-><init>(Landroid/app/Activity;Landroid/view/View;Lapp/sensibo/morphe/key/Morphe;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/sensibo/morphe/key/SectionHost;


# direct methods
.method constructor <init>(Lapp/sensibo/morphe/key/SectionHost;Landroid/content/Context;)V
    .registers 3
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0
        }
        names = {
            null,
            null
        }
    .end annotation

    .line 29
    iput-object p1, p0, Lapp/sensibo/morphe/key/SectionHost$1;->this$0:Lapp/sensibo/morphe/key/SectionHost;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 31
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const/4 v1, -0x1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    iget-object v1, p0, Lapp/sensibo/morphe/key/SectionHost$1;->this$0:Lapp/sensibo/morphe/key/SectionHost;

    iget-object v1, v1, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    const/4 v2, 0x2

    invoke-virtual {v1, v2}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 32
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost$1;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/SectionHost$1;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    iget-object v4, p0, Lapp/sensibo/morphe/key/SectionHost$1;->this$0:Lapp/sensibo/morphe/key/SectionHost;

    iget-object v4, v4, Lapp/sensibo/morphe/key/SectionHost;->m:Lapp/sensibo/morphe/key/Morphe;

    const/16 v5, 0x8

    invoke-virtual {v4, v5}, Lapp/sensibo/morphe/key/Morphe;->dp(I)I

    move-result v4

    int-to-float v4, v4

    .line 33
    new-instance v5, Landroid/graphics/Path;

    invoke-direct {v5}, Landroid/graphics/Path;-><init>()V

    div-float v2, v4, v2

    add-float v6, v1, v2

    sub-float v7, v3, v4

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    sub-float/2addr v1, v2

    invoke-virtual {v5, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    add-float/2addr v3, v4

    invoke-virtual {v5, v6, v3}, Landroid/graphics/Path;->lineTo(FF)V

    invoke-virtual {p1, v5, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 34
    return-void
.end method
