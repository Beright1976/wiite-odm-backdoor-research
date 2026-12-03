.class Lcom/android/internal/os/ZygoteConnection;
.super Ljava/lang/Object;
.source "ZygoteConnection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/internal/os/ZygoteConnection$HiddenApiUsageLogger;
    }
.end annotation


# static fields
.field private static final blacklist TAG:Ljava/lang/String; = "Zygote"


# instance fields
.field private final blacklist abiList:Ljava/lang/String;

.field private blacklist isEof:Z

.field private final greylist mSocket:Landroid/net/LocalSocket;
    .annotation build Landroid/annotation/UnsupportedAppUsage;
    .end annotation
.end field

.field private final greylist mSocketOutStream:Ljava/io/DataOutputStream;
    .annotation build Landroid/annotation/UnsupportedAppUsage;
    .end annotation
.end field

.field private final blacklist mSocketReader:Ljava/io/BufferedReader;

.field private final greylist peer:Landroid/net/Credentials;
    .annotation build Landroid/annotation/UnsupportedAppUsage;
    .end annotation
.end field


# direct methods
.method constructor blacklist <init>(Landroid/net/LocalSocket;Ljava/lang/String;)V
    .locals 3
    .param p1, "socket"    # Landroid/net/LocalSocket;
    .param p2, "abiList"    # Ljava/lang/String;
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 96
    iput-object p1, p0, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    .line 97
    iput-object p2, p0, Lcom/android/internal/os/ZygoteConnection;->abiList:Ljava/lang/String;

    .line 99
    new-instance v0, Ljava/io/DataOutputStream;

    .line 100
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getOutputStream()Ljava/io/OutputStream;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/DataOutputStream;-><init>(Ljava/io/OutputStream;)V

    iput-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    .line 102
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v1, Ljava/io/InputStreamReader;

    .line 103
    invoke-virtual {p1}, Landroid/net/LocalSocket;->getInputStream()Ljava/io/InputStream;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    const/16 v2, 0x100

    invoke-direct {v0, v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;I)V

    iput-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketReader:Ljava/io/BufferedReader;

    .line 105
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    const/16 v1, 0x3e8

    invoke-virtual {v0, v1}, Landroid/net/LocalSocket;->setSoTimeout(I)V

    .line 108
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->getPeerCredentials()Landroid/net/Credentials;

    move-result-object v0

    iput-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->peer:Landroid/net/Credentials;
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 112
    nop

    .line 114
    const/4 v0, 0x0

    iput-boolean v0, p0, Lcom/android/internal/os/ZygoteConnection;->isEof:Z

    .line 115
    return-void

    .line 109
    :catch_0
    move-exception v0

    .line 110
    .local v0, "ex":Ljava/io/IOException;
    const-string v1, "Zygote"

    const-string v2, "Cannot read peer credentials"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 111
    throw v0
.end method

