.class public final Lapp/sensibo/morphe/key/PowerBridge;
.super Ljava/lang/Object;
.source "PowerBridge.java"


# static fields
.field private static final DEVICE:Ljava/util/regex/Pattern;

.field private static final MAIN:Landroid/os/Handler;

.field private static volatile context:Landroid/content/Context;

.field private static installed:Z

.field private static final lastRead:Ljava/util/concurrent/ConcurrentHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/ConcurrentHashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field private static volatile listener:Lapp/sensibo/morphe/key/PowerListener;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 13
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    sput-object v0, Lapp/sensibo/morphe/key/PowerBridge;->MAIN:Landroid/os/Handler;

    .line 14
    const-string v0, "[A-Za-z0-9_-]{1,32}"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lapp/sensibo/morphe/key/PowerBridge;->DEVICE:Ljava/util/regex/Pattern;

    .line 53
    new-instance v0, Ljava/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Ljava/util/concurrent/ConcurrentHashMap;-><init>()V

    sput-object v0, Lapp/sensibo/morphe/key/PowerBridge;->lastRead:Ljava/util/concurrent/ConcurrentHashMap;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static anyEnabled(Landroid/content/Context;)Z
    .registers 5

    .line 110
    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerBridge;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_10
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 111
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lapp/sensibo/morphe/key/PowerBridge;->valid(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_42

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Ljava/lang/Long;

    if-eqz v1, :cond_42

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v0, v0, v2

    if-lez v0, :cond_42

    .line 112
    const/4 p0, 0x1

    return p0

    .line 114
    :cond_42
    goto :goto_10

    .line 115
    :cond_43
    const/4 p0, 0x0

    return p0
.end method

.method public static attach(Landroid/app/Activity;)V
    .registers 3

    .line 22
    sget-object v0, Lapp/sensibo/morphe/key/PowerBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lapp/sensibo/morphe/key/PowerBridge$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lapp/sensibo/morphe/key/PowerBridge$$ExternalSyntheticLambda0;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 23
    return-void
.end method

.method private static native installNative()Z
.end method

.method static synthetic lambda$attach$0(Landroid/app/Activity;)V
    .registers 2

    .line 22
    invoke-virtual {p0}, Landroid/app/Activity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/sensibo/morphe/key/PowerBridge;->start(Landroid/content/Context;I)V

    return-void
.end method

.method static synthetic lambda$notice$2(Landroid/content/Context;Ljava/lang/String;)V
    .registers 3

    .line 120
    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method static synthetic lambda$start$1(Landroid/content/Context;I)V
    .registers 2

    .line 38
    add-int/lit8 p1, p1, 0x1

    invoke-static {p0, p1}, Lapp/sensibo/morphe/key/PowerBridge;->start(Landroid/content/Context;I)V

    return-void
.end method

.method static notice(Ljava/lang/String;)V
    .registers 4

    .line 119
    sget-object v0, Lapp/sensibo/morphe/key/PowerBridge;->context:Landroid/content/Context;

    .line 120
    if-eqz v0, :cond_e

    sget-object v1, Lapp/sensibo/morphe/key/PowerBridge;->MAIN:Landroid/os/Handler;

    new-instance v2, Lapp/sensibo/morphe/key/PowerBridge$$ExternalSyntheticLambda1;

    invoke-direct {v2, v0, p0}, Lapp/sensibo/morphe/key/PowerBridge$$ExternalSyntheticLambda1;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 121
    :cond_e
    return-void
.end method

.method static preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 102
    const-string v0, "morphe_climate_power_sync"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method public static setting(Ljava/lang/String;I)Z
    .registers 15

    move/from16 v1, p1

    const/4 v0, 0x4

    if-ne v1, v0, :cond_a

    invoke-static {}, Lapp/sensibo/morphe/key/MorpheSettings;->requestShow()V

    const/4 v0, 0x0

    return v0

    .line 55
    :cond_a
    sget-object v0, Lapp/sensibo/morphe/key/PowerBridge;->context:Landroid/content/Context;

    .line 56
    const/4 v1, 0x0

    if-eqz v0, :cond_17f

    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerBridge;->valid(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_17

    goto/16 :goto_17f

    .line 57
    :cond_17
    invoke-static {v0}, Lapp/sensibo/morphe/key/PowerBridge;->preferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v2

    .line 58
    new-instance v3, Lapp/sensibo/morphe/key/CredentialStore;

    invoke-direct {v3, v0}, Lapp/sensibo/morphe/key/CredentialStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v3}, Lapp/sensibo/morphe/key/CredentialStore;->isSet()Z

    move-result v0

    .line 59
    const-wide/16 v3, 0x0

    invoke-interface {v2, p0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v5

    cmp-long v5, v5, v3

    const/4 v6, 0x1

    if-lez v5, :cond_31

    move v5, v6

    goto :goto_32

    :cond_31
    move v5, v1

    .line 60
    :goto_32
    const-string v7, " keySet="

    const-string v8, " saved="

    const/4 v9, 0x2

    if-nez p1, :cond_91

    .line 61
    sget-object v10, Lapp/sensibo/morphe/key/PowerBridge;->lastRead:Ljava/util/concurrent/ConcurrentHashMap;

    if-eqz v0, :cond_41

    if-eqz v5, :cond_41

    move v11, v6

    goto :goto_42

    :cond_41
    move v11, v1

    :goto_42
    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    invoke-virtual {v10, p0, v11}, Ljava/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Boolean;

    .line 62
    if-eqz v10, :cond_5b

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    if-eqz v0, :cond_58

    if-eqz v5, :cond_58

    move v11, v6

    goto :goto_59

    :cond_58
    move v11, v1

    :goto_59
    if-eq v10, v11, :cond_90

    :cond_5b
    if-eqz v0, :cond_61

    if-eqz v5, :cond_61

    move v10, v6

    goto :goto_62

    :cond_61
    move v10, v1

    :goto_62
    invoke-static {v10}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v10

    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v5

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "CHECKBOX read="

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v11

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V

    .line 63
    :cond_90
    goto :goto_d8

    .line 64
    :cond_91
    const/4 v10, 0x3

    if-ne p1, v10, :cond_97

    const-string v10, "AC button completed"

    goto :goto_a3

    :cond_97
    if-ne p1, v6, :cond_9c

    const-string v10, "CHECKBOX request OFF"

    goto :goto_a3

    :cond_9c
    if-ne p1, v9, :cond_a1

    const-string v10, "CHECKBOX request ON"

    goto :goto_a3

    :cond_a1
    const-string v10, "unknown callback"

    :goto_a3
    invoke-static {v5}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v5

    sget-object v11, Lapp/sensibo/morphe/key/PowerBridge;->listener:Lapp/sensibo/morphe/key/PowerListener;

    if-eqz v11, :cond_ad

    move v11, v6

    goto :goto_ae

    :cond_ad
    move v11, v1

    :goto_ae
    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v10

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v8

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    const-string v7, " listener="

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5, v11}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {p0, v5}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V

    .line 66
    :goto_d8
    const-string v5, "CHECKBOX persistence failed"

    packed-switch p1, :pswitch_data_180

    .line 93
    return v1

    .line 89
    :pswitch_de
    sget-object p1, Lapp/sensibo/morphe/key/PowerBridge;->listener:Lapp/sensibo/morphe/key/PowerListener;

    .line 90
    if-eqz v0, :cond_e7

    if-eqz p1, :cond_e7

    invoke-virtual {p1, p0}, Lapp/sensibo/morphe/key/PowerListener;->observeManualCompletion(Ljava/lang/String;)V

    .line 91
    :cond_e7
    return v1

    .line 77
    :pswitch_e8
    sget-object v0, Lapp/sensibo/morphe/key/PowerBridge;->context:Landroid/content/Context;

    invoke-static {v0}, Lapp/sensibo/morphe/key/ApiKeyRequirement;->require(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_f5

    .line 78
    const-string p1, "CHECKBOX rejected: missing key"

    invoke-static {p0, p1}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V

    .line 79
    # A previously selected key can have been cleared. A rejected activation
    # must not reactivate this switch just because a new key is selected.
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 80
    return v1

    .line 82
    :cond_f5
    invoke-interface {v2, p0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v0, v7, v3

    if-nez v0, :cond_143

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v7

    invoke-interface {v0, p0, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v0

    if-nez v0, :cond_143

    .line 83
    invoke-static {p0, v5}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    const-string p1, "Could not enable local Climate React sync."

    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerBridge;->notice(Ljava/lang/String;)V

    .line 85
    invoke-interface {v2, p0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    cmp-long p0, p0, v3

    if-lez p0, :cond_120

    move v1, v6

    :cond_120
    return v1

    .line 70
    :pswitch_121
    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7, p0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v7

    invoke-interface {v7}, Landroid/content/SharedPreferences$Editor;->commit()Z

    move-result v7

    if-nez v7, :cond_143

    .line 71
    invoke-static {p0, v5}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V

    .line 72
    const-string p1, "Could not update local Climate React sync."

    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerBridge;->notice(Ljava/lang/String;)V

    .line 73
    if-eqz v0, :cond_142

    invoke-interface {v2, p0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    cmp-long p0, p0, v3

    if-lez p0, :cond_142

    move v1, v6

    :cond_142
    return v1

    .line 95
    :cond_143
    invoke-interface {v2, p0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    cmp-long v0, v7, v3

    if-lez v0, :cond_14d

    move v0, v6

    goto :goto_14e

    :cond_14d
    move v0, v1

    :goto_14e
    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "CHECKBOX saved="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    sget-object p0, Lapp/sensibo/morphe/key/PowerBridge;->listener:Lapp/sensibo/morphe/key/PowerListener;

    .line 97
    if-eqz p0, :cond_16f

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/PowerListener;->refresh()V

    .line 98
    :cond_16f
    if-ne p1, v9, :cond_172

    move v1, v6

    :cond_172
    return v1

    .line 68
    :pswitch_173
    if-eqz v0, :cond_17e

    invoke-interface {v2, p0, v3, v4}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide p0

    cmp-long p0, p0, v3

    if-lez p0, :cond_17e

    move v1, v6

    :cond_17e
    return v1

    .line 56
    :cond_17f
    :goto_17f
    return v1

    :pswitch_data_180
    .packed-switch 0x0
        :pswitch_173
        :pswitch_121
        :pswitch_e8
        :pswitch_de
    .end packed-switch
.end method

.method private static start(Landroid/content/Context;I)V
    .registers 4

    .line 26
    sget-object v0, Lapp/sensibo/morphe/key/PowerBridge;->context:Landroid/content/Context;

    if-nez v0, :cond_b

    invoke-virtual {p0}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->init(Ljava/io/File;)V

    .line 27
    :cond_b
    const/4 v0, 0x0

    invoke-static {p0, v0}, Lapp/sensibo/morphe/key/ReactAlarm;->restore(Landroid/content/Context;Z)V

    .line 28
    sput-object p0, Lapp/sensibo/morphe/key/PowerBridge;->context:Landroid/content/Context;

    .line 29
    sget-boolean v0, Lapp/sensibo/morphe/key/PowerBridge;->installed:Z

    if-nez v0, :cond_52

    .line 31
    :try_start_15
    const-string v0, "morphe_sensibo_sync"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 32
    invoke-static {}, Lapp/sensibo/morphe/key/PowerBridge;->installNative()Z

    move-result v0

    sput-boolean v0, Lapp/sensibo/morphe/key/PowerBridge;->installed:Z
    :try_end_20
    .catch Ljava/lang/RuntimeException; {:try_start_15 .. :try_end_20} :catch_36
    .catch Ljava/lang/LinkageError; {:try_start_15 .. :try_end_20} :catch_36

    .line 36
    nop

    .line 37
    sget-boolean v0, Lapp/sensibo/morphe/key/PowerBridge;->installed:Z

    if-nez v0, :cond_52

    const/16 v0, 0x3c

    if-ge p1, v0, :cond_52

    .line 38
    sget-object v0, Lapp/sensibo/morphe/key/PowerBridge;->MAIN:Landroid/os/Handler;

    new-instance v1, Lapp/sensibo/morphe/key/PowerBridge$$ExternalSyntheticLambda2;

    invoke-direct {v1, p0, p1}, Lapp/sensibo/morphe/key/PowerBridge$$ExternalSyntheticLambda2;-><init>(Landroid/content/Context;I)V

    const-wide/16 p0, 0xfa

    invoke-virtual {v0, v1, p0, p1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 39
    return-void

    .line 33
    :catch_36
    move-exception p0

    .line 34
    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->error(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Native listener failed: "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V

    .line 35
    return-void

    .line 42
    :cond_52
    sget-boolean p1, Lapp/sensibo/morphe/key/PowerBridge;->installed:Z

    if-eqz p1, :cond_6c

    sget-object p1, Lapp/sensibo/morphe/key/PowerBridge;->listener:Lapp/sensibo/morphe/key/PowerListener;

    if-nez p1, :cond_6c

    .line 43
    const-string p1, "Native checkbox and manual AC callback ready"

    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V

    .line 44
    new-instance p1, Lapp/sensibo/morphe/key/PowerListener;

    invoke-direct {p1, p0}, Lapp/sensibo/morphe/key/PowerListener;-><init>(Landroid/content/Context;)V

    sput-object p1, Lapp/sensibo/morphe/key/PowerBridge;->listener:Lapp/sensibo/morphe/key/PowerListener;

    .line 45
    sget-object p0, Lapp/sensibo/morphe/key/PowerBridge;->listener:Lapp/sensibo/morphe/key/PowerListener;

    invoke-virtual {p0}, Lapp/sensibo/morphe/key/PowerListener;->start()V

    goto :goto_75

    .line 46
    :cond_6c
    sget-boolean p0, Lapp/sensibo/morphe/key/PowerBridge;->installed:Z

    if-nez p0, :cond_75

    .line 47
    const-string p0, "Native bridge not ready after 60 retries"

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->status(Ljava/lang/String;)V

    .line 49
    :cond_75
    :goto_75
    return-void
.end method

.method static valid(Ljava/lang/String;)Z
    .registers 2

    .line 106
    if-eqz p0, :cond_10

    sget-object v0, Lapp/sensibo/morphe/key/PowerBridge;->DEVICE:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/regex/Matcher;->matches()Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    goto :goto_11

    :cond_10
    const/4 p0, 0x0

    :goto_11
    return p0
.end method
