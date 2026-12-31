.class Lcom/android/bips/P2pPermissionManager$1;
.super Ljava/lang/Object;
.source "P2pPermissionManager.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# instance fields
.field final synthetic this$0:Lcom/android/bips/P2pPermissionManager;

.field final synthetic val$listener:Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;


# direct methods
.method constructor <init>(Lcom/android/bips/P2pPermissionManager;Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;)V
    .locals 0

    .line 205
    iput-object p1, p0, Lcom/android/bips/P2pPermissionManager$1;->this$0:Lcom/android/bips/P2pPermissionManager;

    iput-object p2, p0, Lcom/android/bips/P2pPermissionManager$1;->val$listener:Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 209
    const-string p1, "permissionRationale"

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 212
    :cond_0
    iget-object p1, p0, Lcom/android/bips/P2pPermissionManager$1;->this$0:Lcom/android/bips/P2pPermissionManager;

    invoke-virtual {p1}, Lcom/android/bips/P2pPermissionManager;->getState()Lcom/android/bips/P2pPermissionManager$State;

    move-result-object p1

    .line 213
    invoke-virtual {p1}, Lcom/android/bips/P2pPermissionManager$State;->isTerminal()Z

    move-result p2

    if-nez p2, :cond_1

    sget-object p2, Lcom/android/bips/P2pPermissionManager$State;->DENIED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne p1, p2, :cond_3

    .line 214
    :cond_1
    iget-object p2, p0, Lcom/android/bips/P2pPermissionManager$1;->val$listener:Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;

    sget-object v0, Lcom/android/bips/P2pPermissionManager$State;->ALLOWED:Lcom/android/bips/P2pPermissionManager$State;

    if-ne p1, v0, :cond_2

    const/4 p1, 0x1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    invoke-interface {p2, p1}, Lcom/android/bips/P2pPermissionManager$P2pPermissionListener;->onP2pPermissionComplete(Z)V

    .line 215
    iget-object p1, p0, Lcom/android/bips/P2pPermissionManager$1;->this$0:Lcom/android/bips/P2pPermissionManager;

    invoke-static {p1}, Lcom/android/bips/P2pPermissionManager;->-$$Nest$fgetmPrefs(Lcom/android/bips/P2pPermissionManager;)Landroid/content/SharedPreferences;

    move-result-object p1

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    :cond_3
    return-void
.end method
