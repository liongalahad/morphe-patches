.class public final synthetic Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/widget/ScrollView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/ScrollView;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda2;->f$0:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/LogView$1Viewer$$ExternalSyntheticLambda2;->f$0:Landroid/widget/ScrollView;

    invoke-static {v0}, Lapp/sensibo/morphe/key/LogView$1Viewer;->lambda$update$0(Landroid/widget/ScrollView;)V

    return-void
.end method
