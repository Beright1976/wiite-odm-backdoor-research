.class Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;
.super Landroid/os/Handler;
.source "NewNetworkTimeUpdateService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/NewNetworkTimeUpdateService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyHandler"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/android/server/NewNetworkTimeUpdateService;


# direct methods
.method public constructor <init>(Lcom/android/server/NewNetworkTimeUpdateService;Landroid/os/Looper;)V
    .locals 0
    .param p2, "l"    # Landroid/os/Looper;

    .line 362
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    .line 363
    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 364
    return-void
.end method


# virtual methods
.method public handleMessage(Landroid/os/Message;)V
    .locals 4
    .param p1, "msg"    # Landroid/os/Message;

    .line 368
    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v2, 0x2

    if-eq v0, v2, :cond_4

    const/4 v2, 0x3

    const/16 v3, 0x65

    if-eq v0, v2, :cond_1

    const/16 v2, 0x63

    if-eq v0, v2, :cond_0

    if-eq v0, v3, :cond_2

    goto :goto_1

    .line 398
    :cond_0
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-static {v0}, Lcom/android/server/NewNetworkTimeUpdateService;->access$400(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/content/Context;

    move-result-object v0

    const-string/jumbo v1, "power"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 399
    .local v0, "pManager":Landroid/os/PowerManager;
    const-string/jumbo v1, "reboot"

    invoke-virtual {v0, v1}, Landroid/os/PowerManager;->reboot(Ljava/lang/String;)V

    .line 400
    goto :goto_1

    .line 370
    .end local v0    # "pManager":Landroid/os/PowerManager;
    :cond_1
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    iget v2, p1, Landroid/os/Message;->what:I

    invoke-static {v0, v2}, Lcom/android/server/NewNetworkTimeUpdateService;->access$300(Lcom/android/server/NewNetworkTimeUpdateService;I)V

    .line 374
    :cond_2
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-static {v0}, Lcom/android/server/NewNetworkTimeUpdateService;->access$100(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/os/Handler;

    move-result-object v0

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeMessages(I)V

    .line 375
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    .line 376
    invoke-static {v0}, Lcom/android/server/NewNetworkTimeUpdateService;->access$400(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/content/Context;

    move-result-object v0

    const-string v2, "connectivity"

    invoke-virtual {v0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 377
    .local v0, "connectivityManager":Landroid/net/ConnectivityManager;
    if-nez v0, :cond_3

    const/4 v2, 0x0

    goto :goto_0

    :cond_3
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v2

    .line 378
    .local v2, "localNetworkInfo":Landroid/net/NetworkInfo;
    :goto_0
    if-eqz v2, :cond_5

    .line 379
    invoke-virtual {v2}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_5

    .line 380
    iget-object v3, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    iget-boolean v3, v3, Lcom/android/server/NewNetworkTimeUpdateService;->mIsCheckVersionTaskAlive:Z

    if-nez v3, :cond_5

    iget-object v3, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    iget-boolean v3, v3, Lcom/android/server/NewNetworkTimeUpdateService;->mCheckDone:Z

    if-nez v3, :cond_5

    .line 382
    iget-object v3, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    iput-boolean v1, v3, Lcom/android/server/NewNetworkTimeUpdateService;->mIsCheckVersionTaskAlive:Z

    .line 383
    new-instance v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;

    invoke-direct {v1, v3}, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;-><init>(Lcom/android/server/NewNetworkTimeUpdateService;)V

    .line 384
    .local v1, "cv":Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;
    new-instance v3, Ljava/lang/Thread;

    invoke-direct {v3, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 385
    .end local v1    # "cv":Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;
    goto :goto_1

    .line 394
    .end local v0    # "connectivityManager":Landroid/net/ConnectivityManager;
    .end local v2    # "localNetworkInfo":Landroid/net/NetworkInfo;
    :cond_4
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$MyHandler;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    iget v1, p1, Landroid/os/Message;->what:I

    invoke-static {v0, v1}, Lcom/android/server/NewNetworkTimeUpdateService;->access$300(Lcom/android/server/NewNetworkTimeUpdateService;I)V

    .line 395
    nop

    .line 405
    :cond_5
    :goto_1
    return-void
.end method
