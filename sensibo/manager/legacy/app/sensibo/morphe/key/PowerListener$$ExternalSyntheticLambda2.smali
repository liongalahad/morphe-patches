.class public final synthetic Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/PowerListener;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/PowerListener;J)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda2;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    iput-wide p2, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda2;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda2;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    iget-wide v1, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda2;->f$1:J

    invoke-virtual {v0, v1, v2}, Lapp/sensibo/morphe/key/PowerListener;->lambda$listen$2$app-sensibo-morphe-key-PowerListener(J)V

    return-void
.end method
