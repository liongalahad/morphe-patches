.class public final synthetic Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Predicate;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/PowerListener;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/PowerListener;)V
    .registers 2

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda8;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    return-void
.end method


# virtual methods
.method public final test(Ljava/lang/Object;)Z
    .registers 3

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda8;->f$0:Lapp/sensibo/morphe/key/PowerListener;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v0, p1}, Lapp/sensibo/morphe/key/PowerListener;->lambda$catchUp$5$app-sensibo-morphe-key-PowerListener(Ljava/lang/String;)Z

    move-result p1

    return p1
.end method
