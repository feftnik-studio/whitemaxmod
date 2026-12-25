.class public final Lone/me/mods/BadgeChatScan;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BadgeChatScan.java"

.field private final widget:Lone/me/chats/list/ChatsListWidget;

.method public constructor <init>(Lone/me/chats/list/ChatsListWidget;)V
    .registers 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lone/me/mods/BadgeChatScan;->widget:Lone/me/chats/list/ChatsListWidget;
    return-void
.end method

.method public run()V
    .registers 8
    iget-object v0, p0, Lone/me/mods/BadgeChatScan;->widget:Lone/me/chats/list/ChatsListWidget;
    iget-object v1, v0, Lone/me/chats/list/ChatsListWidget;->v:Lzo4;
    iget-object v1, v1, Lm6b;->d:Lnc0;
    iget-object v1, v1, Lnc0;->f:Ljava/util/List;
    if-eqz v1, :done
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v2
    :loop
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :done
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Le94;
    iget-wide v4, v3, Le94;->a:J
    invoke-virtual {v0, v4, v5}, Lone/me/chats/list/ChatsListWidget;->B1(J)Lxt3;
    goto :loop
    :done
    return-void
.end method
