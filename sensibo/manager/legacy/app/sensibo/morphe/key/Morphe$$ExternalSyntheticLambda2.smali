.class public final synthetic Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/Morphe;

.field public final synthetic f$1:Landroid/app/AlertDialog;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/Morphe;Landroid/app/AlertDialog;Lorg/json/JSONObject;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iput-object p2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;->f$1:Landroid/app/AlertDialog;

    iput-object p3, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;->f$1:Landroid/app/AlertDialog;

    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda2;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lapp/sensibo/morphe/key/Morphe;->lambda$schedules$6$app-sensibo-morphe-key-Morphe(Landroid/app/AlertDialog;Lorg/json/JSONObject;)V

    return-void
.end method
