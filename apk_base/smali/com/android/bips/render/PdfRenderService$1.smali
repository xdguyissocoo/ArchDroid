.class Lcom/android/bips/render/PdfRenderService$1;
.super Lcom/android/bips/render/IPdfRender$Stub;
.source "PdfRenderService.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/render/PdfRenderService;


# direct methods
.method constructor <init>(Lcom/android/bips/render/PdfRenderService;)V
    .locals 0

    .line 63
    iput-object p1, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-direct {p0}, Lcom/android/bips/render/IPdfRender$Stub;-><init>()V

    return-void
.end method

.method private open(Landroid/os/ParcelFileDescriptor;)Z
    .locals 1

    .line 125
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$mcloseAll(Lcom/android/bips/render/PdfRenderService;)V

    .line 128
    :try_start_0
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    new-instance v0, Landroid/graphics/pdf/PdfRenderer;

    invoke-direct {v0, p1}, Landroid/graphics/pdf/PdfRenderer;-><init>(Landroid/os/ParcelFileDescriptor;)V

    invoke-static {p0, v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fputmRenderer(Lcom/android/bips/render/PdfRenderService;Landroid/graphics/pdf/PdfRenderer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    move-exception p0

    .line 133
    invoke-static {}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "Could not open file descriptor for rendering"

    invoke-static {p1, v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 p0, 0x0

    return p0
.end method

.method private openPage(I)Z
    .locals 1

    .line 144
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmRenderer(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer;

    move-result-object v0

    if-nez v0, :cond_0

    const/4 p0, 0x0

    return p0

    .line 149
    :cond_0
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/pdf/PdfRenderer$Page;->getIndex()I

    move-result v0

    if-eq v0, p1, :cond_1

    .line 150
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$mclosePage(Lcom/android/bips/render/PdfRenderService;)V

    .line 154
    :cond_1
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v0

    if-nez v0, :cond_2

    .line 155
    iget-object p0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {p0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmRenderer(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/graphics/pdf/PdfRenderer;->openPage(I)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fputmPage(Lcom/android/bips/render/PdfRenderService;Landroid/graphics/pdf/PdfRenderer$Page;)V

    :cond_2
    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public declared-synchronized closeDocument()V
    .locals 1

    monitor-enter p0

    .line 117
    :try_start_0
    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$mcloseAll(Lcom/android/bips/render/PdfRenderService;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 118
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized getPageSize(I)Lcom/android/bips/jni/SizeD;
    .locals 4

    monitor-enter p0

    .line 74
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/bips/render/PdfRenderService$1;->openPage(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 75
    monitor-exit p0

    const/4 p0, 0x0

    return-object p0

    .line 77
    :cond_0
    :try_start_1
    new-instance p1, Lcom/android/bips/jni/SizeD;

    iget-object v0, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v0}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/pdf/PdfRenderer$Page;->getWidth()I

    move-result v0

    int-to-double v0, v0

    iget-object v2, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v2}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v2

    invoke-virtual {v2}, Landroid/graphics/pdf/PdfRenderer$Page;->getHeight()I

    move-result v2

    int-to-double v2, v2

    invoke-direct {p1, v0, v1, v2, v3}, Lcom/android/bips/jni/SizeD;-><init>(DD)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized openDocument(Landroid/os/ParcelFileDescriptor;)I
    .locals 0

    monitor-enter p0

    .line 66
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/bips/render/PdfRenderService$1;->open(Landroid/os/ParcelFileDescriptor;)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez p1, :cond_0

    .line 67
    monitor-exit p0

    const/4 p0, 0x0

    return p0

    .line 69
    :cond_0
    :try_start_1
    iget-object p1, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {p1}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmRenderer(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/pdf/PdfRenderer;->getPageCount()I

    move-result p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit p0

    return p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized renderPage(III)Landroid/graphics/Bitmap;
    .locals 1

    monitor-enter p0

    .line 83
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/bips/render/PdfRenderService$1;->openPage(I)Z

    move-result p1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x0

    if-nez p1, :cond_0

    .line 84
    monitor-exit p0

    return-object v0

    .line 86
    :cond_0
    :try_start_1
    sget-object p1, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {p2, p3, p1}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 87
    iget-object p2, p0, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {p2}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object p2

    const/4 p3, 0x2

    invoke-virtual {p2, p1, v0, v0, p3}, Landroid/graphics/pdf/PdfRenderer$Page;->render(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Matrix;I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 88
    monitor-exit p0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public declared-synchronized renderPageStripe(IIIID)Landroid/os/ParcelFileDescriptor;
    .locals 12

    move-object v1, p0

    monitor-enter p0

    .line 95
    :try_start_0
    invoke-direct {p0, p1}, Lcom/android/bips/render/PdfRenderService$1;->openPage(I)Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v2, 0x0

    if-nez v0, :cond_0

    .line 96
    monitor-exit p0

    return-object v2

    .line 102
    :cond_0
    :try_start_1
    invoke-static {}, Landroid/os/ParcelFileDescriptor;->createPipe()[Landroid/os/ParcelFileDescriptor;

    move-result-object v0
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 108
    :try_start_2
    new-instance v11, Lcom/android/bips/render/PdfRenderService$RenderThread;

    iget-object v3, v1, Lcom/android/bips/render/PdfRenderService$1;->this$0:Lcom/android/bips/render/PdfRenderService;

    invoke-static {v3}, Lcom/android/bips/render/PdfRenderService;->-$$Nest$fgetmPage(Lcom/android/bips/render/PdfRenderService;)Landroid/graphics/pdf/PdfRenderer$Page;

    move-result-object v4

    const/4 v2, 0x1

    aget-object v10, v0, v2

    move-object v2, v11

    move v5, p2

    move v6, p3

    move/from16 v7, p4

    move-wide/from16 v8, p5

    invoke-direct/range {v2 .. v10}, Lcom/android/bips/render/PdfRenderService$RenderThread;-><init>(Lcom/android/bips/render/PdfRenderService;Landroid/graphics/pdf/PdfRenderer$Page;IIIDLandroid/os/ParcelFileDescriptor;)V

    invoke-virtual {v11}, Ljava/lang/Thread;->start()V

    const/4 v2, 0x0

    .line 111
    aget-object v0, v0, v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    monitor-exit p0

    return-object v0

    :catchall_0
    move-exception v0

    goto :goto_0

    .line 104
    :catch_0
    monitor-exit p0

    return-object v2

    :goto_0
    monitor-exit p0

    throw v0
.end method
