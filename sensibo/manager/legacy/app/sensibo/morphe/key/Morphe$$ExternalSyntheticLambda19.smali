.class public final synthetic Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/Morphe;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Landroid/app/AlertDialog;

.field public final synthetic f$3:Lapp/sensibo/morphe/key/InlineReact;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/Morphe;Lorg/json/JSONObject;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;)V
    .registers 5

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iput-object p2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$2:Landroid/app/AlertDialog;

    iput-object p4, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$3:Lapp/sensibo/morphe/key/InlineReact;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 9

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$2:Landroid/app/AlertDialog;

    iget-object v3, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda19;->f$3:Lapp/sensibo/morphe/key/InlineReact;

    move-object v4, p1

    move v5, p2

    invoke-virtual/range {v0 .. v5}, Lapp/sensibo/morphe/key/Morphe;->lambda$edit$16$app-sensibo-morphe-key-Morphe(Lorg/json/JSONObject;Landroid/app/AlertDialog;Lapp/sensibo/morphe/key/InlineReact;Landroid/content/DialogInterface;I)V

    return-void
.end method
