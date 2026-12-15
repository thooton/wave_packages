.class public Lcom/android/phone/common/dialpad/DialpadKeyButton;
.super Landroid/widget/FrameLayout;
.source "DialpadKeyButton.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/phone/common/dialpad/DialpadKeyButton$OnPressedListener;
    }
.end annotation


# static fields
.field private static final LONG_HOVER_TIMEOUT:I


# instance fields
.field private mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

.field private mBackupContentDesc:Ljava/lang/CharSequence;

.field private mHoverBounds:Landroid/graphics/RectF;

.field private mLongHoverContentDesc:Ljava/lang/CharSequence;

.field private mLongHoverRunnable:Ljava/lang/Runnable;

.field private mLongHovered:Z

.field private mOnPressedListener:Lcom/android/phone/common/dialpad/DialpadKeyButton$OnPressedListener;

.field private mWasClickable:Z

.field private mWasLongClickable:Z


# direct methods
.method static synthetic -get0(Lcom/android/phone/common/dialpad/DialpadKeyButton;)Ljava/lang/CharSequence;
    .locals 1

    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverContentDesc:Ljava/lang/CharSequence;

    return-object v0
.end method

.method static synthetic -wrap0(Lcom/android/phone/common/dialpad/DialpadKeyButton;Z)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setLongHovered(Z)V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 48
    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    sput v0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->LONG_HOVER_TIMEOUT:I

    .line 46
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .locals 1

    .prologue
    .line 85
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 54
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mHoverBounds:Landroid/graphics/RectF;

    .line 86
    invoke-direct {p0, p1}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->initForAccessibility(Landroid/content/Context;)V

    .line 87
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .locals 1

    .prologue
    .line 90
    invoke-direct {p0, p1, p2, p3}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    .line 54
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mHoverBounds:Landroid/graphics/RectF;

    .line 91
    invoke-direct {p0, p1}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->initForAccessibility(Landroid/content/Context;)V

    .line 92
    return-void
.end method

.method private cancelLongHover()V
    .locals 1

    .prologue
    .line 228
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverRunnable:Ljava/lang/Runnable;

    if-eqz v0, :cond_0

    .line 229
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 231
    :cond_0
    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setLongHovered(Z)V

    .line 232
    return-void
.end method

