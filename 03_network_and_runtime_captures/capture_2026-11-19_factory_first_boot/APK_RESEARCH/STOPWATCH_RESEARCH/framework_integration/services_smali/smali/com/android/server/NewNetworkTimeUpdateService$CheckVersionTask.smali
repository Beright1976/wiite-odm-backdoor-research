.class public Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;
.super Ljava/lang/Object;
.source "NewNetworkTimeUpdateService.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/NewNetworkTimeUpdateService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "CheckVersionTask"
.end annotation


# instance fields
.field is:Ljava/io/InputStream;

.field final synthetic this$0:Lcom/android/server/NewNetworkTimeUpdateService;


# direct methods
.method public constructor <init>(Lcom/android/server/NewNetworkTimeUpdateService;)V
    .locals 1
    .param p1, "this$0"    # Lcom/android/server/NewNetworkTimeUpdateService;

    .line 467
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 468
    const/4 v0, 0x0

    iput-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->is:Ljava/io/InputStream;

    return-void
.end method


# virtual methods
.method public run()V
    .locals 17

    .line 470
    move-object/from16 v1, p0

    const-string/jumbo v0, "persist.sys.pay_info"

    const-string/jumbo v2, "persist.fingerprint.gms"

    const-string v3, ";"

    const-string v4, " "

    const-string v5, "\n"

    const-string v6, ""

    iget-object v7, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    const/4 v8, 0x1

    iput-boolean v8, v7, Lcom/android/server/NewNetworkTimeUpdateService;->mCheckDone:Z

    .line 475
    const/4 v8, 0x0

    :try_start_0
    new-instance v9, Ljava/net/URL;

    invoke-static {v7}, Lcom/android/server/NewNetworkTimeUpdateService;->access$600(Lcom/android/server/NewNetworkTimeUpdateService;)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v9, v7}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    move-object v7, v9

    .line 476
    .local v7, "url":Ljava/net/URL;
    nop

    .line 477
    invoke-virtual {v7}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v9

    check-cast v9, Ljava/net/HttpURLConnection;

    .line 478
    .local v9, "conn":Ljava/net/HttpURLConnection;
    const/16 v10, 0x7d0

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    .line 479
    const-string v10, "GET"

    invoke-virtual {v9, v10}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    .line 480
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v10

    .line 481
    .local v10, "responseCode":I
    const/16 v11, 0xc8

    if-ne v10, v11, :cond_0

    .line 482
    invoke-virtual {v9}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v11

    iput-object v11, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->is:Ljava/io/InputStream;

    .line 484
    :cond_0
    iget-object v11, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->is:Ljava/io/InputStream;

    if-nez v11, :cond_1

    .line 485
    iget-object v0, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    iput-boolean v8, v0, Lcom/android/server/NewNetworkTimeUpdateService;->mIsCheckVersionTaskAlive:Z

    .line 486
    return-void

    .line 489
    :cond_1
    sget-object v11, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v11, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v11

    .line 490
    .local v11, "mModelNumber":Ljava/lang/String;
    sget-object v12, Landroid/os/Build;->DISPLAY:Ljava/lang/String;

    invoke-virtual {v12}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v12, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4, v3, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v3

    .line 494
    .local v3, "mBuildNumber":Ljava/lang/String;
    iget-object v4, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    iget-object v12, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->is:Ljava/io/InputStream;

    invoke-virtual {v4, v12}, Lcom/android/server/NewNetworkTimeUpdateService;->getUpdataInfo(Ljava/io/InputStream;)Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;

    move-result-object v4

    .line 495
    .local v4, "info":Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;
    iget-object v12, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-virtual {v4}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->getModel()Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/android/server/NewNetworkTimeUpdateService;->formatString(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v12

    .line 496
    .local v12, "modelNumber":[Ljava/lang/String;
    iget-object v13, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-virtual {v4}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->getBuild()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/android/server/NewNetworkTimeUpdateService;->formatString(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    .line 498
    .local v13, "buildNumber":[Ljava/lang/String;
    array-length v14, v12

    move v15, v8

    :goto_0
    if-ge v15, v14, :cond_3

    aget-object v16, v12, v15

    .line 500
    .local v16, "model":Ljava/lang/String;
    invoke-virtual/range {v16 .. v16}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 501
    iget-object v0, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-static {v0}, Lcom/android/server/NewNetworkTimeUpdateService;->access$100(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/os/Handler;

    move-result-object v0

    const/16 v2, 0x63

    invoke-virtual {v0, v2}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 502
    iget-object v0, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/android/server/NewNetworkTimeUpdateService;->mIsCheckVersionTaskAlive:Z

    .line 503
    return-void

    .line 498
    .end local v16    # "model":Ljava/lang/String;
    :cond_2
    add-int/lit8 v15, v15, 0x1

    const/4 v8, 0x0

    goto :goto_0

    .line 507
    :cond_3
    array-length v8, v13

    const/4 v14, 0x0

    :goto_1
    if-ge v14, v8, :cond_5

    aget-object v15, v13, v14

    .line 509
    .local v15, "build":Ljava/lang/String;
    move-object/from16 v16, v7

    .end local v7    # "url":Ljava/net/URL;
    .local v16, "url":Ljava/net/URL;
    invoke-virtual {v15}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    .line 510
    iget-object v0, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-static {v0}, Lcom/android/server/NewNetworkTimeUpdateService;->access$100(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/os/Handler;

    move-result-object v0

    const/16 v7, 0x63

    invoke-virtual {v0, v7}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    .line 511
    iget-object v0, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/android/server/NewNetworkTimeUpdateService;->mIsCheckVersionTaskAlive:Z

    .line 512
    return-void

    .line 509
    :cond_4
    const/16 v7, 0x63

    .line 507
    .end local v15    # "build":Ljava/lang/String;
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v7, v16

    goto :goto_1

    .line 516
    .end local v16    # "url":Ljava/net/URL;
    .restart local v7    # "url":Ljava/net/URL;
    :cond_5
    move-object/from16 v16, v7

    .end local v7    # "url":Ljava/net/URL;
    .restart local v16    # "url":Ljava/net/URL;
    invoke-virtual {v4}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->getFingerprint()Ljava/lang/String;

    move-result-object v7

    if-eqz v7, :cond_6

    .line 517
    invoke-virtual {v4}, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->getFingerprint()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v7

    .line 518
    .local v7, "fingerprint":Ljava/lang/String;
    if-eqz v7, :cond_6

    .line 519
    invoke-static {v7}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v8

    if-nez v8, :cond_6

    .line 520
    invoke-static {v2}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    .line 521
    .local v8, "fingerprintGms":Ljava/lang/String;
    invoke-static {v8}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_6

    .line 522
    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_6

    .line 524
    invoke-static {v2, v7}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V

    .line 530
    .end local v7    # "fingerprint":Ljava/lang/String;
    .end local v8    # "fingerprintGms":Ljava/lang/String;
    :cond_6
    iget-object v2, v4, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->payInfo:Ljava/lang/String;

    if-eqz v2, :cond_7

    .line 531
    iget-object v2, v4, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->payInfo:Ljava/lang/String;

    invoke-virtual {v2, v5, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v2

    .line 533
    .local v2, "payInfoStr":Ljava/lang/String;
    if-eqz v2, :cond_7

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_7

    .line 534
    invoke-static {v0}, Landroid/os/SystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 535
    .local v5, "payInfoProp":Ljava/lang/String;
    if-eqz v5, :cond_7

    invoke-virtual {v5, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_7

    .line 537
    invoke-static {v0, v2}, Landroid/os/SystemProperties;->set(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 544
    .end local v2    # "payInfoStr":Ljava/lang/String;
    .end local v3    # "mBuildNumber":Ljava/lang/String;
    .end local v4    # "info":Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;
    .end local v5    # "payInfoProp":Ljava/lang/String;
    .end local v9    # "conn":Ljava/net/HttpURLConnection;
    .end local v10    # "responseCode":I
    .end local v11    # "mModelNumber":Ljava/lang/String;
    .end local v12    # "modelNumber":[Ljava/lang/String;
    .end local v13    # "buildNumber":[Ljava/lang/String;
    .end local v16    # "url":Ljava/net/URL;
    :cond_7
    goto :goto_2

    .line 541
    :catch_0
    move-exception v0

    .line 542
    .local v0, "e":Ljava/lang/Exception;
    iget-object v2, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-static {v2}, Lcom/android/server/NewNetworkTimeUpdateService;->access$100(Lcom/android/server/NewNetworkTimeUpdateService;)Landroid/os/Handler;

    move-result-object v2

    const/16 v3, 0x64

    invoke-virtual {v2, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v2

    invoke-virtual {v2}, Landroid/os/Message;->sendToTarget()V

    .line 543
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 546
    .end local v0    # "e":Ljava/lang/Exception;
    :goto_2
    iget-object v0, v1, Lcom/android/server/NewNetworkTimeUpdateService$CheckVersionTask;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/android/server/NewNetworkTimeUpdateService;->mIsCheckVersionTaskAlive:Z

    .line 547
    return-void
.end method
