.class public Lcom/android/bips/discovery/DiscoveredPrinter;
.super Ljava/lang/Object;
.source "DiscoveredPrinter.java"


# instance fields
.field public final location:Ljava/lang/String;

.field private mPrinterId:Landroid/print/PrinterId;

.field public final name:Ljava/lang/String;

.field public final path:Landroid/net/Uri;

.field public final paths:Ljava/util/List;

.field public final uuid:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Landroid/net/Uri;Ljava/lang/String;)V
    .locals 0

    .line 78
    invoke-static {p3}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p3

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/android/bips/discovery/DiscoveredPrinter;-><init>(Landroid/net/Uri;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;Ljava/util/List;Ljava/lang/String;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 62
    iput-object p1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    .line 63
    iput-object p2, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    const/4 p1, 0x0

    .line 64
    invoke-interface {p3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    iput-object p1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    .line 65
    invoke-static {p3}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    .line 66
    iput-object p4, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/util/JsonReader;)V
    .locals 9

    .line 82
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 86
    invoke-virtual {p1}, Landroid/util/JsonReader;->beginObject()V

    const/4 v0, 0x0

    move-object v1, v0

    move-object v2, v1

    move-object v3, v2

    .line 87
    :goto_0
    invoke-virtual {p1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_5

    .line 88
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object v4

    .line 89
    invoke-virtual {v4}, Ljava/lang/Object;->hashCode()I

    move-result v5

    const/4 v6, 0x1

    const/4 v7, 0x2

    const/4 v8, 0x3

    sparse-switch v5, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v5, "location"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v8

    goto :goto_2

    :sswitch_1
    const-string v5, "uuid"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 v4, 0x0

    goto :goto_2

    :sswitch_2
    const-string v5, "path"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v7

    goto :goto_2

    :sswitch_3
    const-string v5, "name"

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    move v4, v6

    goto :goto_2

    :cond_0
    :goto_1
    const/4 v4, -0x1

    :goto_2
    if-eqz v4, :cond_4

    if-eq v4, v6, :cond_3

    if-eq v4, v7, :cond_2

    if-eq v4, v8, :cond_1

    goto :goto_0

    .line 100
    :cond_1
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v3

    goto :goto_0

    .line 97
    :cond_2
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    goto :goto_0

    .line 94
    :cond_3
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    .line 91
    :cond_4
    invoke-virtual {p1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    goto :goto_0

    .line 104
    :cond_5
    invoke-virtual {p1}, Landroid/util/JsonReader;->endObject()V

    if-eqz v0, :cond_6

    if-eqz v1, :cond_6

    .line 109
    iput-object v2, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    .line 110
    iput-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    .line 111
    iput-object v1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    .line 112
    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    .line 113
    iput-object v3, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    return-void

    .line 107
    :cond_6
    new-instance p0, Ljava/io/IOException;

    const-string p1, "Missing name or path"

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    nop

    :sswitch_data_0
    .sparse-switch
        0x337a8b -> :sswitch_3
        0x346425 -> :sswitch_2
        0x36f3bb -> :sswitch_1
        0x714f9fb5 -> :sswitch_0
    .end sparse-switch
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 3

    .line 167
    instance-of v0, p1, Lcom/android/bips/discovery/DiscoveredPrinter;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 170
    :cond_0
    check-cast p1, Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 171
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    iget-object v2, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    iget-object v2, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    .line 172
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    iget-object v2, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    .line 173
    invoke-static {v0, v2}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iget-object p0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    iget-object p1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    .line 174
    invoke-static {p0, p1}, Ljava/util/Objects;->equals(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1

    const/4 v1, 0x1

    :cond_1
    return v1
.end method

.method public getHost()Ljava/lang/String;
    .locals 2

    .line 140
    iget-object p0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {p0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object p0

    const-string v0, ":[0-9]+"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public getId(Landroid/printservice/PrintService;)Landroid/print/PrinterId;
    .locals 1

    .line 145
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->mPrinterId:Landroid/print/PrinterId;

    if-nez v0, :cond_0

    .line 146
    invoke-virtual {p0}, Lcom/android/bips/discovery/DiscoveredPrinter;->getUri()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/printservice/PrintService;->generatePrinterId(Ljava/lang/String;)Landroid/print/PrinterId;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->mPrinterId:Landroid/print/PrinterId;

    .line 148
    :cond_0
    iget-object p0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->mPrinterId:Landroid/print/PrinterId;

    return-object p0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    .line 121
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    :goto_0
    return-object v0
.end method

.method public hashCode()I
    .locals 3

    .line 180
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    const/16 v1, 0x20f

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 181
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 182
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->paths:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->hashCode()I

    move-result v0

    add-int/2addr v1, v0

    mul-int/lit8 v1, v1, 0x1f

    .line 183
    iget-object p0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :cond_1
    add-int/2addr v1, v2

    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 189
    new-instance v0, Ljava/io/StringWriter;

    invoke-direct {v0}, Ljava/io/StringWriter;-><init>()V

    .line 191
    :try_start_0
    new-instance v1, Landroid/util/JsonWriter;

    invoke-direct {v1, v0}, Landroid/util/JsonWriter;-><init>(Ljava/io/Writer;)V

    invoke-virtual {p0, v1}, Lcom/android/bips/discovery/DiscoveredPrinter;->write(Landroid/util/JsonWriter;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 194
    :catch_0
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "DiscoveredPrinter"

    invoke-virtual {p0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method write(Landroid/util/JsonWriter;)V
    .locals 2

    .line 153
    invoke-virtual {p1}, Landroid/util/JsonWriter;->beginObject()Landroid/util/JsonWriter;

    .line 154
    const-string v0, "name"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 155
    const-string v0, "path"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->path:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 156
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    if-eqz v0, :cond_0

    .line 157
    const-string v0, "uuid"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    iget-object v1, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->uuid:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 159
    :cond_0
    iget-object v0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    .line 160
    const-string v0, "location"

    invoke-virtual {p1, v0}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object v0

    iget-object p0, p0, Lcom/android/bips/discovery/DiscoveredPrinter;->location:Ljava/lang/String;

    invoke-virtual {v0, p0}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    .line 162
    :cond_1
    invoke-virtual {p1}, Landroid/util/JsonWriter;->endObject()Landroid/util/JsonWriter;

    return-void
.end method
