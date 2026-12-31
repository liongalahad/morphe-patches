.class final Lapp/sensibo/morphe/key/SyncLog;
.super Ljava/lang/Object;
.source "SyncLog.java"


# static fields
.field private static final LIMIT:I = 0x18000

.field private static final clock:Ljava/time/format/DateTimeFormatter;

.field private static failed:Z

.field private static file:Ljava/io/File;

.field private static initialized:Z

.field private static final io:Ljava/util/concurrent/ExecutorService;

.field private static old:Ljava/io/File;

.field private static final sequence:Ljava/util/concurrent/atomic/AtomicInteger;

.field private static final session:Ljava/lang/String;

.field private static volatile stream:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 15
    new-instance v0, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda3;

    invoke-direct {v0}, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda3;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    sput-object v0, Lapp/sensibo/morphe/key/SyncLog;->io:Ljava/util/concurrent/ExecutorService;

    .line 18
    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    sput-object v0, Lapp/sensibo/morphe/key/SyncLog;->sequence:Ljava/util/concurrent/atomic/AtomicInteger;

    .line 19
    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x6

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lapp/sensibo/morphe/key/SyncLog;->session:Ljava/lang/String;

    .line 20
    const-string v0, "yyyy-MM-dd HH:mm:ss.SSSxxx"

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-static {v0, v1}, Ljava/time/format/DateTimeFormatter;->ofPattern(Ljava/lang/String;Ljava/util/Locale;)Ljava/time/format/DateTimeFormatter;

    move-result-object v0

    sput-object v0, Lapp/sensibo/morphe/key/SyncLog;->clock:Ljava/time/format/DateTimeFormatter;

    .line 24
    const-string v0, "Not started"

    sput-object v0, Lapp/sensibo/morphe/key/SyncLog;->stream:Ljava/lang/String;

    return-void
.end method

