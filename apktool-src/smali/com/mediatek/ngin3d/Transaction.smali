.class public abstract Lcom/mediatek/ngin3d/Transaction;
.super Ljava/lang/Object;
.source "Transaction.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mediatek/ngin3d/Transaction$Modification;
    }
.end annotation


# static fields
.field private static sCommittedOperations:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/Transaction$Modification;",
            ">;"
        }
    .end annotation
.end field

.field private static sOperationsToApply:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/Transaction$Modification;",
            ">;"
        }
    .end annotation
.end field

.field private static sRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

.field private static sTransactionStack:Ljava/lang/ThreadLocal;


# instance fields
.field protected mAlphaMode:Lcom/mediatek/ngin3d/animation/Mode;

.field protected mAnimationDuration:I

.field protected mCompletion:Ljava/lang/Runnable;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 80
    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lcom/mediatek/ngin3d/Transaction;->sTransactionStack:Ljava/lang/ThreadLocal;

    .line 81
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/mediatek/ngin3d/Transaction;->sCommittedOperations:Ljava/util/List;

    .line 82
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lcom/mediatek/ngin3d/Transaction;->sOperationsToApply:Ljava/util/List;

    .line 51
    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .prologue
    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 55
    const/16 v0, 0x7d0

    iput v0, p0, Lcom/mediatek/ngin3d/Transaction;->mAnimationDuration:I

    .line 59
    sget-object v0, Lcom/mediatek/ngin3d/animation/Mode;->EASE_IN_OUT_QUAD:Lcom/mediatek/ngin3d/animation/Mode;

    iput-object v0, p0, Lcom/mediatek/ngin3d/Transaction;->mAlphaMode:Lcom/mediatek/ngin3d/animation/Mode;

    .line 51
    return-void
.end method

.method public static applyOperations()V
    .locals 3

    .prologue
    .line 211
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sOperationsToApply:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    .local v0, "modification":Lcom/mediatek/ngin3d/Transaction$Modification;
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_0

    .line 214
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sOperationsToApply:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 215
    return-void

    .line 211
    :cond_0
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    .end local v0    # "modification":Lcom/mediatek/ngin3d/Transaction$Modification;
    check-cast v0, Lcom/mediatek/ngin3d/Transaction$Modification;

    .line 212
    .restart local v0    # "modification":Lcom/mediatek/ngin3d/Transaction$Modification;
    invoke-virtual {v0}, Lcom/mediatek/ngin3d/Transaction$Modification;->apply()V

    goto :goto_0
.end method

.method private static begin(Lcom/mediatek/ngin3d/Transaction;)V
    .locals 1
    .param p0, "transaction"    # Lcom/mediatek/ngin3d/Transaction;

    .prologue
    .line 105
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getTransactionStack()Ljava/util/Stack;

    move-result-object v0

    .line 106
    .local v0, "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/mediatek/ngin3d/Transaction;>;"
    invoke-virtual {v0, p0}, Ljava/util/Stack;->push(Ljava/lang/Object;)Ljava/lang/Object;

    .line 107
    return-void
.end method

.method public static beginImplicitAnimation()Lcom/mediatek/ngin3d/ImplicitAnimation;
    .locals 1

    .prologue
    .line 129
    new-instance v0, Lcom/mediatek/ngin3d/ImplicitAnimation;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/ImplicitAnimation;-><init>()V

    .line 130
    .local v0, "animation":Lcom/mediatek/ngin3d/ImplicitAnimation;
    invoke-static {v0}, Lcom/mediatek/ngin3d/Transaction;->begin(Lcom/mediatek/ngin3d/Transaction;)V

    .line 131
    return-object v0
.end method

.method public static beginPropertiesModification()Lcom/mediatek/ngin3d/BatchPropertyModification;
    .locals 1

    .prologue
    .line 138
    new-instance v0, Lcom/mediatek/ngin3d/BatchPropertyModification;

    invoke-direct {v0}, Lcom/mediatek/ngin3d/BatchPropertyModification;-><init>()V

    .line 139
    .local v0, "modification":Lcom/mediatek/ngin3d/BatchPropertyModification;
    invoke-static {v0}, Lcom/mediatek/ngin3d/Transaction;->begin(Lcom/mediatek/ngin3d/Transaction;)V

    .line 140
    return-object v0
.end method

.method public static commit()V
    .locals 3

    .prologue
    .line 181
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getTransactionStack()Ljava/util/Stack;

    move-result-object v0

    .line 182
    .local v0, "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/mediatek/ngin3d/Transaction;>;"
    invoke-virtual {v0}, Ljava/util/Stack;->pop()Ljava/lang/Object;

    .line 183
    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 184
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sOperationsToApply:Ljava/util/List;

    sget-object v2, Lcom/mediatek/ngin3d/Transaction;->sCommittedOperations:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 186
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sCommittedOperations:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 187
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    if-eqz v1, :cond_0

    .line 188
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;->requestRender()V

    .line 191
    :cond_0
    return-void
.end method

