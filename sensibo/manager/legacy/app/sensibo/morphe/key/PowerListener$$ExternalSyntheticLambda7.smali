.class public final synthetic Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/PowerListener;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:J

.field public final synthetic f$3:J

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/PowerListener;Ljava/lang/String;JJILjava/lang/String;)V
    .registers 9

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    iput-object p2, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iput-wide p3, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$2:J

    iput-wide p5, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$3:J

    iput p7, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$4:I

    iput-object p8, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    iget-object v1, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$1:Ljava/lang/String;

    iget-wide v2, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$2:J

    iget-wide v4, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$3:J

    iget v6, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$4:I

    iget-object v7, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;->f$5:Ljava/lang/String;

    invoke-virtual/range {v0 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->lambda$reconcile$6$app-sensibo-morphe-key-PowerListener(Ljava/lang/String;JJILjava/lang/String;)V

    return-void
.end method
