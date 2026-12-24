.class public final Lone/me/mods/BadgeApply;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BadgeApply.java"

.field private final view:Landroid/widget/TextView;
.field private final role:Ljava/lang/String;

.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 3
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lone/me/mods/BadgeApply;->view:Landroid/widget/TextView;
    iput-object p2, p0, Lone/me/mods/BadgeApply;->role:Ljava/lang/String;
    return-void
.end method

.method public run()V
    .registers 5
    iget-object v0, p0, Lone/me/mods/BadgeApply;->role:Ljava/lang/String;
    invoke-static {v0}, Lone/me/mods/BadgeConfig;->getRoleTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual {v1}, Ljava/lang/String;->length()I
    move-result v2
    if-lez v2, :done
    iget-object v2, p0, Lone/me/mods/BadgeApply;->view:Landroid/widget/TextView;
    const-string v3, "developer"
    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v3
    if-eqz v3, :tester
    const-string v3, "♛"
    goto :set
    :tester
    const-string v3, "▣"
    const-string v4, "friend"
    invoke-virtual {v4, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v4
    if-eqz v4, :set
    const-string v3, "★"
    :set
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    new-instance v3, Lone/me/mods/BadgeClick;
    invoke-direct {v3, v2, v1}, Lone/me/mods/BadgeClick;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :done
    return-void
.end method
