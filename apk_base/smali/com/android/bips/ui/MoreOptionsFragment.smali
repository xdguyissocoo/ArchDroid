.class public Lcom/android/bips/ui/MoreOptionsFragment;
.super Landroid/preference/PreferenceFragment;
.source "MoreOptionsFragment.java"

# interfaces
.implements Landroid/print/PrintManager$PrintServiceRecommendationsChangeListener;


# static fields
.field private static final COLLATOR:Ljava/text/Collator;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private mActivity:Lcom/android/bips/ui/MoreOptionsActivity;

.field private mHasVending:Z

.field private mItems:Ljava/util/Map;

.field private mPackageManager:Landroid/content/pm/PackageManager;

.field private mPrintManager:Landroid/print/PrintManager;

.field private mRecommendations:Landroid/preference/PreferenceCategory;


# direct methods
.method public static synthetic $r8$lambda$jH8ExJZGLlKg8mdrJwwB7TM086w(Lcom/android/bips/ui/MoreOptionsFragment;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/MoreOptionsFragment;->lambda$onCreate$0(Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmHasVending(Lcom/android/bips/ui/MoreOptionsFragment;)Z
    .locals 0

    .line 0
    iget-boolean p0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mHasVending:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetmPackageManager(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/content/pm/PackageManager;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mPackageManager:Landroid/content/pm/PackageManager;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmRecommendations(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/preference/PreferenceCategory;
    .locals 0

    .line 0
    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mRecommendations:Landroid/preference/PreferenceCategory;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$sfgetCOLLATOR()Ljava/text/Collator;
    .locals 1

    .line 0
    sget-object v0, Lcom/android/bips/ui/MoreOptionsFragment;->COLLATOR:Ljava/text/Collator;

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 46
    const-class v0, Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ui/MoreOptionsFragment;->TAG:Ljava/lang/String;

    .line 52
    invoke-static {}, Ljava/text/Collator;->getInstance()Ljava/text/Collator;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ui/MoreOptionsFragment;->COLLATOR:Ljava/text/Collator;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 44
    invoke-direct {p0}, Landroid/preference/PreferenceFragment;-><init>()V

    const/4 v0, 0x0

    .line 58
    iput-boolean v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mHasVending:Z

    .line 59
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mItems:Ljava/util/Map;

    return-void
.end method

.method private getOrCreateItem(Landroid/printservice/recommendation/RecommendationInfo;)Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;
    .locals 2

    .line 145
    invoke-virtual {p1}, Landroid/printservice/recommendation/RecommendationInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 146
    iget-object v1, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mItems:Ljava/util/Map;

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;

    if-nez v1, :cond_0

    .line 148
    new-instance v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;

    invoke-direct {v1, p0, p1}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;-><init>(Lcom/android/bips/ui/MoreOptionsFragment;Landroid/printservice/recommendation/RecommendationInfo;)V

    .line 149
    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mItems:Ljava/util/Map;

    invoke-interface {p0, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 151
    :cond_0
    iput-object p1, v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    :goto_0
    return-object v1
.end method

.method private synthetic lambda$onCreate$0(Landroid/preference/Preference;)Z
    .locals 1

    .line 72
    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.ACTION_PRINT_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x10000000

    .line 73
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 72
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 63
    invoke-super {p0, p1}, Landroid/preference/PreferenceFragment;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0b0002

    .line 65
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->addPreferencesFromResource(I)V

    .line 67
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object p1

    const-string v0, "recommendation_category"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    check-cast p1, Landroid/preference/PreferenceCategory;

    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mRecommendations:Landroid/preference/PreferenceCategory;

    .line 70
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object p1

    const-string v0, "manage"

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceScreen;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    new-instance v0, Lcom/android/bips/ui/MoreOptionsFragment$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/bips/ui/MoreOptionsFragment$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ui/MoreOptionsFragment;)V

    .line 71
    invoke-virtual {p1, v0}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method

.method public onPrintServiceRecommendationsChanged()V
    .locals 6

    .line 107
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mPrintManager:Landroid/print/PrintManager;

    invoke-virtual {v0}, Landroid/print/PrintManager;->getPrintServiceRecommendations()Ljava/util/List;

    move-result-object v0

    .line 110
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/printservice/recommendation/RecommendationInfo;

    .line 111
    invoke-virtual {v1}, Landroid/printservice/recommendation/RecommendationInfo;->getDiscoveredPrinters()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_0

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/net/InetAddress;

    .line 112
    iget-object v5, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mActivity:Lcom/android/bips/ui/MoreOptionsActivity;

    iget-object v5, v5, Lcom/android/bips/ui/MoreOptionsActivity;->mPrinterAddress:Ljava/net/InetAddress;

    invoke-virtual {v4, v5}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    .line 114
    invoke-virtual {v1}, Landroid/printservice/recommendation/RecommendationInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    .line 115
    invoke-direct {p0, v1}, Lcom/android/bips/ui/MoreOptionsFragment;->getOrCreateItem(Landroid/printservice/recommendation/RecommendationInfo;)Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;

    move-result-object v1

    .line 118
    :try_start_0
    iget-object v4, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mPackageManager:Landroid/content/pm/PackageManager;

    invoke-virtual {v4, v3, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    move-result-object v2

    iput-object v2, v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPrintService:Landroid/content/pm/PackageInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const/4 v2, 0x0

    .line 120
    iput-object v2, v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPrintService:Landroid/content/pm/PackageInfo;

    goto :goto_0

    .line 128
    :cond_2
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mItems:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 129
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 130
    :goto_1
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_3

    .line 131
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;

    invoke-virtual {v1, v2}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->updatePreference(I)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 137
    :cond_3
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mRecommendations:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0}, Landroid/preference/PreferenceCategory;->getPreferenceCount()I

    move-result v0

    if-nez v0, :cond_4

    .line 138
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mRecommendations:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0, p0}, Landroid/preference/PreferenceScreen;->removePreference(Landroid/preference/Preference;)Z

    goto :goto_2

    .line 140
    :cond_4
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getPreferenceScreen()Landroid/preference/PreferenceScreen;

    move-result-object v0

    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mRecommendations:Landroid/preference/PreferenceCategory;

    invoke-virtual {v0, p0}, Landroid/preference/PreferenceScreen;->addPreference(Landroid/preference/Preference;)Z

    :goto_2
    return-void
.end method

.method public onStart()V
    .locals 3

    .line 80
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStart()V

    .line 81
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    iput-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mPackageManager:Landroid/content/pm/PackageManager;

    .line 85
    :try_start_0
    const-string v1, "com.android.vending"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/content/pm/PackageManager;->getPackageInfo(Ljava/lang/String;I)Landroid/content/pm/PackageInfo;

    const/4 v0, 0x1

    .line 86
    iput-boolean v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mHasVending:Z
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 90
    :catch_0
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getActivity()Landroid/app/Activity;

    move-result-object v0

    check-cast v0, Lcom/android/bips/ui/MoreOptionsActivity;

    iput-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mActivity:Lcom/android/bips/ui/MoreOptionsActivity;

    .line 92
    invoke-virtual {p0}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    const-class v1, Landroid/print/PrintManager;

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/print/PrintManager;

    iput-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mPrintManager:Landroid/print/PrintManager;

    const/4 v1, 0x0

    .line 95
    invoke-virtual {v0, p0, v1}, Landroid/print/PrintManager;->addPrintServiceRecommendationsChangeListener(Landroid/print/PrintManager$PrintServiceRecommendationsChangeListener;Landroid/os/Handler;)V

    .line 96
    invoke-virtual {p0}, Lcom/android/bips/ui/MoreOptionsFragment;->onPrintServiceRecommendationsChanged()V

    return-void
.end method

.method public onStop()V
    .locals 1

    .line 101
    invoke-super {p0}, Landroid/preference/PreferenceFragment;->onStop()V

    .line 102
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment;->mPrintManager:Landroid/print/PrintManager;

    invoke-virtual {v0, p0}, Landroid/print/PrintManager;->removePrintServiceRecommendationsChangeListener(Landroid/print/PrintManager$PrintServiceRecommendationsChangeListener;)V

    return-void
.end method