.method private blacklist handleAbiListQuery()V
    .locals 3

    .line 332
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->abiList:Ljava/lang/String;

    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    .line 333
    .local v0, "abiListBytes":[B
    iget-object v1, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    array-length v2, v0

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 334
    iget-object v1, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    invoke-virtual {v1, v0}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 337
    .end local v0    # "abiListBytes":[B
    nop

    .line 338
    return-void

    .line 335
    :catch_0
    move-exception v0

    .line 336
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Error writing to command socket"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist handleApiBlacklistExemptions(Lcom/android/internal/os/ZygoteServer;[Ljava/lang/String;)Ljava/lang/Runnable;
    .locals 1
    .param p1, "zygoteServer"    # Lcom/android/internal/os/ZygoteServer;
    .param p2, "exemptions"    # [Ljava/lang/String;

    .line 416
    new-instance v0, Lcom/android/internal/os/-$$Lambda$ZygoteConnection$xjqM7qW7vAjTqh2tR5XRF5Vn5mk;

    invoke-direct {v0, p2}, Lcom/android/internal/os/-$$Lambda$ZygoteConnection$xjqM7qW7vAjTqh2tR5XRF5Vn5mk;-><init>([Ljava/lang/String;)V

    invoke-direct {p0, p1, v0}, Lcom/android/internal/os/ZygoteConnection;->stateChangeWithUsapPoolReset(Lcom/android/internal/os/ZygoteServer;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method private blacklist handleChildProc(Lcom/android/internal/os/ZygoteArguments;[Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Z)Ljava/lang/Runnable;
    .locals 7
    .param p1, "parsedArgs"    # Lcom/android/internal/os/ZygoteArguments;
    .param p2, "descriptors"    # [Ljava/io/FileDescriptor;
    .param p3, "pipeFd"    # Ljava/io/FileDescriptor;
    .param p4, "isZygote"    # Z

    .line 601
    invoke-virtual {p0}, Lcom/android/internal/os/ZygoteConnection;->closeSocket()V

    .line 602
    if-eqz p2, :cond_1

    .line 604
    const/4 v0, 0x0

    :try_start_0
    aget-object v1, p2, v0

    sget v2, Landroid/system/OsConstants;->STDIN_FILENO:I

    invoke-static {v1, v2}, Landroid/system/Os;->dup2(Ljava/io/FileDescriptor;I)Ljava/io/FileDescriptor;

    .line 605
    const/4 v1, 0x1

    aget-object v1, p2, v1

    sget v2, Landroid/system/OsConstants;->STDOUT_FILENO:I

    invoke-static {v1, v2}, Landroid/system/Os;->dup2(Ljava/io/FileDescriptor;I)Ljava/io/FileDescriptor;

    .line 606
    const/4 v1, 0x2

    aget-object v1, p2, v1

    sget v2, Landroid/system/OsConstants;->STDERR_FILENO:I

    invoke-static {v1, v2}, Landroid/system/Os;->dup2(Ljava/io/FileDescriptor;I)Ljava/io/FileDescriptor;

    .line 608
    array-length v1, p2

    :goto_0
    if-ge v0, v1, :cond_0

    aget-object v2, p2, v0

    .line 609
    .local v2, "fd":Ljava/io/FileDescriptor;
    invoke-static {v2}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 608
    .end local v2    # "fd":Ljava/io/FileDescriptor;
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 613
    :cond_0
    goto :goto_1

    .line 611
    :catch_0
    move-exception v0

    .line 612
    .local v0, "ex":Landroid/system/ErrnoException;
    const-string v1, "Zygote"

    const-string v2, "Error reopening stdio"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 616
    .end local v0    # "ex":Landroid/system/ErrnoException;
    :cond_1
    :goto_1
    iget-object v0, p1, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    if-eqz v0, :cond_2

    .line 617
    iget-object v0, p1, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    invoke-static {v0}, Landroid/os/Process;->setArgV0(Ljava/lang/String;)V

    .line 621
    :cond_2
    const-wide/16 v0, 0x40

    invoke-static {v0, v1}, Landroid/os/Trace;->traceEnd(J)V

    .line 622
    iget-object v0, p1, Lcom/android/internal/os/ZygoteArguments;->mInvokeWith:Ljava/lang/String;

    if-nez v0, :cond_4

    .line 631
    const/4 v0, 0x0

    if-nez p4, :cond_3

    .line 632
    iget v1, p1, Lcom/android/internal/os/ZygoteArguments;->mTargetSdkVersion:I

    iget-object v2, p1, Lcom/android/internal/os/ZygoteArguments;->mRemainingArgs:[Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcom/android/internal/os/ZygoteInit;->zygoteInit(I[Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0

    .line 635
    :cond_3
    iget v1, p1, Lcom/android/internal/os/ZygoteArguments;->mTargetSdkVersion:I

    iget-object v2, p1, Lcom/android/internal/os/ZygoteArguments;->mRemainingArgs:[Ljava/lang/String;

    invoke-static {v1, v2, v0}, Lcom/android/internal/os/ZygoteInit;->childZygoteInit(I[Ljava/lang/String;Ljava/lang/ClassLoader;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0

    .line 623
    :cond_4
    iget-object v1, p1, Lcom/android/internal/os/ZygoteArguments;->mInvokeWith:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    iget v3, p1, Lcom/android/internal/os/ZygoteArguments;->mTargetSdkVersion:I

    .line 625
    invoke-static {}, Ldalvik/system/VMRuntime;->getCurrentInstructionSet()Ljava/lang/String;

    move-result-object v4

    iget-object v6, p1, Lcom/android/internal/os/ZygoteArguments;->mRemainingArgs:[Ljava/lang/String;

    .line 623
    move-object v5, p3

    invoke-static/range {v1 .. v6}, Lcom/android/internal/os/WrapperInit;->execApplication(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/io/FileDescriptor;[Ljava/lang/String;)V

    .line 629
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "WrapperInit.execApplication unexpectedly returned"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private blacklist handleHiddenApiAccessLogSampleRate(Lcom/android/internal/os/ZygoteServer;II)Ljava/lang/Runnable;
    .locals 1
    .param p1, "zygoteServer"    # Lcom/android/internal/os/ZygoteServer;
    .param p2, "samplingRate"    # I
    .param p3, "statsdSamplingRate"    # I

    .line 533
    new-instance v0, Lcom/android/internal/os/-$$Lambda$ZygoteConnection$KxVsZ-s4KsanePOHCU5JcuypPik;

    invoke-direct {v0, p2, p3}, Lcom/android/internal/os/-$$Lambda$ZygoteConnection$KxVsZ-s4KsanePOHCU5JcuypPik;-><init>(II)V

    invoke-direct {p0, p1, v0}, Lcom/android/internal/os/ZygoteConnection;->stateChangeWithUsapPoolReset(Lcom/android/internal/os/ZygoteServer;Ljava/lang/Runnable;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0
.end method

.method private blacklist handleParentProc(I[Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;)V
    .locals 26
    .param p1, "pid"    # I
    .param p2, "descriptors"    # [Ljava/io/FileDescriptor;
    .param p3, "pipeFd"    # Ljava/io/FileDescriptor;

    .line 651
    move-object/from16 v1, p0

    move/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    const-string v5, "Error reading pid from wrapped process, child may have died"

    const-string v6, "Zygote"

    if-lez v2, :cond_0

    .line 652
    invoke-direct/range {p0 .. p1}, Lcom/android/internal/os/ZygoteConnection;->setChildPgid(I)V

    .line 655
    :cond_0
    const/4 v0, 0x0

    if-eqz v3, :cond_1

    .line 656
    array-length v7, v3

    move v8, v0

    :goto_0
    if-ge v8, v7, :cond_1

    aget-object v9, v3, v8

    .line 657
    .local v9, "fd":Ljava/io/FileDescriptor;
    invoke-static {v9}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 656
    .end local v9    # "fd":Ljava/io/FileDescriptor;
    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 661
    :cond_1
    const/4 v7, 0x0

    .line 662
    .local v7, "usingWrapper":Z
    if-eqz v4, :cond_b

    if-lez v2, :cond_b

    .line 663
    const/4 v8, -0x1

    .line 667
    .local v8, "innerPid":I
    const/4 v9, 0x4

    .line 669
    .local v9, "BYTES_REQUIRED":I
    const/4 v10, 0x1

    :try_start_0
    new-array v11, v10, [Landroid/system/StructPollfd;

    new-instance v12, Landroid/system/StructPollfd;

    invoke-direct {v12}, Landroid/system/StructPollfd;-><init>()V

    aput-object v12, v11, v0

    .line 673
    .local v11, "fds":[Landroid/system/StructPollfd;
    const/4 v12, 0x4

    new-array v12, v12, [B

    .line 675
    .local v12, "data":[B
    const/16 v13, 0x7530

    .line 676
    .local v13, "remainingSleepTime":I
    const/4 v14, 0x0

    .line 677
    .local v14, "dataIndex":I
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v15

    .line 679
    .local v15, "startTime":J
    :goto_1
    array-length v10, v12

    if-ge v14, v10, :cond_5

    if-lez v13, :cond_5

    .line 680
    aget-object v10, v11, v0

    iput-object v4, v10, Landroid/system/StructPollfd;->fd:Ljava/io/FileDescriptor;

    .line 681
    aget-object v10, v11, v0

    sget v0, Landroid/system/OsConstants;->POLLIN:I

    int-to-short v0, v0

    iput-short v0, v10, Landroid/system/StructPollfd;->events:S

    .line 682
    const/4 v0, 0x0

    aget-object v10, v11, v0

    iput-short v0, v10, Landroid/system/StructPollfd;->revents:S

    .line 683
    aget-object v10, v11, v0

    const/4 v0, 0x0

    iput-object v0, v10, Landroid/system/StructPollfd;->userData:Ljava/lang/Object;

    .line 685
    invoke-static {v11, v13}, Landroid/system/Os;->poll([Landroid/system/StructPollfd;I)I

    move-result v0

    .line 686
    .local v0, "res":I
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v19
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_2

    .line 687
    .local v19, "endTime":J
    sub-long v21, v19, v15

    const-wide/32 v23, 0xf4240

    move v10, v7

    move/from16 v25, v8

    .end local v7    # "usingWrapper":Z
    .end local v8    # "innerPid":I
    .local v10, "usingWrapper":Z
    .local v25, "innerPid":I
    :try_start_1
    div-long v7, v21, v23

    long-to-int v7, v7

    .line 688
    .local v7, "elapsedTimeMs":I
    rsub-int v13, v7, 0x7530

    .line 690
    if-lez v0, :cond_3

    .line 691
    const/4 v8, 0x0

    aget-object v3, v11, v8

    iget-short v3, v3, Landroid/system/StructPollfd;->revents:S

    sget v18, Landroid/system/OsConstants;->POLLIN:I

    and-int v3, v3, v18

    if-eqz v3, :cond_6

    .line 693
    const/4 v3, 0x1

    invoke-static {v4, v12, v14, v3}, Landroid/system/Os;->read(Ljava/io/FileDescriptor;[BII)I

    move-result v17

    .line 694
    .local v17, "readBytes":I
    if-ltz v17, :cond_2

    .line 697
    add-int v14, v14, v17

    .line 698
    .end local v17    # "readBytes":I
    goto :goto_2

    .line 695
    .restart local v17    # "readBytes":I
    :cond_2
    new-instance v3, Ljava/lang/RuntimeException;

    const-string v8, "Some error"

    invoke-direct {v3, v8}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    .end local v10    # "usingWrapper":Z
    .end local v25    # "innerPid":I
    .end local p0    # "this":Lcom/android/internal/os/ZygoteConnection;
    .end local p1    # "pid":I
    .end local p2    # "descriptors":[Ljava/io/FileDescriptor;
    .end local p3    # "pipeFd":Ljava/io/FileDescriptor;
    throw v3

    .line 702
    .end local v17    # "readBytes":I
    .restart local v10    # "usingWrapper":Z
    .restart local v25    # "innerPid":I
    .restart local p0    # "this":Lcom/android/internal/os/ZygoteConnection;
    .restart local p1    # "pid":I
    .restart local p2    # "descriptors":[Ljava/io/FileDescriptor;
    .restart local p3    # "pipeFd":Ljava/io/FileDescriptor;
    :cond_3
    const/4 v3, 0x1

    const/4 v8, 0x0

    if-nez v0, :cond_4

    .line 703
    const-string v3, "Timed out waiting for child."

    invoke-static {v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 705
    .end local v0    # "res":I
    .end local v7    # "elapsedTimeMs":I
    .end local v19    # "endTime":J
    :cond_4
    :goto_2
    move-object/from16 v3, p2

    move v0, v8

    move v7, v10

    move/from16 v8, v25

    const/4 v10, 0x1

    goto :goto_1

    .line 679
    .end local v10    # "usingWrapper":Z
    .end local v25    # "innerPid":I
    .local v7, "usingWrapper":Z
    .restart local v8    # "innerPid":I
    :cond_5
    move v10, v7

    move/from16 v25, v8

    .line 707
    .end local v7    # "usingWrapper":Z
    .end local v8    # "innerPid":I
    .restart local v10    # "usingWrapper":Z
    .restart local v25    # "innerPid":I
    :cond_6
    array-length v0, v12

    if-ne v14, v0, :cond_7

    .line 708
    new-instance v0, Ljava/io/DataInputStream;

    new-instance v3, Ljava/io/ByteArrayInputStream;

    invoke-direct {v3, v12}, Ljava/io/ByteArrayInputStream;-><init>([B)V

    invoke-direct {v0, v3}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V

    .line 709
    .local v0, "is":Ljava/io/DataInputStream;
    invoke-virtual {v0}, Ljava/io/DataInputStream;->readInt()I

    move-result v3
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1

    move v8, v3

    .end local v25    # "innerPid":I
    .restart local v8    # "innerPid":I
    goto :goto_3

    .line 707
    .end local v0    # "is":Ljava/io/DataInputStream;
    .end local v8    # "innerPid":I
    .restart local v25    # "innerPid":I
    :cond_7
    move/from16 v8, v25

    .line 712
    .end local v25    # "innerPid":I
    .restart local v8    # "innerPid":I
    :goto_3
    const/4 v0, -0x1

    if-ne v8, v0, :cond_8

    .line 713
    :try_start_2
    invoke-static {v6, v5}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    .line 715
    .end local v9    # "BYTES_REQUIRED":I
    .end local v11    # "fds":[Landroid/system/StructPollfd;
    .end local v12    # "data":[B
    .end local v13    # "remainingSleepTime":I
    .end local v14    # "dataIndex":I
    .end local v15    # "startTime":J
    :catch_0
    move-exception v0

    goto :goto_5

    .line 717
    :cond_8
    :goto_4
    goto :goto_6

    .line 715
    .end local v8    # "innerPid":I
    .restart local v25    # "innerPid":I
    :catch_1
    move-exception v0

    move/from16 v8, v25

    goto :goto_5

    .end local v10    # "usingWrapper":Z
    .end local v25    # "innerPid":I
    .restart local v7    # "usingWrapper":Z
    .restart local v8    # "innerPid":I
    :catch_2
    move-exception v0

    move v10, v7

    move/from16 v25, v8

    .line 716
    .end local v7    # "usingWrapper":Z
    .local v0, "ex":Ljava/lang/Exception;
    .restart local v10    # "usingWrapper":Z
    :goto_5
    invoke-static {v6, v5, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 721
    .end local v0    # "ex":Ljava/lang/Exception;
    :goto_6
    if-lez v8, :cond_c

    .line 722
    move v0, v8

    .line 723
    .local v0, "parentPid":I
    :goto_7
    if-lez v0, :cond_9

    if-eq v0, v2, :cond_9

    .line 724
    invoke-static {v0}, Landroid/os/Process;->getParentPid(I)I

    move-result v0

    goto :goto_7

    .line 726
    :cond_9
    if-lez v0, :cond_a

    .line 727
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Wrapped process has pid "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 728
    move v2, v8

    .line 729
    .end local p1    # "pid":I
    .local v2, "pid":I
    const/4 v7, 0x1

    .end local v10    # "usingWrapper":Z
    .restart local v7    # "usingWrapper":Z
    goto :goto_9

    .line 731
    .end local v2    # "pid":I
    .end local v7    # "usingWrapper":Z
    .restart local v10    # "usingWrapper":Z
    .restart local p1    # "pid":I
    :cond_a
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Wrapped process reported a pid that is not a child of the process that we forked: childPid="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, " innerPid="

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_8

    .line 662
    .end local v0    # "parentPid":I
    .end local v8    # "innerPid":I
    .end local v10    # "usingWrapper":Z
    .restart local v7    # "usingWrapper":Z
    :cond_b
    move v10, v7

    .line 739
    .end local v7    # "usingWrapper":Z
    .restart local v10    # "usingWrapper":Z
    :cond_c
    :goto_8
    move v7, v10

    .end local v10    # "usingWrapper":Z
    .end local p1    # "pid":I
    .restart local v2    # "pid":I
    .restart local v7    # "usingWrapper":Z
    :goto_9
    :try_start_3
    iget-object v0, v1, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 740
    iget-object v0, v1, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    invoke-virtual {v0, v7}, Ljava/io/DataOutputStream;->writeBoolean(Z)V
    :try_end_3
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_3

    .line 743
    nop

    .line 744
    return-void

    .line 741
    :catch_3
    move-exception v0

    .line 742
    .local v0, "ex":Ljava/io/IOException;
    new-instance v3, Ljava/lang/IllegalStateException;

    const-string v5, "Error writing to command socket"

    invoke-direct {v3, v5, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

.method private blacklist handlePidQuery()V
    .locals 4

    .line 342
    :try_start_0
    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    .line 343
    .local v0, "pidString":Ljava/lang/String;
    sget-object v1, Ljava/nio/charset/StandardCharsets;->US_ASCII:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    .line 344
    .local v1, "pidStringBytes":[B
    iget-object v2, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    array-length v3, v1

    invoke-virtual {v2, v3}, Ljava/io/DataOutputStream;->writeInt(I)V

    .line 345
    iget-object v2, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    invoke-virtual {v2, v1}, Ljava/io/DataOutputStream;->write([B)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 348
    .end local v0    # "pidString":Ljava/lang/String;
    .end local v1    # "pidStringBytes":[B
    nop

    .line 349
    return-void

    .line 346
    :catch_0
    move-exception v0

    .line 347
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Error writing to command socket"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist handlePreload()V
    .locals 3

    .line 359
    :try_start_0
    invoke-virtual {p0}, Lcom/android/internal/os/ZygoteConnection;->isPreloadComplete()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 360
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V

    goto :goto_0

    .line 362
    :cond_0
    invoke-virtual {p0}, Lcom/android/internal/os/ZygoteConnection;->preload()V

    .line 363
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/io/DataOutputStream;->writeInt(I)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 367
    :goto_0
    nop

    .line 368
    return-void

    .line 365
    :catch_0
    move-exception v0

    .line 366
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Error writing to command socket"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method private blacklist handleUsapPoolStatusChange(Lcom/android/internal/os/ZygoteServer;Z)Ljava/lang/Runnable;
    .locals 3
    .param p1, "zygoteServer"    # Lcom/android/internal/os/ZygoteServer;
    .param p2, "newStatus"    # Z

    .line 422
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {p1, p2, v0}, Lcom/android/internal/os/ZygoteServer;->setUsapPoolStatus(ZLandroid/net/LocalSocket;)Ljava/lang/Runnable;

    move-result-object v0

    .line 424
    .local v0, "fpResult":Ljava/lang/Runnable;
    if-nez v0, :cond_0

    .line 425
    iget-object v1, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/io/DataOutputStream;->writeInt(I)V

    goto :goto_0

    .line 427
    :cond_0
    invoke-virtual {p1}, Lcom/android/internal/os/ZygoteServer;->setForkChild()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 430
    :goto_0
    return-object v0

    .line 431
    .end local v0    # "fpResult":Ljava/lang/Runnable;
    :catch_0
    move-exception v0

    .line 432
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Error writing to command socket"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method

.method static synthetic blacklist lambda$handleApiBlacklistExemptions$0([Ljava/lang/String;)V
    .locals 0
    .param p0, "exemptions"    # [Ljava/lang/String;

    .line 417
    invoke-static {p0}, Lcom/android/internal/os/ZygoteInit;->setApiBlacklistExemptions([Ljava/lang/String;)V

    return-void
.end method

.method static synthetic blacklist lambda$handleHiddenApiAccessLogSampleRate$1(II)V
    .locals 2
    .param p0, "samplingRate"    # I
    .param p1, "statsdSamplingRate"    # I

    .line 534
    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 535
    .local v0, "maxSamplingRate":I
    invoke-static {v0}, Lcom/android/internal/os/ZygoteInit;->setHiddenApiAccessLogSampleRate(I)V

    .line 536
    invoke-static {p0, p1}, Lcom/android/internal/os/ZygoteConnection$HiddenApiUsageLogger;->setHiddenApiAccessLogSampleRates(II)V

    .line 537
    invoke-static {}, Lcom/android/internal/os/ZygoteConnection$HiddenApiUsageLogger;->getInstance()Lcom/android/internal/os/ZygoteConnection$HiddenApiUsageLogger;

    move-result-object v1

    invoke-static {v1}, Lcom/android/internal/os/ZygoteInit;->setHiddenApiUsageLogger(Ldalvik/system/VMRuntime$HiddenApiUsageLogger;)V

    .line 538
    return-void
.end method

.method private static blacklist resetBuildInfo(Ljava/lang/String;Ljava/lang/Object;)V
    .locals 5
    .param p0, "field"    # Ljava/lang/String;
    .param p1, "value"    # Ljava/lang/Object;

    .line 319
    :try_start_0
    const-class v0, Landroid/os/Build;

    invoke-virtual {v0, p0}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v0

    .line 320
    .local v0, "oldField":Ljava/lang/reflect/Field;
    invoke-virtual {v0}, Ljava/lang/reflect/Field;->getModifiers()I

    move-result v1

    .line 321
    .local v1, "mod":I
    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 322
    const-class v3, Ljava/lang/reflect/Field;

    const-string v4, "accessFlags"

    invoke-virtual {v3, v4}, Ljava/lang/Class;->getDeclaredField(Ljava/lang/String;)Ljava/lang/reflect/Field;

    move-result-object v3

    .line 323
    .local v3, "modifier":Ljava/lang/reflect/Field;
    invoke-virtual {v3, v2}, Ljava/lang/reflect/Field;->setAccessible(Z)V

    .line 324
    and-int/lit8 v2, v1, -0x11

    invoke-virtual {v3, v0, v2}, Ljava/lang/reflect/Field;->setInt(Ljava/lang/Object;I)V

    .line 325
    const/4 v2, 0x0

    invoke-virtual {v0, v2, p1}, Ljava/lang/reflect/Field;->set(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 327
    .end local v0    # "oldField":Ljava/lang/reflect/Field;
    .end local v1    # "mod":I
    .end local v3    # "modifier":Ljava/lang/reflect/Field;
    goto :goto_0

    .line 326
    :catch_0
    move-exception v0

    .line 328
    :goto_0
    return-void
.end method

.method private blacklist setChildPgid(I)V
    .locals 3
    .param p1, "pid"    # I

    .line 749
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->peer:Landroid/net/Credentials;

    invoke-virtual {v0}, Landroid/net/Credentials;->getPid()I

    move-result v0

    invoke-static {v0}, Landroid/system/Os;->getpgid(I)I

    move-result v0

    invoke-static {p1, v0}, Landroid/system/Os;->setpgid(II)V
    :try_end_0
    .catch Landroid/system/ErrnoException; {:try_start_0 .. :try_end_0} :catch_0

    .line 757
    goto :goto_0

    .line 750
    :catch_0
    move-exception v0

    .line 755
    .local v0, "ex":Landroid/system/ErrnoException;
    const-string v1, "Zygote"

    const-string v2, "Zygote: setpgid failed. This is normal if peer is not in our session"

    invoke-static {v1, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 758
    .end local v0    # "ex":Landroid/system/ErrnoException;
    :goto_0
    return-void
.end method

.method private blacklist stateChangeWithUsapPoolReset(Lcom/android/internal/os/ZygoteServer;Ljava/lang/Runnable;)Ljava/lang/Runnable;
    .locals 4
    .param p1, "zygoteServer"    # Lcom/android/internal/os/ZygoteServer;
    .param p2, "stateChangeCode"    # Ljava/lang/Runnable;

    .line 373
    :try_start_0
    invoke-virtual {p1}, Lcom/android/internal/os/ZygoteServer;->isUsapPoolEnabled()Z

    move-result v0
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v1, "Zygote"

    if-eqz v0, :cond_0

    .line 374
    :try_start_1
    const-string v0, "Emptying USAP Pool due to state change."

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 375
    invoke-static {}, Lcom/android/internal/os/Zygote;->emptyUsapPool()V

    .line 378
    :cond_0
    invoke-interface {p2}, Ljava/lang/Runnable;->run()V

    .line 380
    invoke-virtual {p1}, Lcom/android/internal/os/ZygoteServer;->isUsapPoolEnabled()Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_2

    .line 381
    const/4 v0, 0x1

    new-array v0, v0, [I

    iget-object v3, p0, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    .line 383
    invoke-virtual {v3}, Landroid/net/LocalSocket;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v3

    aput v3, v0, v2

    .line 382
    invoke-virtual {p1, v0}, Lcom/android/internal/os/ZygoteServer;->fillUsapPool([I)Ljava/lang/Runnable;

    move-result-object v0

    .line 385
    .local v0, "fpResult":Ljava/lang/Runnable;
    if-eqz v0, :cond_1

    .line 386
    invoke-virtual {p1}, Lcom/android/internal/os/ZygoteServer;->setForkChild()V

    .line 387
    return-object v0

    .line 389
    :cond_1
    const-string v3, "Finished refilling USAP Pool after state change."

    invoke-static {v1, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 393
    .end local v0    # "fpResult":Ljava/lang/Runnable;
    :cond_2
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    invoke-virtual {v0, v2}, Ljava/io/DataOutputStream;->writeInt(I)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    .line 395
    const/4 v0, 0x0

    return-object v0

    .line 396
    :catch_0
    move-exception v0

    .line 397
    .local v0, "ioe":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Error writing to command socket"

    invoke-direct {v1, v2, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method


# virtual methods
.method protected blacklist canPreloadApp()Z
    .locals 1

    .line 559
    const/4 v0, 0x0

    return v0
.end method

.method greylist closeSocket()V
    .locals 3
    .annotation build Landroid/annotation/UnsupportedAppUsage;
    .end annotation

    .line 572
    :try_start_0
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->close()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 576
    goto :goto_0

    .line 573
    :catch_0
    move-exception v0

    .line 574
    .local v0, "ex":Ljava/io/IOException;
    const-string v1, "Zygote"

    const-string v2, "Exception while closing command socket in parent"

    invoke-static {v1, v2, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    .line 577
    .end local v0    # "ex":Ljava/io/IOException;
    :goto_0
    return-void
.end method

.method blacklist getFileDescriptor()Ljava/io/FileDescriptor;
    .locals 1

    .line 123
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v0}, Landroid/net/LocalSocket;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v0

    return-object v0
.end method

.method protected blacklist getSocketOutputStream()Ljava/io/DataOutputStream;
    .locals 1

    .line 550
    iget-object v0, p0, Lcom/android/internal/os/ZygoteConnection;->mSocketOutStream:Ljava/io/DataOutputStream;

    return-object v0
.end method

.method protected blacklist handlePreloadApp(Landroid/content/pm/ApplicationInfo;)V
    .locals 2
    .param p1, "aInfo"    # Landroid/content/pm/ApplicationInfo;

    .line 563
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Zygote does not support app preloading"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected blacklist handlePreloadPackage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2
    .param p1, "packagePath"    # Ljava/lang/String;
    .param p2, "libsPath"    # Ljava/lang/String;
    .param p3, "libFileName"    # Ljava/lang/String;
    .param p4, "cacheKey"    # Ljava/lang/String;

    .line 555
    new-instance v0, Ljava/lang/RuntimeException;

    const-string v1, "Zygote does not support package preloading"

    invoke-direct {v0, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method blacklist isClosedByPeer()Z
    .locals 1

    .line 580
    iget-boolean v0, p0, Lcom/android/internal/os/ZygoteConnection;->isEof:Z

    return v0
.end method

.method protected blacklist isPreloadComplete()Z
    .locals 1

    .line 546
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->isPreloadComplete()Z

    move-result v0

    return v0
.end method

.method protected blacklist preload()V
    .locals 0

    .line 542
    invoke-static {}, Lcom/android/internal/os/ZygoteInit;->lazyPreload()V

    .line 543
    return-void
.end method

.method blacklist processOneCommand(Lcom/android/internal/os/ZygoteServer;)Ljava/lang/Runnable;
    .locals 33
    .param p1, "zygoteServer"    # Lcom/android/internal/os/ZygoteServer;

    .line 136
    move-object/from16 v1, p0

    move-object/from16 v2, p1

    const-string/jumbo v0, "wiite_log"

    const/4 v3, 0x0

    .line 140
    .local v3, "parsedArgs":Lcom/android/internal/os/ZygoteArguments;
    :try_start_0
    iget-object v4, v1, Lcom/android/internal/os/ZygoteConnection;->mSocketReader:Ljava/io/BufferedReader;

    invoke-static {v4}, Lcom/android/internal/os/Zygote;->readArgumentList(Ljava/io/BufferedReader;)[Ljava/lang/String;

    move-result-object v4

    .line 143
    .local v4, "args":[Ljava/lang/String;
    iget-object v5, v1, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v5}, Landroid/net/LocalSocket;->getAncillaryFileDescriptors()[Ljava/io/FileDescriptor;

    move-result-object v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1

    .line 146
    .local v5, "descriptors":[Ljava/io/FileDescriptor;
    nop

    .line 150
    const/4 v6, 0x1

    const/4 v7, 0x0

    if-nez v4, :cond_0

    .line 151
    iput-boolean v6, v1, Lcom/android/internal/os/ZygoteConnection;->isEof:Z

    .line 152
    return-object v7

    .line 155
    :cond_0
    const/4 v8, -0x1

    .line 156
    .local v8, "pid":I
    const/4 v9, 0x0

    .line 157
    .local v9, "childPipeFd":Ljava/io/FileDescriptor;
    const/4 v10, 0x0

    .line 159
    .local v10, "serverPipeFd":Ljava/io/FileDescriptor;
    new-instance v11, Lcom/android/internal/os/ZygoteArguments;

    invoke-direct {v11, v4}, Lcom/android/internal/os/ZygoteArguments;-><init>([Ljava/lang/String;)V

    move-object v3, v11

    .line 161
    iget-boolean v11, v3, Lcom/android/internal/os/ZygoteArguments;->mAbiListQuery:Z

    if-eqz v11, :cond_1

    .line 162
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/os/ZygoteConnection;->handleAbiListQuery()V

    .line 163
    return-object v7

    .line 166
    :cond_1
    iget-boolean v11, v3, Lcom/android/internal/os/ZygoteArguments;->mPidQuery:Z

    if-eqz v11, :cond_2

    .line 167
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/os/ZygoteConnection;->handlePidQuery()V

    .line 168
    return-object v7

    .line 171
    :cond_2
    iget-boolean v11, v3, Lcom/android/internal/os/ZygoteArguments;->mUsapPoolStatusSpecified:Z

    if-eqz v11, :cond_3

    .line 172
    iget-boolean v0, v3, Lcom/android/internal/os/ZygoteArguments;->mUsapPoolEnabled:Z

    invoke-direct {v1, v2, v0}, Lcom/android/internal/os/ZygoteConnection;->handleUsapPoolStatusChange(Lcom/android/internal/os/ZygoteServer;Z)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0

    .line 175
    :cond_3
    iget-boolean v11, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadDefault:Z

    if-eqz v11, :cond_4

    .line 176
    invoke-direct/range {p0 .. p0}, Lcom/android/internal/os/ZygoteConnection;->handlePreload()V

    .line 177
    return-object v7

    .line 180
    :cond_4
    iget-object v11, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadPackage:Ljava/lang/String;

    if-eqz v11, :cond_5

    .line 181
    iget-object v0, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadPackage:Ljava/lang/String;

    iget-object v6, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadPackageLibs:Ljava/lang/String;

    iget-object v11, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadPackageLibFileName:Ljava/lang/String;

    iget-object v12, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadPackageCacheKey:Ljava/lang/String;

    invoke-virtual {v1, v0, v6, v11, v12}, Lcom/android/internal/os/ZygoteConnection;->handlePreloadPackage(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 183
    return-object v7

    .line 186
    :cond_5
    invoke-virtual/range {p0 .. p0}, Lcom/android/internal/os/ZygoteConnection;->canPreloadApp()Z

    move-result v11

    const/4 v12, 0x0

    if-eqz v11, :cond_7

    iget-object v11, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadApp:Ljava/lang/String;

    if-eqz v11, :cond_7

    .line 187
    invoke-static {}, Ljava/util/Base64;->getDecoder()Ljava/util/Base64$Decoder;

    move-result-object v0

    iget-object v6, v3, Lcom/android/internal/os/ZygoteArguments;->mPreloadApp:Ljava/lang/String;

    invoke-virtual {v0, v6}, Ljava/util/Base64$Decoder;->decode(Ljava/lang/String;)[B

    move-result-object v0

    .line 188
    .local v0, "rawParcelData":[B
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v6

    .line 189
    .local v6, "appInfoParcel":Landroid/os/Parcel;
    array-length v11, v0

    invoke-virtual {v6, v0, v12, v11}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 190
    invoke-virtual {v6, v12}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 191
    sget-object v11, Landroid/content/pm/ApplicationInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    invoke-interface {v11, v6}, Landroid/os/Parcelable$Creator;->createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/content/pm/ApplicationInfo;

    .line 192
    .local v11, "appInfo":Landroid/content/pm/ApplicationInfo;
    invoke-virtual {v6}, Landroid/os/Parcel;->recycle()V

    .line 193
    if-eqz v11, :cond_6

    .line 194
    invoke-virtual {v1, v11}, Lcom/android/internal/os/ZygoteConnection;->handlePreloadApp(Landroid/content/pm/ApplicationInfo;)V

    .line 198
    return-object v7

    .line 196
    :cond_6
    new-instance v7, Ljava/lang/IllegalArgumentException;

    const-string v12, "Failed to deserialize --preload-app"

    invoke-direct {v7, v12}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v7

    .line 201
    .end local v0    # "rawParcelData":[B
    .end local v6    # "appInfoParcel":Landroid/os/Parcel;
    .end local v11    # "appInfo":Landroid/content/pm/ApplicationInfo;
    :cond_7
    iget-object v11, v3, Lcom/android/internal/os/ZygoteArguments;->mApiBlacklistExemptions:[Ljava/lang/String;

    if-eqz v11, :cond_8

    .line 202
    iget-object v0, v3, Lcom/android/internal/os/ZygoteArguments;->mApiBlacklistExemptions:[Ljava/lang/String;

    invoke-direct {v1, v2, v0}, Lcom/android/internal/os/ZygoteConnection;->handleApiBlacklistExemptions(Lcom/android/internal/os/ZygoteServer;[Ljava/lang/String;)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0

    .line 205
    :cond_8
    iget v11, v3, Lcom/android/internal/os/ZygoteArguments;->mHiddenApiAccessLogSampleRate:I

    const/4 v13, -0x1

    if-ne v11, v13, :cond_11

    iget v11, v3, Lcom/android/internal/os/ZygoteArguments;->mHiddenApiAccessStatslogSampleRate:I

    if-eq v11, v13, :cond_9

    move-object v2, v1

    move-object/from16 v29, v4

    move-object v4, v5

    move/from16 v30, v8

    goto/16 :goto_3

    .line 212
    :cond_9
    iget-wide v13, v3, Lcom/android/internal/os/ZygoteArguments;->mPermittedCapabilities:J

    const-wide/16 v15, 0x0

    cmp-long v11, v13, v15

    if-nez v11, :cond_10

    iget-wide v13, v3, Lcom/android/internal/os/ZygoteArguments;->mEffectiveCapabilities:J

    cmp-long v11, v13, v15

    if-nez v11, :cond_10

    .line 218
    iget-object v11, v1, Lcom/android/internal/os/ZygoteConnection;->peer:Landroid/net/Credentials;

    invoke-static {v3, v11}, Lcom/android/internal/os/Zygote;->applyUidSecurityPolicy(Lcom/android/internal/os/ZygoteArguments;Landroid/net/Credentials;)V

    .line 219
    iget-object v11, v1, Lcom/android/internal/os/ZygoteConnection;->peer:Landroid/net/Credentials;

    invoke-static {v3, v11}, Lcom/android/internal/os/Zygote;->applyInvokeWithSecurityPolicy(Lcom/android/internal/os/ZygoteArguments;Landroid/net/Credentials;)V

    .line 221
    invoke-static {v3}, Lcom/android/internal/os/Zygote;->applyDebuggerSystemProperty(Lcom/android/internal/os/ZygoteArguments;)V

    .line 222
    invoke-static {v3}, Lcom/android/internal/os/Zygote;->applyInvokeWithSystemProperty(Lcom/android/internal/os/ZygoteArguments;)V

    .line 224
    const/4 v11, 0x0

    .line 226
    .local v11, "rlimits":[[I
    iget-object v13, v3, Lcom/android/internal/os/ZygoteArguments;->mRLimits:Ljava/util/ArrayList;

    if-eqz v13, :cond_a

    .line 227
    iget-object v13, v3, Lcom/android/internal/os/ZygoteArguments;->mRLimits:Ljava/util/ArrayList;

    sget-object v14, Lcom/android/internal/os/Zygote;->INT_ARRAY_2D:[[I

    invoke-virtual {v13, v14}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v13

    move-object v11, v13

    check-cast v11, [[I

    .line 230
    :cond_a
    const/4 v13, 0x0

    .line 232
    .local v13, "fdsToIgnore":[I
    iget-object v14, v3, Lcom/android/internal/os/ZygoteArguments;->mInvokeWith:Ljava/lang/String;

    const/4 v15, 0x2

    if-eqz v14, :cond_b

    .line 234
    :try_start_1
    sget v14, Landroid/system/OsConstants;->O_CLOEXEC:I

    invoke-static {v14}, Landroid/system/Os;->pipe2(I)[Ljava/io/FileDescriptor;

    move-result-object v14

    .line 235
    .local v14, "pipeFds":[Ljava/io/FileDescriptor;
    aget-object v16, v14, v6

    move-object/from16 v9, v16

    .line 236
    aget-object v16, v14, v12

    move-object/from16 v10, v16

    .line 237
    sget v7, Landroid/system/OsConstants;->F_SETFD:I

    invoke-static {v9, v7, v12}, Landroid/system/Os;->fcntlInt(Ljava/io/FileDescriptor;II)I

    .line 238
    new-array v7, v15, [I

    invoke-virtual {v9}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v16

    aput v16, v7, v12

    invoke-virtual {v10}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v16

    aput v16, v7, v6
    :try_end_1
    .catch Landroid/system/ErrnoException; {:try_start_1 .. :try_end_1} :catch_0

    .line 241
    .end local v13    # "fdsToIgnore":[I
    .end local v14    # "pipeFds":[Ljava/io/FileDescriptor;
    .local v7, "fdsToIgnore":[I
    goto :goto_0

    .line 239
    .end local v7    # "fdsToIgnore":[I
    .restart local v13    # "fdsToIgnore":[I
    :catch_0
    move-exception v0

    .line 240
    .local v0, "errnoEx":Landroid/system/ErrnoException;
    new-instance v6, Ljava/lang/IllegalStateException;

    const-string v7, "Unable to set up pipe for invoke-with"

    invoke-direct {v6, v7, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v6

    .line 232
    .end local v0    # "errnoEx":Landroid/system/ErrnoException;
    :cond_b
    move-object v7, v13

    .line 256
    .end local v13    # "fdsToIgnore":[I
    .restart local v7    # "fdsToIgnore":[I
    :goto_0
    new-array v13, v15, [I

    fill-array-data v13, :array_0

    move-object/from16 v27, v13

    .line 258
    .local v27, "fdsToClose":[I
    iget-object v13, v1, Lcom/android/internal/os/ZygoteConnection;->mSocket:Landroid/net/LocalSocket;

    invoke-virtual {v13}, Landroid/net/LocalSocket;->getFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v13

    .line 260
    .local v13, "fd":Ljava/io/FileDescriptor;
    if-eqz v13, :cond_c

    .line 261
    invoke-virtual {v13}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v14

    aput v14, v27, v12

    .line 264
    :cond_c
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/os/ZygoteServer;->getZygoteSocketFileDescriptor()Ljava/io/FileDescriptor;

    move-result-object v13

    .line 266
    if-eqz v13, :cond_d

    .line 267
    invoke-virtual {v13}, Ljava/io/FileDescriptor;->getInt$()I

    move-result v14

    aput v14, v27, v6

    .line 270
    :cond_d
    const/16 v28, 0x0

    .line 272
    .end local v13    # "fd":Ljava/io/FileDescriptor;
    .local v28, "fd":Ljava/io/FileDescriptor;
    iget v13, v3, Lcom/android/internal/os/ZygoteArguments;->mUid:I

    iget v14, v3, Lcom/android/internal/os/ZygoteArguments;->mGid:I

    iget-object v15, v3, Lcom/android/internal/os/ZygoteArguments;->mGids:[I

    iget v6, v3, Lcom/android/internal/os/ZygoteArguments;->mRuntimeFlags:I

    iget v12, v3, Lcom/android/internal/os/ZygoteArguments;->mMountExternal:I

    move-object/from16 v29, v4

    .end local v4    # "args":[Ljava/lang/String;
    .local v29, "args":[Ljava/lang/String;
    iget-object v4, v3, Lcom/android/internal/os/ZygoteArguments;->mSeInfo:Ljava/lang/String;

    move/from16 v30, v8

    .end local v8    # "pid":I
    .local v30, "pid":I
    iget-object v8, v3, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    iget-boolean v2, v3, Lcom/android/internal/os/ZygoteArguments;->mStartChildZygote:Z

    iget-object v1, v3, Lcom/android/internal/os/ZygoteArguments;->mInstructionSet:Ljava/lang/String;

    move-object/from16 v31, v5

    .end local v5    # "descriptors":[Ljava/io/FileDescriptor;
    .local v31, "descriptors":[Ljava/io/FileDescriptor;
    iget-object v5, v3, Lcom/android/internal/os/ZygoteArguments;->mAppDataDir:Ljava/lang/String;

    move-object/from16 v32, v9

    .end local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    .local v32, "childPipeFd":Ljava/io/FileDescriptor;
    iget v9, v3, Lcom/android/internal/os/ZygoteArguments;->mTargetSdkVersion:I

    move/from16 v16, v6

    move-object/from16 v17, v11

    move/from16 v18, v12

    move-object/from16 v19, v4

    move-object/from16 v20, v8

    move-object/from16 v21, v27

    move-object/from16 v22, v7

    move/from16 v23, v2

    move-object/from16 v24, v1

    move-object/from16 v25, v5

    move/from16 v26, v9

    invoke-static/range {v13 .. v26}, Lcom/android/internal/os/Zygote;->forkAndSpecialize(II[II[[IILjava/lang/String;Ljava/lang/String;[I[IZLjava/lang/String;Ljava/lang/String;I)I

    move-result v1

    .line 278
    .end local v30    # "pid":I
    .local v1, "pid":I
    if-nez v1, :cond_f

    .line 280
    :try_start_2
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/os/ZygoteServer;->setForkChild()V

    .line 282
    invoke-virtual/range {p1 .. p1}, Lcom/android/internal/os/ZygoteServer;->closeServerSocket()V

    .line 283
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 284
    const/4 v10, 0x0

    .line 287
    iget-object v2, v3, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    if-eqz v2, :cond_e

    :try_start_3
    iget-object v2, v3, Lcom/android/internal/os/ZygoteArguments;->mNiceName:Ljava/lang/String;

    const-string v4, "com.eg.android.AlipayGphone"

    .line 288
    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_e

    .line 289
    const-string v2, "persist.sys.pay_info"

    const-string v4, "OPPO:OWW221"

    invoke-static {v2, v4}, Landroid/os/SystemProperties;->get(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 290
    .local v2, "payInfo":Ljava/lang/String;
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_e

    .line 291
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "payInfo = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 292
    const-string v4, ":"

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v4

    .line 293
    .local v4, "pay_info":[Ljava/lang/String;
    array-length v5, v4

    const/4 v6, 0x2

    if-ne v5, v6, :cond_e

    .line 294
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "BRAND:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x0

    aget-object v8, v4, v6

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " MODEL:"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v6, 0x1

    aget-object v8, v4, v6

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v0, v5}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    .line 296
    const-string v0, "BRAND"

    const/4 v5, 0x0

    aget-object v5, v4, v5

    invoke-static {v0, v5}, Lcom/android/internal/os/ZygoteConnection;->resetBuildInfo(Ljava/lang/String;Ljava/lang/Object;)V

    .line 297
    const-string v0, "MODEL"

    const/4 v5, 0x1

    aget-object v5, v4, v5

    invoke-static {v0, v5}, Lcom/android/internal/os/ZygoteConnection;->resetBuildInfo(Ljava/lang/String;Ljava/lang/Object;)V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_1

    .line 312
    .end local v2    # "payInfo":Ljava/lang/String;
    .end local v4    # "pay_info":[Ljava/lang/String;
    :catchall_0
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v4, v31

    goto :goto_2

    .line 301
    :cond_e
    :goto_1
    :try_start_4
    iget-boolean v0, v3, Lcom/android/internal/os/ZygoteArguments;->mStartChildZygote:Z
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    move-object/from16 v2, p0

    move-object/from16 v4, v31

    move-object/from16 v9, v32

    .end local v31    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v32    # "childPipeFd":Ljava/io/FileDescriptor;
    .local v4, "descriptors":[Ljava/io/FileDescriptor;
    .restart local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    :try_start_5
    invoke-direct {v2, v3, v4, v9, v0}, Lcom/android/internal/os/ZygoteConnection;->handleChildProc(Lcom/android/internal/os/ZygoteArguments;[Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;Z)Ljava/lang/Runnable;

    move-result-object v0
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    .line 312
    invoke-static {v9}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 313
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 301
    return-object v0

    .line 312
    .end local v4    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    .restart local v31    # "descriptors":[Ljava/io/FileDescriptor;
    .restart local v32    # "childPipeFd":Ljava/io/FileDescriptor;
    :catchall_1
    move-exception v0

    move-object/from16 v2, p0

    move-object/from16 v4, v31

    move-object/from16 v9, v32

    .end local v31    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v32    # "childPipeFd":Ljava/io/FileDescriptor;
    .restart local v4    # "descriptors":[Ljava/io/FileDescriptor;
    .restart local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    goto :goto_2

    .line 306
    .end local v4    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    .restart local v31    # "descriptors":[Ljava/io/FileDescriptor;
    .restart local v32    # "childPipeFd":Ljava/io/FileDescriptor;
    :cond_f
    move-object/from16 v2, p0

    move-object/from16 v4, v31

    move-object/from16 v9, v32

    .end local v31    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v32    # "childPipeFd":Ljava/io/FileDescriptor;
    .restart local v4    # "descriptors":[Ljava/io/FileDescriptor;
    .restart local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    :try_start_6
    invoke-static {v9}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 307
    const/4 v9, 0x0

    .line 308
    invoke-direct {v2, v1, v4, v10}, Lcom/android/internal/os/ZygoteConnection;->handleParentProc(I[Ljava/io/FileDescriptor;Ljava/io/FileDescriptor;)V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 309
    nop

    .line 312
    invoke-static {v9}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 313
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 309
    const/4 v0, 0x0

    return-object v0

    .line 312
    :catchall_2
    move-exception v0

    move-object/from16 v32, v9

    .end local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    .restart local v32    # "childPipeFd":Ljava/io/FileDescriptor;
    :goto_2
    invoke-static/range {v32 .. v32}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    .line 313
    invoke-static {v10}, Llibcore/io/IoUtils;->closeQuietly(Ljava/io/FileDescriptor;)V

    throw v0

    .line 212
    .end local v1    # "pid":I
    .end local v7    # "fdsToIgnore":[I
    .end local v11    # "rlimits":[[I
    .end local v27    # "fdsToClose":[I
    .end local v28    # "fd":Ljava/io/FileDescriptor;
    .end local v29    # "args":[Ljava/lang/String;
    .end local v32    # "childPipeFd":Ljava/io/FileDescriptor;
    .local v4, "args":[Ljava/lang/String;
    .restart local v5    # "descriptors":[Ljava/io/FileDescriptor;
    .restart local v8    # "pid":I
    .restart local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    :cond_10
    move-object v2, v1

    move-object/from16 v29, v4

    move-object v4, v5

    move/from16 v30, v8

    .line 213
    .end local v5    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v8    # "pid":I
    .local v4, "descriptors":[Ljava/io/FileDescriptor;
    .restart local v29    # "args":[Ljava/lang/String;
    .restart local v30    # "pid":I
    new-instance v0, Lcom/android/internal/os/ZygoteSecurityException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Client may not specify capabilities: permitted=0x"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v3, Lcom/android/internal/os/ZygoteArguments;->mPermittedCapabilities:J

    .line 214
    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ", effective=0x"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-wide v5, v3, Lcom/android/internal/os/ZygoteArguments;->mEffectiveCapabilities:J

    .line 215
    invoke-static {v5, v6}, Ljava/lang/Long;->toHexString(J)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/android/internal/os/ZygoteSecurityException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 205
    .end local v29    # "args":[Ljava/lang/String;
    .end local v30    # "pid":I
    .local v4, "args":[Ljava/lang/String;
    .restart local v5    # "descriptors":[Ljava/io/FileDescriptor;
    .restart local v8    # "pid":I
    :cond_11
    move-object v2, v1

    move-object/from16 v29, v4

    move-object v4, v5

    move/from16 v30, v8

    .line 207
    .end local v5    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v8    # "pid":I
    .local v4, "descriptors":[Ljava/io/FileDescriptor;
    .restart local v29    # "args":[Ljava/lang/String;
    .restart local v30    # "pid":I
    :goto_3
    iget v0, v3, Lcom/android/internal/os/ZygoteArguments;->mHiddenApiAccessLogSampleRate:I

    iget v1, v3, Lcom/android/internal/os/ZygoteArguments;->mHiddenApiAccessStatslogSampleRate:I

    move-object/from16 v5, p1

    invoke-direct {v2, v5, v0, v1}, Lcom/android/internal/os/ZygoteConnection;->handleHiddenApiAccessLogSampleRate(Lcom/android/internal/os/ZygoteServer;II)Ljava/lang/Runnable;

    move-result-object v0

    return-object v0

    .line 144
    .end local v4    # "descriptors":[Ljava/io/FileDescriptor;
    .end local v9    # "childPipeFd":Ljava/io/FileDescriptor;
    .end local v10    # "serverPipeFd":Ljava/io/FileDescriptor;
    .end local v29    # "args":[Ljava/lang/String;
    .end local v30    # "pid":I
    :catch_1
    move-exception v0

    move-object v5, v2

    move-object v2, v1

    .line 145
    .local v0, "ex":Ljava/io/IOException;
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v4, "IOException on command socket"

    invoke-direct {v1, v4, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
    .end array-data
.end method
