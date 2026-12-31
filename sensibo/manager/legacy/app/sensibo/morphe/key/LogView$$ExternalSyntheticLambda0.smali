.class public final synthetic Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/LogView$1Viewer;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda0;->f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 2

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/LogView$$ExternalSyntheticLambda0;->f$0:Lapp/sensibo/morphe/key/LogView$1Viewer;

    invoke-static {v0}, Lapp/sensibo/morphe/key/LogView;->lambda$show$0(Lapp/sensibo/morphe/key/LogView$1Viewer;)V

    return-void
.end method
