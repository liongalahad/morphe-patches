.class final Lapp/sensibo/morphe/key/PowerListener$RateLimit;
.super Ljava/io/IOException;
.source "PowerListener.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lapp/sensibo/morphe/key/PowerListener;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "RateLimit"
.end annotation


# instance fields
.field final seconds:I


# direct methods
.method constructor <init>(I)V
    .registers 2

    .line 440
    invoke-direct {p0}, Ljava/io/IOException;-><init>()V

    iput p1, p0, Lapp/sensibo/morphe/key/PowerListener$RateLimit;->seconds:I

    return-void
.end method
