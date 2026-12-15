.class final Lcom/android/providers/settings/SettingsProvider$Arguments;
.super Ljava/lang/Object;
.source "SettingsProvider.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/android/providers/settings/SettingsProvider;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Arguments"
.end annotation


# static fields
.field private static final WHERE_PATTERN_NO_PARAM_IN_BRACKETS:Ljava/util/regex/Pattern;

.field private static final WHERE_PATTERN_NO_PARAM_NO_BRACKETS:Ljava/util/regex/Pattern;

.field private static final WHERE_PATTERN_WITH_PARAM_IN_BRACKETS:Ljava/util/regex/Pattern;

.field private static final WHERE_PATTERN_WITH_PARAM_NO_BRACKETS:Ljava/util/regex/Pattern;


# instance fields
.field public final name:Ljava/lang/String;

.field public final table:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .prologue
    .line 2033
    const-string/jumbo v0, "[\\s]*name[\\s]*=[\\s]*\\?[\\s]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 2032
    sput-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_WITH_PARAM_NO_BRACKETS:Ljava/util/regex/Pattern;

    .line 2036
    const-string/jumbo v0, "[\\s]*\\([\\s]*name[\\s]*=[\\s]*\\?[\\s]*\\)[\\s]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 2035
    sput-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_WITH_PARAM_IN_BRACKETS:Ljava/util/regex/Pattern;

    .line 2039
    const-string/jumbo v0, "[\\s]*\\([\\s]*name[\\s]*=[\\s]*[\'\"].*[\'\"][\\s]*\\)[\\s]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 2038
    sput-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_NO_PARAM_IN_BRACKETS:Ljava/util/regex/Pattern;

    .line 2042
    const-string/jumbo v0, "[\\s]*name[\\s]*=[\\s]*[\'\"].*[\'\"][\\s]*"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    .line 2041
    sput-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_NO_PARAM_NO_BRACKETS:Ljava/util/regex/Pattern;

    .line 2031
    return-void
.end method

.method public constructor <init>(Landroid/net/Uri;Ljava/lang/String;[Ljava/lang/String;Z)V
    .locals 4

    .prologue
    const/4 v3, 0x0

    const/4 v2, 0x1

    const/4 v1, 0x0

    .line 2047
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2048
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 2049
    packed-switch v0, :pswitch_data_0

    .line 2085
    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->toSafeString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    .line 2084
    invoke-static {v0, p2, v1}, Lcom/android/providers/settings/EventLogTags;->writeUnsupportedSettingsQuery(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 2086
    const-string/jumbo v0, "Supported SQL:\n  uri content://some_table/some_property with null where and where args\n  uri content://some_table with query name=? and single name as arg\n  uri content://some_table with query name=some_name and null args\n  but got - uri:%1s, where:%2s whereArgs:%3s"

    const/4 v1, 0x3

    new-array v1, v1, [Ljava/lang/Object;

    .line 2090
    aput-object p1, v1, v3

    aput-object p2, v1, v2

    .line 2091
    invoke-static {p3}, Ljava/util/Arrays;->toString([Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x2

    aput-object v2, v1, v3

    .line 2086
    invoke-static {v0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 2092
    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    .line 2051
    :pswitch_0
    if-eqz p2, :cond_2

    .line 2052
    sget-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_WITH_PARAM_NO_BRACKETS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_1

    .line 2053
    sget-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_WITH_PARAM_IN_BRACKETS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    .line 2051
    if-eqz v0, :cond_2

    .line 2054
    :cond_1
    array-length v0, p3

    if-ne v0, v2, :cond_2

    .line 2055
    aget-object v0, p3, v3

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->name:Ljava/lang/String;

    .line 2056
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->name:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/android/providers/settings/SettingsProvider$Arguments;->computeTableForSetting(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->table:Ljava/lang/String;

    .line 2057
    return-void

    .line 2058
    :cond_2
    if-eqz p2, :cond_4

    .line 2059
    sget-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_NO_PARAM_NO_BRACKETS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    if-nez v0, :cond_3

    .line 2060
    sget-object v0, Lcom/android/providers/settings/SettingsProvider$Arguments;->WHERE_PATTERN_NO_PARAM_IN_BRACKETS:Ljava/util/regex/Pattern;

    invoke-virtual {v0, p2}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->matches()Z

    move-result v0

    .line 2058
    if-eqz v0, :cond_4

    .line 2061
    :cond_3
    const-string/jumbo v0, "\'"

    invoke-virtual {p2, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 2062
    const-string/jumbo v1, "\""

    invoke-virtual {p2, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    .line 2061
    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    .line 2063
    const-string/jumbo v1, "\'"

    invoke-virtual {p2, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    .line 2064
    const-string/jumbo v2, "\""

    invoke-virtual {p2, v2}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    .line 2063
    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 2065
    invoke-virtual {p2, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->name:Ljava/lang/String;

    .line 2066
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->name:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/android/providers/settings/SettingsProvider$Arguments;->computeTableForSetting(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->table:Ljava/lang/String;

    .line 2067
    return-void

    .line 2068
    :cond_4
    if-eqz p4, :cond_0

    if-nez p2, :cond_0

    if-nez p3, :cond_0

    .line 2069
    iput-object v1, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->name:Ljava/lang/String;

    .line 2070
    invoke-static {p1, v1}, Lcom/android/providers/settings/SettingsProvider$Arguments;->computeTableForSetting(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->table:Ljava/lang/String;

    .line 2071
    return-void

    .line 2076
    :pswitch_1
    if-nez p2, :cond_0

    if-nez p3, :cond_0

    .line 2077
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->name:Ljava/lang/String;

    .line 2078
    iget-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->name:Ljava/lang/String;

    invoke-static {p1, v0}, Lcom/android/providers/settings/SettingsProvider$Arguments;->computeTableForSetting(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/android/providers/settings/SettingsProvider$Arguments;->table:Ljava/lang/String;

    .line 2079
    return-void

    .line 2049
    :pswitch_data_0
    .packed-switch 0x1
        :pswitch_0
        :pswitch_1
    .end packed-switch
.end method

.method private static computeTableForSetting(Landroid/net/Uri;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .prologue
    .line 2096
    invoke-static {p0}, Lcom/android/providers/settings/SettingsProvider;->-wrap0(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 2098
    if-eqz p1, :cond_3

    .line 2099
    sget-object v1, Lcom/android/providers/settings/SettingsProvider;->sSystemMovedToSecureSettings:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 2100
    const-string/jumbo v0, "secure"

    .line 2103
    :cond_0
    sget-object v1, Lcom/android/providers/settings/SettingsProvider;->sSystemMovedToGlobalSettings:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 2104
    const-string/jumbo v0, "global"

    .line 2107
    :cond_1
    sget-object v1, Lcom/android/providers/settings/SettingsProvider;->sSecureMovedToGlobalSettings:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 2108
    const-string/jumbo v0, "global"

    .line 2111
    :cond_2
    sget-object v1, Lcom/android/providers/settings/SettingsProvider;->sGlobalMovedToSecureSettings:Ljava/util/Set;

    invoke-interface {v1, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2112
    const-string/jumbo v0, "secure"

    .line 2116
    :cond_3
    return-object v0
.end method
