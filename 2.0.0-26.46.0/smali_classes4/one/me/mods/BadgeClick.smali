.class public final Lone/me/mods/BadgeClick;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnClickListener;
.source "BadgeClick.java"

.field private final view:Landroid/widget/TextView;
.field private final roleTitle:Ljava/lang/String;
.field private final append:Z

.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;)V
    .registers 4
    const/4 v0, 0x0
    invoke-direct {p0, p1, p2, v0}, Lone/me/mods/BadgeClick;-><init>(Landroid/widget/TextView;Ljava/lang/String;Z)V
    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;Ljava/lang/String;Z)V
    .registers 4
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lone/me/mods/BadgeClick;->view:Landroid/widget/TextView;
    iput-object p2, p0, Lone/me/mods/BadgeClick;->roleTitle:Ljava/lang/String;
    iput-boolean p3, p0, Lone/me/mods/BadgeClick;->append:Z
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 8
    iget-object v0, p0, Lone/me/mods/BadgeClick;->view:Landroid/widget/TextView;
    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;
    move-result-object v1
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V
    iget-boolean v3, p0, Lone/me/mods/BadgeClick;->append:Z
    if-eqz v3, :generic
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;
    move-result-object v3
    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;
    move-result-object v3
    const-string v4, " ♛"
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :tester
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    add-int/lit8 v4, v4, -0x2
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    goto :named
    :tester
    const-string v4, " ▣"
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :friend
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    add-int/lit8 v4, v4, -0x2
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    goto :named
    :friend
    const-string v4, " ★"
    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z
    move-result v4
    if-eqz v4, :named
    invoke-virtual {v3}, Ljava/lang/String;->length()I
    move-result v4
    add-int/lit8 v4, v4, -0x2
    invoke-virtual {v3, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v3
    :named
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v3, " является "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v3, p0, Lone/me/mods/BadgeClick;->roleTitle:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    goto :show
    :generic
    const-string v3, "Пользователь является "
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    iget-object v3, p0, Lone/me/mods/BadgeClick;->roleTitle:Ljava/lang/String;
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    :show
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v2
    const/4 v3, 0x0
    invoke-static {v1, v2, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v1
    invoke-virtual {v1}, Landroid/widget/Toast;->show()V
    return-void
.end method