.method private initForAccessibility(Landroid/content/Context;)V
    .locals 1

    .prologue
    .line 96
    const-string/jumbo v0, "accessibility"

    .line 95
    invoke-virtual {p1, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/accessibility/AccessibilityManager;

    iput-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    .line 97
    return-void
.end method

.method private setLongHovered(Z)V
    .locals 1

    .prologue
    .line 214
    iget-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHovered:Z

    if-eq v0, p1, :cond_0

    .line 215
    iput-boolean p1, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHovered:Z

    .line 218
    if-eqz p1, :cond_1

    .line 219
    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->getContentDescription()Ljava/lang/CharSequence;

    move-result-object v0

    iput-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mBackupContentDesc:Ljava/lang/CharSequence;

    .line 220
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverContentDesc:Ljava/lang/CharSequence;

    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 225
    :cond_0
    :goto_0
    return-void

    .line 222
    :cond_1
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mBackupContentDesc:Ljava/lang/CharSequence;

    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method private simulateClickForAccessibility()V
    .locals 2

    .prologue
    const/4 v1, 0x1

    .line 200
    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->isPressed()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 201
    return-void

    .line 204
    :cond_0
    invoke-virtual {p0, v1}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setPressed(Z)V

    .line 208
    invoke-virtual {p0, v1}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->sendAccessibilityEvent(I)V

    .line 210
    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setPressed(Z)V

    .line 211
    return-void
.end method


# virtual methods
.method public onHoverEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .prologue
    const/4 v4, 0x0

    .line 148
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 149
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mAccessibilityManager:Landroid/view/accessibility/AccessibilityManager;

    invoke-virtual {v0}, Landroid/view/accessibility/AccessibilityManager;->isTouchExplorationEnabled()Z

    move-result v0

    .line 148
    if-eqz v0, :cond_0

    .line 150
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    packed-switch v0, :pswitch_data_0

    .line 191
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onHoverEvent(Landroid/view/MotionEvent;)Z

    move-result v0

    return v0

    .line 153
    :pswitch_0
    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->isClickable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mWasClickable:Z

    .line 154
    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->isLongClickable()Z

    move-result v0

    iput-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mWasLongClickable:Z

    .line 155
    iget-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mWasLongClickable:Z

    if-eqz v0, :cond_2

    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverContentDesc:Ljava/lang/CharSequence;

    if-eqz v0, :cond_2

    .line 156
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverRunnable:Ljava/lang/Runnable;

    if-nez v0, :cond_1

    .line 157
    new-instance v0, Lcom/android/phone/common/dialpad/DialpadKeyButton$1;

    invoke-direct {v0, p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton$1;-><init>(Lcom/android/phone/common/dialpad/DialpadKeyButton;)V

    iput-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverRunnable:Ljava/lang/Runnable;

    .line 165
    :cond_1
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverRunnable:Ljava/lang/Runnable;

    sget v1, Lcom/android/phone/common/dialpad/DialpadKeyButton;->LONG_HOVER_TIMEOUT:I

    int-to-long v2, v1

    invoke-virtual {p0, v0, v2, v3}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 168
    :cond_2
    invoke-virtual {p0, v4}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setClickable(Z)V

    .line 169
    invoke-virtual {p0, v4}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setLongClickable(Z)V

    goto :goto_0

    .line 172
    :pswitch_1
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mHoverBounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 173
    iget-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHovered:Z

    if-eqz v0, :cond_4

    .line 177
    invoke-direct {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->simulateClickForAccessibility()V

    .line 178
    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->performLongClick()Z

    .line 184
    :cond_3
    :goto_1
    invoke-direct {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->cancelLongHover()V

    .line 185
    iget-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mWasClickable:Z

    invoke-virtual {p0, v0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setClickable(Z)V

    .line 186
    iget-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mWasLongClickable:Z

    invoke-virtual {p0, v0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->setLongClickable(Z)V

    goto :goto_0

    .line 180
    :cond_4
    invoke-direct {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->simulateClickForAccessibility()V

    goto :goto_1

    .line 150
    nop

    :pswitch_data_0
    .packed-switch 0x9
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method public onSizeChanged(IIII)V
    .locals 2

    .prologue
    .line 126
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 128
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mHoverBounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->getPaddingLeft()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 129
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mHoverBounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->getPaddingRight()I

    move-result v1

    sub-int v1, p1, v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 130
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mHoverBounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->getPaddingTop()I

    move-result v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 131
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mHoverBounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->getPaddingBottom()I

    move-result v1

    sub-int v1, p2, v1

    int-to-float v1, v1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 132
    return-void
.end method

.method public performAccessibilityAction(ILandroid/os/Bundle;)Z
    .locals 1

    .prologue
    .line 136
    const/16 v0, 0x10

    if-ne p1, v0, :cond_0

    .line 137
    invoke-direct {p0}, Lcom/android/phone/common/dialpad/DialpadKeyButton;->simulateClickForAccessibility()V

    .line 138
    const/4 v0, 0x1

    return v0

    .line 141
    :cond_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result v0

    return v0
.end method

.method public setContentDescription(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 109
    iget-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHovered:Z

    if-eqz v0, :cond_0

    .line 110
    iput-object p1, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mBackupContentDesc:Ljava/lang/CharSequence;

    .line 114
    :goto_0
    return-void

    .line 112
    :cond_0
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    goto :goto_0
.end method

.method public setLongHoverContentDescription(Ljava/lang/CharSequence;)V
    .locals 1

    .prologue
    .line 100
    iput-object p1, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverContentDesc:Ljava/lang/CharSequence;

    .line 102
    iget-boolean v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHovered:Z

    if-eqz v0, :cond_0

    .line 103
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mLongHoverContentDesc:Ljava/lang/CharSequence;

    invoke-super {p0, v0}, Landroid/widget/FrameLayout;->setContentDescription(Ljava/lang/CharSequence;)V

    .line 105
    :cond_0
    return-void
.end method

.method public setOnPressedListener(Lcom/android/phone/common/dialpad/DialpadKeyButton$OnPressedListener;)V
    .locals 0

    .prologue
    .line 81
    iput-object p1, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mOnPressedListener:Lcom/android/phone/common/dialpad/DialpadKeyButton$OnPressedListener;

    .line 82
    return-void
.end method

.method public setPressed(Z)V
    .locals 1

    .prologue
    .line 118
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->setPressed(Z)V

    .line 119
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mOnPressedListener:Lcom/android/phone/common/dialpad/DialpadKeyButton$OnPressedListener;

    if-eqz v0, :cond_0

    .line 120
    iget-object v0, p0, Lcom/android/phone/common/dialpad/DialpadKeyButton;->mOnPressedListener:Lcom/android/phone/common/dialpad/DialpadKeyButton$OnPressedListener;

    invoke-interface {v0, p0, p1}, Lcom/android/phone/common/dialpad/DialpadKeyButton$OnPressedListener;->onPressed(Landroid/view/View;Z)V

    .line 122
    :cond_0
    return-void
.end method