.method constructor <init>()V
    .registers 1

    .line 14
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static device(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    .line 46
    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->tag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void
.end method

.method static error(Ljava/lang/Throwable;)Ljava/lang/String;
    .registers 1

    .line 39
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized init(Ljava/io/File;)V
    .registers 4

    const-class v0, Lapp/sensibo/morphe/key/SyncLog;

    monitor-enter v0

    .line 26
    :try_start_3
    sget-boolean v1, Lapp/sensibo/morphe/key/SyncLog;->initialized:Z
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_1d

    if-eqz v1, :cond_9

    monitor-exit v0

    return-void

    :cond_9
    const/4 v1, 0x1

    :try_start_a
    sput-boolean v1, Lapp/sensibo/morphe/key/SyncLog;->initialized:Z

    .line 27
    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v2, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0}, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda1;-><init>(Ljava/io/File;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 28
    const-string p0, "SESSION start \u2022 Climate React 0.5\u00b0C \u2022 diagnostics 1"

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_1b
    .catchall {:try_start_a .. :try_end_1b} :catchall_1d

    .line 29
    monitor-exit v0

    return-void

    .line 25
    :catchall_1d
    move-exception p0

    :try_start_1e
    monitor-exit v0
    :try_end_1f
    .catchall {:try_start_1e .. :try_end_1f} :catchall_1d

    throw p0
.end method

.method static synthetic lambda$init$1(Ljava/io/File;)V
    .registers 3

    .line 27
    new-instance v0, Ljava/io/File;

    const-string v1, "sync-current.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    new-instance v0, Ljava/io/File;

    const-string v1, "sync-previous.txt"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    sput-object v0, Lapp/sensibo/morphe/key/SyncLog;->old:Ljava/io/File;

    return-void
.end method

.method static synthetic lambda$note$2(Ljava/lang/String;)V
    .registers 6

    .line 51
    sget-object v0, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    if-nez v0, :cond_5

    return-void

    .line 53
    :cond_5
    const/4 v0, 0x1

    :try_start_6
    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->length()J

    move-result-wide v1

    const-wide/32 v3, 0x18000

    cmp-long v1, v1, v3

    if-ltz v1, :cond_30

    .line 54
    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->old:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_23

    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->old:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_2d

    :cond_23
    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    sget-object v2, Lapp/sensibo/morphe/key/SyncLog;->old:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v1

    if-nez v1, :cond_30

    :cond_2d
    sput-boolean v0, Lapp/sensibo/morphe/key/SyncLog;->failed:Z

    return-void

    .line 56
    :cond_30
    new-instance v1, Ljava/io/FileOutputStream;

    sget-object v2, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    invoke-direct {v1, v2, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_37} :catch_4e

    .line 57
    :try_start_37
    sget-object v2, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v2}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/io/FileOutputStream;->write([B)V
    :try_end_40
    .catchall {:try_start_37 .. :try_end_40} :catchall_44

    .line 58
    :try_start_40
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_43
    .catch Ljava/lang/Exception; {:try_start_40 .. :try_end_43} :catch_4e

    .line 59
    goto :goto_51

    .line 56
    :catchall_44
    move-exception p0

    :try_start_45
    invoke-virtual {v1}, Ljava/io/FileOutputStream;->close()V
    :try_end_48
    .catchall {:try_start_45 .. :try_end_48} :catchall_49

    goto :goto_4d

    :catchall_49
    move-exception v1

    :try_start_4a
    invoke-virtual {p0, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4d
    throw p0
    :try_end_4e
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_4e} :catch_4e

    .line 59
    :catch_4e
    move-exception p0

    sput-boolean v0, Lapp/sensibo/morphe/key/SyncLog;->failed:Z

    .line 60
    :goto_51
    return-void
.end method

.method static synthetic lambda$snapshot$3(ZLjava/lang/String;Ljava/util/function/Consumer;)V
    .registers 8

    .line 69
    const-string v0, "\n"

    if-eqz p0, :cond_2e

    .line 70
    :try_start_4
    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->old:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_14

    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->old:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_25

    :cond_14
    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_2b

    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_2b

    :cond_25
    new-instance p1, Ljava/io/IOException;

    invoke-direct {p1}, Ljava/io/IOException;-><init>()V

    throw p1

    .line 71
    :cond_2b
    :goto_2b
    const/4 v1, 0x0

    sput-boolean v1, Lapp/sensibo/morphe/key/SyncLog;->failed:Z

    .line 73
    :cond_2e
    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->old:Ljava/io/File;

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Lapp/sensibo/morphe/key/SyncLog;->file:Ljava/io/File;

    invoke-static {v2}, Lapp/sensibo/morphe/key/SyncLog;->read(Ljava/io/File;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 74
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Climate React \u2022 Power sync log 1\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    .line 75
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {v3, v4}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, " \u2022 "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    sget-object v4, Lapp/sensibo/morphe/key/SyncLog;->session:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    .line 76
    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "\nStream: "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    sget-object v3, Lapp/sensibo/morphe/key/SyncLog;->stream:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "Local time \u2022 oldest first \u2022 # = check \u2022 r = settings revision\n"

    .line 77
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v3, "Only local sync writes are traced. HTTP acceptance is not device confirmation.\n"

    .line 78
    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 79
    sget-boolean p1, Lapp/sensibo/morphe/key/SyncLog;->failed:Z

    if-eqz p1, :cond_96

    const-string p1, "Storage warning: some entries may be missing.\n"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 80
    :cond_96
    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a2

    const-string v1, "No events recorded yet.\n"

    :cond_a2
    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 81
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V
    :try_end_ac
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_ac} :catch_ad

    .line 82
    goto :goto_d1

    :catch_ad
    move-exception p1

    if-eqz p0, :cond_b3

    const-string p0, "clear"

    goto :goto_b5

    :cond_b3
    const-string p0, "read"

    :goto_b5
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Could not "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " the log. Check device storage."

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-interface {p2, p0}, Ljava/util/function/Consumer;->accept(Ljava/lang/Object;)V

    .line 83
    :goto_d1
    return-void
.end method

.method static synthetic lambda$static$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 16
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "ClimateReactLog"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    return-object v0
.end method

.method static note(Ljava/lang/String;)V
    .registers 4

    .line 48
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/16 v1, 0x384

    if-le v0, v1, :cond_d

    const/4 v0, 0x0

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    .line 49
    :cond_d
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lapp/sensibo/morphe/key/SyncLog;->session:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, "\n"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 50
    sget-object v0, Lapp/sensibo/morphe/key/SyncLog;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0}, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda2;-><init>(Ljava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 61
    return-void
.end method

.method private static read(Ljava/io/File;)Ljava/lang/String;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    if-eqz p0, :cond_19

    invoke-virtual {p0}, Ljava/io/File;->isFile()Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_19

    .line 64
    :cond_9
    new-instance v0, Ljava/lang/String;

    invoke-virtual {p0}, Ljava/io/File;->toPath()Ljava/nio/file/Path;

    move-result-object p0

    invoke-static {p0}, Ljava/nio/file/Files;->readAllBytes(Ljava/nio/file/Path;)[B

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0

    .line 63
    :cond_19
    :goto_19
    const-string p0, ""

    return-object p0
.end method

.method static snapshot(Ljava/lang/String;ZLjava/util/function/Consumer;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Z",
            "Ljava/util/function/Consumer<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 67
    sget-object v0, Lapp/sensibo/morphe/key/SyncLog;->io:Ljava/util/concurrent/ExecutorService;

    new-instance v1, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;

    invoke-direct {v1, p1, p0, p2}, Lapp/sensibo/morphe/key/SyncLog$$ExternalSyntheticLambda0;-><init>(ZLjava/lang/String;Ljava/util/function/Consumer;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 84
    return-void
.end method

.method static state(Z)Ljava/lang/String;
    .registers 1

    .line 40
    if-eqz p0, :cond_5

    const-string p0, "ON"

    goto :goto_7

    :cond_5
    const-string p0, "OFF"

    :goto_7
    return-object p0
.end method

.method static stateOf(Ljava/lang/Boolean;)Ljava/lang/String;
    .registers 1

    .line 41
    if-nez p0, :cond_5

    const-string p0, "unknown"

    goto :goto_d

    :cond_5
    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object p0

    :goto_d
    return-object p0
.end method

.method static status(Ljava/lang/String;)V
    .registers 3

    .line 45
    sput-object p0, Lapp/sensibo/morphe/key/SyncLog;->stream:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "STREAM "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void
.end method

.method static tag(Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 35
    :try_start_0
    const-string v0, "SHA-256"

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "CR-device:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/security/MessageDigest;->digest([B)[B

    move-result-object p0

    .line 36
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    const-string v1, "AC-%02x%02x%02x"

    const/4 v2, 0x0

    aget-byte v2, p0, v2

    invoke-static {v2}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v2

    const/4 v3, 0x1

    aget-byte v3, p0, v3

    invoke-static {v3}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v3

    const/4 v4, 0x2

    aget-byte p0, p0, v4

    invoke-static {p0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object p0

    filled-new-array {v2, v3, p0}, [Ljava/lang/Object;

    move-result-object p0

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0
    :try_end_44
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_44} :catch_45

    return-object p0

    .line 37
    :catch_45
    move-exception p0

    const-string p0, "AC-?"

    return-object p0
.end method

.method static time(J)Ljava/lang/String;
    .registers 3

    .line 31
    sget-object v0, Lapp/sensibo/morphe/key/SyncLog;->clock:Ljava/time/format/DateTimeFormatter;

    invoke-static {p0, p1}, Ljava/time/Instant;->ofEpochMilli(J)Ljava/time/Instant;

    move-result-object p0

    invoke-static {}, Ljava/time/ZoneId;->systemDefault()Ljava/time/ZoneId;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/time/Instant;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/time/format/DateTimeFormatter;->format(Ljava/time/temporal/TemporalAccessor;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static trace(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;
    .registers 6

    .line 43
    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->tag(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Lapp/sensibo/morphe/key/SyncLog;->sequence:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->incrementAndGet()I

    move-result v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v1, " #"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string v0, " r"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p2, " "

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    const-string p1, " | "

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
