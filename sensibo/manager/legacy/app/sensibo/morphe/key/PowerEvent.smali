.class final Lapp/sensibo/morphe/key/PowerEvent;
.super Ljava/lang/Object;
.source "PowerEvent.java"


# static fields
.field static final MAX_AGE_MS:J = 0x15f90L


# instance fields
.field final fencesOlder:Z

.field final on:Ljava/lang/Boolean;

.field final time:J


# direct methods
.method private constructor <init>(JLjava/lang/Boolean;Z)V
    .registers 5

    .line 15
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 16
    iput-wide p1, p0, Lapp/sensibo/morphe/key/PowerEvent;->time:J

    .line 17
    iput-object p3, p0, Lapp/sensibo/morphe/key/PowerEvent;->on:Ljava/lang/Boolean;

    .line 18
    iput-boolean p4, p0, Lapp/sensibo/morphe/key/PowerEvent;->fencesOlder:Z

    .line 19
    return-void
.end method

.method static advanceWatermark(JLapp/sensibo/morphe/key/PowerEvent;)J
    .registers 5

    .line 88
    if-eqz p2, :cond_c

    iget-boolean v0, p2, Lapp/sensibo/morphe/key/PowerEvent;->fencesOlder:Z

    if-eqz v0, :cond_c

    iget-wide v0, p2, Lapp/sensibo/morphe/key/PowerEvent;->time:J

    invoke-static {p0, p1, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p0

    :cond_c
    return-wide p0
.end method

.method private static equivalent(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z
    .registers 4

    .line 92
    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 93
    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerEvent;->powerProperty(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v0

    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerEvent;->powerProperty(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_34

    .line 94
    const-string v0, "changedProperties"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v1

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v0

    if-ne v1, v0, :cond_34

    .line 95
    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerEvent;->manualSuccess(Lorg/json/JSONObject;)Z

    move-result p0

    invoke-static {p1}, Lapp/sensibo/morphe/key/PowerEvent;->manualSuccess(Lorg/json/JSONObject;)Z

    move-result p1

    if-ne p0, p1, :cond_34

    const/4 p0, 0x1

    goto :goto_35

    :cond_34
    const/4 p0, 0x0

    .line 92
    :goto_35
    return p0
.end method

.method private static explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V
    .registers 2

    .line 26
    if-eqz p0, :cond_5

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 27
    :cond_5
    return-void
.end method

.method static inspect(Lorg/json/JSONArray;JJ)Lapp/sensibo/morphe/key/PowerEvent;
    .registers 11

    .line 22
    const/4 v5, 0x0

    move-object v0, p0

    move-wide v1, p1

    move-wide v3, p3

    invoke-static/range {v0 .. v5}, Lapp/sensibo/morphe/key/PowerEvent;->inspect(Lorg/json/JSONArray;JJLjava/lang/StringBuilder;)Lapp/sensibo/morphe/key/PowerEvent;

    move-result-object p0

    return-object p0
.end method

.method static inspect(Lorg/json/JSONArray;JJLjava/lang/StringBuilder;)Lapp/sensibo/morphe/key/PowerEvent;
    .registers 24

    .line 30
    move-object/from16 v0, p5

    new-instance v1, Ljava/util/TreeMap;

    invoke-direct {v1}, Ljava/util/TreeMap;-><init>()V

    .line 31
    new-instance v2, Ljava/util/TreeMap;

    invoke-direct {v2}, Ljava/util/TreeMap;-><init>()V

    .line 32
    nop

    .line 33
    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_10
    invoke-virtual/range {p0 .. p0}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x1

    if-ge v4, v6, :cond_57

    .line 34
    move-object/from16 v6, p0

    invoke-virtual {v6, v4}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    .line 35
    const-wide/16 v9, 0x0

    if-nez v8, :cond_23

    move-wide v11, v9

    goto :goto_27

    :cond_23
    invoke-static {v8}, Lapp/sensibo/morphe/key/PowerEvent;->time(Lorg/json/JSONObject;)J

    move-result-wide v11

    .line 36
    :goto_27
    cmp-long v9, v11, v9

    if-lez v9, :cond_52

    const-wide/16 v9, 0x1388

    add-long v9, p3, v9

    cmp-long v9, v11, v9

    if-lez v9, :cond_34

    goto :goto_52

    .line 40
    :cond_34
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-virtual {v1, v9, v8}, Ljava/util/TreeMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lorg/json/JSONObject;

    .line 41
    if-eqz v9, :cond_54

    invoke-static {v9, v8}, Lapp/sensibo/morphe/key/PowerEvent;->equivalent(Lorg/json/JSONObject;Lorg/json/JSONObject;)Z

    move-result v8

    if-nez v8, :cond_54

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v8

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v2, v8, v7}, Ljava/util/TreeMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_54

    .line 37
    :cond_52
    :goto_52
    nop

    .line 38
    move v5, v7

    .line 33
    :cond_54
    :goto_54
    add-int/lit8 v4, v4, 0x1

    goto :goto_10

    .line 43
    :cond_57
    invoke-virtual {v1}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v4

    const/4 v6, 0x0

    if-nez v4, :cond_1fb

    invoke-virtual {v1}, Ljava/util/TreeMap;->lastKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v4, v8, p1

    if-gtz v4, :cond_6e

    goto/16 :goto_1fb

    .line 48
    :cond_6e
    invoke-virtual {v1}, Ljava/util/TreeMap;->lastKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    .line 49
    if-eqz v5, :cond_85

    const-string v1, "bad or future timestamp in history"

    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    new-instance v0, Lapp/sensibo/morphe/key/PowerEvent;

    invoke-direct {v0, v8, v9, v6, v7}, Lapp/sensibo/morphe/key/PowerEvent;-><init>(JLjava/lang/Boolean;Z)V

    return-object v0

    .line 50
    :cond_85
    nop

    .line 51
    invoke-virtual {v1}, Ljava/util/TreeMap;->descendingMap()Ljava/util/NavigableMap;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/NavigableMap;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, v6

    :goto_93
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_1e8

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Map$Entry;

    .line 52
    invoke-interface {v10}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/Long;

    invoke-virtual {v11}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    .line 53
    invoke-interface {v10}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lorg/json/JSONObject;

    .line 54
    cmp-long v13, v11, p1

    if-lez v13, :cond_1c4

    sub-long v14, p3, v11

    const-wide/32 v16, 0x15f90

    cmp-long v16, v14, v16

    if-lez v16, :cond_be

    goto/16 :goto_1c4

    .line 58
    :cond_be
    if-eqz v0, :cond_e1

    const-string v13, "age="

    invoke-virtual {v0, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-virtual {v13, v14, v15}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, "ms AC="

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    invoke-static {v10}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v14

    invoke-static {v14}, Lapp/sensibo/morphe/key/SyncLog;->stateOf(Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v13

    const-string v14, " "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 59
    :cond_e1
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v13

    invoke-virtual {v2, v13}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_f6

    const-string v1, "conflicting rows at same timestamp"

    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    new-instance v0, Lapp/sensibo/morphe/key/PowerEvent;

    invoke-direct {v0, v8, v9, v6, v7}, Lapp/sensibo/morphe/key/PowerEvent;-><init>(JLjava/lang/Boolean;Z)V

    return-object v0

    .line 60
    :cond_f6
    invoke-static {v10}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v13

    .line 61
    if-eqz v13, :cond_1b4

    if-eqz v5, :cond_106

    invoke-virtual {v5, v13}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_106

    goto/16 :goto_1b4

    .line 65
    :cond_106
    nop

    .line 66
    invoke-static {v10}, Lapp/sensibo/morphe/key/PowerEvent;->powerProperty(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v5

    .line 67
    sget-object v14, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-virtual {v14, v5}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_11b

    const-string v5, "non-power change; "

    invoke-static {v0, v5}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    move-object v5, v13

    goto/16 :goto_93

    .line 68
    :cond_11b
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/TreeMap;->lowerEntry(Ljava/lang/Object;)Ljava/util/Map$Entry;

    move-result-object v1

    .line 69
    if-nez v5, :cond_18a

    const-string v3, "changedProperties"

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_155

    if-eqz v1, :cond_155

    .line 70
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_155

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    invoke-static {v4}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v4

    if-eqz v4, :cond_155

    .line 71
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lorg/json/JSONObject;

    invoke-static {v4}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v13, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_18a

    .line 72
    :cond_155
    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_15e

    const-string v1, "unreadable changed fields"

    goto :goto_181

    :cond_15e
    if-nez v1, :cond_163

    const-string v1, "no prior AC state"

    goto :goto_181

    .line 73
    :cond_163
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/TreeMap;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_170

    const-string v1, "ambiguous prior state"

    goto :goto_181

    :cond_170
    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    invoke-static {v1}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v1

    if-nez v1, :cond_17f

    const-string v1, "unknown prior state"

    goto :goto_181

    :cond_17f
    const-string v1, "same power as before"

    .line 72
    :goto_181
    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 74
    new-instance v0, Lapp/sensibo/morphe/key/PowerEvent;

    invoke-direct {v0, v8, v9, v6, v7}, Lapp/sensibo/morphe/key/PowerEvent;-><init>(JLjava/lang/Boolean;Z)V

    return-object v0

    .line 76
    :cond_18a
    invoke-static {v10}, Lapp/sensibo/morphe/key/PowerEvent;->manualSuccess(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_1a4

    .line 77
    invoke-static {v10}, Lapp/sensibo/morphe/key/PowerEvent;->manualReason(Lorg/json/JSONObject;)Z

    move-result v1

    if-nez v1, :cond_199

    const-string v1, "not a recognised manual request"

    goto :goto_19b

    :cond_199
    const-string v1, "manual command failed or status not recognised"

    :goto_19b
    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 78
    new-instance v0, Lapp/sensibo/morphe/key/PowerEvent;

    invoke-direct {v0, v8, v9, v6, v7}, Lapp/sensibo/morphe/key/PowerEvent;-><init>(JLjava/lang/Boolean;Z)V

    return-object v0

    .line 80
    :cond_1a4
    if-nez v5, :cond_1a9

    const-string v1, "manual change inferred from previous state"

    goto :goto_1ab

    :cond_1a9
    const-string v1, "manual change explicitly flagged"

    :goto_1ab
    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 81
    new-instance v0, Lapp/sensibo/morphe/key/PowerEvent;

    invoke-direct {v0, v8, v9, v13, v7}, Lapp/sensibo/morphe/key/PowerEvent;-><init>(JLjava/lang/Boolean;Z)V

    return-object v0

    .line 62
    :cond_1b4
    :goto_1b4
    if-nez v13, :cond_1b9

    const-string v1, "missing power state"

    goto :goto_1bb

    :cond_1b9
    const-string v1, "conflicting recent power states"

    :goto_1bb
    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 63
    new-instance v0, Lapp/sensibo/morphe/key/PowerEvent;

    invoke-direct {v0, v8, v9, v6, v7}, Lapp/sensibo/morphe/key/PowerEvent;-><init>(JLjava/lang/Boolean;Z)V

    return-object v0

    .line 55
    :cond_1c4
    :goto_1c4
    if-gtz v13, :cond_1c9

    const-string v1, "no other new transitions"

    goto :goto_1e4

    :cond_1c9
    sub-long v1, p3, v11

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "outside 90 s window: age="

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    move-result-object v1

    const-string v2, "ms"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    :goto_1e4
    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 56
    nop

    .line 83
    :cond_1e8
    if-eqz v0, :cond_1f5

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-nez v1, :cond_1f5

    const-string v1, "no eligible transition"

    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 84
    :cond_1f5
    new-instance v0, Lapp/sensibo/morphe/key/PowerEvent;

    invoke-direct {v0, v8, v9, v6, v3}, Lapp/sensibo/morphe/key/PowerEvent;-><init>(JLjava/lang/Boolean;Z)V

    return-object v0

    .line 44
    :cond_1fb
    :goto_1fb
    invoke-virtual {v1}, Ljava/util/TreeMap;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_209

    if-eqz v5, :cond_206

    const-string v1, "no valid time / clock ahead"

    goto :goto_246

    :cond_206
    const-string v1, "empty history"

    goto :goto_246

    .line 45
    :cond_209
    invoke-virtual {v1}, Ljava/util/TreeMap;->lastKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Long;

    invoke-virtual {v2}, Ljava/lang/Long;->longValue()J

    move-result-wide v2

    invoke-static {v2, v3}, Lapp/sensibo/morphe/key/SyncLog;->time(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Ljava/util/TreeMap;->lastEntry()Ljava/util/Map$Entry;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    invoke-static {v1}, Lapp/sensibo/morphe/key/PowerEvent;->power(Lorg/json/JSONObject;)Ljava/lang/Boolean;

    move-result-object v1

    invoke-static {v1}, Lapp/sensibo/morphe/key/SyncLog;->stateOf(Ljava/lang/Boolean;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "already handled or before startup / opt-in; latest="

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    const-string v3, " AC="

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v2

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 44
    :goto_246
    invoke-static {v0, v1}, Lapp/sensibo/morphe/key/PowerEvent;->explain(Ljava/lang/StringBuilder;Ljava/lang/String;)V

    .line 46
    return-object v6
.end method

.method private static manualReason(Lorg/json/JSONObject;)Z
    .registers 2

    .line 99
    const-string v0, "reason"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 100
    const-string v0, "UserRequest"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "userRequest"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20

    const-string v0, "user_request"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_20

    .line 101
    const/4 p0, 0x0

    return p0

    .line 103
    :cond_20
    const/4 p0, 0x1

    return p0
.end method

.method private static manualSuccess(Lorg/json/JSONObject;)Z
    .registers 6

    .line 107
    invoke-static {p0}, Lapp/sensibo/morphe/key/PowerEvent;->manualReason(Lorg/json/JSONObject;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 108
    :cond_8
    const-string v0, "success"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 109
    :cond_1c
    const-string v2, "error"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2a

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_38

    .line 110
    :cond_2a
    const-string v2, "failureReason"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_39

    .line 111
    :cond_38
    return v1

    .line 113
    :cond_39
    const-string v2, "status"

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_64

    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_64

    .line 114
    invoke-virtual {p0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    .line 115
    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "Success"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_62

    const-string v0, "ok"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_63

    :cond_62
    move v1, v4

    :cond_63
    return v1

    .line 117
    :cond_64
    return v4
.end method

.method private static power(Lorg/json/JSONObject;)Ljava/lang/Boolean;
    .registers 3

    .line 121
    const-string v0, "acState"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p0

    .line 122
    const/4 v0, 0x0

    if-nez p0, :cond_b

    move-object p0, v0

    goto :goto_11

    :cond_b
    const-string v1, "on"

    invoke-virtual {p0, v1}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    .line 123
    :goto_11
    instance-of v1, p0, Ljava/lang/Boolean;

    if-eqz v1, :cond_18

    move-object v0, p0

    check-cast v0, Ljava/lang/Boolean;

    :cond_18
    return-object v0
.end method

.method private static powerProperty(Lorg/json/JSONObject;)Ljava/lang/Boolean;
    .registers 7

    .line 127
    const-string v0, "changedProperties"

    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v1

    .line 128
    const-string v2, "on"

    if-eqz v1, :cond_13

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result p0

    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 129
    :cond_13
    invoke-virtual {p0, v0}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p0

    .line 130
    const/4 v0, 0x0

    if-eqz p0, :cond_3b

    .line 131
    nop

    .line 132
    const/4 v1, 0x0

    move v3, v1

    :goto_1d
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v1, v4, :cond_36

    .line 133
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->opt(I)Ljava/lang/Object;

    move-result-object v4

    .line 134
    instance-of v5, v4, Ljava/lang/String;

    if-nez v5, :cond_2c

    return-object v0

    .line 135
    :cond_2c
    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_33

    const/4 v3, 0x1

    .line 132
    :cond_33
    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    .line 137
    :cond_36
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    .line 139
    :cond_3b
    return-object v0
.end method

.method private static time(Lorg/json/JSONObject;)J
    .registers 6

    .line 143
    const-string v0, "created"

    const-string v1, "timestamp"

    const-string v2, "time"

    filled-new-array {v0, v1, v2}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    :goto_b
    const/4 v3, 0x3

    if-ge v1, v3, :cond_49

    aget-object v3, v0, v1

    .line 144
    invoke-virtual {p0, v3}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 145
    instance-of v4, v3, Lorg/json/JSONObject;

    if-eqz v4, :cond_1e

    check-cast v3, Lorg/json/JSONObject;

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    .line 146
    :cond_1e
    instance-of v4, v3, Ljava/lang/Number;

    if-eqz v4, :cond_36

    .line 147
    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    .line 148
    const-wide v2, 0xe8d4a51000L

    cmp-long p0, v0, v2

    if-ltz p0, :cond_32

    goto :goto_35

    :cond_32
    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    :goto_35
    return-wide v0

    .line 150
    :cond_36
    instance-of v4, v3, Ljava/lang/String;

    if-eqz v4, :cond_46

    .line 152
    :try_start_3a
    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/time/Instant;->parse(Ljava/lang/CharSequence;)Ljava/time/Instant;

    move-result-object v3

    invoke-virtual {v3}, Ljava/time/Instant;->toEpochMilli()J

    move-result-wide v0
    :try_end_44
    .catch Ljava/time/format/DateTimeParseException; {:try_start_3a .. :try_end_44} :catch_45

    return-wide v0

    .line 153
    :catch_45
    move-exception v3

    .line 143
    :cond_46
    add-int/lit8 v1, v1, 0x1

    goto :goto_b

    .line 158
    :cond_49
    const-wide/16 v0, 0x0

    return-wide v0
.end method
