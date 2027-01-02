.class public final synthetic Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

.field public final synthetic f$1:Landroid/app/Activity;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/LogView$1Viewer;Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ScrollView;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

    iput-object p2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iput-object p3, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$4:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 8

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

    iget-object v1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$1:Landroid/app/Activity;

    iget-object v2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda0;->f$4:Landroid/widget/ScrollView;

    move-object v5, p1

    check-cast v5, Ljava/lang/String;

    invoke-virtual/range {v0 .. v5}, Lapp/sensibo/morphe/key/LogView$1Viewer;->lambda$update$2$app-sensibo-morphe-key-LogView$1Viewer(Landroid/app/Activity;Landroid/app/AlertDialog;Landroid/widget/TextView;Landroid/widget/ScrollView;Ljava/lang/String;)V

    return-void
.end method
