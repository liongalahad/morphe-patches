.class public final synthetic Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/widget/TextView;

.field public final synthetic f$4:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/LogView$1Viewer;Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/ScrollView;)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

    iput-object p2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$3:Landroid/widget/TextView;

    iput-object p5, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$4:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

    iget-object v1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$3:Landroid/widget/TextView;

    iget-object v4, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda1;->f$4:Landroid/widget/ScrollView;

    invoke-virtual {v0, v1, v2, v3, v4}, Lapp/sensibo/morphe/key/LogView$1Viewer;->lambda$update$1$app-sensibo-morphe-key-LogView$1Viewer(Landroid/app/AlertDialog;Ljava/lang/String;Landroid/widget/TextView;Landroid/widget/ScrollView;)V

    return-void
.end method
