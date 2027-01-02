.class public final synthetic Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/PowerListener;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:J

.field public final synthetic f$3:J

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/PowerListener;Ljava/lang/String;JJLjava/lang/String;)V
    .registers 8

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    iput-object p2, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-wide p3, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$2:J

    iput-wide p5, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$3:J

    iput-object p7, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    iget-object v1, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-wide v2, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$2:J

    iget-wide v4, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$3:J

    iget-object v6, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;->f$4:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lapp/sensibo/morphe/key/PowerListener;->lambda$observeManualCompletion$4$app-sensibo-morphe-key-PowerListener(Ljava/lang/String;JJLjava/lang/String;)V

    return-void
.end method
