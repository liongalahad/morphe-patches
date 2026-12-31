.class public final synthetic Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>([IILjava/lang/Runnable;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;->f$0:[I

    iput p2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;->f$1:I

    iput-object p3, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;->f$0:[I

    iget v1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;->f$1:I

    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda7;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lapp/sensibo/morphe/key/Morphe;->lambda$edit$13([IILjava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
