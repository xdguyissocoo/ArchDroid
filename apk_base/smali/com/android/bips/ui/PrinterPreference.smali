.class Lcom/android/bips/ui/PrinterPreference;
.super Landroid/preference/Preference;
.source "PrinterPreference.java"


# instance fields
.field private mAdding:Z

.field private final mPrintService:Lcom/android/bips/BuiltInPrintService;

.field private mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;


# direct methods
.method constructor <init>(Landroid/content/Context;Lcom/android/bips/BuiltInPrintService;Lcom/android/bips/discovery/DiscoveredPrinter;Z)V
    .locals 0

    .line 33
    invoke-direct {p0, p1}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    .line 34
    iput-object p2, p0, Lcom/android/bips/ui/PrinterPreference;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    .line 35
    iput-object p3, p0, Lcom/android/bips/ui/PrinterPreference;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    .line 36
    iput-boolean p4, p0, Lcom/android/bips/ui/PrinterPreference;->mAdding:Z

    .line 37
    invoke-virtual {p0, p3}, Lcom/android/bips/ui/PrinterPreference;->updatePrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)V

    return-void
.end method


# virtual methods
.method getPrinter()Lcom/android/bips/discovery/DiscoveredPrinter;
    .locals 0

    .line 54
    iget-object p0, p0, Lcom/android/bips/ui/PrinterPreference;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    return-object p0
.end method

.method updatePrinter(Lcom/android/bips/discovery/DiscoveredPrinter;)V
    .locals 3

    .line 41
    iput-object p1, p0, Lcom/android/bips/ui/PrinterPreference;->mPrinter:Lcom/android/bips/discovery/DiscoveredPrinter;

    const v0, 0x7f07000a

    .line 42
    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setLayoutResource(I)V

    .line 43
    iget-boolean v0, p0, Lcom/android/bips/ui/PrinterPreference;->mAdding:Z

    if-eqz v0, :cond_0

    .line 44
    invoke-virtual {p0}, Landroid/preference/Preference;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/Object;

    move-result-object v1

    const v2, 0x7f080002

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 46
    :cond_0
    iget-object v0, p1, Lcom/android/bips/discovery/DiscoveredPrinter;->name:Ljava/lang/String;

    invoke-virtual {p0, v0}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 49
    :goto_0
    iget-object v0, p0, Lcom/android/bips/ui/PrinterPreference;->mPrintService:Lcom/android/bips/BuiltInPrintService;

    invoke-virtual {v0, p1}, Lcom/android/bips/BuiltInPrintService;->getDescription(Lcom/android/bips/discovery/DiscoveredPrinter;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/preference/Preference;->setSummary(Ljava/lang/CharSequence;)V

    const p1, 0x7f04000a

    .line 50
    invoke-virtual {p0, p1}, Landroid/preference/Preference;->setIcon(I)V

    return-void
.end method
