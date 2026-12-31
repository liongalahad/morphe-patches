.class public final synthetic Lapp/sensibo/morphe/key/InlineReact$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/ToIntFunction;


# direct methods
.method public synthetic constructor <init>()V
    .registers 1

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final applyAsInt(Ljava/lang/Object;)I
    .registers 2

    .line 0
    check-cast p1, Lapp/sensibo/morphe/key/InlineReact$Node;

    invoke-static {p1}, Lapp/sensibo/morphe/key/InlineReact;->lambda$scan$0(Lapp/sensibo/morphe/key/InlineReact$Node;)I

    move-result p1

    return p1
.end method
