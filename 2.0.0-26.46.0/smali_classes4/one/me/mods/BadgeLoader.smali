.class public final Lone/me/mods/BadgeLoader;
.super Ljava/lang/Object;
.implements Ljava/lang/Runnable;
.source "BadgeLoader.java"

.field private final view:Landroid/widget/TextView;
.field private final id:J
.field private final append:Z

.method public constructor <init>(Landroid/widget/TextView;J)V
    .registers 5
    const/4 v0, 0x0
    invoke-direct {p0, p1, p2, p3, v0}, Lone/me/mods/BadgeLoader;-><init>(Landroid/widget/TextView;JZ)V
    return-void
.end method

.method public constructor <init>(Landroid/widget/TextView;JZ)V
    .registers 5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lone/me/mods/BadgeLoader;->view:Landroid/widget/TextView;
    iput-wide p2, p0, Lone/me/mods/BadgeLoader;->id:J
    iput-boolean p4, p0, Lone/me/mods/BadgeLoader;->append:Z
    return-void
.end method

.method public run()V
    .registers 10
    :try_start
    iget-wide v0, p0, Lone/me/mods/BadgeLoader;->id:J
    invoke-static {v0, v1}, Lone/me/mods/BadgeConfig;->getBadgeUrl(J)Ljava/lang/String;
    move-result-object v0
    new-instance v1, Ljava/net/URL;
    invoke-direct {v1, v0}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;
    move-result-object v1
    check-cast v1, Ljava/net/HttpURLConnection;
    const/16 v2, 0x1388
    invoke-virtual {v1, v2}, Ljava/net/URLConnection;->setConnectTimeout(I)V
    invoke-virtual {v1, v2}, Ljava/net/URLConnection;->setReadTimeout(I)V
    const-string v2, "GET"
    invoke-virtual {v1, v2}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;
    move-result-object v2
    new-instance v3, Ljava/util/Scanner;
    invoke-direct {v3, v2}, Ljava/util/Scanner;-><init>(Ljava/io/InputStream;)V
    const-string v4, "\\A"
    invoke-virtual {v3, v4}, Ljava/util/Scanner;->useDelimiter(Ljava/lang/String;)Ljava/util/Scanner;
    invoke-virtual {v3}, Ljava/util/Scanner;->hasNext()Z
    move-result v4
    if-eqz v4, :empty
    invoke-virtual {v3}, Ljava/util/Scanner;->next()Ljava/lang/String;
    move-result-object v4
    goto :parsed
    :empty
    const-string v4, ""
    :parsed
    invoke-virtual {v3}, Ljava/util/Scanner;->close()V
    invoke-virtual {v2}, Ljava/io/InputStream;->close()V
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V
    new-instance v5, Lorg/json/JSONTokener;
    invoke-direct {v5, v4}, Lorg/json/JSONTokener;-><init>(Ljava/lang/String;)V
    invoke-virtual {v5}, Lorg/json/JSONTokener;->nextValue()Ljava/lang/Object;
    move-result-object v6
    instance-of v7, v6, Lorg/json/JSONObject;
    if-eqz v7, :string_role
    check-cast v6, Lorg/json/JSONObject;
    const-string v7, "role"
    const-string v8, ""
    invoke-virtual {v6, v7, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v6
    goto :post
    :string_role
    instance-of v7, v6, Ljava/lang/String;
    if-eqz v7, :no_role
    check-cast v6, Ljava/lang/String;
    goto :post
    :no_role
    const-string v6, ""
    :post
    new-instance v7, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v8
    invoke-direct {v7, v8}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    new-instance v8, Lone/me/mods/BadgeApply;
    iget-object v9, p0, Lone/me/mods/BadgeLoader;->view:Landroid/widget/TextView;
    iget-boolean v7, p0, Lone/me/mods/BadgeLoader;->append:Z
    invoke-direct {v8, v9, v6, v7}, Lone/me/mods/BadgeApply;-><init>(Landroid/widget/TextView;Ljava/lang/String;Z)V
    new-instance v7, Landroid/os/Handler;
    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;
    move-result-object v9
    invoke-direct {v7, v9}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V
    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end
    return-void
    .catch Ljava/lang/Throwable; {:try_start .. :try_end} :failed
    :failed
    move-exception v0
    return-void
.end method
