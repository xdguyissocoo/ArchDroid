.class Lcom/android/bips/ui/AddManualPrinterDialog;
.super Landroid/app/AlertDialog;
.source "AddManualPrinterDialog.java"

# interfaces
.implements Landroid/text/TextWatcher;
.implements Landroid/widget/TextView$OnEditorActionListener;
.implements Landroid/view/View$OnKeyListener;
.implements Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;


# static fields
.field private static final FULL_URI_PATTERN:Ljava/util/regex/Pattern;

.field private static final TAG:Ljava/lang/String;


# instance fields
.field private final mActivity:Landroid/app/Activity;

.field private mAddButton:Landroid/widget/Button;

.field private final mDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

.field private mHostnameView:Landroid/widget/TextView;

.field private mProgressBar:Landroid/widget/ProgressBar;


# direct methods
.method public static synthetic $r8$lambda$WJKlNPOgDB1kqXWdvSRmAjg-vuU(Lcom/android/bips/ui/AddManualPrinterDialog;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddManualPrinterDialog;->lambda$onCreate$0(Landroid/view/View;)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 51
    const-class v0, Lcom/android/bips/ui/AddManualPrinterDialog;

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ui/AddManualPrinterDialog;->TAG:Ljava/lang/String;

    .line 60
    const-string v0, "^(ipp[s]?://)?[a-zA-Z0-9]+(\\-[a-zA-Z0-9]+)*(\\.[a-zA-Z0-9]+(\\-[a-zA-Z0-9]+)*)*(:[0-9]+)?(/.*)?$"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lcom/android/bips/ui/AddManualPrinterDialog;->FULL_URI_PATTERN:Ljava/util/regex/Pattern;

    return-void
.end method

.method constructor <init>(Landroid/app/Activity;Lcom/android/bips/discovery/ManualDiscovery;)V
    .locals 0

    .line 69
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 70
    iput-object p2, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

    .line 71
    iput-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mActivity:Landroid/app/Activity;

    return-void
.end method

.method private addPrinter()V
    .locals 3

    .line 132
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mAddButton:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 133
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 134
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 137
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    const-string v1, "://"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 140
    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    goto :goto_0

    .line 143
    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 145
    :goto_0
    iget-object v1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-virtual {v1, v0, p0}, Lcom/android/bips/discovery/ManualDiscovery;->addManualPrinter(Landroid/net/Uri;Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;)V

    return-void
.end method

.method private error(Ljava/lang/String;)V
    .locals 2

    .line 166
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mProgressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setVisibility(I)V

    .line 167
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setError(Ljava/lang/CharSequence;)V

    .line 168
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEnabled(Z)V

    .line 169
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddManualPrinterDialog;->openKeyboard(Landroid/widget/TextView;)V

    return-void
.end method

.method private synthetic lambda$onCreate$0(Landroid/view/View;)V
    .locals 0

    .line 91
    invoke-direct {p0}, Lcom/android/bips/ui/AddManualPrinterDialog;->addPrinter()V

    return-void
.end method

.method private openKeyboard(Landroid/widget/TextView;)V
    .locals 2

    .line 112
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    .line 114
    invoke-virtual {v0, v1}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 117
    :cond_0
    invoke-virtual {p1}, Landroid/widget/TextView;->requestFocus()Z

    .line 118
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "input_method"

    .line 119
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    const/4 v0, 0x1

    .line 120
    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z

    return-void
.end method

.method private updateButtonState()V
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    .line 125
    sget-object v1, Lcom/android/bips/ui/AddManualPrinterDialog;->FULL_URI_PATTERN:Ljava/util/regex/Pattern;

    invoke-virtual {v1, v0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 126
    iget-object p0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mAddButton:Landroid/widget/Button;

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    invoke-virtual {p0, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 182
    invoke-direct {p0}, Lcom/android/bips/ui/AddManualPrinterDialog;->updateButtonState()V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 0
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 78
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f070003

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 79
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setView(Landroid/view/View;)V

    const v0, 0x7f080003

    .line 80
    invoke-virtual {p0, v0}, Landroid/app/AlertDialog;->setTitle(I)V

    .line 81
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const/high16 v1, 0x1040000

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x2

    invoke-virtual {p0, v1, v0, v2}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 83
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f080001

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p0, v1, v0, v2}, Landroid/app/AlertDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 86
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 87
    invoke-virtual {p0, v1}, Landroid/app/AlertDialog;->getButton(I)Landroid/widget/Button;

    move-result-object p1

    iput-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mAddButton:Landroid/widget/Button;

    const p1, 0x7f05002e

    .line 88
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    const p1, 0x7f05003a

    .line 89
    invoke-virtual {p0, p1}, Landroid/app/AlertDialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mProgressBar:Landroid/widget/ProgressBar;

    .line 91
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mAddButton:Landroid/widget/Button;

    new-instance v0, Lcom/android/bips/ui/AddManualPrinterDialog$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/android/bips/ui/AddManualPrinterDialog$$ExternalSyntheticLambda0;-><init>(Lcom/android/bips/ui/AddManualPrinterDialog;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 94
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 95
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnEditorActionListener(Landroid/widget/TextView$OnEditorActionListener;)V

    .line 96
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-virtual {p1, p0}, Landroid/widget/TextView;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    .line 99
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mHostnameView:Landroid/widget/TextView;

    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddManualPrinterDialog;->openKeyboard(Landroid/widget/TextView;)V

    .line 101
    invoke-direct {p0}, Lcom/android/bips/ui/AddManualPrinterDialog;->updateButtonState()V

    return-void
.end method

.method public onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/4 p1, 0x6

    if-ne p2, p1, :cond_0

    .line 187
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mAddButton:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 188
    invoke-direct {p0}, Lcom/android/bips/ui/AddManualPrinterDialog;->addPrinter()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onFound(Lcom/android/bips/discovery/DiscoveredPrinter;Z)V
    .locals 0

    if-eqz p2, :cond_0

    .line 152
    invoke-virtual {p0}, Landroid/app/AlertDialog;->dismiss()V

    .line 153
    iget-object p0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mActivity:Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->finish()V

    goto :goto_0

    .line 155
    :cond_0
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f08002d

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/android/bips/ui/AddManualPrinterDialog;->error(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .locals 0

    const/16 p1, 0x42

    if-ne p2, p1, :cond_0

    .line 196
    iget-object p1, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mAddButton:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->isEnabled()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 197
    invoke-direct {p0}, Lcom/android/bips/ui/AddManualPrinterDialog;->addPrinter()V

    const/4 p0, 0x1

    return p0

    :cond_0
    const/4 p0, 0x0

    return p0
.end method

.method public onNotFound()V
    .locals 2

    .line 161
    invoke-virtual {p0}, Landroid/app/AlertDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f080021

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lcom/android/bips/ui/AddManualPrinterDialog;->error(Ljava/lang/String;)V

    return-void
.end method

.method protected onStop()V
    .locals 1

    .line 107
    invoke-super {p0}, Landroid/app/AlertDialog;->onStop()V

    .line 108
    iget-object v0, p0, Lcom/android/bips/ui/AddManualPrinterDialog;->mDiscovery:Lcom/android/bips/discovery/ManualDiscovery;

    invoke-virtual {v0, p0}, Lcom/android/bips/discovery/ManualDiscovery;->cancelAddManualPrinter(Lcom/android/bips/discovery/ManualDiscovery$PrinterAddCallback;)V

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    .line 0
    return-void
.end method
