.class Lapp/sensibo/morphe/key/PowerListener$1;
.super Landroid/os/FileObserver;
.source "PowerListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lapp/sensibo/morphe/key/PowerListener;-><init>(Landroid/content/Context;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lapp/sensibo/morphe/key/PowerListener;


# direct methods
.method constructor <init>(Lapp/sensibo/morphe/key/PowerListener;Ljava/io/File;I)V
    .registers 4
    .annotation system Ldalvik/annotation/MethodParameters;
        accessFlags = {
            0x8010,
            0x0,
            0x0
        }
        names = {
            null,
            null,
            null
        }
    .end annotation

    .line 58
    iput-object p1, p0, Lapp/sensibo/morphe/key/PowerListener$1;->this$0:Lapp/sensibo/morphe/key/PowerListener;

    invoke-direct {p0, p2, p3}, Landroid/os/FileObserver;-><init>(Ljava/io/File;I)V

    return-void
.end method


# virtual methods
.method public onEvent(ILjava/lang/String;)V
    .registers 3

    .line 60
    if-eqz p2, :cond_14

    const-string p1, "morphe-api-key.v1"

    invoke-virtual {p2, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_14

    const-string p1, "API key file changed"

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    iget-object p1, p0, Lapp/sensibo/morphe/key/PowerListener$1;->this$0:Lapp/sensibo/morphe/key/PowerListener;

    invoke-virtual {p1}, Lapp/sensibo/morphe/key/PowerListener;->refresh()V

    .line 61
    :cond_14
    return-void
.end method
