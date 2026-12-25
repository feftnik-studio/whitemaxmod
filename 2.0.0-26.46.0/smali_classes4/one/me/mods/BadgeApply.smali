.class public final Lone/me/mods/BadgeApply;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BadgeApply.java"

.field private final view:Landroid/widget/TextView;
.field private final role:Ljava/lang/String;
.field private final append:Z

.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4
    const/4 v0, 0x0
    invoke-direct {p0, p1, p2, v0}, Lone/me/mods/BadgeApply;-><init>(Landroid/widget/TextView;Ljava/lang/String;Z)V
    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Z)V
    .registers 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lone/me/mods/BadgeApply;->view:Landroid/widget/TextView;
    iput-object p2, p0, Lone/me/mods/BadgeApply;->role:Ljava/lang/String;
    iput-boolean p3, p0, Lone/me/mods/BadgeApply;->append:Z
    return-void
.end method

.method public run()V
    .registers 8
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
    iget-boolean v4, p0, Lone/me/mods/BadgeApply;->append:Z
    if-eqz v4, :profile
    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v4
    invoke-interface {v4}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v4
    new-instance v5, Ljava/lang/StringBuilder;
    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v6, " "
    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v5
    invoke-virtual {v2, v5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    new-instance v5, Lone/me/mods/BadgeClick;
    const/4 v6, 0x1
    invoke-direct {v5, v2, v1, v6}, Lone/me/mods/BadgeClick;-><init>(Landroid/widget/TextView;Ljava/lang/String;Z)V
    invoke-virtual {v2, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    goto :done
    :profile
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    const/4 v3, 0x0
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V
    new-instance v3, Lone/me/mods/BadgeClick;
    invoke-direct {v3, v2, v1}, Lone/me/mods/BadgeClick;-><init>(Landroid/widget/TextView;Ljava/lang/String;)V
    invoke-virtual {v2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    :done
    return-void
.end method