.method public static commitAll()V
    .locals 3

    .prologue
    .line 197
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getTransactionStack()Ljava/util/Stack;

    move-result-object v0

    .line 198
    .local v0, "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/mediatek/ngin3d/Transaction;>;"
    invoke-virtual {v0}, Ljava/util/Stack;->clear()V

    .line 199
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sOperationsToApply:Ljava/util/List;

    sget-object v2, Lcom/mediatek/ngin3d/Transaction;->sCommittedOperations:Ljava/util/List;

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 200
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sCommittedOperations:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 202
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    if-eqz v1, :cond_0

    .line 203
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    invoke-interface {v1}, Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;->requestRender()V

    .line 205
    :cond_0
    return-void
.end method

.method public static getActive()Lcom/mediatek/ngin3d/Transaction;
    .locals 2

    .prologue
    .line 118
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getTransactionStack()Ljava/util/Stack;

    move-result-object v0

    .line 119
    .local v0, "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/mediatek/ngin3d/Transaction;>;"
    invoke-virtual {v0}, Ljava/util/Stack;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 120
    const/4 v1, 0x0

    .line 122
    :goto_0
    return-object v1

    :cond_0
    invoke-virtual {v0}, Ljava/util/Stack;->peek()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mediatek/ngin3d/Transaction;

    goto :goto_0
.end method

.method protected static getModificationList()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List",
            "<",
            "Lcom/mediatek/ngin3d/Transaction$Modification;",
            ">;"
        }
    .end annotation

    .prologue
    .line 97
    sget-object v0, Lcom/mediatek/ngin3d/Transaction;->sCommittedOperations:Ljava/util/List;

    return-object v0
.end method

.method private static getTransactionStack()Ljava/util/Stack;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Stack",
            "<",
            "Lcom/mediatek/ngin3d/Transaction;",
            ">;"
        }
    .end annotation

    .prologue
    .line 85
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sTransactionStack:Ljava/lang/ThreadLocal;

    invoke-virtual {v1}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Stack;

    .line 86
    .local v0, "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/mediatek/ngin3d/Transaction;>;"
    if-nez v0, :cond_0

    .line 87
    new-instance v0, Ljava/util/Stack;

    .end local v0    # "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/mediatek/ngin3d/Transaction;>;"
    invoke-direct {v0}, Ljava/util/Stack;-><init>()V

    .line 88
    .restart local v0    # "stack":Ljava/util/Stack;, "Ljava/util/Stack<Lcom/mediatek/ngin3d/Transaction;>;"
    sget-object v1, Lcom/mediatek/ngin3d/Transaction;->sTransactionStack:Ljava/lang/ThreadLocal;

    invoke-virtual {v1, v0}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    .line 90
    :cond_0
    return-object v0
.end method

.method public static setAlphaMode(Lcom/mediatek/ngin3d/animation/Mode;)V
    .locals 1
    .param p0, "mode"    # Lcom/mediatek/ngin3d/animation/Mode;

    .prologue
    .line 161
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getActive()Lcom/mediatek/ngin3d/Transaction;

    move-result-object v0

    .line 162
    .local v0, "transaction":Lcom/mediatek/ngin3d/Transaction;
    if-eqz v0, :cond_0

    .line 163
    iput-object p0, v0, Lcom/mediatek/ngin3d/Transaction;->mAlphaMode:Lcom/mediatek/ngin3d/animation/Mode;

    .line 165
    :cond_0
    return-void
.end method

.method public static setAnimationDuration(I)V
    .locals 1
    .param p0, "duration"    # I

    .prologue
    .line 149
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getActive()Lcom/mediatek/ngin3d/Transaction;

    move-result-object v0

    .line 150
    .local v0, "transaction":Lcom/mediatek/ngin3d/Transaction;
    if-eqz v0, :cond_0

    .line 151
    iput p0, v0, Lcom/mediatek/ngin3d/Transaction;->mAnimationDuration:I

    .line 153
    :cond_0
    return-void
.end method

.method public static setCompletion(Ljava/lang/Runnable;)V
    .locals 1
    .param p0, "completion"    # Ljava/lang/Runnable;

    .prologue
    .line 171
    invoke-static {}, Lcom/mediatek/ngin3d/Transaction;->getActive()Lcom/mediatek/ngin3d/Transaction;

    move-result-object v0

    .line 172
    .local v0, "transaction":Lcom/mediatek/ngin3d/Transaction;
    if-eqz v0, :cond_0

    .line 173
    iput-object p0, v0, Lcom/mediatek/ngin3d/Transaction;->mCompletion:Ljava/lang/Runnable;

    .line 175
    :cond_0
    return-void
.end method

.method public static setRenderCallback(Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;)V
    .locals 0
    .param p0, "renderCallback"    # Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    .prologue
    .line 222
    sput-object p0, Lcom/mediatek/ngin3d/Transaction;->sRenderCallback:Lcom/mediatek/ngin3d/presentation/PresentationEngine$RenderCallback;

    .line 223
    return-void
.end method


# virtual methods
.method public abstract addPropertyModification(Lcom/mediatek/ngin3d/Actor;Lcom/mediatek/ngin3d/Property;Ljava/lang/Object;)V
.end method
