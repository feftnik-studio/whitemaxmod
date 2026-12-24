.class public final Lone/me/mods/BadgeConfig;
.super Ljava/lang/Object;
.source "BadgeConfig.java"

.field public static final FIREBASE_URL:Ljava/lang/String; = "https://just-max-29d6c-default-rtdb.firebaseio.com/"

.field public static final NODE_BADGES:Ljava/lang/String; = "badges"

.field public static final ROLE_FRIEND:Ljava/lang/String; = "friend"

.field public static final ROLE_TESTER:Ljava/lang/String; = "tester"

.field public static final ROLE_DEVELOPER:Ljava/lang/String; = "developer"

.method private constructor <init>()V
    .registers 1
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static getBadgeUrl(J)Ljava/lang/String;
    .registers 4
    sget-object v0, Lone/me/mods/BadgeConfig;->FIREBASE_URL:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, "badges/"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p0, p1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    const-string v0, ".json"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getRoleTitle(Ljava/lang/String;)Ljava/lang/String;
    .registers 2
    if-eqz p0, :none
    const-string v0, "developer"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :tester
    const-string v0, "разработчиком JustMax"
    return-object v0
    :tester
    const-string v0, "tester"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :friend
    const-string v0, "тестером JustMax"
    return-object v0
    :friend
    const-string v0, "friend"
    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    if-eqz v0, :none
    const-string v0, "другом разработчика JustMax"
    return-object v0
    :none
    const-string v0, ""
    return-object v0
.end method

.method public static getRoleMessage(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4
    invoke-static {p1}, Lone/me/mods/BadgeConfig;->getRoleTitle(Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    invoke-virtual {v0}, Ljava/lang/String;->length()I
    move-result v1
    if-nez v1, :valid
    const-string v0, ""
    return-object v0
    :valid
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, " является "
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    const-string v0, " JustMax"
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method
