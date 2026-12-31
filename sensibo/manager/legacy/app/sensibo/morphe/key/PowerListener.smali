.class final Lapp/sensibo/morphe/key/PowerListener;
.super Ljava/lang/Object;
.source "PowerListener.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lapp/sensibo/morphe/key/PowerListener$RateLimit;
    }
.end annotation


# static fields
.field private static final API:Ljava/lang/String; = "https://home.sensibo.com/api/v2"

.field private static final RETRIES_MS:[J

.field private static final TAG:Ljava/lang/String; = "MorphePowerSync"


# instance fields
.field private volatile acceptingSince:J

.field private auxiliary:Ljavax/net/ssl/HttpsURLConnection;

.field private final checks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final context:Landroid/content/Context;

.field private final credentials:Lapp/sensibo/morphe/key/CredentialStore;

.field private final disconnect:Ljava/util/concurrent/Executor;

.field private final files:Landroid/os/FileObserver;

.field private historyNotBefore:J

.field private final historyWorker:Ljava/util/concurrent/ScheduledExecutorService;

.field private lastNotice:J

.field private final pending:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field private final prefs:Landroid/content/SharedPreferences;

.field private volatile revision:J

.field private final signal:Ljava/lang/Object;

.field private stream:Ljavax/net/ssl/HttpsURLConnection;

.field private final watermarks:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static synthetic $r8$lambda$q0KOCW_JZTYJvPE_RFuqiXLQuTc(Lapp/sensibo/morphe/key/PowerListener;)V
    .registers 1

    invoke-direct {p0}, Lapp/sensibo/morphe/key/PowerListener;->run()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 26
    const/4 v0, 0x4

    new-array v0, v0, [J

    fill-array-data v0, :array_a

    sput-object v0, Lapp/sensibo/morphe/key/PowerListener;->RETRIES_MS:[J

    return-void

    nop

    :array_a
    .array-data 8
        0x3e8
        0x9c4
        0x1388
        0x1f40
    .end array-data
.end method

.method constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 54
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 31
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    .line 33
    new-instance v0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda5;

    invoke-direct {v0}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda5;-><init>()V

    const/4 v1, 0x2

    invoke-static {v1, v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(ILjava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->disconnect:Ljava/util/concurrent/Executor;

    .line 38
    new-instance v0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda6;

    invoke-direct {v0}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda6;-><init>()V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadScheduledExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ScheduledExecutorService;

    move-result-object v0

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->historyWorker:Ljava/util/concurrent/ScheduledExecutorService;

    .line 44
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->watermarks:Ljava/util/Map;

    .line 45
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    .line 46
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    .line 48
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lapp/sensibo/morphe/key/PowerListener;->acceptingSince:J

    .line 55
    iput-object p1, p0, Lapp/sensibo/morphe/key/PowerListener;->context:Landroid/content/Context;

    .line 56
    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerBridge;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    .line 57
    new-instance v0, Lapp/sensibo/morphe/key/CredentialStore;

    invoke-direct {v0, p1}, Lapp/sensibo/morphe/key/CredentialStore;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    .line 58
    new-instance v0, Lapp/sensibo/morphe/key/PowerListener$1;

    invoke-virtual {p1}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object p1

    const/16 v1, 0x288

    invoke-direct {v0, p0, p1, v1}, Lapp/sensibo/morphe/key/PowerListener$1;-><init>(Lapp/sensibo/morphe/key/PowerListener;Ljava/io/File;I)V

    iput-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->files:Landroid/os/FileObserver;

    .line 63
    return-void
.end method

.method private active(Ljava/lang/String;JJ)Z
    .registers 10

    .line 371
    const-wide/16 v0, 0x0

    cmp-long v2, p2, v0

    if-lez v2, :cond_20

    iget-wide v2, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long p4, p4, v2

    if-nez p4, :cond_20

    iget-object p4, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {p4}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result p4

    if-eqz p4, :cond_20

    iget-object p4, p0, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p4, p1, v0, v1}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p4

    cmp-long p1, p4, p2

    if-nez p1, :cond_20

    const/4 p1, 0x1

    goto :goto_21

    :cond_20
    const/4 p1, 0x0

    :goto_21
    return p1
.end method

.method private attachRequest(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;JJ)Z
    .registers 15

    .line 352
    iget-object v1, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter v1

    .line 353
    move-object v2, p0

    move-object v3, p2

    move-wide v4, p3

    move-wide v6, p5

    :try_start_7
    invoke-direct/range {v2 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->active(Ljava/lang/String;JJ)Z

    move-result p2

    if-nez p2, :cond_10

    monitor-exit v1

    const/4 p1, 0x0

    return p1

    .line 354
    :cond_10
    iput-object p1, v2, Lapp/sensibo/morphe/key/PowerListener;->auxiliary:Ljavax/net/ssl/HttpsURLConnection;

    .line 355
    monitor-exit v1

    const/4 p1, 0x1

    return p1

    .line 356
    :catchall_15
    move-exception v0

    move-object p1, v0

    monitor-exit v1
    :try_end_18
    .catchall {:try_start_7 .. :try_end_18} :catchall_15

    throw p1
.end method

.method private block(Ljava/lang/String;JJ)Ljava/lang/String;
    .registers 11

    .line 91
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v1, 0x0

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    .line 92
    cmp-long p1, v3, v1

    if-lez p1, :cond_4c

    cmp-long p1, p2, v1

    if-gtz p1, :cond_11

    goto :goto_4c

    .line 93
    :cond_11
    iget-wide v0, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long p1, p4, v0

    if-eqz p1, :cond_37

    iget-wide p1, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "obsolete settings r"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p4, p5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p3

    const-string p4, " now r"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p3

    invoke-virtual {p3, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 94
    :cond_37
    cmp-long p1, v3, p2

    if-eqz p1, :cond_3e

    const-string p1, "opt-in changed"

    return-object p1

    .line 95
    :cond_3e
    iget-object p1, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {p1}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result p1

    if-nez p1, :cond_49

    const-string p1, "key missing"

    return-object p1

    .line 96
    :cond_49
    const-string p1, "not active"

    return-object p1

    .line 92
    :cond_4c
    :goto_4c
    const-string p1, "local sync OFF"

    return-object p1
.end method

.method static body(Ljavax/net/ssl/HttpsURLConnection;)Ljava/io/InputStream;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 413
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    .line 414
    const-string v1, "gzip"

    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getContentEncoding()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_1b

    new-instance p0, Ljava/util/zip/GZIPInputStream;

    invoke-direct {p0, v0}, Ljava/util/zip/GZIPInputStream;-><init>(Ljava/io/InputStream;)V

    move-object v0, p0

    :cond_1b
    return-object v0
.end method

.method static canContainPower(Lorg/json/JSONArray;)Z
    .registers 6

    .line 375
    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    .line 376
    :cond_4
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    const/4 v2, 0x1

    if-nez v1, :cond_c

    return v2

    .line 377
    :cond_c
    move v1, v0

    :goto_d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v1, v3, :cond_23

    const-string v3, "acState"

    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    return v2

    :cond_20
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    .line 378
    :cond_23
    return v0
.end method

.method private catchUp(J)V
    .registers 14

    .line 226
    iget-wide v0, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v0, p1, v0

    if-nez v0, :cond_70

    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {v0}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_70

    .line 227
    :cond_f
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->watermarks:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda8;

    invoke-direct {v1, p0}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda8;-><init>(Lapp/sensibo/morphe/key/PowerListener;)V

    invoke-interface {v0, v1}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 228
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_2b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 229
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Ljava/lang/String;

    .line 230
    invoke-static {v4}, Lapp/sensibo/morphe/key/PowerBridge;->valid(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Long;

    if-nez v2, :cond_4d

    goto :goto_2b

    .line 231
    :cond_4d
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    .line 232
    const-wide/16 v1, 0x0

    cmp-long v1, v5, v1

    if-lez v1, :cond_6a

    const-string v1, "reconnect"

    invoke-static {v4, v1, p1, p2}, Lapp/sensibo/morphe/key/SyncLog;->trace(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v10

    const/4 v9, 0x0

    move-object v3, p0

    move-wide v7, p1

    invoke-direct/range {v3 .. v10}, Lapp/sensibo/morphe/key/PowerListener;->enqueue(Ljava/lang/String;JJZLjava/lang/String;)V

    goto :goto_6b

    :cond_6a
    move-wide v7, p1

    .line 233
    :goto_6b
    move-wide p1, v7

    goto :goto_2b

    .line 230
    :cond_6d
    move-wide v7, p1

    goto :goto_2b

    .line 234
    :cond_6f
    return-void

    .line 226
    :cond_70
    :goto_70
    return-void
.end method

.method private changed(Lorg/json/JSONObject;J)V
    .registers 16

    .line 200
    const-string v0, "id"

    const-string v1, ""

    invoke-virtual {p1, v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    .line 201
    invoke-static {v3}, Lapp/sensibo/morphe/key/PowerBridge;->valid(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_14

    const-string p1, "STREAM skip: missing or invalid device"

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void

    .line 202
    :cond_14
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v1, 0x0

    invoke-interface {v0, v3, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 203
    const-string v0, "fields"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    .line 204
    if-nez p1, :cond_27

    const-string v0, "missing"

    goto :goto_3b

    :cond_27
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    if-nez v0, :cond_30

    const-string v0, "all"

    goto :goto_3b

    :cond_30
    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerListener;->canContainPower(Lorg/json/JSONArray;)Z

    move-result v0

    if-eqz v0, :cond_39

    const-string v0, "AC state"

    goto :goto_3b

    :cond_39
    const-string v0, "other"

    .line 205
    :goto_3b
    nop

    .line 206
    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eqz p1, :cond_58

    move v8, v7

    move v9, v8

    :goto_42
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v10

    if-ge v8, v10, :cond_59

    .line 207
    const-string v10, "smartMode"

    invoke-virtual {p1, v8}, Lorg/json/JSONArray;->optString(I)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_55

    move v9, v6

    .line 206
    :cond_55
    add-int/lit8 v8, v8, 0x1

    goto :goto_42

    :cond_58
    move v9, v7

    .line 209
    :cond_59
    const-string v8, "stream"

    invoke-static {v3, v8, p2, p3}, Lapp/sensibo/morphe/key/SyncLog;->trace(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v8

    .line 210
    cmp-long v1, v4, v1

    if-lez v1, :cond_64

    goto :goto_65

    :cond_64
    move v6, v7

    :goto_65
    invoke-static {v6}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v2

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "changed fields="

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " climateNotice="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v6, " sync="

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 211
    if-lez v1, :cond_d0

    move-object v2, p0

    move-wide v6, p2

    invoke-direct/range {v2 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->active(Ljava/lang/String;JJ)Z

    move-result p2

    if-nez p2, :cond_a3

    move-object v9, v8

    goto :goto_d2

    .line 212
    :cond_a3
    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerListener;->canContainPower(Lorg/json/JSONArray;)Z

    move-result p1

    if-nez p1, :cond_c0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string p2, "SKIP no AC change"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void

    .line 213
    :cond_c0
    iget-object p1, v2, Lapp/sensibo/morphe/key/PowerListener;->historyWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v2, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda4;

    move-object v9, v8

    move-wide v7, v6

    move-wide v5, v4

    move-object v4, v3

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda4;-><init>(Lapp/sensibo/morphe/key/PowerListener;Ljava/lang/String;JJLjava/lang/String;)V

    invoke-interface {p1, v2}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 214
    return-void

    .line 211
    :cond_d0
    move-wide v6, p2

    move-object v9, v8

    :goto_d2
    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "SKIP "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void
.end method

.method private enqueue(Ljava/lang/String;JJZLjava/lang/String;)V
    .registers 16

    .line 237
    invoke-direct/range {p0 .. p5}, Lapp/sensibo/morphe/key/PowerListener;->active(Ljava/lang/String;JJ)Z

    move-result v0

    if-nez v0, :cond_25

    invoke-direct/range {p0 .. p5}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "SKIP "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void

    .line 238
    :cond_25
    move-object v0, p0

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    iget-object v2, v0, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/Long;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_59

    iget-object p2, v0, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {p2, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    const-string p3, "MERGED into pending "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void

    .line 239
    :cond_59
    iget-object v1, v0, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v1, p1, p7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 240
    iget-object v1, v0, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static {p4, p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-interface {v1, p1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 241
    if-eqz p6, :cond_6b

    const/4 p6, 0x0

    goto :goto_6e

    :cond_6b
    sget-object p6, Lapp/sensibo/morphe/key/PowerListener;->RETRIES_MS:[J

    array-length p6, p6

    :goto_6e
    move v6, p6

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->reconcile(Ljava/lang/String;JJILjava/lang/String;)V

    .line 242
    return-void
.end method

.method private history(Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;)Lorg/json/JSONArray;
    .registers 17
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 338
    move-object/from16 v0, p7

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "/pods/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/acStates?limit=20"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "application/json"

    const/16 v4, 0x2710

    const-string v5, "GET"

    invoke-static {v1, p2, v5, v3, v4}, Lapp/sensibo/morphe/key/PowerListener;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v1

    .line 341
    move-object v3, p1

    move-wide v4, p3

    move-wide v6, p5

    move-object v2, v1

    move-object v1, p0

    :try_start_2a
    invoke-direct/range {v1 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->attachRequest(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;JJ)Z

    move-result v8
    :try_end_2e
    .catchall {:try_start_2a .. :try_end_2e} :catchall_99

    move-object v7, v2

    if-nez v8, :cond_58

    move-object v1, p0

    move-object v2, p1

    move-wide v3, p3

    move-wide v5, p5

    :try_start_35
    invoke-direct/range {v1 .. v6}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "CANCEL history: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_53
    .catchall {:try_start_35 .. :try_end_53} :catchall_97

    .line 347
    invoke-direct {p0, v7}, Lapp/sensibo/morphe/key/PowerListener;->releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 341
    const/4 v0, 0x0

    return-object v0

    .line 342
    :cond_58
    :try_start_58
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, "history"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, Lapp/sensibo/morphe/key/PowerListener;->requireSuccess(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;)V

    .line 343
    invoke-static {v7}, Lapp/sensibo/morphe/key/PowerListener;->body(Ljavax/net/ssl/HttpsURLConnection;)Ljava/io/InputStream;

    move-result-object v2
    :try_end_72
    .catchall {:try_start_58 .. :try_end_72} :catchall_97

    .line 344
    :try_start_72
    new-instance v0, Lorg/json/JSONObject;

    invoke-static {v2}, Lapp/sensibo/morphe/key/PowerListener;->readBody(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v3, "result"

    invoke-virtual {v0, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0
    :try_end_81
    .catchall {:try_start_72 .. :try_end_81} :catchall_8a

    .line 345
    if-eqz v2, :cond_86

    :try_start_83
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_86
    .catchall {:try_start_83 .. :try_end_86} :catchall_97

    .line 347
    :cond_86
    invoke-direct {p0, v7}, Lapp/sensibo/morphe/key/PowerListener;->releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 344
    return-object v0

    .line 343
    :catchall_8a
    move-exception v0

    move-object v3, v0

    if-eqz v2, :cond_96

    :try_start_8e
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    :try_end_91
    .catchall {:try_start_8e .. :try_end_91} :catchall_92

    goto :goto_96

    :catchall_92
    move-exception v0

    :try_start_93
    invoke-virtual {v3, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_96
    :goto_96
    throw v3
    :try_end_97
    .catchall {:try_start_93 .. :try_end_97} :catchall_97

    .line 347
    :catchall_97
    move-exception v0

    goto :goto_9b

    :catchall_99
    move-exception v0

    move-object v7, v2

    :goto_9b
    invoke-direct {p0, v7}, Lapp/sensibo/morphe/key/PowerListener;->releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 348
    throw v0
.end method

.method static synthetic lambda$new$0(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 34
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "MorpheClimateDisconnect"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 35
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 36
    return-object v0
.end method

.method static synthetic lambda$new$1(Ljava/lang/Runnable;)Ljava/lang/Thread;
    .registers 3

    .line 39
    new-instance v0, Ljava/lang/Thread;

    const-string v1, "MorpheClimateHistory"

    invoke-direct {v0, p0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 40
    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 41
    return-object v0
.end method

.method private listen(Ljava/lang/String;J)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 153
    iget-wide v0, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v0, p2, v0

    if-nez v0, :cond_15f

    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {v0}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result v0

    if-nez v0, :cond_10

    goto/16 :goto_15f

    .line 154
    :cond_10
    const-string v0, "/stream"

    const-string v1, "GET"

    const-string v2, "text/event-stream"

    const v3, 0x3d090

    invoke-static {v0, p1, v1, v2, v3}, Lapp/sensibo/morphe/key/PowerListener;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p1

    .line 155
    const-string v0, ""

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 158
    const/4 v2, 0x0

    :try_start_25
    iget-object v3, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter v3
    :try_end_28
    .catchall {:try_start_25 .. :try_end_28} :catchall_14d

    .line 159
    :try_start_28
    iget-wide v4, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v4, p2, v4

    if-eqz v4, :cond_40

    monitor-exit v3
    :try_end_2f
    .catchall {:try_start_28 .. :try_end_2f} :catchall_14a

    .line 192
    iget-object p2, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter p2

    .line 193
    :try_start_32
    iget-object p3, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    if-ne p3, p1, :cond_38

    iput-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    .line 194
    :cond_38
    monitor-exit p2
    :try_end_39
    .catchall {:try_start_32 .. :try_end_39} :catchall_3d

    .line 195
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 159
    return-void

    .line 194
    :catchall_3d
    move-exception p1

    :try_start_3e
    monitor-exit p2
    :try_end_3f
    .catchall {:try_start_3e .. :try_end_3f} :catchall_3d

    throw p1

    .line 160
    :cond_40
    :try_start_40
    iput-object p1, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    .line 161
    monitor-exit v3
    :try_end_43
    .catchall {:try_start_40 .. :try_end_43} :catchall_14a

    .line 162
    :try_start_43
    const-string v3, "STREAM"

    invoke-static {p1, v3}, Lapp/sensibo/morphe/key/PowerListener;->requireSuccess(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;)V

    .line 163
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "HTTP connected, awaiting handshake r"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V

    .line 164
    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerListener;->body(Ljavax/net/ssl/HttpsURLConnection;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_62
    .catchall {:try_start_43 .. :try_end_62} :catchall_14d

    .line 166
    :cond_62
    :goto_62
    :try_start_62
    iget-wide v4, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v4, p2, v4

    if-nez v4, :cond_127

    invoke-static {v3}, Lapp/sensibo/morphe/key/PowerListener;->readLine(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_127

    .line 167
    const-string v5, "event:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_80

    .line 168
    const/4 v0, 0x6

    invoke-virtual {v4, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    goto :goto_62

    .line 169
    :cond_80
    const-string v5, "data:"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_ac

    .line 170
    const/4 v5, 0x5

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const/16 v5, 0xa

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 171
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    const v5, 0x1f400

    if-gt v4, v5, :cond_a4

    goto :goto_62

    :cond_a4
    new-instance p2, Ljava/io/IOException;

    const-string p3, "Oversized stream event"

    invoke-direct {p2, p3}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 172
    :cond_ac
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_62

    .line 173
    const-string v4, "hello"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_e1

    .line 174
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Connected r"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "; checking enabled devices"

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V

    .line 175
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->historyWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v4, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda2;

    invoke-direct {v4, p0, p2, p3}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda2;-><init>(Lapp/sensibo/morphe/key/PowerListener;J)V

    invoke-interface {v0, v4}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    goto :goto_11f

    .line 176
    :cond_e1
    const-string v4, "resync"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_104

    .line 177
    const-string p2, "Server requested stream resync"

    invoke-static {p2}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_ee
    .catchall {:try_start_62 .. :try_end_ee} :catchall_13e

    .line 190
    if-eqz v3, :cond_f3

    :try_start_f0
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_f3
    .catchall {:try_start_f0 .. :try_end_f3} :catchall_14d

    .line 192
    :cond_f3
    iget-object p2, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter p2

    .line 193
    :try_start_f6
    iget-object p3, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    if-ne p3, p1, :cond_fc

    iput-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    .line 194
    :cond_fc
    monitor-exit p2
    :try_end_fd
    .catchall {:try_start_f6 .. :try_end_fd} :catchall_101

    .line 195
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 178
    return-void

    .line 194
    :catchall_101
    move-exception p1

    :try_start_102
    monitor-exit p2
    :try_end_103
    .catchall {:try_start_102 .. :try_end_103} :catchall_101

    throw p1

    .line 179
    :cond_104
    :try_start_104
    const-string v4, "changed"

    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0
    :try_end_10a
    .catchall {:try_start_104 .. :try_end_10a} :catchall_13e

    if-eqz v0, :cond_11f

    .line 181
    :try_start_10c
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0, p2, p3}, Lapp/sensibo/morphe/key/PowerListener;->changed(Lorg/json/JSONObject;J)V
    :try_end_118
    .catch Lorg/json/JSONException; {:try_start_10c .. :try_end_118} :catch_119
    .catchall {:try_start_10c .. :try_end_118} :catchall_13e

    .line 184
    goto :goto_11f

    .line 182
    :catch_119
    move-exception v0

    .line 183
    :try_start_11a
    const-string v0, "SKIP unreadable stream data"

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 186
    :cond_11f
    :goto_11f
    const-string v0, ""

    .line 187
    const/4 v4, 0x0

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->setLength(I)V
    :try_end_125
    .catchall {:try_start_11a .. :try_end_125} :catchall_13e

    goto/16 :goto_62

    .line 190
    :cond_127
    if-eqz v3, :cond_12c

    :try_start_129
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_12c
    .catchall {:try_start_129 .. :try_end_12c} :catchall_14d

    .line 192
    :cond_12c
    iget-object p2, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter p2

    .line 193
    :try_start_12f
    iget-object p3, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    if-ne p3, p1, :cond_135

    iput-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    .line 194
    :cond_135
    monitor-exit p2
    :try_end_136
    .catchall {:try_start_12f .. :try_end_136} :catchall_13b

    .line 195
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 196
    nop

    .line 197
    return-void

    .line 194
    :catchall_13b
    move-exception p1

    :try_start_13c
    monitor-exit p2
    :try_end_13d
    .catchall {:try_start_13c .. :try_end_13d} :catchall_13b

    throw p1

    .line 164
    :catchall_13e
    move-exception p2

    if-eqz v3, :cond_149

    :try_start_141
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_144
    .catchall {:try_start_141 .. :try_end_144} :catchall_145

    goto :goto_149

    :catchall_145
    move-exception p3

    :try_start_146
    invoke-virtual {p2, p3}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_149
    :goto_149
    throw p2
    :try_end_14a
    .catchall {:try_start_146 .. :try_end_14a} :catchall_14d

    .line 161
    :catchall_14a
    move-exception p2

    :try_start_14b
    monitor-exit v3
    :try_end_14c
    .catchall {:try_start_14b .. :try_end_14c} :catchall_14a

    :try_start_14c
    throw p2
    :try_end_14d
    .catchall {:try_start_14c .. :try_end_14d} :catchall_14d

    .line 192
    :catchall_14d
    move-exception p2

    iget-object p3, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter p3

    .line 193
    :try_start_151
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    if-ne v0, p1, :cond_157

    iput-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    .line 194
    :cond_157
    monitor-exit p3
    :try_end_158
    .catchall {:try_start_151 .. :try_end_158} :catchall_15c

    .line 195
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 196
    throw p2

    .line 194
    :catchall_15c
    move-exception p1

    :try_start_15d
    monitor-exit p3
    :try_end_15e
    .catchall {:try_start_15d .. :try_end_15e} :catchall_15c

    throw p1

    .line 153
    :cond_15f
    :goto_15f
    return-void
.end method

.method private declared-synchronized notice(Ljava/lang/String;)V
    .registers 8

    monitor-enter p0

    .line 382
    :try_start_1
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 383
    iget-wide v2, p0, Lapp/sensibo/morphe/key/PowerListener;->lastNotice:J

    sub-long v2, v0, v2

    const-wide/32 v4, 0xea60

    cmp-long v2, v2, v4

    if-lez v2, :cond_15

    .line 384
    iput-wide v0, p0, Lapp/sensibo/morphe/key/PowerListener;->lastNotice:J

    .line 385
    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerBridge;->notice(Ljava/lang/String;)V
    :try_end_15
    .catchall {:try_start_1 .. :try_end_15} :catchall_17

    .line 387
    :cond_15
    monitor-exit p0

    return-void

    .line 381
    :catchall_17
    move-exception p1

    :try_start_18
    monitor-exit p0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_17

    throw p1
.end method

.method static open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljavax/net/ssl/HttpsURLConnection;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 391
    new-instance v0, Ljava/net/URL;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://home.sensibo.com/api/v2"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object p0

    check-cast p0, Ljavax/net/ssl/HttpsURLConnection;

    .line 392
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;->setInstanceFollowRedirects(Z)V

    .line 393
    const/16 v0, 0x2710

    invoke-virtual {p0, v0}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 394
    invoke-virtual {p0, p4}, Ljavax/net/ssl/HttpsURLConnection;->setReadTimeout(I)V

    .line 395
    invoke-virtual {p0, p2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 396
    const-string p2, "X-Api-Key"

    invoke-virtual {p0, p2, p1}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 397
    const-string p1, "Accept"

    invoke-virtual {p0, p1, p3}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    const-string p1, "Accept-Encoding"

    const-string p2, "gzip"

    invoke-virtual {p0, p1, p2}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 399
    return-object p0
.end method

.method private putEnabled(Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;)V
    .registers 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 304
    move-object/from16 v2, p1

    move-object/from16 v0, p8

    const-string v8, " syncNow="

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/pods/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, "/smartmode"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v3, 0x2710

    const-string v9, "PUT"

    const-string v4, "application/json"

    move-object/from16 v5, p2

    invoke-static {v1, v5, v9, v4, v3}, Lapp/sensibo/morphe/key/PowerListener;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object v1

    .line 306
    :try_start_2b
    invoke-static/range {p7 .. p7}, Lapp/sensibo/morphe/key/PowerListener;->updateBody(Z)[B

    move-result-object v10

    .line 307
    const-string v3, "Content-Type"

    invoke-virtual {v1, v3, v4}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 308
    const/4 v11, 0x1

    invoke-virtual {v1, v11}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    .line 309
    array-length v3, v10

    invoke-virtual {v1, v3}, Ljavax/net/ssl/HttpsURLConnection;->setFixedLengthStreamingMode(I)V
    :try_end_3c
    .catchall {:try_start_2b .. :try_end_3c} :catchall_230

    .line 310
    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move-object v3, v2

    move-object v2, v1

    move-object/from16 v1, p0

    :try_start_44
    invoke-direct/range {v1 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->attachRequest(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;JJ)Z

    move-result v12
    :try_end_48
    .catchall {:try_start_44 .. :try_end_48} :catchall_22d

    move-object v7, v2

    if-nez v12, :cond_75

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    :try_start_53
    invoke-direct/range {v1 .. v6}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "CANCEL before PUT: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_71
    .catchall {:try_start_53 .. :try_end_71} :catchall_22b

    .line 333
    invoke-direct {v1, v7}, Lapp/sensibo/morphe/key/PowerListener;->releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 310
    return-void

    .line 311
    :cond_75
    move-object/from16 v1, p0

    :try_start_77
    invoke-static/range {p7 .. p7}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "PUT preparing Climate React "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "; sync ON"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 312
    invoke-virtual {v7}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v12
    :try_end_9f
    .catchall {:try_start_77 .. :try_end_9f} :catchall_22b

    .line 313
    move-object/from16 v2, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    :try_start_a5
    invoke-direct/range {v1 .. v6}, Lapp/sensibo/morphe/key/PowerListener;->active(Ljava/lang/String;JJ)Z

    move-result v13

    if-nez v13, :cond_da

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v3, p3

    move-wide/from16 v5, p5

    invoke-direct/range {v1 .. v6}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "CANCEL before sending: "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_d1
    .catchall {:try_start_a5 .. :try_end_d1} :catchall_21e

    .line 316
    if-eqz v12, :cond_d6

    :try_start_d3
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_d6
    .catchall {:try_start_d3 .. :try_end_d6} :catchall_22b

    .line 333
    :cond_d6
    invoke-direct {v1, v7}, Lapp/sensibo/morphe/key/PowerListener;->releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 313
    return-void

    .line 314
    :cond_da
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    :try_start_de
    invoke-virtual {v12, v10}, Ljava/io/OutputStream;->write([B)V

    .line 315
    iget-object v3, v1, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v4, 0x0

    invoke-interface {v3, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v13

    cmp-long v3, v13, v4

    const/4 v6, 0x0

    if-lez v3, :cond_f0

    move v3, v11

    goto :goto_f1

    :cond_f0
    move v3, v6

    :goto_f1
    invoke-static {v3}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v3

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    const-string v13, "PUT sent enabled="

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    move/from16 v13, p7

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_119
    .catchall {:try_start_de .. :try_end_119} :catchall_21e

    .line 316
    if-eqz v12, :cond_11e

    :try_start_11b
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V

    .line 317
    :cond_11e
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Lapp/sensibo/morphe/key/PowerListener;->requireSuccess(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;)V

    .line 318
    invoke-static {v7}, Lapp/sensibo/morphe/key/PowerListener;->body(Ljavax/net/ssl/HttpsURLConnection;)Ljava/io/InputStream;

    move-result-object v3
    :try_end_136
    .catchall {:try_start_11b .. :try_end_136} :catchall_22b

    .line 319
    :try_start_136
    invoke-static {v3}, Lapp/sensibo/morphe/key/PowerListener;->readBody(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object v9

    .line 320
    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    const/4 v12, 0x0

    if-eqz v10, :cond_147

    move-object v10, v12

    goto :goto_14c

    :cond_147
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v9}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 321
    :goto_14c
    if-nez v10, :cond_150

    move-object v9, v12

    goto :goto_156

    :cond_150
    const-string v9, "result"

    invoke-virtual {v10, v9}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v9

    .line 322
    :goto_156
    if-nez v9, :cond_15a

    move-object v9, v12

    goto :goto_160

    :cond_15a
    const-string v14, "enabled"

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v9

    .line 323
    :goto_160
    if-eqz v10, :cond_172

    const-string v14, "failure"

    const-string v15, "status"

    invoke-virtual {v10, v15}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v14, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_172

    move v10, v11

    goto :goto_173

    :cond_172
    move v10, v6

    .line 324
    :goto_173
    if-eqz v10, :cond_178

    const-string v14, "REJECTED"

    goto :goto_18e

    :cond_178
    instance-of v14, v9, Ljava/lang/Boolean;

    if-eqz v14, :cond_18c

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    invoke-virtual {v9, v14}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_189

    const-string v14, "MATCH"

    goto :goto_18e

    :cond_189
    const-string v14, "MISMATCH"

    goto :goto_18e

    :cond_18c
    const-string v14, "HTTP accepted; state not reported"

    .line 325
    :goto_18e
    invoke-static {v13}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v13

    instance-of v15, v9, Ljava/lang/Boolean;

    if-eqz v15, :cond_199

    move-object v12, v9

    check-cast v12, Ljava/lang/Boolean;

    :cond_199
    invoke-static {v12}, Lapp/sensibo/morphe/key/SyncLog;->stateOf(Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v9

    iget-object v12, v1, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    .line 326
    invoke-interface {v12, v2, v4, v5}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v15

    cmp-long v2, v15, v4

    if-lez v2, :cond_1a9

    move v2, v11

    goto :goto_1aa

    :cond_1a9
    move v2, v6

    :goto_1aa
    invoke-static {v2}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v2

    iget-wide v4, v1, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v4, p5, v4

    if-eqz v4, :cond_1b5

    goto :goto_1b6

    :cond_1b5
    move v11, v6

    :goto_1b6
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, "PUT "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " requested="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v4, " returned="

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v2, " revisionChanged="

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 324
    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 327
    if-nez v10, :cond_209

    .line 330
    const-string v0, "MorphePowerSync"

    const-string v2, "Climate React toggle accepted"

    invoke-static {v0, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_1ff
    .catchall {:try_start_136 .. :try_end_1ff} :catchall_211

    .line 331
    if-eqz v3, :cond_204

    :try_start_201
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_204
    .catchall {:try_start_201 .. :try_end_204} :catchall_22b

    .line 333
    :cond_204
    invoke-direct {v1, v7}, Lapp/sensibo/morphe/key/PowerListener;->releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 334
    nop

    .line 335
    return-void

    .line 328
    :cond_209
    :try_start_209
    new-instance v0, Ljava/io/IOException;

    const-string v2, "Rejected Climate React toggle"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_211
    .catchall {:try_start_209 .. :try_end_211} :catchall_211

    .line 318
    :catchall_211
    move-exception v0

    move-object v2, v0

    if-eqz v3, :cond_21d

    :try_start_215
    invoke-virtual {v3}, Ljava/io/InputStream;->close()V
    :try_end_218
    .catchall {:try_start_215 .. :try_end_218} :catchall_219

    goto :goto_21d

    :catchall_219
    move-exception v0

    :try_start_21a
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_21d
    :goto_21d
    throw v2
    :try_end_21e
    .catchall {:try_start_21a .. :try_end_21e} :catchall_22b

    .line 312
    :catchall_21e
    move-exception v0

    move-object v2, v0

    if-eqz v12, :cond_22a

    :try_start_222
    invoke-virtual {v12}, Ljava/io/OutputStream;->close()V
    :try_end_225
    .catchall {:try_start_222 .. :try_end_225} :catchall_226

    goto :goto_22a

    :catchall_226
    move-exception v0

    :try_start_227
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_22a
    :goto_22a
    throw v2
    :try_end_22b
    .catchall {:try_start_227 .. :try_end_22b} :catchall_22b

    .line 333
    :catchall_22b
    move-exception v0

    goto :goto_234

    :catchall_22d
    move-exception v0

    move-object v7, v2

    goto :goto_234

    :catchall_230
    move-exception v0

    move-object v7, v1

    move-object/from16 v1, p0

    :goto_234
    invoke-direct {v1, v7}, Lapp/sensibo/morphe/key/PowerListener;->releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V

    .line 334
    throw v0
.end method

.method static readBody(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 428
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 429
    const/16 v1, 0x1000

    new-array v1, v1, [B

    .line 431
    :goto_9
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_27

    .line 432
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v3

    add-int/2addr v3, v2

    const v4, 0x3e800

    if-gt v3, v4, :cond_1f

    .line 433
    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_9

    .line 432
    :cond_1f
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Oversized API response"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 435
    :cond_27
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static readLine(Ljava/io/InputStream;)Ljava/lang/String;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 418
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    .line 420
    :cond_5
    :goto_5
    invoke-virtual {p0}, Ljava/io/InputStream;->read()I

    move-result v1

    const/4 v2, -0x1

    if-eq v1, v2, :cond_29

    const/16 v3, 0xa

    if-eq v1, v3, :cond_29

    .line 421
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result v2

    const v3, 0x8000

    if-ge v2, v3, :cond_21

    .line 422
    const/16 v2, 0xd

    if-eq v1, v2, :cond_5

    invoke-virtual {v0, v1}, Ljava/io/ByteArrayOutputStream;->write(I)V

    goto :goto_5

    .line 421
    :cond_21
    new-instance p0, Ljava/io/IOException;

    const-string v0, "Oversized stream line"

    invoke-direct {p0, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 424
    :cond_29
    if-ne v1, v2, :cond_33

    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->size()I

    move-result p0

    if-nez p0, :cond_33

    const/4 p0, 0x0

    goto :goto_39

    :cond_33
    const-string p0, "UTF-8"

    invoke-virtual {v0, p0}, Ljava/io/ByteArrayOutputStream;->toString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :goto_39
    return-object p0
.end method

.method private reconcile(Ljava/lang/String;JJILjava/lang/String;)V
    .registers 38

    .line 245
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move/from16 v0, p6

    move-object/from16 v8, p7

    const-string v10, "MorphePowerSync"

    const-string v11, "Waiting"

    const-string v12, " after "

    const-string v13, "Finished"

    const-string v14, "ms"

    .line 246
    const-string v3, "credentials"

    .line 247
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15

    .line 248
    nop

    .line 250
    const/16 v17, 0x1

    const-wide/32 v18, 0xf4240

    :try_start_1e
    invoke-direct/range {p0 .. p5}, Lapp/sensibo/morphe/key/PowerListener;->active(Ljava/lang/String;JJ)Z

    move-result v5
    :try_end_22
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_1e .. :try_end_22} :catch_62d
    .catch Ljava/lang/Exception; {:try_start_1e .. :try_end_22} :catch_5ab
    .catchall {:try_start_1e .. :try_end_22} :catchall_5a0

    if-nez v5, :cond_a0

    :try_start_24
    invoke-direct/range {p0 .. p5}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "CANCEL "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_42
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_24 .. :try_end_42} :catch_93
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_42} :catch_87
    .catchall {:try_start_24 .. :try_end_42} :catchall_7c

    .line 297
    nop

    .line 298
    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_54

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_54
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v15

    div-long v0, v0, v18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 250
    return-void

    .line 297
    :catchall_7c
    move-exception v0

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v4, 0x0

    :goto_82
    const/4 v13, 0x0

    const/16 v17, 0x0

    goto/16 :goto_6ba

    .line 290
    :catch_87
    move-exception v0

    move-object v5, v3

    move-object v3, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v4, 0x0

    :goto_8f
    const/4 v9, 0x0

    :goto_90
    const/4 v13, 0x0

    goto/16 :goto_5b5

    .line 286
    :catch_93
    move-exception v0

    move-object v5, v3

    move-object v3, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v4, 0x0

    :goto_9b
    const/4 v13, 0x0

    const/16 v17, 0x0

    goto/16 :goto_638

    .line 251
    :cond_a0
    :try_start_a0
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    move-wide/from16 v20, v5

    iget-wide v4, v1, Lapp/sensibo/morphe/key/PowerListener;->historyNotBefore:J
    :try_end_a8
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_a0 .. :try_end_a8} :catch_62d
    .catch Ljava/lang/Exception; {:try_start_a0 .. :try_end_a8} :catch_5ab
    .catchall {:try_start_a0 .. :try_end_a8} :catchall_5a0

    cmp-long v4, v20, v4

    if-gez v4, :cond_106

    :try_start_ac
    iget-wide v4, v1, Lapp/sensibo/morphe/key/PowerListener;->historyNotBefore:J

    invoke-static {v4, v5}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v0

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    const-string v5, "SKIP rate limit until "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_cc
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_ac .. :try_end_cc} :catch_93
    .catch Ljava/lang/Exception; {:try_start_ac .. :try_end_cc} :catch_87
    .catchall {:try_start_ac .. :try_end_cc} :catchall_7c

    .line 297
    nop

    .line 298
    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_de

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_de
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v15

    div-long v0, v0, v18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 251
    return-void

    .line 252
    :cond_106
    :try_start_106
    iget-object v4, v1, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {v4}, Lapp/sensibo/morphe/key/CredentialStore;->read()[B

    move-result-object v4
    :try_end_10c
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_106 .. :try_end_10c} :catch_62d
    .catch Ljava/lang/Exception; {:try_start_106 .. :try_end_10c} :catch_5ab
    .catchall {:try_start_106 .. :try_end_10c} :catchall_5a0

    .line 253
    move-object v5, v3

    :try_start_10d
    new-instance v3, Ljava/lang/String;

    sget-object v6, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v3, v4, v6}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 255
    iget-wide v6, v1, Lapp/sensibo/morphe/key/PowerListener;->acceptingSince:J
    :try_end_116
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_10d .. :try_end_116} :catch_594
    .catch Ljava/lang/Exception; {:try_start_10d .. :try_end_116} :catch_58a
    .catchall {:try_start_10d .. :try_end_116} :catchall_57f

    move-object/from16 v21, v10

    move-wide/from16 v9, p2

    :try_start_11a
    invoke-static {v6, v7, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v6

    move-object/from16 v22, v3

    iget-object v3, v1, Lapp/sensibo/morphe/key/PowerListener;->watermarks:Ljava/util/Map;
    :try_end_122
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_11a .. :try_end_122} :catch_575
    .catch Ljava/lang/Exception; {:try_start_11a .. :try_end_122} :catch_56b
    .catchall {:try_start_11a .. :try_end_122} :catchall_57f

    const-wide/16 v23, 0x0

    :try_start_124
    invoke-static/range {v23 .. v24}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-interface {v3, v2, v1}, Ljava/util/Map;->getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Long;
    :try_end_12e
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_124 .. :try_end_12e} :catch_567
    .catch Ljava/lang/Exception; {:try_start_124 .. :try_end_12e} :catch_563
    .catchall {:try_start_124 .. :try_end_12e} :catchall_55f

    :try_start_12e
    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v6, v7, v1, v2}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v24

    .line 256
    const-string v29, "GET history"
    :try_end_138
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_12e .. :try_end_138} :catch_559
    .catch Ljava/lang/Exception; {:try_start_12e .. :try_end_138} :catch_553
    .catchall {:try_start_12e .. :try_end_138} :catchall_54d

    .line 257
    add-int/lit8 v1, v0, 0x1

    :try_start_13a
    invoke-static/range {v24 .. v25}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v5, "GET history attempt="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v3, " ignoreThrough="

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_162
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_13a .. :try_end_162} :catch_53a
    .catch Ljava/lang/Exception; {:try_start_13a .. :try_end_162} :catch_528
    .catchall {:try_start_13a .. :try_end_162} :catchall_54d

    .line 258
    move-wide v1, v9

    move-object v10, v4

    move-wide v4, v1

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v6, p4

    move-object/from16 v3, v22

    :try_start_16d
    invoke-direct/range {v1 .. v8}, Lapp/sensibo/morphe/key/PowerListener;->history(Ljava/lang/String;Ljava/lang/String;JJLjava/lang/String;)Lorg/json/JSONArray;

    move-result-object v23

    .line 259
    invoke-direct/range {p0 .. p5}, Lapp/sensibo/morphe/key/PowerListener;->active(Ljava/lang/String;JJ)Z

    move-result v4
    :try_end_175
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_16d .. :try_end_175} :catch_51e
    .catch Ljava/lang/Exception; {:try_start_16d .. :try_end_175} :catch_514
    .catchall {:try_start_16d .. :try_end_175} :catchall_50b

    if-nez v4, :cond_1f4

    :try_start_177
    invoke-direct/range {p0 .. p5}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v4, "CANCEL after history: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_195
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_177 .. :try_end_195} :catch_1e8
    .catch Ljava/lang/Exception; {:try_start_177 .. :try_end_195} :catch_1dc
    .catchall {:try_start_177 .. :try_end_195} :catchall_1d4

    .line 297
    if-eqz v10, :cond_19b

    const/4 v3, 0x0

    invoke-static {v10, v3}, Ljava/util/Arrays;->fill([BB)V

    .line 298
    :cond_19b
    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1ac

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_1ac
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v15

    div-long v0, v0, v18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 259
    return-void

    .line 297
    :catchall_1d4
    move-exception v0

    move-object v4, v10

    move-object/from16 v23, v11

    :goto_1d8
    move-object/from16 v24, v13

    goto/16 :goto_82

    .line 290
    :catch_1dc
    move-exception v0

    move-object v4, v10

    move-object/from16 v23, v11

    :goto_1e0
    move-object/from16 v24, v13

    :goto_1e2
    move-object/from16 v3, v21

    move-object/from16 v5, v29

    goto/16 :goto_8f

    .line 286
    :catch_1e8
    move-exception v0

    move-object v4, v10

    move-object/from16 v23, v11

    :goto_1ec
    move-object/from16 v24, v13

    :goto_1ee
    move-object/from16 v3, v21

    move-object/from16 v5, v29

    goto/16 :goto_9b

    .line 260
    :cond_1f4
    if-nez v23, :cond_277

    :try_start_1f6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v3, "SKIP missing history array"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_20c
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_1f6 .. :try_end_20c} :catch_266
    .catch Ljava/lang/Exception; {:try_start_1f6 .. :try_end_20c} :catch_258
    .catchall {:try_start_1f6 .. :try_end_20c} :catchall_24b

    .line 297
    if-eqz v10, :cond_212

    const/4 v9, 0x0

    invoke-static {v10, v9}, Ljava/util/Arrays;->fill([BB)V

    .line 298
    :cond_212
    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_223

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_223
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v15

    div-long v0, v0, v18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 260
    return-void

    .line 297
    :catchall_24b
    move-exception v0

    const/4 v9, 0x0

    move/from16 v17, v9

    move-object v4, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move/from16 v13, v17

    goto/16 :goto_6ba

    .line 290
    :catch_258
    move-exception v0

    const/4 v9, 0x0

    move-object v4, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    move-object/from16 v5, v29

    move v13, v9

    goto/16 :goto_5b5

    .line 286
    :catch_266
    move-exception v0

    const/4 v9, 0x0

    move/from16 v17, v9

    move-object v4, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    move-object/from16 v5, v29

    move/from16 v13, v17

    goto/16 :goto_638

    .line 261
    :cond_277
    const/4 v9, 0x0

    :try_start_278
    new-instance v28, Ljava/lang/StringBuilder;

    invoke-direct/range {v28 .. v28}, Ljava/lang/StringBuilder;-><init>()V

    .line 262
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v26

    invoke-static/range {v23 .. v28}, Lapp/sensibo/morphe/key/PowerEvent;->inspect(Lorg/json/JSONArray;JJLjava/lang/StringBuilder;)Lapp/sensibo/morphe/key/PowerEvent;

    move-result-object v4

    move-wide/from16 v5, v24

    .line 263
    invoke-virtual/range {v23 .. v23}, Lorg/json/JSONArray;->length()I

    move-result v7
    :try_end_28b
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_278 .. :try_end_28b} :catch_502
    .catch Ljava/lang/Exception; {:try_start_278 .. :try_end_28b} :catch_4f8
    .catchall {:try_start_278 .. :try_end_28b} :catchall_4f1

    if-eqz v4, :cond_2d0

    :try_start_28d
    iget-object v9, v4, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;

    if-nez v9, :cond_296

    move-object/from16 v22, v3

    move-object/from16 v23, v11

    goto :goto_2d4

    :cond_296
    iget-object v9, v4, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    invoke-static {v9}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v9

    move-object/from16 v22, v3

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V
    :try_end_2a7
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_28d .. :try_end_2a7} :catch_2ca
    .catch Ljava/lang/Exception; {:try_start_28d .. :try_end_2a7} :catch_2c4
    .catchall {:try_start_28d .. :try_end_2a7} :catchall_2be

    move-object/from16 v23, v11

    :try_start_2a9
    const-string v11, "AC "

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3
    :try_end_2b7
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_2a9 .. :try_end_2b7} :catch_2bc
    .catch Ljava/lang/Exception; {:try_start_2a9 .. :try_end_2b7} :catch_2ba
    .catchall {:try_start_2a9 .. :try_end_2b7} :catchall_2b8

    goto :goto_2d6

    .line 297
    :catchall_2b8
    move-exception v0

    goto :goto_2c1

    .line 290
    :catch_2ba
    move-exception v0

    goto :goto_2c7

    .line 286
    :catch_2bc
    move-exception v0

    goto :goto_2cd

    .line 297
    :catchall_2be
    move-exception v0

    move-object/from16 v23, v11

    :goto_2c1
    move-object v4, v10

    goto/16 :goto_1d8

    .line 290
    :catch_2c4
    move-exception v0

    move-object/from16 v23, v11

    :goto_2c7
    move-object v4, v10

    goto/16 :goto_1e0

    .line 286
    :catch_2ca
    move-exception v0

    move-object/from16 v23, v11

    :goto_2cd
    move-object v4, v10

    goto/16 :goto_1ec

    .line 263
    :cond_2d0
    move-object/from16 v22, v3

    move-object/from16 v23, v11

    :goto_2d4
    :try_start_2d4
    const-string v3, "SKIP"

    :goto_2d6
    invoke-static/range {v28 .. v28}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11
    :try_end_2e3
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_2d4 .. :try_end_2e3} :catch_4ef
    .catch Ljava/lang/Exception; {:try_start_2d4 .. :try_end_2e3} :catch_4ed
    .catchall {:try_start_2d4 .. :try_end_2e3} :catchall_4eb

    move-object/from16 v24, v13

    :try_start_2e5
    const-string v13, "rows="

    invoke-virtual {v11, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v7

    const-string v11, " "

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    const-string v7, " \u2022 "

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 266
    invoke-static {v5, v6, v4}, Lapp/sensibo/morphe/key/PowerEvent;->advanceWatermark(JLapp/sensibo/morphe/key/PowerEvent;)J

    move-result-wide v25
    :try_end_30e
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_2e5 .. :try_end_30e} :catch_4e9
    .catch Ljava/lang/Exception; {:try_start_2e5 .. :try_end_30e} :catch_4e7
    .catchall {:try_start_2e5 .. :try_end_30e} :catchall_4e5

    .line 267
    cmp-long v3, v25, v5

    if-lez v3, :cond_353

    .line 268
    :try_start_312
    iget-object v3, v1, Lapp/sensibo/morphe/key/PowerListener;->watermarks:Ljava/util/Map;

    invoke-static/range {v25 .. v26}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-interface {v3, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 269
    invoke-static/range {v25 .. v26}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v4, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;

    if-nez v5, :cond_326

    const-string v5, " (veto)"

    goto :goto_328

    :cond_326
    const-string v5, " (consumed before PUT)"

    :goto_328
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    const-string v7, "Ignore through "

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    goto :goto_353

    .line 297
    :catchall_347
    move-exception v0

    :goto_348
    move-object v4, v10

    goto/16 :goto_82

    .line 290
    :catch_34b
    move-exception v0

    :goto_34c
    move-object v4, v10

    goto/16 :goto_1e2

    .line 286
    :catch_34f
    move-exception v0

    :goto_350
    move-object v4, v10

    goto/16 :goto_1ee

    .line 271
    :cond_353
    :goto_353
    if-eqz v4, :cond_359

    iget-object v3, v4, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;
    :try_end_357
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_312 .. :try_end_357} :catch_34f
    .catch Ljava/lang/Exception; {:try_start_312 .. :try_end_357} :catch_34b
    .catchall {:try_start_312 .. :try_end_357} :catchall_347

    if-nez v3, :cond_3e7

    :cond_359
    :try_start_359
    sget-object v3, Lapp/sensibo/morphe/key/PowerListener;->RETRIES_MS:[J

    array-length v3, v3
    :try_end_35c
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_359 .. :try_end_35c} :catch_4e9
    .catch Ljava/lang/Exception; {:try_start_359 .. :try_end_35c} :catch_4e7
    .catchall {:try_start_359 .. :try_end_35c} :catchall_4e5

    if-ge v0, v3, :cond_3e7

    .line 272
    :try_start_35e
    sget-object v3, Lapp/sensibo/morphe/key/PowerListener;->RETRIES_MS:[J

    aget-wide v3, v3, v0

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "RETRY in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_380
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_35e .. :try_end_380} :catch_3de
    .catch Ljava/lang/Exception; {:try_start_35e .. :try_end_380} :catch_3d5
    .catchall {:try_start_35e .. :try_end_380} :catchall_3cc

    .line 273
    nop

    .line 274
    :try_start_381
    iget-object v9, v1, Lapp/sensibo/morphe/key/PowerListener;->historyWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;

    move-wide/from16 v3, p2

    move-wide/from16 v5, p4

    move/from16 v7, p6

    invoke-direct/range {v0 .. v8}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda7;-><init>(Lapp/sensibo/morphe/key/PowerListener;Ljava/lang/String;JJILjava/lang/String;)V

    move-object v1, v0

    move v0, v7

    sget-object v2, Lapp/sensibo/morphe/key/PowerListener;->RETRIES_MS:[J

    aget-wide v2, v2, v0

    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    invoke-interface {v9, v1, v2, v3, v0}, Ljava/util/concurrent/ScheduledExecutorService;->schedule(Ljava/lang/Runnable;JLjava/util/concurrent/TimeUnit;)Ljava/util/concurrent/ScheduledFuture;
    :try_end_399
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_381 .. :try_end_399} :catch_3bd
    .catch Ljava/lang/Exception; {:try_start_381 .. :try_end_399} :catch_3ad
    .catchall {:try_start_381 .. :try_end_399} :catchall_3a2

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    const/4 v13, 0x0

    goto/16 :goto_4b2

    .line 297
    :catchall_3a2
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    move-object v4, v10

    const/4 v13, 0x0

    goto/16 :goto_6ba

    .line 290
    :catch_3ad
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    move-object v4, v10

    move/from16 v9, v17

    move-object/from16 v3, v21

    move-object/from16 v5, v29

    goto/16 :goto_90

    .line 286
    :catch_3bd
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    move-object v4, v10

    move-object/from16 v3, v21

    move-object/from16 v5, v29

    const/4 v13, 0x0

    goto/16 :goto_638

    .line 297
    :catchall_3cc
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    goto/16 :goto_348

    .line 290
    :catch_3d5
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    goto/16 :goto_34c

    .line 286
    :catch_3de
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    goto/16 :goto_350

    .line 276
    :cond_3e7
    if-eqz v4, :cond_49d

    .line 277
    :try_start_3e9
    iget-object v0, v4, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;
    :try_end_3eb
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_3e9 .. :try_end_3eb} :catch_494
    .catch Ljava/lang/Exception; {:try_start_3e9 .. :try_end_3eb} :catch_48b
    .catchall {:try_start_3e9 .. :try_end_3eb} :catchall_482

    if-eqz v0, :cond_469

    .line 278
    :try_start_3ed
    iget-object v0, v4, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PUT Climate React "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11
    :try_end_40a
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_3ed .. :try_end_40a} :catch_45a
    .catch Ljava/lang/Exception; {:try_start_3ed .. :try_end_40a} :catch_44c
    .catchall {:try_start_3ed .. :try_end_40a} :catchall_482

    .line 279
    :try_start_40a
    iget-object v0, v4, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8
    :try_end_410
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_40a .. :try_end_410} :catch_43c
    .catch Ljava/lang/Exception; {:try_start_40a .. :try_end_410} :catch_42d
    .catchall {:try_start_40a .. :try_end_410} :catchall_482

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-wide/from16 v4, p2

    move-wide/from16 v6, p4

    move-object/from16 v9, p7

    move-object/from16 v3, v22

    const/4 v13, 0x0

    :try_start_41d
    invoke-direct/range {v1 .. v9}, Lapp/sensibo/morphe/key/PowerListener;->putEnabled(Ljava/lang/String;Ljava/lang/String;JJZLjava/lang/String;)V
    :try_end_420
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_41d .. :try_end_420} :catch_42a
    .catch Ljava/lang/Exception; {:try_start_41d .. :try_end_420} :catch_427
    .catchall {:try_start_41d .. :try_end_420} :catchall_423

    move-object v8, v9

    goto/16 :goto_4b0

    .line 297
    :catchall_423
    move-exception v0

    move-object v8, v9

    goto/16 :goto_511

    .line 290
    :catch_427
    move-exception v0

    move-object v8, v9

    goto :goto_435

    .line 286
    :catch_42a
    move-exception v0

    move-object v8, v9

    goto :goto_444

    .line 290
    :catch_42d
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    const/4 v13, 0x0

    :goto_435
    move-object v4, v10

    move-object v5, v11

    move v9, v13

    move-object/from16 v3, v21

    goto/16 :goto_5b5

    .line 286
    :catch_43c
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    const/4 v13, 0x0

    :goto_444
    move-object v4, v10

    move-object v5, v11

    move/from16 v17, v13

    move-object/from16 v3, v21

    goto/16 :goto_638

    .line 290
    :catch_44c
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    const/4 v13, 0x0

    move-object v4, v10

    move v9, v13

    move-object/from16 v3, v21

    goto/16 :goto_536

    .line 286
    :catch_45a
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    const/4 v13, 0x0

    move-object v4, v10

    move/from16 v17, v13

    move-object/from16 v3, v21

    goto/16 :goto_549

    .line 281
    :cond_469
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    const/4 v13, 0x0

    :try_start_470
    const-string v0, "History had no eligible manual power transition"
    :try_end_472
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_470 .. :try_end_472} :catch_47d
    .catch Ljava/lang/Exception; {:try_start_470 .. :try_end_472} :catch_478
    .catchall {:try_start_470 .. :try_end_472} :catchall_4df

    move-object/from16 v3, v21

    :try_start_474
    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_4b0

    .line 290
    :catch_478
    move-exception v0

    move-object/from16 v3, v21

    goto/16 :goto_51c

    .line 286
    :catch_47d
    move-exception v0

    move-object/from16 v3, v21

    goto/16 :goto_526

    .line 297
    :catchall_482
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    goto/16 :goto_510

    .line 290
    :catch_48b
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    goto/16 :goto_519

    .line 286
    :catch_494
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    goto/16 :goto_523

    .line 283
    :cond_49d
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v8, p7

    move-object/from16 v3, v21

    const/4 v13, 0x0

    sget-object v4, Lapp/sensibo/morphe/key/PowerListener;->RETRIES_MS:[J

    array-length v4, v4

    if-ne v0, v4, :cond_4b0

    .line 284
    const-string v0, "History did not expose a new confirmed transition"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_4b0
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_474 .. :try_end_4b0} :catch_4e3
    .catch Ljava/lang/Exception; {:try_start_474 .. :try_end_4b0} :catch_4e1
    .catchall {:try_start_474 .. :try_end_4b0} :catchall_4df

    .line 297
    :cond_4b0
    :goto_4b0
    move/from16 v17, v13

    :goto_4b2
    if-eqz v10, :cond_4b7

    invoke-static {v10, v13}, Ljava/util/Arrays;->fill([BB)V

    .line 298
    :cond_4b7
    if-nez v17, :cond_4ca

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4ca

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_4ca
    if-eqz v17, :cond_4cf

    move-object/from16 v11, v23

    goto :goto_4d1

    :cond_4cf
    move-object/from16 v11, v24

    :goto_4d1
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v15

    div-long v0, v0, v18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_69c

    .line 297
    :catchall_4df
    move-exception v0

    goto :goto_511

    .line 290
    :catch_4e1
    move-exception v0

    goto :goto_51c

    .line 286
    :catch_4e3
    move-exception v0

    goto :goto_526

    .line 297
    :catchall_4e5
    move-exception v0

    goto :goto_510

    .line 290
    :catch_4e7
    move-exception v0

    goto :goto_519

    .line 286
    :catch_4e9
    move-exception v0

    goto :goto_523

    .line 297
    :catchall_4eb
    move-exception v0

    goto :goto_50e

    .line 290
    :catch_4ed
    move-exception v0

    goto :goto_517

    .line 286
    :catch_4ef
    move-exception v0

    goto :goto_521

    .line 297
    :catchall_4f1
    move-exception v0

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move v13, v9

    goto :goto_511

    .line 290
    :catch_4f8
    move-exception v0

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    move v13, v9

    move-object v4, v10

    goto :goto_536

    .line 286
    :catch_502
    move-exception v0

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    move v13, v9

    goto :goto_526

    .line 297
    :catchall_50b
    move-exception v0

    move-object/from16 v23, v11

    :goto_50e
    move-object/from16 v24, v13

    :goto_510
    const/4 v13, 0x0

    :goto_511
    move-object v4, v10

    goto/16 :goto_586

    .line 290
    :catch_514
    move-exception v0

    move-object/from16 v23, v11

    :goto_517
    move-object/from16 v24, v13

    :goto_519
    move-object/from16 v3, v21

    const/4 v13, 0x0

    :goto_51c
    move-object v4, v10

    goto :goto_535

    .line 286
    :catch_51e
    move-exception v0

    move-object/from16 v23, v11

    :goto_521
    move-object/from16 v24, v13

    :goto_523
    move-object/from16 v3, v21

    const/4 v13, 0x0

    :goto_526
    move-object v4, v10

    goto :goto_547

    .line 290
    :catch_528
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v10, v4

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    const/4 v13, 0x0

    :goto_535
    move v9, v13

    :goto_536
    move-object/from16 v5, v29

    goto/16 :goto_5b5

    .line 286
    :catch_53a
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object v10, v4

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    const/4 v13, 0x0

    :goto_547
    move/from16 v17, v13

    :goto_549
    move-object/from16 v5, v29

    goto/16 :goto_638

    .line 297
    :catchall_54d
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto :goto_580

    .line 290
    :catch_553
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto :goto_56c

    .line 286
    :catch_559
    move-exception v0

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    goto :goto_576

    .line 297
    :catchall_55f
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_580

    .line 290
    :catch_563
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_56c

    .line 286
    :catch_567
    move-exception v0

    move-object/from16 v1, p0

    goto :goto_576

    .line 290
    :catch_56b
    move-exception v0

    :goto_56c
    move-object v10, v4

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    const/4 v13, 0x0

    goto :goto_592

    .line 286
    :catch_575
    move-exception v0

    :goto_576
    move-object v10, v4

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    move-object/from16 v3, v21

    const/4 v13, 0x0

    goto :goto_59c

    .line 297
    :catchall_57f
    move-exception v0

    :goto_580
    move-object v10, v4

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v13, 0x0

    :goto_586
    move/from16 v17, v13

    goto/16 :goto_6ba

    .line 290
    :catch_58a
    move-exception v0

    move-object v3, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v13, 0x0

    move-object v10, v4

    :goto_592
    move v9, v13

    goto :goto_5b5

    .line 286
    :catch_594
    move-exception v0

    move-object v3, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v13, 0x0

    move-object v10, v4

    :goto_59c
    move/from16 v17, v13

    goto/16 :goto_638

    .line 297
    :catchall_5a0
    move-exception v0

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v13, 0x0

    move/from16 v17, v13

    const/4 v4, 0x0

    goto/16 :goto_6ba

    .line 290
    :catch_5ab
    move-exception v0

    move-object v5, v3

    move-object v3, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v13, 0x0

    move v9, v13

    const/4 v4, 0x0

    .line 291
    :goto_5b5
    :try_start_5b5
    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->error(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v0

    iget-wide v6, v1, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v6, p4, v6

    if-eqz v6, :cond_5c2

    move/from16 v6, v17

    goto :goto_5c3

    :cond_5c2
    move v6, v13

    :goto_5c3
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v7

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " ERROR "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, " settingsChanged="

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 292
    iget-wide v5, v1, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v0, p4, v5

    if-nez v0, :cond_5fb

    .line 293
    const-string v0, "History or toggle request failed"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 294
    const-string v0, "Could not apply local Climate React sync."

    invoke-direct {v1, v0}, Lapp/sensibo/morphe/key/PowerListener;->notice(Ljava/lang/String;)V
    :try_end_5fb
    .catchall {:try_start_5b5 .. :try_end_5fb} :catchall_628

    .line 297
    :cond_5fb
    if-eqz v4, :cond_600

    invoke-static {v4, v13}, Ljava/util/Arrays;->fill([BB)V

    .line 298
    :cond_600
    if-nez v9, :cond_613

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_613

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_613
    if-eqz v9, :cond_618

    move-object/from16 v11, v23

    goto :goto_61a

    :cond_618
    move-object/from16 v11, v24

    :goto_61a
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v15

    div-long v0, v0, v18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    goto/16 :goto_69c

    .line 297
    :catchall_628
    move-exception v0

    move/from16 v17, v9

    goto/16 :goto_6ba

    .line 286
    :catch_62d
    move-exception v0

    move-object v5, v3

    move-object v3, v10

    move-object/from16 v23, v11

    move-object/from16 v24, v13

    const/4 v13, 0x0

    move/from16 v17, v13

    const/4 v4, 0x0

    .line 287
    :goto_638
    :try_start_638
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    iget v9, v0, Lapp/sensibo/morphe/key/PowerListener$RateLimit;->seconds:I

    int-to-long v9, v9

    const-wide/16 v20, 0x3e8

    mul-long v9, v9, v20

    add-long/2addr v6, v9

    iput-wide v6, v1, Lapp/sensibo/morphe/key/PowerListener;->historyNotBefore:J

    .line 288
    iget v0, v0, Lapp/sensibo/morphe/key/PowerListener$RateLimit;->seconds:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v6

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, " rate limited for "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v5, "s"

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 289
    const-string v0, "History or toggle rate limited"

    invoke-static {v3, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_671
    .catchall {:try_start_638 .. :try_end_671} :catchall_6b9

    .line 297
    if-eqz v4, :cond_676

    invoke-static {v4, v13}, Ljava/util/Arrays;->fill([BB)V

    .line 298
    :cond_676
    if-nez v17, :cond_689

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_689

    iget-object v0, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v0, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_689
    if-eqz v17, :cond_68e

    move-object/from16 v11, v23

    goto :goto_690

    :cond_68e
    move-object/from16 v11, v24

    :goto_690
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v0

    sub-long/2addr v0, v15

    div-long v0, v0, v18

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    :goto_69c
    invoke-virtual {v2, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 300
    nop

    .line 301
    return-void

    .line 297
    :catchall_6b9
    move-exception v0

    :goto_6ba
    if-eqz v4, :cond_6bf

    invoke-static {v4, v13}, Ljava/util/Arrays;->fill([BB)V

    .line 298
    :cond_6bf
    if-nez v17, :cond_6d2

    iget-object v3, v1, Lapp/sensibo/morphe/key/PowerListener;->pending:Ljava/util/Map;

    invoke-static/range {p4 .. p5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-interface {v3, v2, v4}, Ljava/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6d2

    iget-object v1, v1, Lapp/sensibo/morphe/key/PowerListener;->checks:Ljava/util/Map;

    invoke-interface {v1, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 299
    :cond_6d2
    if-eqz v17, :cond_6d7

    move-object/from16 v11, v23

    goto :goto_6d9

    :cond_6d7
    move-object/from16 v11, v24

    :goto_6d9
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v1

    sub-long/2addr v1, v15

    div-long v1, v1, v18

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 300
    throw v0
.end method

.method private releaseRequest(Ljavax/net/ssl/HttpsURLConnection;)V
    .registers 4

    .line 360
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter v0

    .line 361
    :try_start_3
    iget-object v1, p0, Lapp/sensibo/morphe/key/PowerListener;->auxiliary:Ljavax/net/ssl/HttpsURLConnection;

    if-ne v1, p1, :cond_a

    const/4 v1, 0x0

    iput-object v1, p0, Lapp/sensibo/morphe/key/PowerListener;->auxiliary:Ljavax/net/ssl/HttpsURLConnection;

    .line 362
    :cond_a
    monitor-exit v0
    :try_end_b
    .catchall {:try_start_3 .. :try_end_b} :catchall_f

    .line 363
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 364
    return-void

    .line 362
    :catchall_f
    move-exception p1

    :try_start_10
    monitor-exit v0
    :try_end_11
    .catchall {:try_start_10 .. :try_end_11} :catchall_f

    throw p1
.end method

.method static requireSuccess(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 403
    invoke-virtual {p0}, Ljavax/net/ssl/HttpsURLConnection;->getResponseCode()I

    move-result v0

    .line 404
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v1, " HTTP "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 405
    const/16 p1, 0x1ad

    if-eq v0, p1, :cond_33

    const/16 p1, 0x1f7

    if-eq v0, p1, :cond_33

    .line 409
    const/16 p0, 0xc8

    if-ne v0, p0, :cond_2b

    .line 410
    return-void

    .line 409
    :cond_2b
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Sensibo request was not accepted"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 406
    :cond_33
    const-string p1, "Retry-After"

    const/16 v0, 0x3c

    invoke-virtual {p0, p1, v0}, Ljavax/net/ssl/HttpsURLConnection;->getHeaderFieldInt(Ljava/lang/String;I)I

    move-result p0

    .line 407
    new-instance p1, Lapp/sensibo/morphe/key/PowerListener$RateLimit;

    const/16 v0, 0x1e

    invoke-static {v0, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    invoke-direct {p1, p0}, Lapp/sensibo/morphe/key/PowerListener$RateLimit;-><init>(I)V

    throw p1
.end method

.method private run()V
    .registers 15

    .line 100
    const-string v0, "s"

    .line 101
    nop

    .line 102
    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v5, v3

    move v6, v4

    .line 104
    :goto_9
    iget-wide v7, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    .line 105
    cmp-long v1, v7, v1

    if-eqz v1, :cond_10

    move v6, v4

    .line 106
    :cond_10
    nop

    .line 107
    nop

    .line 108
    nop

    .line 110
    const/16 v1, 0xa

    :try_start_15
    iget-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {v2}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result v2

    if-eqz v2, :cond_86

    iget-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->context:Landroid/content/Context;

    invoke-static {v2}, Lapp/sensibo/morphe/key/PowerBridge;->anyEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_26

    goto :goto_86

    .line 117
    :cond_26
    iget-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {v2}, Lapp/sensibo/morphe/key/CredentialStore;->read()[B

    move-result-object v2
    :try_end_2c
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_15 .. :try_end_2c} :catch_121
    .catch Ljava/lang/Exception; {:try_start_15 .. :try_end_2c} :catch_ce
    .catchall {:try_start_15 .. :try_end_2c} :catchall_cb

    .line 118
    :try_start_2c
    new-instance v9, Ljava/lang/String;

    sget-object v10, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v9, v2, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V
    :try_end_33
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_2c .. :try_end_33} :catch_83
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_33} :catch_7e
    .catchall {:try_start_2c .. :try_end_33} :catchall_14e

    .line 119
    nop

    .line 120
    :try_start_34
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Connecting r"

    invoke-virtual {v5, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V

    .line 121
    invoke-direct {p0, v9, v7, v8}, Lapp/sensibo/morphe/key/PowerListener;->listen(Ljava/lang/String;J)V

    .line 122
    iget-wide v9, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v5, v7, v9

    if-nez v5, :cond_6d

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Closed; reconnect in "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V
    :try_end_6d
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_34 .. :try_end_6d} :catch_7a
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_6d} :catch_77
    .catchall {:try_start_34 .. :try_end_6d} :catchall_14e

    .line 123
    :cond_6d
    nop

    .line 135
    if-eqz v2, :cond_73

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 137
    :cond_73
    move-object v5, v3

    move v6, v4

    goto/16 :goto_144

    .line 127
    :catch_77
    move-exception v5

    move-object v9, v3

    goto :goto_d2

    .line 124
    :catch_7a
    move-exception v1

    move-object v5, v3

    goto/16 :goto_123

    .line 127
    :catch_7e
    move-exception v9

    move-object v13, v9

    move-object v9, v5

    move-object v5, v13

    goto :goto_d2

    .line 124
    :catch_83
    move-exception v1

    goto/16 :goto_123

    .line 111
    :cond_86
    :goto_86
    :try_start_86
    iget-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->credentials:Lapp/sensibo/morphe/key/CredentialStore;

    invoke-virtual {v2}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result v2

    if-eqz v2, :cond_91

    const-string v2, "all devices opted out"

    goto :goto_93

    :cond_91
    const-string v2, "no API key"

    .line 112
    :goto_93
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_b9

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Idle: "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    const-string v10, " r"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V
    :try_end_b9
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_86 .. :try_end_b9} :catch_121
    .catch Ljava/lang/Exception; {:try_start_86 .. :try_end_b9} :catch_ce
    .catchall {:try_start_86 .. :try_end_b9} :catchall_cb

    .line 113
    :cond_b9
    nop

    .line 114
    const-wide/32 v9, 0xea60

    :try_start_bd
    invoke-direct {p0, v7, v8, v9, v10}, Lapp/sensibo/morphe/key/PowerListener;->waitForChange(JJ)V
    :try_end_c0
    .catch Lapp/sensibo/morphe/key/PowerListener$RateLimit; {:try_start_bd .. :try_end_c0} :catch_c8
    .catch Ljava/lang/Exception; {:try_start_bd .. :try_end_c0} :catch_c5
    .catchall {:try_start_bd .. :try_end_c0} :catchall_cb

    .line 135
    nop

    .line 104
    move-object v5, v2

    move-wide v1, v7

    goto/16 :goto_9

    .line 127
    :catch_c5
    move-exception v5

    move-object v9, v2

    goto :goto_d1

    .line 124
    :catch_c8
    move-exception v1

    move-object v5, v2

    goto :goto_122

    .line 135
    :catchall_cb
    move-exception v0

    goto/16 :goto_150

    .line 127
    :catch_ce
    move-exception v2

    move-object v9, v5

    move-object v5, v2

    :goto_d1
    move-object v2, v3

    .line 128
    :goto_d2
    :try_start_d2
    iget-wide v10, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long v10, v7, v10

    if-nez v10, :cond_11a

    .line 129
    add-int/lit8 v10, v6, 0x1

    const/4 v11, 0x6

    invoke-static {v6, v11}, Ljava/lang/Math;->min(II)I

    move-result v6

    const/4 v11, 0x5

    shl-int v6, v11, v6

    const/16 v11, 0x122

    invoke-static {v11, v6}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 130
    invoke-static {}, Ljava/util/concurrent/ThreadLocalRandom;->current()Ljava/util/concurrent/ThreadLocalRandom;

    move-result-object v11

    const/4 v12, 0x1

    invoke-virtual {v11, v12, v1}, Ljava/util/concurrent/ThreadLocalRandom;->nextInt(II)I

    move-result v1

    add-int/2addr v1, v6

    .line 131
    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->error(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v5

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v6, "; reconnect in "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V

    .line 132
    const-string v5, "Could not connect local Climate React sync. Check the API key and network."

    invoke-direct {p0, v5}, Lapp/sensibo/morphe/key/PowerListener;->notice(Ljava/lang/String;)V
    :try_end_119
    .catchall {:try_start_d2 .. :try_end_119} :catchall_14e

    move v6, v10

    .line 135
    :cond_11a
    if-eqz v2, :cond_11f

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 137
    :cond_11f
    move-object v5, v9

    goto :goto_144

    .line 124
    :catch_121
    move-exception v1

    :goto_122
    move-object v2, v3

    .line 125
    :goto_123
    :try_start_123
    iget v1, v1, Lapp/sensibo/morphe/key/PowerListener$RateLimit;->seconds:I

    .line 126
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "Limited; retry in "

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V
    :try_end_13f
    .catchall {:try_start_123 .. :try_end_13f} :catchall_14e

    .line 135
    if-eqz v2, :cond_144

    invoke-static {v2, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 137
    :cond_144
    :goto_144
    int-to-long v1, v1

    const-wide/16 v9, 0x3e8

    mul-long/2addr v1, v9

    invoke-direct {p0, v7, v8, v1, v2}, Lapp/sensibo/morphe/key/PowerListener;->waitForChange(JJ)V

    .line 138
    move-wide v1, v7

    goto/16 :goto_9

    .line 135
    :catchall_14e
    move-exception v0

    move-object v3, v2

    :goto_150
    if-eqz v3, :cond_155

    invoke-static {v3, v4}, Ljava/util/Arrays;->fill([BB)V

    .line 136
    :cond_155
    throw v0
.end method

.method static updateBody(Z)[B
    .registers 2

    .line 367
    if-eqz p0, :cond_5

    const-string p0, "{\"enabled\":true}"

    goto :goto_7

    :cond_5
    const-string p0, "{\"enabled\":false}"

    :goto_7
    sget-object v0, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {p0, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object p0

    return-object p0
.end method

.method private waitForChange(JJ)V
    .registers 8

    .line 142
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter v0

    .line 143
    :try_start_3
    iget-wide v1, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    cmp-long p1, p1, v1

    if-eqz p1, :cond_b

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_14

    return-void

    .line 145
    :cond_b
    :try_start_b
    iget-object p1, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    invoke-virtual {p1, p3, p4}, Ljava/lang/Object;->wait(J)V
    :try_end_10
    .catch Ljava/lang/InterruptedException; {:try_start_b .. :try_end_10} :catch_11
    .catchall {:try_start_b .. :try_end_10} :catchall_14

    .line 148
    goto :goto_12

    .line 146
    :catch_11
    move-exception p1

    .line 149
    :goto_12
    :try_start_12
    monitor-exit v0

    .line 150
    return-void

    .line 149
    :catchall_14
    move-exception p1

    monitor-exit v0
    :try_end_16
    .catchall {:try_start_12 .. :try_end_16} :catchall_14

    throw p1
.end method


# virtual methods
.method synthetic lambda$catchUp$5$app-sensibo-morphe-key-PowerListener(Ljava/lang/String;)Z
    .registers 7

    .line 227
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v1, 0x0

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v3

    cmp-long p1, v3, v1

    if-gtz p1, :cond_e

    const/4 p1, 0x1

    goto :goto_f

    :cond_e
    const/4 p1, 0x0

    :goto_f
    return p1
.end method

.method synthetic lambda$changed$3$app-sensibo-morphe-key-PowerListener(Ljava/lang/String;JJLjava/lang/String;)V
    .registers 15

    .line 213
    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->enqueue(Ljava/lang/String;JJZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$listen$2$app-sensibo-morphe-key-PowerListener(J)V
    .registers 3

    .line 175
    invoke-direct {p0, p1, p2}, Lapp/sensibo/morphe/key/PowerListener;->catchUp(J)V

    return-void
.end method

.method synthetic lambda$observeManualCompletion$4$app-sensibo-morphe-key-PowerListener(Ljava/lang/String;JJLjava/lang/String;)V
    .registers 15

    .line 222
    const/4 v6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v7, p6

    invoke-direct/range {v0 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->enqueue(Ljava/lang/String;JJZLjava/lang/String;)V

    return-void
.end method

.method synthetic lambda$reconcile$6$app-sensibo-morphe-key-PowerListener(Ljava/lang/String;JJILjava/lang/String;)V
    .registers 16

    .line 274
    add-int/lit8 v6, p6, 0x1

    move-object v0, p0

    move-object v1, p1

    move-wide v2, p2

    move-wide v4, p4

    move-object v7, p7

    invoke-direct/range {v0 .. v7}, Lapp/sensibo/morphe/key/PowerListener;->reconcile(Ljava/lang/String;JJILjava/lang/String;)V

    return-void
.end method

.method observeManualCompletion(Ljava/lang/String;)V
    .registers 11

    .line 217
    iget-wide v4, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    .line 218
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v1, 0x0

    invoke-interface {v0, p1, v1, v2}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v6

    .line 219
    const-string v0, "manual"

    invoke-static {p1, v0, v4, v5}, Lapp/sensibo/morphe/key/SyncLog;->trace(Ljava/lang/String;Ljava/lang/String;J)Ljava/lang/String;

    move-result-object v8

    .line 220
    cmp-long v0, v6, v1

    if-lez v0, :cond_45

    move-object v0, p0

    move-object v1, p1

    move-wide v2, v6

    invoke-direct/range {v0 .. v5}, Lapp/sensibo/morphe/key/PowerListener;->active(Ljava/lang/String;JJ)Z

    move-result p1

    if-nez p1, :cond_1f

    move-object v7, v8

    goto :goto_48

    .line 221
    :cond_1f
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    const-string v6, "Manual tap completed; checking AC history"

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 222
    iget-object p1, v0, Lapp/sensibo/morphe/key/PowerListener;->historyWorker:Ljava/util/concurrent/ScheduledExecutorService;

    new-instance v0, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;

    move-wide v5, v4

    move-object v7, v8

    move-wide v3, v2

    move-object v2, v1

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda0;-><init>(Lapp/sensibo/morphe/key/PowerListener;Ljava/lang/String;JJLjava/lang/String;)V

    invoke-interface {p1, v0}, Ljava/util/concurrent/ScheduledExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 223
    return-void

    .line 220
    :cond_45
    move-object v1, p1

    move-wide v2, v6

    move-object v7, v8

    :goto_48
    move-object v0, p0

    invoke-direct/range {v0 .. v5}, Lapp/sensibo/morphe/key/PowerListener;->block(Ljava/lang/String;JJ)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    const-string v1, "SKIP "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    return-void
.end method

.method refresh()V
    .registers 7

    .line 76
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    monitor-enter v0

    .line 77
    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    iput-wide v1, p0, Lapp/sensibo/morphe/key/PowerListener;->acceptingSince:J

    .line 78
    iget-wide v1, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    const-wide/16 v3, 0x1

    add-long/2addr v1, v3

    iput-wide v1, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    .line 79
    iget-wide v1, p0, Lapp/sensibo/morphe/key/PowerListener;->revision:J

    iget-wide v3, p0, Lapp/sensibo/morphe/key/PowerListener;->acceptingSince:J

    invoke-static {v3, v4}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Reconfigure r"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, " \u2022 cancel pending requests; ignore events through "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V

    .line 80
    iget-object v1, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    .line 81
    iget-object v2, p0, Lapp/sensibo/morphe/key/PowerListener;->auxiliary:Ljavax/net/ssl/HttpsURLConnection;

    .line 82
    const/4 v3, 0x0

    iput-object v3, p0, Lapp/sensibo/morphe/key/PowerListener;->stream:Ljavax/net/ssl/HttpsURLConnection;

    .line 83
    iput-object v3, p0, Lapp/sensibo/morphe/key/PowerListener;->auxiliary:Ljavax/net/ssl/HttpsURLConnection;

    .line 84
    iget-object v3, p0, Lapp/sensibo/morphe/key/PowerListener;->signal:Ljava/lang/Object;

    invoke-virtual {v3}, Ljava/lang/Object;->notifyAll()V

    .line 85
    monitor-exit v0
    :try_end_47
    .catchall {:try_start_3 .. :try_end_47} :catchall_66

    .line 86
    if-eqz v1, :cond_56

    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->disconnect:Ljava/util/concurrent/Executor;

    invoke-static {v1}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda1;-><init>(Ljavax/net/ssl/HttpsURLConnection;)V

    invoke-interface {v0, v3}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 87
    :cond_56
    if-eqz v2, :cond_65

    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->disconnect:Ljava/util/concurrent/Executor;

    invoke-static {v2}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda1;

    invoke-direct {v1, v2}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda1;-><init>(Ljavax/net/ssl/HttpsURLConnection;)V

    invoke-interface {v0, v1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    .line 88
    :cond_65
    return-void

    .line 85
    :catchall_66
    move-exception v1

    :try_start_67
    monitor-exit v0
    :try_end_68
    .catchall {:try_start_67 .. :try_end_68} :catchall_66

    throw v1
.end method

.method start()V
    .registers 4

    .line 66
    iget-object v0, p0, Lapp/sensibo/morphe/key/PowerListener;->files:Landroid/os/FileObserver;

    invoke-virtual {v0}, Landroid/os/FileObserver;->startWatching()V

    .line 67
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0}, Lapp/sensibo/morphe/key/PowerListener$$ExternalSyntheticLambda3;-><init>(Lapp/sensibo/morphe/key/PowerListener;)V

    const-string v2, "MorpheClimatePower"

    invoke-direct {v0, v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 68
    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/Thread;->setDaemon(Z)V

    .line 69
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    .line 71
    return-void
.end method
