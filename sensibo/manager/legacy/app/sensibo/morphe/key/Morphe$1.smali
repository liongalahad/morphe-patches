.class Lapp/sensibo/morphe/key/Morphe$1;
.super Landroid/view/View;
.source "Morphe.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/sensibo/morphe/key/Morphe;->section()Landroid/widget/LinearLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/sensibo/morphe/key/Morphe;


# direct methods
.method constructor <init>(Lapp/sensibo/morphe/key/Morphe;Landroid/content/Context;)V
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

    .line 45
    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe$1;->this$0:Lapp/sensibo/morphe/key/Morphe;

    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 13

    .line 47
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    const v1, -0xde3e5e

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 48
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3fc66666    # 1.55f

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    sget-object v1, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 49
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe$1;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41e00000    # 28.0f

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/Morphe$1;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v2

    invoke-virtual {p1, v1, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 50
    new-instance v4, Landroid/graphics/Path;

    invoke-direct {v4}, Landroid/graphics/Path;-><init>()V

    .line 51
    const/high16 v1, 0x40400000    # 3.0f

    const/high16 v2, 0x41a80000    # 21.0f

    invoke-virtual {v4, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    const/high16 v3, 0x40e00000    # 7.0f

    invoke-virtual {v4, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v9, 0x41000000    # 8.0f

    const/high16 v10, 0x40d00000    # 6.5f

    const/high16 v5, 0x40400000    # 3.0f

    const/high16 v6, 0x40800000    # 4.0f

    const/high16 v7, 0x40c00000    # 6.0f

    const/high16 v8, 0x40800000    # 4.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v1, 0x41400000    # 12.0f

    invoke-virtual {v4, v1, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 52
    const/high16 v5, 0x41700000    # 15.0f

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v7, 0x41600000    # 14.0f

    invoke-virtual {v4, v7, v5, v6, v1}, Landroid/graphics/Path;->quadTo(FFFF)V

    const/high16 v1, 0x41a00000    # 20.0f

    const/high16 v5, 0x40d00000    # 6.5f

    invoke-virtual {v4, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v9, 0x41c80000    # 25.0f

    const/high16 v10, 0x40e00000    # 7.0f

    const/high16 v5, 0x41b00000    # 22.0f

    const/high16 v6, 0x40800000    # 4.0f

    const/high16 v7, 0x41c80000    # 25.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 53
    const/high16 v1, 0x41c80000    # 25.0f

    invoke-virtual {v4, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    const/high16 v9, 0x41a80000    # 21.0f

    const/high16 v10, 0x41a80000    # 21.0f

    const/high16 v5, 0x41c80000    # 25.0f

    const/high16 v6, 0x41c00000    # 24.0f

    const/high16 v7, 0x41a80000    # 21.0f

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v1, 0x41500000    # 13.0f

    invoke-virtual {v4, v2, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 54
    const/high16 v9, 0x41600000    # 14.0f

    const/high16 v10, 0x41980000    # 19.0f

    const/high16 v5, 0x41900000    # 18.0f

    const/high16 v6, 0x41800000    # 16.0f

    const/high16 v7, 0x41880000    # 17.0f

    const/high16 v8, 0x41980000    # 19.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    const/high16 v9, 0x40e00000    # 7.0f

    const/high16 v10, 0x41500000    # 13.0f

    const/high16 v5, 0x41300000    # 11.0f

    const/high16 v6, 0x41980000    # 19.0f

    const/high16 v7, 0x41200000    # 10.0f

    const/high16 v8, 0x41800000    # 16.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v4, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 55
    const/high16 v9, 0x40400000    # 3.0f

    const/high16 v10, 0x41a80000    # 21.0f

    const/high16 v5, 0x40e00000    # 7.0f

    const/high16 v6, 0x41c00000    # 24.0f

    const/high16 v7, 0x40400000    # 3.0f

    const/high16 v8, 0x41c00000    # 24.0f

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    invoke-virtual {p1, v4, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 56
    return-void
.end method
