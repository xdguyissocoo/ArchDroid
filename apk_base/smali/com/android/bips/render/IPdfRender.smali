.class public interface abstract Lcom/android/bips/render/IPdfRender;
.super Ljava/lang/Object;
.source "IPdfRender.java"

# interfaces
.implements Landroid/os/IInterface;


# virtual methods
.method public abstract closeDocument()V
.end method

.method public abstract getPageSize(I)Lcom/android/bips/jni/SizeD;
.end method

.method public abstract openDocument(Landroid/os/ParcelFileDescriptor;)I
.end method

.method public abstract renderPage(III)Landroid/graphics/Bitmap;
.end method

.method public abstract renderPageStripe(IIIID)Landroid/os/ParcelFileDescriptor;
.end method
