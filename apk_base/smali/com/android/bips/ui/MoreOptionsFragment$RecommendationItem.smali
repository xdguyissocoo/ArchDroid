.class Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;
.super Ljava/lang/Object;
.source "MoreOptionsFragment.java"

# interfaces
.implements Ljava/lang/Comparable;


# instance fields
.field mPackageName:Ljava/lang/String;

.field mPreference:Landroid/preference/Preference;

.field mPrintService:Landroid/content/pm/PackageInfo;

.field mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

.field final synthetic this$0:Lcom/android/bips/ui/MoreOptionsFragment;


# direct methods
.method public static synthetic $r8$lambda$G1LqNBN8w1zcQrQeiBqqnz5Iv6c(Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->lambda$updateEnabler$0(Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method public static synthetic $r8$lambda$trs-ZmfT44ccqUK1Izuix0vy_6A(Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;Landroid/preference/Preference;)Z
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->lambda$updateDownloader$1(Landroid/preference/Preference;)Z

    move-result p0

    return p0
.end method

.method constructor <init>(Lcom/android/bips/ui/MoreOptionsFragment;Landroid/printservice/recommendation/RecommendationInfo;)V
    .locals 1

    .line 164
    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 160
    new-instance v0, Landroid/preference/Preference;

    invoke-virtual {p1}, Landroid/preference/PreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-direct {v0, p1}, Landroid/preference/Preference;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    .line 165
    iput-object p2, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    .line 166
    invoke-virtual {p2}, Landroid/printservice/recommendation/RecommendationInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPackageName:Ljava/lang/String;

    return-void
.end method

.method private synthetic lambda$updateDownloader$1(Landroid/preference/Preference;)Z
    .locals 2

    .line 212
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "market://details?id="

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    .line 213
    invoke-virtual {v0}, Landroid/printservice/recommendation/RecommendationInfo;->getPackageName()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 212
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    .line 214
    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.VIEW"

    invoke-direct {v0, v1, p1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    const/high16 p1, 0x10000000

    invoke-virtual {v0, p1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0
.end method

.method private synthetic lambda$updateEnabler$0(Landroid/preference/Preference;)Z
    .locals 1

    .line 201
    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    new-instance p1, Landroid/content/Intent;

    const-string v0, "android.settings.ACTION_PRINT_SETTINGS"

    invoke-direct {p1, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v0, 0x10000000

    .line 202
    invoke-virtual {p1, v0}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object p1

    .line 201
    invoke-virtual {p0, p1}, Landroid/preference/PreferenceFragment;->startActivity(Landroid/content/Intent;)V

    const/4 p0, 0x1

    return p0
.end method

.method private updateDownloader()V
    .locals 2

    .line 209
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    const v1, 0x7f040007

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setIcon(I)V

    .line 210
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    const v1, 0x7f080033

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(I)V

    .line 211
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    new-instance v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;)V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method

.method private updateEnabler()V
    .locals 3

    .line 192
    :try_start_0
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    iget-object v1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-static {v1}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$fgetmPackageManager(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/content/pm/PackageManager;

    move-result-object v1

    iget-object v2, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPrintService:Landroid/content/pm/PackageInfo;

    iget-object v2, v2, Landroid/content/pm/PackageInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/pm/PackageManager;->getApplicationIcon(Ljava/lang/String;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setIcon(Landroid/graphics/drawable/Drawable;)V
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    .line 195
    :catch_0
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setIcon(Landroid/graphics/drawable/Drawable;)V

    .line 196
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setIconSpaceReserved(Z)V

    .line 198
    :goto_0
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    const v1, 0x7f080032

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setSummary(I)V

    .line 199
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    new-instance v1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem$$ExternalSyntheticLambda1;-><init>(Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;)V

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setOnPreferenceClickListener(Landroid/preference/Preference$OnPreferenceClickListener;)V

    return-void
.end method


# virtual methods
.method public compareTo(Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;)I
    .locals 2

    .line 225
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    invoke-virtual {v0}, Landroid/printservice/recommendation/RecommendationInfo;->recommendsMultiVendorService()Z

    move-result v0

    iget-object v1, p1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    .line 226
    invoke-virtual {v1}, Landroid/printservice/recommendation/RecommendationInfo;->recommendsMultiVendorService()Z

    move-result v1

    if-eq v0, v1, :cond_1

    .line 227
    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    invoke-virtual {p0}, Landroid/printservice/recommendation/RecommendationInfo;->recommendsMultiVendorService()Z

    move-result p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, -0x1

    :goto_0
    return p0

    .line 230
    :cond_1
    invoke-static {}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$sfgetCOLLATOR()Ljava/text/Collator;

    move-result-object v0

    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    invoke-virtual {p0}, Landroid/printservice/recommendation/RecommendationInfo;->getName()Ljava/lang/CharSequence;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p0

    iget-object p1, p1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    .line 231
    invoke-virtual {p1}, Landroid/printservice/recommendation/RecommendationInfo;->getName()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object p1

    .line 230
    invoke-virtual {v0, p0, p1}, Ljava/text/Collator;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .locals 0

    .line 157
    check-cast p1, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;

    invoke-virtual {p0, p1}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->compareTo(Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;)I

    move-result p0

    return p0
.end method

.method updatePreference(I)V
    .locals 2

    .line 170
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    iget-object v1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPackageName:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setKey(Ljava/lang/String;)V

    .line 171
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    iget-object v1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mRecommendationInfo:Landroid/printservice/recommendation/RecommendationInfo;

    invoke-virtual {v1}, Landroid/printservice/recommendation/RecommendationInfo;->getName()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/preference/Preference;->setTitle(Ljava/lang/CharSequence;)V

    .line 172
    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    invoke-virtual {v0, p1}, Landroid/preference/Preference;->setOrder(I)V

    .line 173
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPrintService:Landroid/content/pm/PackageInfo;

    if-eqz p1, :cond_0

    .line 174
    invoke-direct {p0}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->updateEnabler()V

    .line 175
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-static {p1}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$fgetmRecommendations(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/preference/PreferenceCategory;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceCategory;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    if-nez p1, :cond_2

    .line 176
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-static {p1}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$fgetmRecommendations(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/preference/PreferenceCategory;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    invoke-virtual {p1, p0}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_0

    .line 178
    :cond_0
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-static {p1}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$fgetmHasVending(Lcom/android/bips/ui/MoreOptionsFragment;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 179
    invoke-direct {p0}, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->updateDownloader()V

    .line 180
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-static {p1}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$fgetmRecommendations(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/preference/PreferenceCategory;

    move-result-object p1

    iget-object v0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPackageName:Ljava/lang/String;

    invoke-virtual {p1, v0}, Landroid/preference/PreferenceCategory;->findPreference(Ljava/lang/CharSequence;)Landroid/preference/Preference;

    move-result-object p1

    if-nez p1, :cond_2

    .line 181
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-static {p1}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$fgetmRecommendations(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/preference/PreferenceCategory;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    invoke-virtual {p1, p0}, Landroid/preference/PreferenceCategory;->addPreference(Landroid/preference/Preference;)Z

    goto :goto_0

    .line 184
    :cond_1
    iget-object p1, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->this$0:Lcom/android/bips/ui/MoreOptionsFragment;

    invoke-static {p1}, Lcom/android/bips/ui/MoreOptionsFragment;->-$$Nest$fgetmRecommendations(Lcom/android/bips/ui/MoreOptionsFragment;)Landroid/preference/PreferenceCategory;

    move-result-object p1

    iget-object p0, p0, Lcom/android/bips/ui/MoreOptionsFragment$RecommendationItem;->mPreference:Landroid/preference/Preference;

    invoke-virtual {p1, p0}, Landroid/preference/PreferenceCategory;->removePreference(Landroid/preference/Preference;)Z

    :cond_2
    :goto_0
    return-void
.end method
