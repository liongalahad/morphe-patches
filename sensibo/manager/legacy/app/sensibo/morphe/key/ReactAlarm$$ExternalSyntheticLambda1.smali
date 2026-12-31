.class public final synthetic Lapp/sensibo/morphe/key/ReactAlarm$$ExternalSyntheticLambda1;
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
    check-cast p1, Lorg/json/JSONObject;

    invoke-static {p1}, Lapp/sensibo/morphe/key/ReactAlarm;->lambda$list$0(Lorg/json/JSONObject;)I

    move-result p1

    return p1
.end method
