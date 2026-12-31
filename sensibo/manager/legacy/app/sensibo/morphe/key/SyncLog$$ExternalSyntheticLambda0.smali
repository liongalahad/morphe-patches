.class public final synthetic Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Z

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(ZLjava/lang/String;Ljava/util/function/Consumer;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;->f$0:Z

    iput-object p2, p0, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;->f$2:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-boolean v0, p0, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;->f$0:Z

    iget-object v1, p0, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;->f$2:Ljava/util/function/Consumer;

    invoke-static {v0, v1, v2}, Lapp/sensibo/morphe/key/SyncLog;->lambda$snapshot$3(ZLjava/lang/String;Ljava/util/function/Consumer;)V

    return-void
.end method
