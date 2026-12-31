.class Lcom/android/bips/jni/PdfRender$1;
.super Ljava/lang/Object;
.source "PdfRender.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# instance fields
.field final synthetic this$0:Lcom/android/bips/jni/PdfRender;


# direct methods
.method constructor <init>(Lcom/android/bips/jni/PdfRender;)V
    .locals 0

    .line 69
    iput-object p1, p0, Lcom/android/bips/jni/PdfRender$1;->this$0:Lcom/android/bips/jni/PdfRender;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    .line 72
    iget-object p0, p0, Lcom/android/bips/jni/PdfRender$1;->this$0:Lcom/android/bips/jni/PdfRender;

    invoke-static {p2}, Lcom/android/bips/render/IPdfRender$Stub;->asInterface(Landroid/os/IBinder;)Lcom/android/bips/render/IPdfRender;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/android/bips/jni/PdfRender;->-$$Nest$fputmService(Lcom/android/bips/jni/PdfRender;Lcom/android/bips/render/IPdfRender;)V

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 2

    .line 76
    invoke-static {}, Lcom/android/bips/jni/PdfRender;->-$$Nest$sfgetTAG()Ljava/lang/String;

    move-result-object p1

    const-string v0, "PdfRender service unexpectedly disconnected, reconnecting"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 77
    iget-object p1, p0, Lcom/android/bips/jni/PdfRender$1;->this$0:Lcom/android/bips/jni/PdfRender;

    const/4 v0, 0x0

    invoke-static {p1, v0}, Lcom/android/bips/jni/PdfRender;->-$$Nest$fputmService(Lcom/android/bips/jni/PdfRender;Lcom/android/bips/render/IPdfRender;)V

    .line 78
    iget-object p1, p0, Lcom/android/bips/jni/PdfRender$1;->this$0:Lcom/android/bips/jni/PdfRender;

    invoke-static {p1}, Lcom/android/bips/jni/PdfRender;->-$$Nest$fgetmContext(Lcom/android/bips/jni/PdfRender;)Landroid/content/Context;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/jni/PdfRender$1;->this$0:Lcom/android/bips/jni/PdfRender;

    invoke-static {v0}, Lcom/android/bips/jni/PdfRender;->-$$Nest$fgetmIntent(Lcom/android/bips/jni/PdfRender;)Landroid/content/Intent;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p0, v1}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method
