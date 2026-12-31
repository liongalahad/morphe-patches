.class public final synthetic Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/app/TimePickerDialog$OnTimeSetListener;


# instance fields
.field public final synthetic f$0:Lapp/sensibo/morphe/key/Morphe;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lapp/sensibo/morphe/key/Morphe;[ILandroid/widget/TextView;)V
    .registers 4

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iput-object p2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;->f$1:[I

    iput-object p3, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onTimeSet(Landroid/widget/TimePicker;II)V
    .registers 10

    .line 0
    iget-object v0, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;->f$0:Lapp/sensibo/morphe/key/Morphe;

    iget-object v1, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;->f$1:[I

    iget-object v2, p0, Lapp/sensibo/morphe/key/Morphe$$ExternalSyntheticLambda20;->f$2:Landroid/widget/TextView;

    move-object v3, p1

    move v4, p2

    move v5, p3

    invoke-virtual/range {v0 .. v5}, Lapp/sensibo/morphe/key/Morphe;->lambda$edit$10$app-sensibo-morphe-key-Morphe([ILandroid/widget/TextView;Landroid/widget/TimePicker;II)V

    return-void
.end method
