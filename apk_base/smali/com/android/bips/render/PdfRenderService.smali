.class public Lcom/android/bips/render/PdfRenderService;
.super Landroid/app/Service;
.source "PdfRenderService.java"


# static fields
.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mBinder:Lcom/android/bips/render/IPdfRender$Stub;

.field private mPage:Landroid/graphics/pdf/PdfRenderer$Page;

.field private final mPageOpenLock:Ljava/lang/Object;

.field private mRenderer:Landroid/graphics/pdf/PdfRenderer;


# direct methods
.method static bridge synthetic -$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmPageOpenLock(Lcom/android/bips/render/PdfRenderService;)Ljava/lang/Object;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService;->mPageOpenLock:Ljava/lang/Object;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRenderer(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService;->mRenderer:Landroid/graphics/pdf/PdfRenderer;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fputmPage(Lcom/android/bips/render/PdfRenderService;Landroid/graphics/pdf/PdfRenderer$Page;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/render/PdfRenderService;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    return-void
.end method

.method static bridge synthetic -$$Nest$fputmRenderer(Lcom/android/bips/render/PdfRenderService;Landroid/graphics/pdf/PdfRenderer;)V
    .locals 0

    .line 0
    iput-object p1, p0, Lcom/android/bips/render/PdfRenderService;->mRenderer:Landroid/graphics/pdf/PdfRenderer;

    return-void
.end method

.method static bridge synthetic -$$Nest$mcloseAll(Lcom/android/bips/render/PdfRenderService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/render/PdfRenderService;->closeAll()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mclosePage(Lcom/android/bips/render/PdfRenderService;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Lcom/android/bips/render/PdfRenderService;->closePage()V

    return-void
.end method

.method static bridge synthetic -$$Nest$sfgetTAG()Ljava/lang/String;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/bips/render/PdfRenderService;->TAG:Ljava/lang/String;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 40
    const-class v0, Lcom/android/bips/render/PdfRenderService;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/render/PdfRenderService;->TAG:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 50
    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/android/bips/render/PdfRenderService;->mPageOpenLock:Ljava/lang/Object;

    .line 63
    new-instance v0, Lcom/android/bips/render/PdfRenderService$1;

    invoke-direct {v0, p0}, Lcom/android/bips/render/PdfRenderService$1;-><init>(Lcom/android/bips/render/PdfRenderService;)V

    iput-object v0, p0, Lcom/android/bips/render/PdfRenderService;->mBinder:Lcom/android/bips/render/IPdfRender$Stub;

    return-void
.end method

.method private closeAll()V
    .locals 1

    .line 175
    invoke-direct {p0}, Lcom/android/bips/render/PdfRenderService;->closePage()V

    .line 177
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService;->mRenderer:Landroid/graphics/pdf/PdfRenderer;

    if-eqz v0, :cond_0

    .line 178
    invoke-virtual {v0}, Landroid/graphics/pdf/PdfRenderer;->close()V

    const/4 v0, 0x0

    .line 179
    iput-object v0, p0, Lcom/android/bips/render/PdfRenderService;->mRenderer:Landroid/graphics/pdf/PdfRenderer;

    :cond_0
    return-void
.end method

.method private closePage()V
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    if-eqz v0, :cond_0

    .line 164
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService;->mPageOpenLock:Ljava/lang/Object;

    monitor-enter v0

    .line 165
    :try_start_0
    iget-object v1, p0, Lcom/android/bips/render/PdfRenderService;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    invoke-virtual {v1}, Landroid/graphics/pdf/PdfRenderer$Page;->close()V

    .line 166
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    .line 167
    iput-object v0, p0, Lcom/android/bips/render/PdfRenderService;->mPage:Landroid/graphics/pdf/PdfRenderer$Page;

    goto :goto_0

    :catchall_0
    move-exception p0

    .line 166
    :try_start_1
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p0

    :cond_0
    :goto_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService;->mBinder:Lcom/android/bips/render/IPdfRender$Stub;

    return-object p0
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 0

    .line 59
    invoke-direct {p0}, Lcom/android/bips/render/PdfRenderService;->closeAll()V

    .line 60
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p0

    return p0
.end method
