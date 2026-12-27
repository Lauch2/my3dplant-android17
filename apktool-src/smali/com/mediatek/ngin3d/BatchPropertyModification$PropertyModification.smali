.class Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;
.super Lcom/mediatek/ngin3d/Transaction$Modification;
.source "BatchPropertyModification.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mediatek/ngin3d/BatchPropertyModification;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "PropertyModification"
.end annotation


# instance fields
.field public mProperty:Lcom/mediatek/ngin3d/Property;

.field public mTarget:Lcom/mediatek/ngin3d/Actor;

.field final synthetic this$0:Lcom/mediatek/ngin3d/BatchPropertyModification;


# direct methods
.method constructor <init>(Lcom/mediatek/ngin3d/BatchPropertyModification;Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/Property;)V
    .locals 0
    .param p2, "target"    # Lcom/mediatek/ngin3d/Actor;
    .param p3, "property"    # Lcom/mediatek/ngin3d/Property;

    .prologue
    .line 60
    iput-object p1, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->this$0:Lcom/mediatek/ngin3d/BatchPropertyModification;

    invoke-direct {p0, p1}, Lcom/mediatek/ngin3d/Transaction$Modification;-><init>(Lcom/mediatek/ngin3d/Transaction;)V

    .line 61
    iput-object p2, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->mTarget:Lcom/mediatek/ngin3d/Actor;

    .line 62
    iput-object p3, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->mProperty:Lcom/mediatek/ngin3d/Property;

    .line 63
    return-void
.end method


# virtual methods
.method public apply()V
    .locals 3

    .prologue
    .line 67
    iget-object v0, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->mTarget:Lcom/mediatek/ngin3d/Actor;

    iget-object v1, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->mProperty:Lcom/mediatek/ngin3d/Property;

    invoke-virtual {v0, v1}, Lcom/mediatek/ngin3d/Actor;->touchProperty(Lcom/mediatek/ngin3d/Property;)V

    .line 69
    iget-object v1, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->this$0:Lcom/mediatek/ngin3d/BatchPropertyModification;

    monitor-enter v1

    .line 70
    :try_start_0
    iget-object v0, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->this$0:Lcom/mediatek/ngin3d/BatchPropertyModification;

    const/4 v2, 0x1

    invoke-static {v0, v2}, Lcom/mediatek/ngin3d/BatchPropertyModification;->access$0(Lcom/mediatek/ngin3d/BatchPropertyModification;Z)V

    .line 71
    iget-object v0, p0, Lcom/mediatek/ngin3d/BatchPropertyModification$PropertyModification;->this$0:Lcom/mediatek/ngin3d/BatchPropertyModification;

    invoke-virtual {v0}, Ljava/lang/Object;->notifyAll()V

    .line 69
    monitor-exit v1

    .line 73
    return-void

    .line 69
    :catchall_0
    move-exception v0

    monitor-exit v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v0
.end method
