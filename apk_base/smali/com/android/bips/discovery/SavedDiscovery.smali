.class public abstract Lcom/android/bips/discovery/SavedDiscovery;
.super Lcom/android/bips/discovery/Discovery;
.source "SavedDiscovery.java"


# static fields
.field private static final PRINTER_LIST_NAMES:Ljava/util/List;

.field private static final TAG:Ljava/lang/String; = "SavedDiscovery"


# instance fields
.field private final mCacheFile:Ljava/io/File;

.field private final mSavedPrinters:Ljava/util/List;


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 46
    const-string v0, "printers"

    const-string v1, "manualPrinters"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/android/bips/discovery/SavedDiscovery;->PRINTER_LIST_NAMES:Ljava/util/List;

    return-void
.end method

.method constructor <init>(Lcom/android/bips/BuiltInPrintService;)V
    .locals 3

    .line 53
    invoke-direct {p0, p1}, Lcom/android/bips/discovery/Discovery;-><init>(Lcom/android/bips/BuiltInPrintService;)V

    .line 54
    new-instance v0, Ljava/io/File;

    invoke-virtual {p1}, Landroid/printservice/PrintService;->getCacheDir()Ljava/io/File;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".json"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    .line 55
    invoke-direct {p0}, Lcom/android/bips/discovery/SavedDiscovery;->load()Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    return-void
.end method

.method private find(Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 2

    .line 80
    iget-object p0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 81
    invoke-virtual {v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    return-object v0

    :cond_1
    const/4 p0, 0x0

    return-object p0
.end method

.method private load()Ljava/util/List;
    .locals 5

    .line 114
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 115
    iget-object v1, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    return-object v0

    .line 119
    :cond_0
    :try_start_0
    new-instance v1, Landroid/util/JsonReader;

    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/FileReader;

    iget-object v4, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    invoke-direct {v3, v4}, Ljava/io/FileReader;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    invoke-direct {v1, v2}, Landroid/util/JsonReader;-><init>(Ljava/io/Reader;)V
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 120
    :try_start_1
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginObject()V

    .line 121
    :cond_1
    :goto_0
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 122
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v2

    .line 123
    sget-object v3, Lcom/android/bips/discovery/SavedDiscovery;->PRINTER_LIST_NAMES:Ljava/util/List;

    invoke-interface {v3, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 124
    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    .line 125
    :goto_1
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    .line 126
    new-instance v2, Lcom/android/bips/discovery/DiscoveredPrinter;

    invoke-direct {v2, v1}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/util/JsonReader;)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_1

    :catchall_0
    move-exception v2

    goto :goto_2

    .line 128
    :cond_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V

    goto :goto_0

    .line 131
    :cond_3
    invoke-virtual {v1}, Landroid/util/JsonReader;->endObject()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 132
    :try_start_2
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_2
    .catch Ljava/lang/IllegalStateException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_5

    :catch_0
    move-exception v1

    goto :goto_4

    .line 119
    :goto_2
    :try_start_3
    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    :try_start_4
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v2
    :try_end_4
    .catch Ljava/lang/IllegalStateException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 133
    :goto_4
    sget-object v2, Lcom/android/bips/discovery/SavedDiscovery;->TAG:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Error while loading from "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_5
    return-object v0
.end method

.method private save()V
    .locals 4

    .line 143
    iget-object v0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 144
    iget-object v0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 147
    :cond_0
    :try_start_0
    new-instance v0, Landroid/util/JsonWriter;

    new-instance v1, Ljava/io/BufferedWriter;

    new-instance v2, Ljava/io/FileWriter;

    iget-object v3, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    invoke-direct {v0, v1}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 148
    :try_start_1
    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 149
    sget-object v1, Lcom/android/bips/discovery/SavedDiscovery;->PRINTER_LIST_NAMES:Ljava/util/List;

    const/4 v2, 0x0

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 150
    invoke-virtual {v0}, Landroid/util/JsonWriter;->beginArray()Landroid/util/JsonWriter;

    .line 151
    iget-object v1, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 152
    invoke-virtual {v2, v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->write(Landroid/util/JsonWriter;)V

    goto :goto_0

    :catchall_0
    move-exception v1

    goto :goto_1

    .line 154
    :cond_1
    invoke-virtual {v0}, Landroid/util/JsonWriter;->endArray()Landroid/util/JsonWriter;

    .line 155
    invoke-virtual {v0}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 156
    :try_start_2
    invoke-virtual {v0}, Landroid/util/JsonWriter;->close()V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    goto :goto_3

    .line 147
    :goto_1
    :try_start_3
    invoke-virtual {v0}, Landroid/util/JsonWriter;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v1
    :try_end_4
    .catch Ljava/lang/NullPointerException; {:try_start_4 .. :try_end_4} :catch_0
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_0

    .line 157
    :goto_3
    sget-object v1, Lcom/android/bips/discovery/SavedDiscovery;->TAG:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Error while storing to "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mCacheFile:Ljava/io/File;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_4
    return-void
.end method


# virtual methods
.method addSavedPrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)Z
    .locals 3

    .line 62
    invoke-virtual {p1}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v0

    .line 63
    invoke-direct {p0, v0}, Lcom/android/bips/discovery/SavedDiscovery;->find(Landroid/net/Uri;)Lcom/android/bips/discovery/DiscoveredPrinter;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 65
    invoke-virtual {p1, v0}, Lcom/android/bips/discovery/DiscoveredPrinter;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    return v1

    .line 68
    :cond_0
    iget-object v2, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    invoke-interface {v2, v0}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 71
    :cond_1
    iget-object v0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    invoke-interface {v0, v1, p1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 72
    invoke-direct {p0}, Lcom/android/bips/discovery/SavedDiscovery;->save()V

    const/4 p0, 0x1

    return p0
.end method

.method public bridge synthetic getSavedPrinters()Ljava/util/Collection;
    .locals 0

    .line 41
    invoke-virtual {p0}, Lcom/android/bips/discovery/SavedDiscovery;->getSavedPrinters()Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSavedPrinters()Ljava/util/List;
    .locals 0

    .line 107
    iget-object p0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    invoke-static {p0}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public removeSavedPrinter(Landroid/net/Uri;)V
    .locals 3

    .line 93
    iget-object v0, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 94
    iget-object v2, v1, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v2, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 95
    iget-object p1, p0, Lcom/android/bips/discovery/SavedDiscovery;->mSavedPrinters:Ljava/util/List;

    invoke-interface {p1, v1}, Ljava/util/List;->remove(Ljava/lang/Object;)Z

    .line 96
    invoke-direct {p0}, Lcom/android/bips/discovery/SavedDiscovery;->save()V

    :cond_1
    return-void
.end method
