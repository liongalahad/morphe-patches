.class public final synthetic Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/Morphe;

.field public final synthetic f$1:Ljava/util/ArrayList;

.field public final synthetic f$2:[I

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/Morphe;Ljava/util/ArrayList;[ILandroid/widget/TextView;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iput-object p2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$1:Ljava/util/ArrayList;

    iput-object p3, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$2:[I

    iput-object p4, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$1:Ljava/util/ArrayList;

    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$2:[I

    iget-object v3, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda4;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lapp/sensibo/morphe/key/Morphe;->lambda$edit$9$app-sensibo-morphe-key-Morphe(Ljava/util/ArrayList;[ILandroid/widget/TextView;)V

    return-void
.end method
