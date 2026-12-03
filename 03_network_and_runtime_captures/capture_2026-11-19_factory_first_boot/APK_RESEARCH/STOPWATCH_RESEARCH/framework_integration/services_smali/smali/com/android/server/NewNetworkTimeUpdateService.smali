.class public Lcom/android/server/NewNetworkTimeUpdateService;
.super Landroid/os/Binder;
.source "NewNetworkTimeUpdateService.java"

# interfaces
.implements Lcom/android/server/NetworkTimeUpdateService;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;,
        Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;,
        Lcom/android/server/NewNetworkTimeUpdateService$SettingsObserver;,
        Lcom/android/server/NewNetworkTimeUpdateService$NetworkTimeUpdateCallback;,
        Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;
    }
.end annotation


# static fields
.field private static final ACTION_POLL:Ljava/lang/String; = "com.android.server.NetworkTimeUpdateService.action.POLL"

.field private static final BOOT_SYS_PROPERTY:Ljava/lang/String; = "persist.sys.first_time_boot"

.field private static final CHECKPATH:[Ljava/lang/String;

.field private static final DBG:Z = false

.field private static final EVENT_AUTO_TIME_CHANGED:I = 0x1

.field private static final EVENT_NETWORK_CHANGED:I = 0x3

.field private static final EVENT_POLL_NETWORK_TIME:I = 0x2

.field private static final NOT_SET:J = -0x1L

.field private static final POLL_REQUEST:I = 0x0

.field private static final SERVERLIST:[Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "NetworkTimeUpdateService"

.field private static mDefaultYear:I


# instance fields
.field private final mAlarmManager:Landroid/app/AlarmManager;

.field private final mCM:Landroid/net/ConnectivityManager;

.field mCheckDone:Z

.field private mCheckPath:Ljava/lang/String;

.field private final mContext:Landroid/content/Context;

.field private mDefaultNetwork:Landroid/net/Network;

.field private mDefaultServer:Ljava/lang/String;

.field private mHandler:Landroid/os/Handler;

.field mIsCheckVersionTaskAlive:Z

.field private mNetworkTimeUpdateCallback:Lcom/android/server/NewNetworkTimeUpdateService$NetworkTimeUpdateCallback;

.field private mNitzReceiver:Landroid/content/BroadcastReceiver;

.field private mNitzTimeSetTime:J

.field private mNtpServers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private final mPendingPollIntent:Landroid/app/PendingIntent;

.field private final mPollingIntervalMs:J

.field private final mPollingIntervalShorterMs:J

.field private mSettingsObserver:Lcom/android/server/NewNetworkTimeUpdateService$SettingsObserver;

.field private final mTime:Landroid/util/NtpTrustedTime;

.field private final mTimeErrorThresholdMs:I

.field private mTryAgainCounter:I

.field private final mTryAgainTimesMax:I

.field private final mWakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method static constructor <clinit>()V
    .locals 13

    .line 141
    const-string v0, "hshh.org"

    const-string/jumbo v1, "time.apple.com"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/NewNetworkTimeUpdateService;->SERVERLIST:[Ljava/lang/String;

    .line 148
    const-string v1, "ht"

    const-string/jumbo v2, "tp:/"

    const-string v3, "/ww"

    const-string/jumbo v4, "w.we"

    const-string v5, "itet"

    const-string v6, "ech.c"

    const-string/jumbo v7, "n/ve"

    const-string/jumbo v8, "rsi"

    const-string/jumbo v9, "on/c"

    const-string v10, "hec"

    const-string v11, "k.x"

    const-string/jumbo v12, "ml"

    filled-new-array/range {v1 .. v12}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/server/NewNetworkTimeUpdateService;->CHECKPATH:[Ljava/lang/String;

    .line 164
    const/16 v0, 0x7e9

    sput v0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultYear:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 7
    .param p1, "context"    # Landroid/content/Context;

    .line 166
    invoke-direct {p0}, Landroid/os/Binder;-><init>()V

    .line 111
    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNitzTimeSetTime:J

    .line 112
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultNetwork:Landroid/net/Network;

    .line 139
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNtpServers:Ljava/util/ArrayList;

    .line 146
    const-string v1, ""

    iput-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mCheckPath:Ljava/lang/String;

    .line 347
    new-instance v1, Lcom/android/server/NewNetworkTimeUpdateService$2;

    invoke-direct {v1, p0}, Lcom/android/server/NewNetworkTimeUpdateService$2;-><init>(Lcom/android/server/NewNetworkTimeUpdateService;)V

    iput-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNitzReceiver:Landroid/content/BroadcastReceiver;

    .line 464
    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mIsCheckVersionTaskAlive:Z

    .line 465
    iput-boolean v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mCheckDone:Z

    .line 167
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    .line 168
    invoke-static {p1}, Landroid/util/NtpTrustedTime;->getInstance(Landroid/content/Context;)Landroid/util/NtpTrustedTime;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    .line 169
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    const-class v3, Landroid/app/AlarmManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/AlarmManager;

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mAlarmManager:Landroid/app/AlarmManager;

    .line 170
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    const-class v3, Landroid/net/ConnectivityManager;

    invoke-virtual {v2, v3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/net/ConnectivityManager;

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mCM:Landroid/net/ConnectivityManager;

    .line 172
    new-instance v2, Landroid/content/Intent;

    const-string v3, "com.android.server.NetworkTimeUpdateService.action.POLL"

    invoke-direct {v2, v3, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    move-object v0, v2

    .line 173
    .local v0, "pollIntent":Landroid/content/Intent;
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    invoke-static {v2, v1, v0, v1}, Landroid/app/PendingIntent;->getBroadcast(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPendingPollIntent:Landroid/app/PendingIntent;

    .line 175
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0092

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalMs:J

    .line 177
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0093

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    int-to-long v2, v2

    iput-wide v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalShorterMs:J

    .line 179
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0094

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iput v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainTimesMax:I

    .line 181
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x10e0095

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v2

    iput v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTimeErrorThresholdMs:I

    .line 184
    const-class v2, Landroid/os/PowerManager;

    invoke-virtual {p1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/os/PowerManager;

    const/4 v3, 0x1

    const-string v4, "NetworkTimeUpdateService"

    invoke-virtual {v2, v3, v4}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    .line 186
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v2}, Landroid/util/NtpTrustedTime;->getServer()Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultServer:Ljava/lang/String;

    .line 187
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNtpServers:Ljava/util/ArrayList;

    iget-object v3, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultServer:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    sget-object v2, Lcom/android/server/NewNetworkTimeUpdateService;->SERVERLIST:[Ljava/lang/String;

    array-length v3, v2

    move v4, v1

    :goto_0
    if-ge v4, v3, :cond_0

    aget-object v5, v2, v4

    .line 190
    .local v5, "str":Ljava/lang/String;
    iget-object v6, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNtpServers:Ljava/util/ArrayList;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    .end local v5    # "str":Ljava/lang/String;
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 192
    :cond_0
    iput v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainCounter:I

    .line 194
    sget-object v2, Lcom/android/server/NewNetworkTimeUpdateService;->CHECKPATH:[Ljava/lang/String;

    array-length v3, v2

    :goto_1
    if-ge v1, v3, :cond_1

    aget-object v4, v2, v1

    .line 196
    .local v4, "str":Ljava/lang/String;
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mCheckPath:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mCheckPath:Ljava/lang/String;

    .line 194
    .end local v4    # "str":Ljava/lang/String;
    add-int/lit8 v1, v1, 0x1

    goto :goto_1

    .line 199
    :cond_1
    return-void
.end method

.method static synthetic access$100(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/os/Handler;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/NewNetworkTimeUpdateService;

    .line 96
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mHandler:Landroid/os/Handler;

    return-object v0
.end method

.method static synthetic access$202(Lcom/android/server/NewNetworkTimeUpdateService;J)J
    .locals 0
    .param p0, "x0"    # Lcom/android/server/NewNetworkTimeUpdateService;
    .param p1, "x1"    # J

    .line 96
    iput-wide p1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNitzTimeSetTime:J

    return-wide p1
.end method

.method static synthetic access$300(Lcom/android/server/NewNetworkTimeUpdateService;I)V
    .locals 0
    .param p0, "x0"    # Lcom/android/server/NewNetworkTimeUpdateService;
    .param p1, "x1"    # I

    .line 96
    invoke-direct {p0, p1}, Lcom/android/server/NewNetworkTimeUpdateService;->onPollNetworkTime(I)V

    return-void
.end method

.method static synthetic access$400(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/content/Context;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/NewNetworkTimeUpdateService;

    .line 96
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    return-object v0
.end method

.method static synthetic access$500(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/net/Network;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/NewNetworkTimeUpdateService;

    .line 96
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultNetwork:Landroid/net/Network;

    return-object v0
.end method

.method static synthetic access$502(Lcom/android/server/NewNetworkTimeUpdateService;Landroid/net/Network;)Landroid/net/Network;
    .locals 0
    .param p0, "x0"    # Lcom/android/server/NewNetworkTimeUpdateService;
    .param p1, "x1"    # Landroid/net/Network;

    .line 96
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultNetwork:Landroid/net/Network;

    return-object p1
.end method

.method static synthetic access$600(Lcom/android/server/NewNetworkTimeUpdateService;)Ljava/lang/String;
    .locals 1
    .param p0, "x0"    # Lcom/android/server/NewNetworkTimeUpdateService;

    .line 96
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mCheckPath:Ljava/lang/String;

    return-object v0
.end method

.method private getNitzAge()J
    .locals 4

    .line 297
    iget-wide v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNitzTimeSetTime:J

    const-wide/16 v2, -0x1

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    .line 298
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0

    .line 300
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNitzTimeSetTime:J

    sub-long/2addr v0, v2

    return-wide v0
.end method

.method private isAutomaticTimeRequested()Z
    .locals 3

    .line 342
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    .line 343
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    .line 342
    const/4 v1, 0x0

    const-string v2, "auto_time"

    invoke-static {v0, v2, v1}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v0

    if-eqz v0, :cond_0

    const/4 v1, 0x1

    :cond_0
    return v1
.end method

.method private onPollNetworkTime(I)V
    .locals 2
    .param p1, "event"    # I

    .line 248
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultNetwork:Landroid/net/Network;

    if-nez v0, :cond_0

    return-void

    .line 249
    :cond_0
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    .line 251
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/server/NewNetworkTimeUpdateService;->onPollNetworkTimeUnderWakeLock(I)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 253
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 254
    nop

    .line 255
    return-void

    .line 253
    :catchall_0
    move-exception v0

    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mWakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    throw v0
.end method

.method private onPollNetworkTimeUnderWakeLock(I)V
    .locals 4
    .param p1, "event"    # I

    .line 259
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v0}, Landroid/util/NtpTrustedTime;->getCacheAge()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalMs:J

    cmp-long v0, v0, v2

    if-ltz v0, :cond_1

    .line 262
    iget v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainCounter:I

    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNtpServers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    rem-int/2addr v0, v1

    .line 264
    .local v0, "index":I
    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    instance-of v2, v1, Landroid/util/NtpTrustedTime;

    if-eqz v2, :cond_0

    .line 266
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNtpServers:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/NtpTrustedTime;->setServer(Ljava/lang/String;)V

    .line 267
    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v1}, Landroid/util/NtpTrustedTime;->forceRefresh()Z

    .line 268
    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultServer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/util/NtpTrustedTime;->setServer(Ljava/lang/String;)V

    goto :goto_0

    .line 272
    :cond_0
    invoke-virtual {v1}, Landroid/util/NtpTrustedTime;->forceRefresh()Z

    .line 276
    .end local v0    # "index":I
    :cond_1
    :goto_0
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v0}, Landroid/util/NtpTrustedTime;->getCacheAge()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalMs:J

    cmp-long v0, v0, v2

    if-gez v0, :cond_2

    .line 278
    invoke-direct {p0, v2, v3}, Lcom/android/server/NewNetworkTimeUpdateService;->resetAlarm(J)V

    .line 279
    invoke-direct {p0}, Lcom/android/server/NewNetworkTimeUpdateService;->isAutomaticTimeRequested()Z

    move-result v0

    if-eqz v0, :cond_5

    .line 280
    invoke-direct {p0, p1}, Lcom/android/server/NewNetworkTimeUpdateService;->updateSystemClock(I)V

    goto :goto_2

    .line 285
    :cond_2
    iget v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainCounter:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainCounter:I

    .line 286
    iget v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainTimesMax:I

    if-ltz v0, :cond_4

    iget v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainCounter:I

    if-gt v1, v0, :cond_3

    goto :goto_1

    .line 290
    :cond_3
    const/4 v0, 0x0

    iput v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainCounter:I

    .line 291
    invoke-direct {p0, v2, v3}, Lcom/android/server/NewNetworkTimeUpdateService;->resetAlarm(J)V

    goto :goto_2

    .line 287
    :cond_4
    :goto_1
    iget-wide v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalShorterMs:J

    invoke-direct {p0, v0, v1}, Lcom/android/server/NewNetworkTimeUpdateService;->resetAlarm(J)V

    .line 294
    :cond_5
    :goto_2
    return-void
.end method

.method private registerForAlarms()V
    .locals 4

    .line 236
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    new-instance v1, Lcom/android/server/NewNetworkTimeUpdateService$1;

    invoke-direct {v1, p0}, Lcom/android/server/NewNetworkTimeUpdateService$1;-><init>(Lcom/android/server/NewNetworkTimeUpdateService;)V

    new-instance v2, Landroid/content/IntentFilter;

    const-string v3, "com.android.server.NetworkTimeUpdateService.action.POLL"

    invoke-direct {v2, v3}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 243
    return-void
.end method

.method private registerForTelephonyIntents()V
    .locals 3

    .line 230
    new-instance v0, Landroid/content/IntentFilter;

    invoke-direct {v0}, Landroid/content/IntentFilter;-><init>()V

    .line 231
    .local v0, "intentFilter":Landroid/content/IntentFilter;
    const-string v1, "android.intent.action.NETWORK_SET_TIME"

    invoke-virtual {v0, v1}, Landroid/content/IntentFilter;->addAction(Ljava/lang/String;)V

    .line 232
    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNitzReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 233
    return-void
.end method

.method private resetAlarm(J)V
    .locals 7
    .param p1, "interval"    # J

    .line 332
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPendingPollIntent:Landroid/app/PendingIntent;

    invoke-virtual {v0, v1}, Landroid/app/AlarmManager;->cancel(Landroid/app/PendingIntent;)V

    .line 333
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    .line 334
    .local v0, "now":J
    add-long v2, v0, p1

    .line 335
    .local v2, "next":J
    iget-object v4, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mAlarmManager:Landroid/app/AlarmManager;

    iget-object v5, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPendingPollIntent:Landroid/app/PendingIntent;

    const/4 v6, 0x3

    invoke-virtual {v4, v6, v2, v3, v5}, Landroid/app/AlarmManager;->set(IJLandroid/app/PendingIntent;)V

    .line 336
    return-void
.end method

.method private updateSystemClock(I)V
    .locals 5
    .param p1, "event"    # I

    .line 309
    const/4 v0, 0x1

    if-ne p1, v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 310
    .local v0, "forceUpdate":Z
    :goto_0
    if-nez v0, :cond_2

    .line 311
    invoke-direct {p0}, Lcom/android/server/NewNetworkTimeUpdateService;->getNitzAge()J

    move-result-wide v1

    iget-wide v3, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalMs:J

    cmp-long v1, v1, v3

    if-gez v1, :cond_1

    .line 313
    return-void

    .line 316
    :cond_1
    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v1}, Landroid/util/NtpTrustedTime;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sub-long/2addr v1, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->abs(J)J

    move-result-wide v1

    .line 317
    .local v1, "skew":J
    iget v3, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTimeErrorThresholdMs:I

    int-to-long v3, v3

    cmp-long v3, v1, v3

    if-gez v3, :cond_2

    .line 319
    return-void

    .line 323
    .end local v1    # "skew":J
    :cond_2
    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v1}, Landroid/util/NtpTrustedTime;->currentTimeMillis()J

    move-result-wide v1

    invoke-static {v1, v2}, Landroid/os/SystemClock;->setCurrentTimeMillis(J)Z

    .line 324
    return-void
.end method


# virtual methods
.method protected dump(Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .locals 3
    .param p1, "fd"    # Ljava/io/FileDescriptor;
    .param p2, "pw"    # Ljava/io/PrintWriter;
    .param p3, "args"    # [Ljava/lang/String;

    .line 450
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    const-string v1, "NetworkTimeUpdateService"

    invoke-static {v0, v1, p2}, Lcom/android/internal/util/DumpUtils;->checkDumpPermission(Landroid/content/Context;Ljava/lang/String;Ljava/io/PrintWriter;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 451
    :cond_0
    const-string v0, "PollingIntervalMs: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 452
    iget-wide v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalMs:J

    invoke-static {v0, v1, p2}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 453
    const-string v0, "\nPollingIntervalShorterMs: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 454
    iget-wide v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mPollingIntervalShorterMs:J

    invoke-static {v0, v1, p2}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 455
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\nTryAgainTimesMax: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainTimesMax:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 456
    const-string v0, "TimeErrorThresholdMs: "

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    .line 457
    iget v0, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTimeErrorThresholdMs:I

    int-to-long v0, v0

    invoke-static {v0, v1, p2}, Landroid/util/TimeUtils;->formatDuration(JLjava/io/PrintWriter;)V

    .line 458
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\nTryAgainCounter: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTryAgainCounter:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 459
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NTP cache age: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v1}, Landroid/util/NtpTrustedTime;->getCacheAge()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 460
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "NTP cache certainty: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mTime:Landroid/util/NtpTrustedTime;

    invoke-virtual {v1}, Landroid/util/NtpTrustedTime;->getCacheCertainty()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    .line 461
    invoke-virtual {p2}, Ljava/io/PrintWriter;->println()V

    .line 462
    return-void
.end method

.method public formatString(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3
    .param p1, "s"    # Ljava/lang/String;

    .line 603
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "\n"

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    const-string v2, " "

    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getUpdataInfo(Ljava/io/InputStream;)Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;
    .locals 5
    .param p1, "is"    # Ljava/io/InputStream;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 579
    invoke-static {}, Landroid/util/Xml;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v0

    .line 580
    .local v0, "parser":Lorg/xmlpull/v1/XmlPullParser;
    const-string/jumbo v1, "utf-8"

    invoke-interface {v0, p1, v1}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    .line 581
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v1

    .line 582
    .local v1, "type":I
    new-instance v2, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;

    invoke-direct {v2, p0}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;-><init>(Lcom/android/server/NewNetworkTimeUpdateService;)V

    .line 583
    .local v2, "info":Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;
    :goto_0
    const/4 v3, 0x1

    if-eq v1, v3, :cond_5

    .line 584
    const/4 v3, 0x2

    if-eq v1, v3, :cond_0

    goto :goto_1

    .line 586
    :cond_0
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "model"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 587
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->setModel(Ljava/lang/String;)V

    goto :goto_1

    .line 588
    :cond_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "build"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 589
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->setBuild(Ljava/lang/String;)V

    goto :goto_1

    .line 590
    :cond_2
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "fingerprint"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 591
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->setFingerprint(Ljava/lang/String;)V

    goto :goto_1

    .line 592
    :cond_3
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string/jumbo v4, "pay_info"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_4

    .line 593
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->payInfo:Ljava/lang/String;

    .line 597
    :cond_4
    :goto_1
    invoke-interface {v0}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    goto :goto_0

    .line 599
    :cond_5
    return-object v2
.end method

.method public systemRunning()V
    .locals 10

    .line 203
    invoke-direct {p0}, Lcom/android/server/NewNetworkTimeUpdateService;->registerForTelephonyIntents()V

    .line 204
    invoke-direct {p0}, Lcom/android/server/NewNetworkTimeUpdateService;->registerForAlarms()V

    .line 206
    new-instance v0, Landroid/os/HandlerThread;

    const-string v1, "NetworkTimeUpdateService"

    invoke-direct {v0, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    .line 207
    .local v0, "thread":Landroid/os/HandlerThread;
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    .line 208
    new-instance v2, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;-><init>(Lcom/android/server/NewNetworkTimeUpdateService;Landroid/os/Looper;)V

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mHandler:Landroid/os/Handler;

    .line 209
    new-instance v2, Lcom/android/server/NewNetworkTimeUpdateService$NetworkTimeUpdateCallback;

    const/4 v3, 0x0

    invoke-direct {v2, p0, v3}, Lcom/android/server/NewNetworkTimeUpdateService$NetworkTimeUpdateCallback;-><init>(Lcom/android/server/NewNetworkTimeUpdateService;Lcom/android/server/NewNetworkTimeUpdateService$1;)V

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNetworkTimeUpdateCallback:Lcom/android/server/NewNetworkTimeUpdateService$NetworkTimeUpdateCallback;

    .line 210
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mCM:Landroid/net/ConnectivityManager;

    iget-object v3, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mNetworkTimeUpdateCallback:Lcom/android/server/NewNetworkTimeUpdateService$NetworkTimeUpdateCallback;

    iget-object v4, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mHandler:Landroid/os/Handler;

    invoke-virtual {v2, v3, v4}, Landroid/net/ConnectivityManager;->registerDefaultNetworkCallback(Landroid/net/ConnectivityManager$NetworkCallback;Landroid/os/Handler;)V

    .line 212
    new-instance v2, Lcom/android/server/NewNetworkTimeUpdateService$SettingsObserver;

    iget-object v3, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mHandler:Landroid/os/Handler;

    const/4 v4, 0x1

    invoke-direct {v2, v3, v4}, Lcom/android/server/NewNetworkTimeUpdateService$SettingsObserver;-><init>(Landroid/os/Handler;I)V

    iput-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mSettingsObserver:Lcom/android/server/NewNetworkTimeUpdateService$SettingsObserver;

    .line 213
    iget-object v2, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mSettingsObserver:Lcom/android/server/NewNetworkTimeUpdateService$SettingsObserver;

    iget-object v3, p0, Lcom/android/server/NewNetworkTimeUpdateService;->mContext:Landroid/content/Context;

    invoke-virtual {v2, v3}, Lcom/android/server/NewNetworkTimeUpdateService$SettingsObserver;->observe(Landroid/content/Context;)V

    .line 215
    const-string v2, ""

    const-string/jumbo v3, "persist.sys.first_time_boot"

    invoke-static {v3, v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 216
    .local v5, "tempString":Ljava/lang/String;
    const/4 v6, 0x0

    if-eqz v5, :cond_0

    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v2, v4

    goto :goto_0

    :cond_0
    move v2, v6

    .line 218
    .local v2, "isFirstBoot":Z
    :goto_0
    if-eqz v2, :cond_1

    .line 219
    new-instance v7, Landroid/text/format/Time;

    invoke-static {}, Landroid/text/format/Time;->getCurrentTimezone()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/text/format/Time;-><init>(Ljava/lang/String;)V

    .line 220
    .local v7, "today":Landroid/text/format/Time;
    invoke-virtual {v7}, Landroid/text/format/Time;->setToNow()V

    .line 221
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "First boot:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " with date:"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-static {v1, v8}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 222
    sget v8, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultYear:I

    invoke-virtual {v7, v4, v6, v8}, Landroid/text/format/Time;->set(III)V

    .line 223
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "Set the year to "

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v8, Lcom/android/server/NewNetworkTimeUpdateService;->mDefaultYear:I

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v4}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 224
    const-string v1, "false"

    invoke-static {v3, v1}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 225
    invoke-virtual {v7, v6}, Landroid/text/format/Time;->toMillis(Z)J

    move-result-wide v3

    invoke-static {v3, v4}, Landroid/os/SystemClock;->setCurrentTimeMillis(J)Z

    .line 227
    .end local v7    # "today":Landroid/text/format/Time;
    :cond_1
    return-void
.end method
