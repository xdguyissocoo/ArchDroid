.class public abstract Landroidx/core/view/ViewCompat;
.super Ljava/lang/Object;
.source "ViewCompat.java"


# static fields
.field private static final ACCESSIBILITY_ACTIONS_RESOURCE_IDS:[I

.field private static final NO_OP_ON_RECEIVE_CONTENT_VIEW_BEHAVIOR:Landroidx/core/view/OnReceiveContentViewBehavior;

.field private static final sAccessibilityPaneVisibilityManager:Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;


# direct methods
.method static constructor <clinit>()V
    .locals 32

    .line 1598
    sget v0, Landroidx/core/R$id;->accessibility_custom_action_0:I

    sget v1, Landroidx/core/R$id;->accessibility_custom_action_1:I

    sget v2, Landroidx/core/R$id;->accessibility_custom_action_2:I

    sget v3, Landroidx/core/R$id;->accessibility_custom_action_3:I

    sget v4, Landroidx/core/R$id;->accessibility_custom_action_4:I

    sget v5, Landroidx/core/R$id;->accessibility_custom_action_5:I

    sget v6, Landroidx/core/R$id;->accessibility_custom_action_6:I

    sget v7, Landroidx/core/R$id;->accessibility_custom_action_7:I

    sget v8, Landroidx/core/R$id;->accessibility_custom_action_8:I

    sget v9, Landroidx/core/R$id;->accessibility_custom_action_9:I

    sget v10, Landroidx/core/R$id;->accessibility_custom_action_10:I

    sget v11, Landroidx/core/R$id;->accessibility_custom_action_11:I

    sget v12, Landroidx/core/R$id;->accessibility_custom_action_12:I

    sget v13, Landroidx/core/R$id;->accessibility_custom_action_13:I

    sget v14, Landroidx/core/R$id;->accessibility_custom_action_14:I

    sget v15, Landroidx/core/R$id;->accessibility_custom_action_15:I

    sget v16, Landroidx/core/R$id;->accessibility_custom_action_16:I

    sget v17, Landroidx/core/R$id;->accessibility_custom_action_17:I

    sget v18, Landroidx/core/R$id;->accessibility_custom_action_18:I

    sget v19, Landroidx/core/R$id;->accessibility_custom_action_19:I

    sget v20, Landroidx/core/R$id;->accessibility_custom_action_20:I

    sget v21, Landroidx/core/R$id;->accessibility_custom_action_21:I

    sget v22, Landroidx/core/R$id;->accessibility_custom_action_22:I

    sget v23, Landroidx/core/R$id;->accessibility_custom_action_23:I

    sget v24, Landroidx/core/R$id;->accessibility_custom_action_24:I

    sget v25, Landroidx/core/R$id;->accessibility_custom_action_25:I

    sget v26, Landroidx/core/R$id;->accessibility_custom_action_26:I

    sget v27, Landroidx/core/R$id;->accessibility_custom_action_27:I

    sget v28, Landroidx/core/R$id;->accessibility_custom_action_28:I

    sget v29, Landroidx/core/R$id;->accessibility_custom_action_29:I

    sget v30, Landroidx/core/R$id;->accessibility_custom_action_30:I

    sget v31, Landroidx/core/R$id;->accessibility_custom_action_31:I

    filled-new-array/range {v0 .. v31}, [I

    move-result-object v0

    sput-object v0, Landroidx/core/view/ViewCompat;->ACCESSIBILITY_ACTIONS_RESOURCE_IDS:[I

    .line 3289
    new-instance v0, Landroidx/core/view/ViewCompat$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Landroidx/core/view/ViewCompat$$ExternalSyntheticLambda0;-><init>()V

    sput-object v0, Landroidx/core/view/ViewCompat;->NO_OP_ON_RECEIVE_CONTENT_VIEW_BEHAVIOR:Landroidx/core/view/OnReceiveContentViewBehavior;

    .line 4997
    new-instance v0, Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;

    invoke-direct {v0}, Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;-><init>()V

    sput-object v0, Landroidx/core/view/ViewCompat;->sAccessibilityPaneVisibilityManager:Landroidx/core/view/ViewCompat$AccessibilityPaneVisibilityManager;

    return-void
.end method

.method public static getRootWindowInsets(Landroid/view/View;)Landroidx/core/view/WindowInsetsCompat;
    .locals 0

    .line 3072
    invoke-static {p0}, Landroidx/core/view/ViewCompat$Api23Impl;->getRootWindowInsets(Landroid/view/View;)Landroidx/core/view/WindowInsetsCompat;

    move-result-object p0

    return-object p0
.end method

.method public static setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V
    .locals 0

    .line 2963
    invoke-static {p0, p1}, Landroidx/core/view/ViewCompat$Api21Impl;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    return-void
.end method
