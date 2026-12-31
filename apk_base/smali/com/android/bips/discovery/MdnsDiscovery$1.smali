.class Lcom/android/bips/discovery/MdnsDiscovery$1;
.super Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;
.source "MdnsDiscovery.java"


# instance fields
.field final synthetic this$0:Lcom/android/bips/discovery/MdnsDiscovery;


# direct methods
.method constructor <init>(Lcom/android/bips/discovery/MdnsDiscovery;)V
    .locals 1

    .line 136
    iput-object p1, p0, Lcom/android/bips/discovery/MdnsDiscovery$1;->this$0:Lcom/android/bips/discovery/MdnsDiscovery;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener;-><init>(Lcom/android/bips/discovery/MdnsDiscovery;Lcom/android/bips/discovery/MdnsDiscovery$NsdServiceListener-IA;)V

    return-void
.end method


# virtual methods
.method public onStartDiscoveryFailed(Ljava/lang/String;I)V
    .locals 0

    .line 0
    return-void
.end method
