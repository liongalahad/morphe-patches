.class public final Lapp/sensibo/morphe/key/ReactAlarm;
.super Landroid/content/BroadcastReceiver;
.source "ReactAlarm.java"


# static fields
.field static final FIRE:Ljava/lang/String; = "app.sensibo.morphe.REACT"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 12
    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method

.method static api(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 59
    const-string v0, "application/json"

    new-instance v1, Lapp/sensibo/morphe/key/CredentialStore;

    invoke-direct {v1, p0}, Lapp/sensibo/morphe/key/CredentialStore;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1}, Lapp/sensibo/morphe/key/CredentialStore;->read()[B

    move-result-object p0

    .line 61
    const/4 v1, 0x0

    :try_start_c
    new-instance v2, Ljava/lang/String;

    sget-object v3, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-direct {v2, p0, v3}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    if-nez p2, :cond_18

    const-string v3, "GET"

    goto :goto_1a

    :cond_18
    const-string v3, "PUT"

    :goto_1a
    const/16 v4, 0xfa0

    invoke-static {p1, v2, v3, v0, v4}, Lapp/sensibo/morphe/key/PowerListener;->open(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;I)Ljavax/net/ssl/HttpsURLConnection;

    move-result-object p1
    :try_end_20
    .catchall {:try_start_c .. :try_end_20} :catchall_af

    .line 62
    invoke-static {p0, v1}, Ljava/util/Arrays;->fill([BB)V

    .line 64
    const/16 p0, 0xdac

    :try_start_25
    invoke-virtual {p1, p0}, Ljavax/net/ssl/HttpsURLConnection;->setConnectTimeout(I)V

    .line 65
    if-eqz p2, :cond_58

    .line 66
    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p0

    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerListener;->updateBody(Z)[B

    move-result-object p0

    .line 67
    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Ljavax/net/ssl/HttpsURLConnection;->setDoOutput(Z)V

    array-length v1, p0

    invoke-virtual {p1, v1}, Ljavax/net/ssl/HttpsURLConnection;->setFixedLengthStreamingMode(I)V

    .line 68
    const-string v1, "Content-Type"

    invoke-virtual {p1, v1, v0}, Ljavax/net/ssl/HttpsURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 69
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v0
    :try_end_43
    .catchall {:try_start_25 .. :try_end_43} :catchall_aa

    :try_start_43
    invoke-virtual {v0, p0}, Ljava/io/OutputStream;->write([B)V
    :try_end_46
    .catchall {:try_start_43 .. :try_end_46} :catchall_4c

    if-eqz v0, :cond_58

    :try_start_48
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_4b
    .catchall {:try_start_48 .. :try_end_4b} :catchall_aa

    goto :goto_58

    :catchall_4c
    move-exception p0

    if-eqz v0, :cond_57

    :try_start_4f
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_52
    .catchall {:try_start_4f .. :try_end_52} :catchall_53

    goto :goto_57

    :catchall_53
    move-exception p2

    :try_start_54
    invoke-virtual {p0, p2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_57
    :goto_57
    throw p0

    .line 71
    :cond_58
    :goto_58
    if-nez p2, :cond_5d

    const-string p0, "Room list"

    goto :goto_5f

    :cond_5d
    const-string p0, "Scheduled Climate React"

    :goto_5f
    invoke-static {p1, p0}, Lapp/sensibo/morphe/key/PowerListener;->requireSuccess(Ljavax/net/ssl/HttpsURLConnection;Ljava/lang/String;)V

    .line 72
    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerListener;->body(Ljavax/net/ssl/HttpsURLConnection;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_66
    .catchall {:try_start_54 .. :try_end_66} :catchall_aa

    .line 73
    :try_start_66
    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerListener;->readBody(Ljava/io/InputStream;)Ljava/lang/String;

    move-result-object p2

    .line 74
    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7a

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2}, Lorg/json/JSONObject;-><init>()V

    goto :goto_80

    :cond_7a
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    move-object p2, v0

    .line 75
    :goto_80
    const-string v0, "failure"

    const-string v1, "status"

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0
    :try_end_8c
    .catchall {:try_start_66 .. :try_end_8c} :catchall_9e

    if-nez v0, :cond_98

    .line 76
    nop

    .line 77
    if-eqz p0, :cond_94

    :try_start_91
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_94
    .catchall {:try_start_91 .. :try_end_94} :catchall_aa

    .line 78
    :cond_94
    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    .line 76
    return-object p2

    .line 75
    :cond_98
    :try_start_98
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2}, Ljava/io/IOException;-><init>()V

    throw p2
    :try_end_9e
    .catchall {:try_start_98 .. :try_end_9e} :catchall_9e

    .line 72
    :catchall_9e
    move-exception p2

    if-eqz p0, :cond_a9

    :try_start_a1
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_a4
    .catchall {:try_start_a1 .. :try_end_a4} :catchall_a5

    goto :goto_a9

    :catchall_a5
    move-exception p0

    :try_start_a6
    invoke-virtual {p2, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_a9
    :goto_a9
    throw p2
    :try_end_aa
    .catchall {:try_start_a6 .. :try_end_aa} :catchall_aa

    .line 78
    :catchall_aa
    move-exception p0

    invoke-virtual {p1}, Ljavax/net/ssl/HttpsURLConnection;->disconnect()V

    throw p0

    .line 62
    :catchall_af
    move-exception p1

    invoke-static {p0, v1}, Ljava/util/Arrays;->fill([BB)V

    throw p1
.end method

.method static declared-synchronized arm(Landroid/content/Context;Lorg/json/JSONObject;Z)V
    .registers 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lapp/sensibo/morphe/key/ReactAlarm;

    monitor-enter v0

    .line 37
    :try_start_3
    const-string v1, "key"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    .line 38
    const-class v2, Landroid/app/AlarmManager;

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlarmManager;

    .line 39
    if-eqz p2, :cond_2c

    const-string p2, "due"

    const-string v3, "minute"

    invoke-virtual {p1, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    const-string v4, "days"

    invoke-virtual {p1, v4}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v4

    invoke-static {}, Ljava/time/ZonedDateTime;->now()Ljava/time/ZonedDateTime;

    move-result-object v5

    invoke-static {v3, v4, v5}, Lapp/sensibo/morphe/key/ReactAlarm;->next(IILjava/time/ZonedDateTime;)J

    move-result-wide v3

    invoke-virtual {p1, p2, v3, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;J)Lorg/json/JSONObject;

    .line 40
    :cond_2c
    const-string p2, "due"

    invoke-virtual {p1, p2}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    .line 41
    invoke-static {p0, v1}, Lapp/sensibo/morphe/key/ReactAlarm;->pi(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p2

    .line 42
    const-string v5, "active"

    invoke-virtual {p1, v5}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v5
    :try_end_3c
    .catchall {:try_start_3 .. :try_end_3c} :catchall_6a

    if-eqz v5, :cond_52

    .line 44
    const/4 v5, 0x0

    :try_start_3f
    invoke-virtual {v2}, Landroid/app/AlarmManager;->canScheduleExactAlarms()Z

    move-result v6

    if-eqz v6, :cond_49

    invoke-virtual {v2, v5, v3, v4, p2}, Landroid/app/AlarmManager;->setExactAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    goto :goto_51

    .line 45
    :cond_49
    invoke-virtual {v2, v5, v3, v4, p2}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V
    :try_end_4c
    .catch Ljava/lang/SecurityException; {:try_start_3f .. :try_end_4c} :catch_4d
    .catchall {:try_start_3f .. :try_end_4c} :catchall_6a

    goto :goto_51

    .line 46
    :catch_4d
    move-exception v6

    :try_start_4e
    invoke-virtual {v2, v5, v3, v4, p2}, Landroid/app/AlarmManager;->setAndAllowWhileIdle(IJLandroid/app/PendingIntent;)V

    :goto_51
    goto :goto_55

    .line 47
    :cond_52
    invoke-virtual {v2, p2}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 48
    :goto_55
    invoke-static {p0}, Lapp/sensibo/morphe/key/ReactAlarm;->db(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_68
    .catchall {:try_start_4e .. :try_end_68} :catchall_6a

    .line 49
    monitor-exit v0

    return-void

    .line 36
    :catchall_6a
    move-exception p0

    :try_start_6b
    monitor-exit v0
    :try_end_6c
    .catchall {:try_start_6b .. :try_end_6c} :catchall_6a

    throw p0
.end method

.method static declared-synchronized claim(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    const-class v0, Lapp/sensibo/morphe/key/ReactAlarm;

    monitor-enter v0

    .line 81
    :try_start_3
    invoke-static {p0}, Lapp/sensibo/morphe/key/ReactAlarm;->db(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    const/4 v2, 0x0

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_57

    if-nez p1, :cond_10

    monitor-exit v0

    return-object v2

    .line 82
    :cond_10
    :try_start_10
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 83
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const-string p1, "due"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v5

    sub-long/2addr v3, v5

    .line 84
    const-string p1, "active"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_55

    const-wide/16 v5, 0x0

    cmp-long p1, v3, v5

    if-gez p1, :cond_2f

    goto :goto_55

    .line 85
    :cond_2f
    const-string p1, "days"

    invoke-virtual {v1, p1}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result p1

    const/4 v5, 0x0

    if-eqz p1, :cond_3a

    const/4 p1, 0x1

    goto :goto_3b

    :cond_3a
    move p1, v5

    .line 86
    :goto_3b
    if-nez p1, :cond_42

    const-string v6, "active"

    invoke-virtual {v1, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 87
    :cond_42
    invoke-static {p0, v1, p1}, Lapp/sensibo/morphe/key/ReactAlarm;->arm(Landroid/content/Context;Lorg/json/JSONObject;Z)V

    .line 88
    const-wide/32 p0, 0xdbba0

    cmp-long p0, v3, p0

    if-lez p0, :cond_53

    const-string p0, "Schedule missed by more than 15 minutes"

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_51
    .catchall {:try_start_10 .. :try_end_51} :catchall_57

    monitor-exit v0

    return-object v2

    .line 89
    :cond_53
    monitor-exit v0

    return-object v1

    .line 84
    :cond_55
    :goto_55
    monitor-exit v0

    return-object v2

    .line 80
    :catchall_57
    move-exception p0

    :try_start_58
    monitor-exit v0
    :try_end_59
    .catchall {:try_start_58 .. :try_end_59} :catchall_57

    throw p0
.end method

.method static db(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .registers 3

    .line 14
    const-string v0, "local_react_rules"

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$list$0(Lorg/json/JSONObject;)I
    .registers 2

    .line 27
    const-string v0, "minute"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method static synthetic lambda$onReceive$1(Landroid/content/Context;Landroid/content/Intent;Landroid/os/PowerManager$WakeLock;Landroid/content/BroadcastReceiver$PendingResult;)V
    .registers 9

    .line 99
    const-string v0, "enabled"

    :try_start_2
    invoke-virtual {p1}, Landroid/content/Intent;->getIdentifier()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lapp/sensibo/morphe/key/ReactAlarm;->claim(Landroid/content/Context;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_a} :catch_b0
    .catchall {:try_start_2 .. :try_end_a} :catchall_ae

    if-nez p1, :cond_19

    .line 106
    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_15

    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_15
    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 99
    return-void

    .line 100
    :cond_19
    :try_start_19
    const-string v1, "id"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/PowerBridge;->valid(Ljava/lang/String;)Z

    move-result v2
    :try_end_23
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_23} :catch_b0
    .catchall {:try_start_19 .. :try_end_23} :catchall_ae

    if-nez v2, :cond_32

    .line 106
    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_2e

    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_2e
    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 100
    return-void

    .line 101
    :cond_32
    :try_start_32
    const-string v2, "on"

    invoke-virtual {p1, v2}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result p1

    .line 102
    invoke-static {p1}, Lapp/sensibo/morphe/key/SyncLog;->state(Z)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "SCHEDULE Climate React "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V

    .line 103
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "/pods/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, "/smartmode"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-static {p0, v2, v3}, Lapp/sensibo/morphe/key/ReactAlarm;->api(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)Lorg/json/JSONObject;

    move-result-object p0

    const-string v2, "result"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 104
    if-eqz p0, :cond_8f

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Ljava/lang/Boolean;

    if-eqz v2, :cond_8f

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p0

    if-ne p0, p1, :cond_8c

    const-string p0, "MATCH"

    goto :goto_91

    :cond_8c
    const-string p0, "MISMATCH"

    goto :goto_91

    :cond_8f
    const-string p0, "HTTP accepted, state unconfirmed"

    :goto_91
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "SCHEDULE "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lapp/sensibo/morphe/key/SyncLog;->device(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_a7} :catch_b0
    .catchall {:try_start_32 .. :try_end_a7} :catchall_ae

    .line 106
    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_d4

    goto :goto_d1

    :catchall_ae
    move-exception p0

    goto :goto_d8

    .line 105
    :catch_b0
    move-exception p0

    :try_start_b1
    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->error(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Scheduled Climate React failed "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_cb
    .catchall {:try_start_b1 .. :try_end_cb} :catchall_ae

    .line 106
    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p0

    if-eqz p0, :cond_d4

    :goto_d1
    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_d4
    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    .line 107
    return-void

    .line 106
    :goto_d8
    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result p1

    if-eqz p1, :cond_e1

    invoke-virtual {p2}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_e1
    invoke-virtual {p3}, Landroid/content/BroadcastReceiver$PendingResult;->finish()V

    throw p0
.end method

.method static list(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation

    .line 25
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 26
    invoke-static {p0}, Lapp/sensibo/morphe/key/ReactAlarm;->db(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->getAll()Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_15
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    :try_start_1f
    new-instance v2, Lorg/json/JSONObject;

    check-cast v1, Ljava/lang/String;

    invoke-direct {v2, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_29} :catch_2a

    goto :goto_15

    :catch_2a
    move-exception v1

    goto :goto_15

    .line 27
    :cond_2c
    new-instance p0, Lapp/sensibo/morphe/key/ReactAlarm$$ExternalSyntheticLambda1;

    invoke-direct {p0}, Lapp/sensibo/morphe/key/ReactAlarm$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {p0}, Ljava/util/Comparator;->comparingInt(Ljava/util/function/ToIntFunction;)Ljava/util/Comparator;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->sort(Ljava/util/Comparator;)V

    .line 28
    return-object v0
.end method

.method static next(IILjava/time/ZonedDateTime;)J
    .registers 7

    .line 16
    const/4 v0, 0x0

    :goto_1
    const/4 v1, 0x7

    if-gt v0, v1, :cond_41

    .line 17
    invoke-virtual {p2}, Ljava/time/ZonedDateTime;->toLocalDate()Ljava/time/LocalDate;

    move-result-object v1

    int-to-long v2, v0

    invoke-virtual {v1, v2, v3}, Ljava/time/LocalDate;->plusDays(J)Ljava/time/LocalDate;

    move-result-object v1

    .line 18
    if-eqz p1, :cond_1f

    invoke-virtual {v1}, Ljava/time/LocalDate;->getDayOfWeek()Ljava/time/DayOfWeek;

    move-result-object v2

    invoke-virtual {v2}, Ljava/time/DayOfWeek;->getValue()I

    move-result v2

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    shl-int v2, v3, v2

    and-int/2addr v2, p1

    if-nez v2, :cond_1f

    goto :goto_3e

    .line 19
    :cond_1f
    div-int/lit8 v2, p0, 0x3c

    rem-int/lit8 v3, p0, 0x3c

    invoke-virtual {v1, v2, v3}, Ljava/time/LocalDate;->atTime(II)Ljava/time/LocalDateTime;

    move-result-object v1

    invoke-virtual {p2}, Ljava/time/ZonedDateTime;->getZone()Ljava/time/ZoneId;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/time/LocalDateTime;->atZone(Ljava/time/ZoneId;)Ljava/time/ZonedDateTime;

    move-result-object v1

    .line 20
    invoke-virtual {v1, p2}, Ljava/time/ZonedDateTime;->isAfter(Ljava/time/chrono/ChronoZonedDateTime;)Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-virtual {v1}, Ljava/time/ZonedDateTime;->toInstant()Ljava/time/Instant;

    move-result-object p0

    invoke-virtual {p0}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide p0

    return-wide p0

    .line 16
    :cond_3e
    :goto_3e
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    .line 22
    :cond_41
    new-instance p0, Ljava/lang/IllegalArgumentException;

    invoke-direct {p0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p0
.end method

.method static pi(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;
    .registers 4

    .line 31
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lapp/sensibo/morphe/key/ReactAlarm;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "app.sensibo.morphe.REACT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setIdentifier(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 v0, 0xc000000

    const/4 v1, 0x0

    invoke-static {p0, v1, p1, v0}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized remove(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const-class v0, Lapp/sensibo/morphe/key/ReactAlarm;

    monitor-enter v0

    .line 34
    :try_start_3
    invoke-static {p0}, Lapp/sensibo/morphe/key/ReactAlarm;->db(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-class v1, Landroid/app/AlarmManager;

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/AlarmManager;

    invoke-static {p0, p1}, Lapp/sensibo/morphe/key/ReactAlarm;->pi(Landroid/content/Context;Ljava/lang/String;)Landroid/app/PendingIntent;

    move-result-object p0

    invoke-virtual {v1, p0}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V
    :try_end_21
    .catchall {:try_start_3 .. :try_end_21} :catchall_23

    .line 35
    monitor-exit v0

    return-void

    .line 33
    :catchall_23
    move-exception p0

    :try_start_24
    monitor-exit v0
    :try_end_25
    .catchall {:try_start_24 .. :try_end_25} :catchall_23

    throw p0
.end method

.method static declared-synchronized restore(Landroid/content/Context;Z)V
    .registers 11

    const-class v0, Lapp/sensibo/morphe/key/ReactAlarm;

    monitor-enter v0

    .line 51
    :try_start_3
    invoke-static {p0}, Lapp/sensibo/morphe/key/ReactAlarm;->list(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_74

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lorg/json/JSONObject;
    :try_end_17
    .catchall {:try_start_3 .. :try_end_17} :catchall_76

    .line 52
    :try_start_17
    const-string v3, "active"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getBoolean(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_20

    goto :goto_b

    .line 53
    :cond_20
    const-string v3, "due"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getLong(Ljava/lang/String;)J

    move-result-wide v3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    const-wide/32 v7, 0xdbba0

    sub-long/2addr v5, v7

    cmp-long v3, v3, v5

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-gez v3, :cond_36

    move v3, v4

    goto :goto_37

    :cond_36
    move v3, v5

    .line 54
    :goto_37
    if-eqz v3, :cond_46

    const-string v6, "days"

    invoke-virtual {v2, v6}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v6

    if-nez v6, :cond_46

    const-string v6, "active"

    invoke-virtual {v2, v6, v5}, Lorg/json/JSONObject;->put(Ljava/lang/String;Z)Lorg/json/JSONObject;

    .line 55
    :cond_46
    if-nez p1, :cond_4a

    if-eqz v3, :cond_53

    :cond_4a
    const-string v3, "days"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_53

    goto :goto_54

    :cond_53
    move v4, v5

    :goto_54
    invoke-static {p0, v2, v4}, Lapp/sensibo/morphe/key/ReactAlarm;->arm(Landroid/content/Context;Lorg/json/JSONObject;Z)V
    :try_end_57
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_57} :catch_58
    .catchall {:try_start_17 .. :try_end_57} :catchall_76

    goto :goto_73

    .line 56
    :catch_58
    move-exception v2

    :try_start_59
    invoke-static {v2}, Lapp/sensibo/morphe/key/SyncLog;->error(Ljava/lang/Throwable;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Schedule restore failed "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lapp/sensibo/morphe/key/SyncLog;->note(Ljava/lang/String;)V
    :try_end_73
    .catchall {:try_start_59 .. :try_end_73} :catchall_76

    :goto_73
    goto :goto_b

    .line 57
    :cond_74
    monitor-exit v0

    return-void

    .line 50
    :catchall_76
    move-exception p0

    :try_start_77
    monitor-exit v0
    :try_end_78
    .catchall {:try_start_77 .. :try_end_78} :catchall_76

    throw p0
.end method


# virtual methods
.method public onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 7

    .line 92
    invoke-virtual {p1}, Landroid/content/Context;->getNoBackupFilesDir()Ljava/io/File;

    move-result-object v0

    invoke-static {v0}, Lapp/sensibo/morphe/key/SyncLog;->init(Ljava/io/File;)V

    .line 93
    const-string v0, "app.sensibo.morphe.REACT"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_32

    const-string v0, "android.intent.action.TIMEZONE_CHANGED"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    const-string v0, "android.intent.action.TIME_SET"

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2d

    goto :goto_2e

    :cond_2d
    const/4 v1, 0x0

    :cond_2e
    :goto_2e
    invoke-static {p1, v1}, Lapp/sensibo/morphe/key/ReactAlarm;->restore(Landroid/content/Context;Z)V

    return-void

    .line 94
    :cond_32
    invoke-virtual {p0}, Lapp/sensibo/morphe/key/ReactAlarm;->goAsync()Landroid/content/BroadcastReceiver$PendingResult;

    move-result-object v0

    .line 95
    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    const-string v3, "Morphe:Schedule"

    invoke-virtual {v2, v1, v3}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v1

    .line 96
    const-wide/16 v2, 0x2ee0

    invoke-virtual {v1, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 97
    new-instance v2, Ljava/lang/Thread;

    new-instance v3, Lapp/sensibo/morphe/key/ReactAlarm$$ExternalSyntheticLambda0;

    invoke-direct {v3, p1, p2, v1, v0}, Lapp/sensibo/morphe/key/ReactAlarm$$ExternalSyntheticLambda0;-><init>(Landroid/content/Context;Landroid/content/Intent;Landroid/os/PowerManager$WakeLock;Landroid/content/BroadcastReceiver$PendingResult;)V

    const-string p1, "ReactAlarm"

    invoke-direct {v2, v3, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 107
    invoke-virtual {v2}, Ljava/lang/Thread;->start()V

    .line 108
    return-void
.end method
