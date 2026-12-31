.class Lcom/android/bips/LocalDiscoverySessionInfo;
.super Ljava/lang/Object;
.source "LocalDiscoverySessionInfo.java"


# static fields
.field private static final CACHE_FILE:Ljava/lang/String;

.field private static final TAG:Ljava/lang/String; = "LocalDiscoverySessionInfo"


# instance fields
.field private final mCacheFile:Ljava/io/File;

.field private final mKnownGood:Ljava/util/List;

.field private mPriority:Ljava/util/List;

.field private final mService:Landroid/printservice/PrintService;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 36
    const-class v0, Lcom/android/bips/LocalDiscoverySessionInfo;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    .line 39
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".json"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/LocalDiscoverySessionInfo;->CACHE_FILE:Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/printservice/PrintService;)V
    .locals 2

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mKnownGood:Ljava/util/List;

    .line 48
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mPriority:Ljava/util/List;

    .line 51
    iput-object p1, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mService:Landroid/printservice/PrintService;

    .line 52
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/printservice/PrintService;->getCacheDir()Ljava/io/File;

    move-result-object p1

    sget-object v1, Lcom/android/bips/LocalDiscoverySessionInfo;->CACHE_FILE:Ljava/lang/String;

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mCacheFile:Ljava/io/File;

    .line 53
    invoke-direct {p0}, Lcom/android/bips/LocalDiscoverySessionInfo;->load()V

    return-void
.end method

.method private load()V
    .locals 5

    .line 60
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mCacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 63
    :cond_0
    :try_start_0
    new-instance v0, Landroid/util/JsonReader;

    new-instance v1, Ljava/io/FileReader;

    iget-object v2, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mCacheFile:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 64
    :try_start_1
    invoke-virtual {v0}, Landroid/util/JsonReader;->beginObject()V

    .line 65
    :goto_0
    invoke-virtual {v0}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_6

    .line 66
    invoke-virtual {v0}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    const v3, -0x4577865c

    const/4 v4, 0x1

    if-eq v2, v3, :cond_2

    const v3, 0x5c701ea0

    if-eq v2, v3, :cond_1

    goto :goto_1

    :cond_1
    const-string v2, "knownGood"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v1, 0x0

    goto :goto_2

    :catchall_0
    move-exception p0

    goto :goto_3

    :cond_2
    const-string v2, "priority"

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    move v1, v4

    goto :goto_2

    :cond_3
    :goto_1
    const/4 v1, -0x1

    :goto_2
    if-eqz v1, :cond_5

    if-eq v1, v4, :cond_4

    .line 74
    invoke-virtual {v0}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_0

    .line 71
    :cond_4
    iget-object v1, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mPriority:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/android/bips/LocalDiscoverySessionInfo;->loadPrinterIds(Landroid/util/JsonReader;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 68
    :cond_5
    iget-object v1, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mKnownGood:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/android/bips/LocalDiscoverySessionInfo;->loadPrinterIds(Landroid/util/JsonReader;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    goto :goto_0

    .line 78
    :cond_6
    invoke-virtual {v0}, Landroid/util/JsonReader;->endObject()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 79
    :try_start_2
    invoke-virtual {v0}, Landroid/util/JsonReader;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_6

    :catch_0
    move-exception p0

    goto :goto_5

    .line 63
    :goto_3
    :try_start_3
    invoke-virtual {v0}, Landroid/util/JsonReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 80
    :goto_5
    sget-object v0, Lcom/android/bips/LocalDiscoverySessionInfo;->TAG:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Failed to read info from "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v2, Lcom/android/bips/LocalDiscoverySessionInfo;->CACHE_FILE:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_6
    return-void
.end method

.method private loadPrinterIds(Landroid/util/JsonReader;)Ljava/util/List;
    .locals 3

    .line 85
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 86
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginArray()V

    .line 87
    :goto_0
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 88
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    .line 89
    iget-object v2, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mService:Landroid/printservice/PrintService;

    invoke-virtual {v2, v1}, Landroid/printservice/PrintService;->generatePrinterId(Ljava/lang/String;)Landroid/print/PrinterId;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 91
    :cond_0
    invoke-virtual {p1}, Landroid/util/JsonReader;->endArray()V

    return-object v0
.end method

.method private savePrinterIds(Landroid/util/JsonWriter;Ljava/util/List;I)V
    .locals 1

    .line 116
    invoke-virtual {p1}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    .line 117
    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p0

    invoke-static {p3, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/4 p3, 0x0

    :goto_0
    if-ge p3, p0, :cond_0

    .line 119
    invoke-interface {p2, p3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/print/PrinterId;

    invoke-virtual {v0}, Landroid/print/PrinterId;->getLocalId()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 121
    :cond_0
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;

    return-void
.end method


# virtual methods
.method isKnownGood(Landroid/print/PrinterId;)Z
    .locals 0

    .line 128
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mKnownGood:Ljava/util/List;

    invoke-interface {p0, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method save()V
    .locals 3

    .line 99
    :try_start_0
    new-instance v0, Landroid/util/JsonWriter;

    new-instance v1, Ljava/io/FileWriter;

    iget-object v2, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mCacheFile:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v0, v1}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 100
    :try_start_1
    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 102
    const-string v1, "knownGood"

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 103
    iget-object v1, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mKnownGood:Ljava/util/List;

    const/16 v2, 0x32

    invoke-direct {p0, v0, v1, v2}, Lcom/android/bips/LocalDiscoverySessionInfo;->savePrinterIds(Landroid/util/JsonWriter;Ljava/util/List;I)V

    .line 105
    const-string v1, "priority"

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 106
    iget-object v1, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mPriority:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v2

    invoke-direct {p0, v0, v1, v2}, Lcom/android/bips/LocalDiscoverySessionInfo;->savePrinterIds(Landroid/util/JsonWriter;Ljava/util/List;I)V

    .line 108
    invoke-virtual {v0}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 109
    :try_start_2
    invoke-virtual {v0}, Landroid/util/JsonWriter;->close()V
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_2

    :catch_0
    move-exception p0

    goto :goto_1

    :catchall_0
    move-exception p0

    .line 99
    :try_start_3
    invoke-virtual {v0}, Landroid/util/JsonWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {p0, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_0
    throw p0
    :try_end_4
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 110
    :goto_1
    sget-object v0, Lcom/android/bips/LocalDiscoverySessionInfo;->TAG:Ljava/lang/String;

    const-string v1, "Failed to write known good list"

    invoke-static {v0, v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_2
    return-void
.end method

.method setKnownGood(Landroid/print/PrinterId;)V
    .locals 1

    .line 132
    iget-object v0, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mKnownGood:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 133
    iget-object p0, p0, Lcom/android/bips/LocalDiscoverySessionInfo;->mKnownGood:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p0, v0, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    return-void
.end method
