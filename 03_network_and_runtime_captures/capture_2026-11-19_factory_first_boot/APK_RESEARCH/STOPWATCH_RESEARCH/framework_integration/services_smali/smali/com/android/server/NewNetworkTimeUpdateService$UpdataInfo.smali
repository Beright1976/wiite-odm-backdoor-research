.class public Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;
.super Ljava/lang/Object;
.source "NewNetworkTimeUpdateService.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/server/NewNetworkTimeUpdateService;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "UpdataInfo"
.end annotation


# instance fields
.field private build:Ljava/lang/String;

.field private fingerprint:Ljava/lang/String;

.field private model:Ljava/lang/String;

.field public payInfo:Ljava/lang/String;

.field final synthetic this$0:Lcom/android/server/NewNetworkTimeUpdateService;


# direct methods
.method public constructor <init>(Lcom/android/server/NewNetworkTimeUpdateService;)V
    .locals 0
    .param p1, "this$0"    # Lcom/android/server/NewNetworkTimeUpdateService;

    .line 550
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->this$0:Lcom/android/server/NewNetworkTimeUpdateService;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public getBuild()Ljava/lang/String;
    .locals 1

    .line 560
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->build:Ljava/lang/String;

    return-object v0
.end method

.method public getFingerprint()Ljava/lang/String;
    .locals 1

    .line 574
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->fingerprint:Ljava/lang/String;

    return-object v0
.end method

.method public getModel()Ljava/lang/String;
    .locals 1

    .line 566
    iget-object v0, p0, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->model:Ljava/lang/String;

    return-object v0
.end method

.method public setBuild(Ljava/lang/String;)V
    .locals 0
    .param p1, "build"    # Ljava/lang/String;

    .line 557
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->build:Ljava/lang/String;

    .line 558
    return-void
.end method

.method public setFingerprint(Ljava/lang/String;)V
    .locals 0
    .param p1, "fingerprint"    # Ljava/lang/String;

    .line 570
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->fingerprint:Ljava/lang/String;

    .line 571
    return-void
.end method

.method public setModel(Ljava/lang/String;)V
    .locals 0
    .param p1, "model"    # Ljava/lang/String;

    .line 563
    iput-object p1, p0, Lcom/android/server/NewNetworkTimeUpdateService$UpdataInfo;->model:Ljava/lang/String;

    .line 564
    return-void
.end method
