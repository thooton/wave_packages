.class Lcom/android/providers/settings/SettingsProtoDumpUtil;
.super Ljava/lang/Object;
.source "SettingsProtoDumpUtil.java"


# direct methods
.method private constructor <init>()V
    .locals 0

    .prologue
    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static dumpProtoGlobalSettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;)V
    .locals 4

    .prologue
    .line 84
    const-string/jumbo v0, "add_users_when_locked"

    .line 85
    const-wide v2, 0x11100000002L

    .line 83
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 87
    const-string/jumbo v0, "enable_accessibility_global_gesture_enabled"

    .line 88
    const-wide v2, 0x11100000003L

    .line 86
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 90
    const-string/jumbo v0, "airplane_mode_on"

    .line 91
    const-wide v2, 0x11100000004L

    .line 89
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 93
    const-string/jumbo v0, "theater_mode_on"

    .line 94
    const-wide v2, 0x11100000005L

    .line 92
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 96
    const-string/jumbo v0, "bluetooth"

    .line 97
    const-wide v2, 0x11100000006L

    .line 95
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 99
    const-string/jumbo v0, "wifi"

    .line 100
    const-wide v2, 0x11100000007L

    .line 98
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 102
    const-string/jumbo v0, "wimax"

    .line 103
    const-wide v2, 0x11100000008L

    .line 101
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 105
    const-string/jumbo v0, "cell"

    .line 106
    const-wide v2, 0x11100000009L

    .line 104
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 108
    const-string/jumbo v0, "nfc"

    .line 109
    const-wide v2, 0x1110000000aL

    .line 107
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 111
    const-string/jumbo v0, "airplane_mode_radios"

    .line 112
    const-wide v2, 0x1110000000bL

    .line 110
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 114
    const-string/jumbo v0, "airplane_mode_toggleable_radios"

    .line 115
    const-wide v2, 0x1110000000cL

    .line 113
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 117
    const-string/jumbo v0, "bluetooth_disabled_profiles"

    .line 118
    const-wide v2, 0x1110000000dL

    .line 116
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 120
    const-string/jumbo v0, "bluetooth_interoperability_list"

    .line 121
    const-wide v2, 0x1110000000eL

    .line 119
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 123
    const-string/jumbo v0, "wifi_sleep_policy"

    .line 124
    const-wide v2, 0x1110000000fL

    .line 122
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 126
    const-string/jumbo v0, "auto_time"

    .line 127
    const-wide v2, 0x11100000010L

    .line 125
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 129
    const-string/jumbo v0, "auto_time_zone"

    .line 130
    const-wide v2, 0x11100000011L

    .line 128
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 132
    const-string/jumbo v0, "car_dock_sound"

    .line 133
    const-wide v2, 0x11100000012L

    .line 131
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 135
    const-string/jumbo v0, "car_undock_sound"

    .line 136
    const-wide v2, 0x11100000013L

    .line 134
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 138
    const-string/jumbo v0, "desk_dock_sound"

    .line 139
    const-wide v2, 0x11100000014L

    .line 137
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 141
    const-string/jumbo v0, "desk_undock_sound"

    .line 142
    const-wide v2, 0x11100000015L

    .line 140
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 144
    const-string/jumbo v0, "dock_sounds_enabled"

    .line 145
    const-wide v2, 0x11100000016L

    .line 143
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 147
    const-string/jumbo v0, "dock_sounds_enabled_when_accessbility"

    .line 148
    const-wide v2, 0x11100000017L

    .line 146
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 150
    const-string/jumbo v0, "lock_sound"

    .line 151
    const-wide v2, 0x11100000018L

    .line 149
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 153
    const-string/jumbo v0, "unlock_sound"

    .line 154
    const-wide v2, 0x11100000019L

    .line 152
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 156
    const-string/jumbo v0, "trusted_sound"

    .line 157
    const-wide v2, 0x1110000001aL

    .line 155
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 159
    const-string/jumbo v0, "low_battery_sound"

    .line 160
    const-wide v2, 0x1110000001bL

    .line 158
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 162
    const-string/jumbo v0, "power_sounds_enabled"

    .line 163
    const-wide v2, 0x1110000001cL

    .line 161
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 165
    const-string/jumbo v0, "wireless_charging_started_sound"

    .line 166
    const-wide v2, 0x1110000001dL

    .line 164
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 168
    const-string/jumbo v0, "charging_sounds_enabled"

    .line 169
    const-wide v2, 0x1110000001eL

    .line 167
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 171
    const-string/jumbo v0, "stay_on_while_plugged_in"

    .line 172
    const-wide v2, 0x1110000001fL

    .line 170
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 174
    const-string/jumbo v0, "bugreport_in_power_menu"

    .line 175
    const-wide v2, 0x11100000020L

    .line 173
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 177
    const-string/jumbo v0, "adb_enabled"

    .line 178
    const-wide v2, 0x11100000021L

    .line 176
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 180
    const-string/jumbo v0, "debug_view_attributes"

    .line 181
    const-wide v2, 0x11100000022L

    .line 179
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 183
    const-string/jumbo v0, "assisted_gps_enabled"

    .line 184
    const-wide v2, 0x11100000023L

    .line 182
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 186
    const-string/jumbo v0, "bluetooth_on"

    .line 187
    const-wide v2, 0x11100000024L

    .line 185
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 189
    const-string/jumbo v0, "cdma_cell_broadcast_sms"

    .line 190
    const-wide v2, 0x11100000025L

    .line 188
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 192
    const-string/jumbo v0, "roaming_settings"

    .line 193
    const-wide v2, 0x11100000026L

    .line 191
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 195
    const-string/jumbo v0, "subscription_mode"

    .line 196
    const-wide v2, 0x11100000027L

    .line 194
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 198
    const-string/jumbo v0, "data_activity_timeout_mobile"

    .line 199
    const-wide v2, 0x11100000028L

    .line 197
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 201
    const-string/jumbo v0, "data_activity_timeout_wifi"

    .line 202
    const-wide v2, 0x11100000029L

    .line 200
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 204
    const-string/jumbo v0, "data_roaming"

    .line 205
    const-wide v2, 0x1110000002aL

    .line 203
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 207
    const-string/jumbo v0, "mdc_initial_max_retry"

    .line 208
    const-wide v2, 0x1110000002bL

    .line 206
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 210
    const-string/jumbo v0, "force_allow_on_external"

    .line 211
    const-wide v2, 0x1110000002cL

    .line 209
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 213
    const-string/jumbo v0, "force_resizable_activities"

    .line 214
    const-wide v2, 0x1110000002dL

    .line 212
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 216
    const-string/jumbo v0, "enable_freeform_support"

    .line 217
    const-wide v2, 0x1110000002eL

    .line 215
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 219
    const-string/jumbo v0, "development_settings_enabled"

    .line 220
    const-wide v2, 0x1110000002fL

    .line 218
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 222
    const-string/jumbo v0, "device_provisioned"

    .line 223
    const-wide v2, 0x11100000030L

    .line 221
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 225
    const-string/jumbo v0, "device_provisioning_mobile_data"

    .line 226
    const-wide v2, 0x11100000031L

    .line 224
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 228
    const-string/jumbo v0, "display_size_forced"

    .line 229
    const-wide v2, 0x11100000032L

    .line 227
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 231
    const-string/jumbo v0, "display_scaling_force"

    .line 232
    const-wide v2, 0x11100000033L

    .line 230
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 234
    const-string/jumbo v0, "download_manager_max_bytes_over_mobile"

    .line 235
    const-wide v2, 0x11100000034L

    .line 233
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 237
    const-string/jumbo v0, "download_manager_recommended_max_bytes_over_mobile"

    .line 238
    const-wide v2, 0x11100000035L

    .line 236
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 240
    const-string/jumbo v0, "hdmi_control_enabled"

    .line 241
    const-wide v2, 0x11100000036L

    .line 239
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 243
    const-string/jumbo v0, "hdmi_system_audio_control_enabled"

    .line 244
    const-wide v2, 0x11100000037L

    .line 242
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 246
    const-string/jumbo v0, "hdmi_control_auto_wakeup_enabled"

    .line 247
    const-wide v2, 0x11100000038L

    .line 245
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 249
    const-string/jumbo v0, "hdmi_control_auto_device_off_enabled"

    .line 250
    const-wide v2, 0x11100000039L

    .line 248
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 252
    const-string/jumbo v0, "mhl_input_switching_enabled"

    .line 253
    const-wide v2, 0x1110000003aL

    .line 251
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 255
    const-string/jumbo v0, "mhl_power_charge_enabled"

    .line 256
    const-wide v2, 0x1110000003bL

    .line 254
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 258
    const-string/jumbo v0, "mobile_data"

    .line 259
    const-wide v2, 0x1110000003cL

    .line 257
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 261
    const-string/jumbo v0, "mobile_data_always_on"

    .line 262
    const-wide v2, 0x1110000003dL

    .line 260
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 264
    const-string/jumbo v0, "connectivity_metrics_buffer_size"

    .line 265
    const-wide v2, 0x1110000003eL

    .line 263
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 267
    const-string/jumbo v0, "netstats_enabled"

    .line 268
    const-wide v2, 0x1110000003fL

    .line 266
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 270
    const-string/jumbo v0, "netstats_poll_interval"

    .line 271
    const-wide v2, 0x11100000040L

    .line 269
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 273
    const-string/jumbo v0, "netstats_time_cache_max_age"

    .line 274
    const-wide v2, 0x11100000041L

    .line 272
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 276
    const-string/jumbo v0, "netstats_global_alert_bytes"

    .line 277
    const-wide v2, 0x11100000042L

    .line 275
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 279
    const-string/jumbo v0, "netstats_sample_enabled"

    .line 280
    const-wide v2, 0x11100000043L

    .line 278
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 282
    const-string/jumbo v0, "netstats_dev_bucket_duration"

    .line 283
    const-wide v2, 0x11100000044L

    .line 281
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 285
    const-string/jumbo v0, "netstats_dev_persist_bytes"

    .line 286
    const-wide v2, 0x11100000045L

    .line 284
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 288
    const-string/jumbo v0, "netstats_dev_rotate_age"

    .line 289
    const-wide v2, 0x11100000046L

    .line 287
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 291
    const-string/jumbo v0, "netstats_dev_delete_age"

    .line 292
    const-wide v2, 0x11100000047L

    .line 290
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 294
    const-string/jumbo v0, "netstats_uid_bucket_duration"

    .line 295
    const-wide v2, 0x11100000048L

    .line 293
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 297
    const-string/jumbo v0, "netstats_uid_persist_bytes"

    .line 298
    const-wide v2, 0x11100000049L

    .line 296
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 300
    const-string/jumbo v0, "netstats_uid_rotate_age"

    .line 301
    const-wide v2, 0x1110000004aL

    .line 299
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 303
    const-string/jumbo v0, "netstats_uid_delete_age"

    .line 304
    const-wide v2, 0x1110000004bL

    .line 302
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 306
    const-string/jumbo v0, "netstats_uid_tag_bucket_duration"

    .line 307
    const-wide v2, 0x1110000004cL

    .line 305
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 309
    const-string/jumbo v0, "netstats_uid_tag_persist_bytes"

    .line 310
    const-wide v2, 0x1110000004dL

    .line 308
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 312
    const-string/jumbo v0, "netstats_uid_tag_rotate_age"

    .line 313
    const-wide v2, 0x1110000004eL

    .line 311
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 315
    const-string/jumbo v0, "netstats_uid_tag_delete_age"

    .line 316
    const-wide v2, 0x1110000004fL

    .line 314
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 318
    const-string/jumbo v0, "network_preference"

    .line 319
    const-wide v2, 0x11100000050L

    .line 317
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 321
    const-string/jumbo v0, "network_scorer_app"

    .line 322
    const-wide v2, 0x11100000051L

    .line 320
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 324
    const-string/jumbo v0, "nitz_update_diff"

    .line 325
    const-wide v2, 0x11100000052L

    .line 323
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 327
    const-string/jumbo v0, "nitz_update_spacing"

    .line 328
    const-wide v2, 0x11100000053L

    .line 326
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 330
    const-string/jumbo v0, "ntp_server"

    .line 331
    const-wide v2, 0x11100000054L

    .line 329
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 333
    const-string/jumbo v0, "ntp_timeout"

    .line 334
    const-wide v2, 0x11100000055L

    .line 332
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 336
    const-string/jumbo v0, "storage_benchmark_interval"

    .line 337
    const-wide v2, 0x11100000056L

    .line 335
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 339
    const-string/jumbo v0, "dns_resolver_sample_validity_seconds"

    .line 340
    const-wide v2, 0x11100000057L

    .line 338
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 342
    const-string/jumbo v0, "dns_resolver_success_threshold_percent"

    .line 343
    const-wide v2, 0x11100000058L

    .line 341
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 345
    const-string/jumbo v0, "dns_resolver_min_samples"

    .line 346
    const-wide v2, 0x11100000059L

    .line 344
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 348
    const-string/jumbo v0, "dns_resolver_max_samples"

    .line 349
    const-wide v2, 0x1110000005aL

    .line 347
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 351
    const-string/jumbo v0, "ota_disable_automatic_update"

    .line 352
    const-wide v2, 0x1110000005bL

    .line 350
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 354
    const-string/jumbo v0, "package_verifier_enable"

    .line 355
    const-wide v2, 0x1110000005cL

    .line 353
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 357
    const-string/jumbo v0, "verifier_timeout"

    .line 358
    const-wide v2, 0x1110000005dL

    .line 356
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 360
    const-string/jumbo v0, "verifier_default_response"

    .line 361
    const-wide v2, 0x1110000005eL

    .line 359
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 363
    const-string/jumbo v0, "verifier_setting_visible"

    .line 364
    const-wide v2, 0x1110000005fL

    .line 362
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 366
    const-string/jumbo v0, "verifier_verify_adb_installs"

    .line 367
    const-wide v2, 0x11100000060L

    .line 365
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 369
    const-string/jumbo v0, "fstrim_mandatory_interval"

    .line 370
    const-wide v2, 0x11100000061L

    .line 368
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 372
    const-string/jumbo v0, "pdp_watchdog_poll_interval_ms"

    .line 373
    const-wide v2, 0x11100000062L

    .line 371
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 375
    const-string/jumbo v0, "pdp_watchdog_long_poll_interval_ms"

    .line 376
    const-wide v2, 0x11100000063L

    .line 374
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 378
    const-string/jumbo v0, "pdp_watchdog_error_poll_interval_ms"

    .line 379
    const-wide v2, 0x11100000064L

    .line 377
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 381
    const-string/jumbo v0, "pdp_watchdog_trigger_packet_count"

    .line 382
    const-wide v2, 0x11100000065L

    .line 380
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 384
    const-string/jumbo v0, "pdp_watchdog_error_poll_count"

    .line 385
    const-wide v2, 0x11100000066L

    .line 383
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 387
    const-string/jumbo v0, "pdp_watchdog_max_pdp_reset_fail_count"

    .line 388
    const-wide v2, 0x11100000067L

    .line 386
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 390
    const-string/jumbo v0, "sampling_profiler_ms"

    .line 391
    const-wide v2, 0x11100000068L

    .line 389
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 393
    const-string/jumbo v0, "setup_prepaid_data_service_url"

    .line 394
    const-wide v2, 0x11100000069L

    .line 392
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 396
    const-string/jumbo v0, "setup_prepaid_detection_target_url"

    .line 397
    const-wide v2, 0x1110000006aL

    .line 395
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 399
    const-string/jumbo v0, "setup_prepaid_detection_redir_host"

    .line 400
    const-wide v2, 0x1110000006bL

    .line 398
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 402
    const-string/jumbo v0, "sms_outgoing_check_interval_ms"

    .line 403
    const-wide v2, 0x1110000006cL

    .line 401
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 405
    const-string/jumbo v0, "sms_outgoing_check_max_count"

    .line 406
    const-wide v2, 0x1110000006dL

    .line 404
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 408
    const-string/jumbo v0, "sms_short_code_confirmation"

    .line 409
    const-wide v2, 0x1110000006eL

    .line 407
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 411
    const-string/jumbo v0, "sms_short_code_rule"

    .line 412
    const-wide v2, 0x1110000006fL

    .line 410
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 414
    const-string/jumbo v0, "tcp_default_init_rwnd"

    .line 415
    const-wide v2, 0x11100000070L

    .line 413
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 417
    const-string/jumbo v0, "tether_supported"

    .line 418
    const-wide v2, 0x11100000071L

    .line 416
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 420
    const-string/jumbo v0, "tether_dun_required"

    .line 421
    const-wide v2, 0x11100000072L

    .line 419
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 423
    const-string/jumbo v0, "tether_dun_apn"

    .line 424
    const-wide v2, 0x11100000073L

    .line 422
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 426
    const-string/jumbo v0, "carrier_app_whitelist"

    .line 427
    const-wide v2, 0x11100000074L

    .line 425
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 429
    const-string/jumbo v0, "usb_mass_storage_enabled"

    .line 430
    const-wide v2, 0x11100000075L

    .line 428
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 432
    const-string/jumbo v0, "use_google_mail"

    .line 433
    const-wide v2, 0x11100000076L

    .line 431
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 435
    const-string/jumbo v0, "webview_data_reduction_proxy_key"

    .line 436
    const-wide v2, 0x11100000077L

    .line 434
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 438
    const-string/jumbo v0, "webview_fallback_logic_enabled"

    .line 439
    const-wide v2, 0x11100000078L

    .line 437
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 441
    const-string/jumbo v0, "webview_provider"

    .line 442
    const-wide v2, 0x11100000079L

    .line 440
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 444
    const-string/jumbo v0, "webview_multiprocess"

    .line 445
    const-wide v2, 0x1110000007aL

    .line 443
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 447
    const-string/jumbo v0, "network_switch_notification_daily_limit"

    .line 448
    const-wide v2, 0x1110000007bL

    .line 446
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 450
    const-string/jumbo v0, "network_switch_notification_rate_limit_millis"

    .line 451
    const-wide v2, 0x1110000007cL

    .line 449
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 453
    const-string/jumbo v0, "network_avoid_bad_wifi"

    .line 454
    const-wide v2, 0x1110000007dL

    .line 452
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 456
    const-string/jumbo v0, "wifi_display_on"

    .line 457
    const-wide v2, 0x1110000007eL

    .line 455
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 459
    const-string/jumbo v0, "wifi_display_certification_on"

    .line 460
    const-wide v2, 0x1110000007fL

    .line 458
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 462
    const-string/jumbo v0, "wifi_p2p_passive_listen_on"

    .line 463
    const-wide v2, 0x11100000190L

    .line 461
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 465
    const-string/jumbo v0, "wifi_display_wps_config"

    .line 466
    const-wide v2, 0x11100000080L

    .line 464
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 468
    const-string/jumbo v0, "wifi_networks_available_notification_on"

    .line 469
    const-wide v2, 0x11100000081L

    .line 467
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 471
    const-string/jumbo v0, "wimax_networks_available_notification_on"

    .line 472
    const-wide v2, 0x11100000082L

    .line 470
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 474
    const-string/jumbo v0, "wifi_networks_available_repeat_delay"

    .line 475
    const-wide v2, 0x11100000083L

    .line 473
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 477
    const-string/jumbo v0, "wifi_country_code"

    .line 478
    const-wide v2, 0x11100000084L

    .line 476
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 480
    const-string/jumbo v0, "wifi_framework_scan_interval_ms"

    .line 481
    const-wide v2, 0x11100000085L    # 5.79304850999E-312

    .line 479
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 483
    const-string/jumbo v0, "wifi_idle_ms"

    .line 484
    const-wide v2, 0x11100000086L    # 5.793048509997E-312

    .line 482
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 486
    const-string/jumbo v0, "wifi_num_open_networks_kept"

    .line 487
    const-wide v2, 0x11100000087L    # 5.79304851E-312

    .line 485
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 489
    const-string/jumbo v0, "wifi_on"

    .line 490
    const-wide v2, 0x11100000088L    # 5.793048510007E-312

    .line 488
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 492
    const-string/jumbo v0, "wifi_scan_always_enabled"

    .line 493
    const-wide v2, 0x11100000089L

    .line 491
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 495
    const-string/jumbo v0, "wifi_wakeup_enabled"

    .line 496
    const-wide v2, 0x1110000008aL

    .line 494
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 498
    const-string/jumbo v0, "network_recommendations_enabled"

    .line 499
    const-wide v2, 0x1110000008bL

    .line 497
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 501
    const-string/jumbo v0, "network_recommendations_package"

    .line 502
    const-wide v2, 0x1110000011eL

    .line 500
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 504
    const-string/jumbo v0, "ble_scan_always_enabled"

    .line 505
    const-wide v2, 0x1110000008cL

    .line 503
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 507
    const-string/jumbo v0, "wifi_saved_state"

    .line 508
    const-wide v2, 0x1110000008dL

    .line 506
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 510
    const-string/jumbo v0, "wifi_supplicant_scan_interval_ms"

    .line 511
    const-wide v2, 0x1110000008eL

    .line 509
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 513
    const-string/jumbo v0, "wifi_enhanced_auto_join"

    .line 514
    const-wide v2, 0x1110000008fL

    .line 512
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 516
    const-string/jumbo v0, "wifi_network_show_rssi"

    .line 517
    const-wide v2, 0x11100000090L

    .line 515
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 519
    const-string/jumbo v0, "wifi_scan_interval_p2p_connected_ms"

    .line 520
    const-wide v2, 0x11100000091L

    .line 518
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 522
    const-string/jumbo v0, "wifi_watchdog_on"

    .line 523
    const-wide v2, 0x11100000092L

    .line 521
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 525
    const-string/jumbo v0, "wifi_watchdog_poor_network_test_enabled"

    .line 526
    const-wide v2, 0x11100000093L

    .line 524
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 528
    const-string/jumbo v0, "wifi_suspend_optimizations_enabled"

    .line 529
    const-wide v2, 0x11100000094L

    .line 527
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 531
    const-string/jumbo v0, "wifi_verbose_logging_enabled"

    .line 532
    const-wide v2, 0x11100000095L

    .line 530
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 534
    const-string/jumbo v0, "wifi_max_dhcp_retry_count"

    .line 535
    const-wide v2, 0x11100000096L

    .line 533
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 537
    const-string/jumbo v0, "wifi_mobile_data_transition_wakelock_timeout_ms"

    .line 538
    const-wide v2, 0x11100000097L

    .line 536
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 540
    const-string/jumbo v0, "wifi_device_owner_configs_lockdown"

    .line 541
    const-wide v2, 0x11100000098L

    .line 539
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 543
    const-string/jumbo v0, "wifi_frequency_band"

    .line 544
    const-wide v2, 0x11100000099L

    .line 542
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 546
    const-string/jumbo v0, "wifi_p2p_device_name"

    .line 547
    const-wide v2, 0x1110000009aL

    .line 545
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 549
    const-string/jumbo v0, "wifi_reenable_delay"

    .line 550
    const-wide v2, 0x1110000009bL

    .line 548
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 552
    const-string/jumbo v0, "wifi_ephemeral_out_of_range_timeout_ms"

    .line 553
    const-wide v2, 0x1110000009cL

    .line 551
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 555
    const-string/jumbo v0, "data_stall_alarm_non_aggressive_delay_in_ms"

    .line 556
    const-wide v2, 0x1110000009dL

    .line 554
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 558
    const-string/jumbo v0, "data_stall_alarm_aggressive_delay_in_ms"

    .line 559
    const-wide v2, 0x1110000009eL

    .line 557
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 561
    const-string/jumbo v0, "provisioning_apn_alarm_delay_in_ms"

    .line 562
    const-wide v2, 0x1110000009fL

    .line 560
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 564
    const-string/jumbo v0, "gprs_register_check_period_ms"

    .line 565
    const-wide v2, 0x111000000a0L

    .line 563
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 567
    const-string/jumbo v0, "wtf_is_fatal"

    .line 568
    const-wide v2, 0x111000000a1L

    .line 566
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 570
    const-string/jumbo v0, "mode_ringer"

    .line 571
    const-wide v2, 0x111000000a2L

    .line 569
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 573
    const-string/jumbo v0, "overlay_display_devices"

    .line 574
    const-wide v2, 0x111000000a3L

    .line 572
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 576
    const-string/jumbo v0, "battery_discharge_duration_threshold"

    .line 577
    const-wide v2, 0x111000000a4L

    .line 575
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 579
    const-string/jumbo v0, "battery_discharge_threshold"

    .line 580
    const-wide v2, 0x111000000a5L

    .line 578
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 582
    const-string/jumbo v0, "send_action_app_error"

    .line 583
    const-wide v2, 0x111000000a6L

    .line 581
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 585
    const-string/jumbo v0, "dropbox_age_seconds"

    .line 586
    const-wide v2, 0x111000000a7L

    .line 584
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 588
    const-string/jumbo v0, "dropbox_max_files"

    .line 589
    const-wide v2, 0x111000000a8L

    .line 587
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 591
    const-string/jumbo v0, "dropbox_quota_kb"

    .line 592
    const-wide v2, 0x111000000a9L

    .line 590
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 594
    const-string/jumbo v0, "dropbox_quota_percent"

    .line 595
    const-wide v2, 0x111000000aaL

    .line 593
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 597
    const-string/jumbo v0, "dropbox_reserve_percent"

    .line 598
    const-wide v2, 0x111000000abL

    .line 596
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 600
    const-string/jumbo v0, "dropbox:"

    .line 601
    const-wide v2, 0x111000000acL

    .line 599
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 603
    const-string/jumbo v0, "logcat_for_"

    .line 604
    const-wide v2, 0x111000000adL

    .line 602
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 606
    const-string/jumbo v0, "sys_free_storage_log_interval"

    .line 607
    const-wide v2, 0x111000000aeL

    .line 605
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 609
    const-string/jumbo v0, "disk_free_change_reporting_threshold"

    .line 610
    const-wide v2, 0x111000000afL

    .line 608
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 612
    const-string/jumbo v0, "sys_storage_threshold_percentage"

    .line 613
    const-wide v2, 0x111000000b0L

    .line 611
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 615
    const-string/jumbo v0, "sys_storage_threshold_max_bytes"

    .line 616
    const-wide v2, 0x111000000b1L

    .line 614
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 618
    const-string/jumbo v0, "sys_storage_full_threshold_bytes"

    .line 619
    const-wide v2, 0x111000000b2L

    .line 617
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 621
    const-string/jumbo v0, "sync_max_retry_delay_in_seconds"

    .line 622
    const-wide v2, 0x111000000b3L

    .line 620
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 624
    const-string/jumbo v0, "connectivity_change_delay"

    .line 625
    const-wide v2, 0x111000000b4L

    .line 623
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 627
    const-string/jumbo v0, "connectivity_sampling_interval_in_seconds"

    .line 628
    const-wide v2, 0x111000000b5L

    .line 626
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 630
    const-string/jumbo v0, "pac_change_delay"

    .line 631
    const-wide v2, 0x111000000b6L

    .line 629
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 633
    const-string/jumbo v0, "captive_portal_mode"

    .line 634
    const-wide v2, 0x111000000b7L

    .line 632
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 636
    const-string/jumbo v0, "captive_portal_server"

    .line 637
    const-wide v2, 0x111000000b8L

    .line 635
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 639
    const-string/jumbo v0, "captive_portal_https_url"

    .line 640
    const-wide v2, 0x111000000b9L

    .line 638
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 642
    const-string/jumbo v0, "captive_portal_http_url"

    .line 643
    const-wide v2, 0x111000000baL

    .line 641
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 645
    const-string/jumbo v0, "captive_portal_fallback_url"

    .line 646
    const-wide v2, 0x111000000bbL

    .line 644
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 648
    const-string/jumbo v0, "captive_portal_use_https"

    .line 649
    const-wide v2, 0x111000000bcL

    .line 647
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 651
    const-string/jumbo v0, "captive_portal_user_agent"

    .line 652
    const-wide v2, 0x111000000bdL

    .line 650
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 654
    const-string/jumbo v0, "nsd_on"

    .line 655
    const-wide v2, 0x111000000beL

    .line 653
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 657
    const-string/jumbo v0, "set_install_location"

    .line 658
    const-wide v2, 0x111000000bfL

    .line 656
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 660
    const-string/jumbo v0, "default_install_location"

    .line 661
    const-wide v2, 0x111000000c0L

    .line 659
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 663
    const-string/jumbo v0, "inet_condition_debounce_up_delay"

    .line 664
    const-wide v2, 0x111000000c1L

    .line 662
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 666
    const-string/jumbo v0, "inet_condition_debounce_down_delay"

    .line 667
    const-wide v2, 0x111000000c2L

    .line 665
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 669
    const-string/jumbo v0, "read_external_storage_enforced_default"

    .line 670
    const-wide v2, 0x111000000c3L

    .line 668
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 672
    const-string/jumbo v0, "http_proxy"

    .line 673
    const-wide v2, 0x111000000c4L

    .line 671
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 675
    const-string/jumbo v0, "global_http_proxy_host"

    .line 676
    const-wide v2, 0x111000000c5L

    .line 674
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 678
    const-string/jumbo v0, "global_http_proxy_port"

    .line 679
    const-wide v2, 0x111000000c6L

    .line 677
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 681
    const-string/jumbo v0, "global_http_proxy_exclusion_list"

    .line 682
    const-wide v2, 0x111000000c7L

    .line 680
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 684
    const-string/jumbo v0, "global_proxy_pac_url"

    .line 685
    const-wide v2, 0x111000000c8L

    .line 683
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 687
    const-string/jumbo v0, "set_global_http_proxy"

    .line 688
    const-wide v2, 0x111000000c9L

    .line 686
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 690
    const-string/jumbo v0, "default_dns_server"

    .line 691
    const-wide v2, 0x111000000caL

    .line 689
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 693
    const-string/jumbo v0, "bluetooth_headset_priority_"

    .line 694
    const-wide v2, 0x111000000cbL

    .line 692
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 696
    const-string/jumbo v0, "bluetooth_a2dp_sink_priority_"

    .line 697
    const-wide v2, 0x111000000ccL

    .line 695
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 699
    const-string/jumbo v0, "bluetooth_a2dp_src_priority_"

    .line 700
    const-wide v2, 0x111000000cdL

    .line 698
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 702
    const-string/jumbo v0, "bluetooth_a2dp_supports_optional_codecs_"

    .line 703
    const-wide v2, 0x1110000011fL

    .line 701
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 705
    const-string/jumbo v0, "bluetooth_a2dp_optional_codecs_enabled_"

    .line 706
    const-wide v2, 0x11100000120L

    .line 704
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 708
    const-string/jumbo v0, "bluetooth_input_device_priority_"

    .line 709
    const-wide v2, 0x111000000ceL

    .line 707
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 711
    const-string/jumbo v0, "bluetooth_map_priority_"

    .line 712
    const-wide v2, 0x111000000cfL

    .line 710
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 714
    const-string/jumbo v0, "bluetooth_map_client_priority_"

    .line 715
    const-wide v2, 0x111000000d0L

    .line 713
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 717
    const-string/jumbo v0, "bluetooth_pbap_client_priority_"

    .line 718
    const-wide v2, 0x111000000d1L

    .line 716
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 720
    const-string/jumbo v0, "bluetooth_sap_priority_"

    .line 721
    const-wide v2, 0x111000000d2L

    .line 719
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 723
    const-string/jumbo v0, "bluetooth_pan_priority_"

    .line 724
    const-wide v2, 0x111000000d3L

    .line 722
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 726
    const-string/jumbo v0, "device_idle_constants"

    .line 727
    const-wide v2, 0x111000000d4L

    .line 725
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 729
    const-string/jumbo v0, "device_idle_constants_watch"

    .line 730
    const-wide v2, 0x111000000d5L

    .line 728
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 732
    const-string/jumbo v0, "app_idle_constants"

    .line 733
    const-wide v2, 0x111000000d6L

    .line 731
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 735
    const-string/jumbo v0, "alarm_manager_constants"

    .line 736
    const-wide v2, 0x111000000d7L

    .line 734
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 738
    const-string/jumbo v0, "job_scheduler_constants"

    .line 739
    const-wide v2, 0x111000000d8L

    .line 737
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 741
    const-string/jumbo v0, "shortcut_manager_constants"

    .line 742
    const-wide v2, 0x111000000d9L

    .line 740
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 744
    const-string/jumbo v0, "window_animation_scale"

    .line 745
    const-wide v2, 0x111000000daL

    .line 743
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 747
    const-string/jumbo v0, "transition_animation_scale"

    .line 748
    const-wide v2, 0x111000000dbL

    .line 746
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 750
    const-string/jumbo v0, "animator_duration_scale"

    .line 751
    const-wide v2, 0x111000000dcL

    .line 749
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 753
    const-string/jumbo v0, "fancy_ime_animations"

    .line 754
    const-wide v2, 0x111000000ddL

    .line 752
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 756
    const-string/jumbo v0, "compatibility_mode"

    .line 757
    const-wide v2, 0x111000000deL

    .line 755
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 759
    const-string/jumbo v0, "emergency_tone"

    .line 760
    const-wide v2, 0x111000000dfL

    .line 758
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 762
    const-string/jumbo v0, "call_auto_retry"

    .line 763
    const-wide v2, 0x111000000e0L

    .line 761
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 765
    const-string/jumbo v0, "emergency_affordance_needed"

    .line 766
    const-wide v2, 0x111000000e1L

    .line 764
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 768
    const-string/jumbo v0, "preferred_network_mode"

    .line 769
    const-wide v2, 0x111000000e2L

    .line 767
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 771
    const-string/jumbo v0, "debug_app"

    .line 772
    const-wide v2, 0x111000000e3L

    .line 770
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 774
    const-string/jumbo v0, "wait_for_debugger"

    .line 775
    const-wide v2, 0x111000000e4L

    .line 773
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 777
    const-string/jumbo v0, "low_power"

    .line 778
    const-wide v2, 0x111000000e5L

    .line 776
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 780
    const-string/jumbo v0, "low_power_trigger_level"

    .line 781
    const-wide v2, 0x111000000e6L

    .line 779
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 783
    const-string/jumbo v0, "always_finish_activities"

    .line 784
    const-wide v2, 0x111000000e7L

    .line 782
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 786
    const-string/jumbo v0, "dock_audio_media_enabled"

    .line 787
    const-wide v2, 0x111000000e8L

    .line 785
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 789
    const-string/jumbo v0, "encoded_surround_output"

    .line 790
    const-wide v2, 0x111000000e9L

    .line 788
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 792
    const-string/jumbo v0, "audio_safe_volume_state"

    .line 793
    const-wide v2, 0x111000000eaL

    .line 791
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 795
    const-string/jumbo v0, "tzinfo_content_url"

    .line 796
    const-wide v2, 0x111000000ebL

    .line 794
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 798
    const-string/jumbo v0, "tzinfo_metadata_url"

    .line 799
    const-wide v2, 0x111000000ecL

    .line 797
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 801
    const-string/jumbo v0, "selinux_content_url"

    .line 802
    const-wide v2, 0x111000000edL

    .line 800
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 804
    const-string/jumbo v0, "selinux_metadata_url"

    .line 805
    const-wide v2, 0x111000000eeL

    .line 803
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 807
    const-string/jumbo v0, "sms_short_codes_content_url"

    .line 808
    const-wide v2, 0x111000000efL

    .line 806
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 810
    const-string/jumbo v0, "sms_short_codes_metadata_url"

    .line 811
    const-wide v2, 0x111000000f0L

    .line 809
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 813
    const-string/jumbo v0, "apn_db_content_url"

    .line 814
    const-wide v2, 0x111000000f1L

    .line 812
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 816
    const-string/jumbo v0, "apn_db_metadata_url"

    .line 817
    const-wide v2, 0x111000000f2L

    .line 815
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 819
    const-string/jumbo v0, "cert_pin_content_url"

    .line 820
    const-wide v2, 0x111000000f3L

    .line 818
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 822
    const-string/jumbo v0, "cert_pin_metadata_url"

    .line 823
    const-wide v2, 0x111000000f4L

    .line 821
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 825
    const-string/jumbo v0, "intent_firewall_content_url"

    .line 826
    const-wide v2, 0x111000000f5L

    .line 824
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 828
    const-string/jumbo v0, "intent_firewall_metadata_url"

    .line 829
    const-wide v2, 0x111000000f6L

    .line 827
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 831
    const-string/jumbo v0, "selinux_status"

    .line 832
    const-wide v2, 0x111000000f7L

    .line 830
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 834
    const-string/jumbo v0, "debug.force_rtl"

    .line 835
    const-wide v2, 0x111000000f8L

    .line 833
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 837
    const-string/jumbo v0, "low_battery_sound_timeout"

    .line 838
    const-wide v2, 0x111000000f9L

    .line 836
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 840
    const-string/jumbo v0, "wifi_bounce_delay_override_ms"

    .line 841
    const-wide v2, 0x111000000faL

    .line 839
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 843
    const-string/jumbo v0, "policy_control"

    .line 844
    const-wide v2, 0x111000000fbL

    .line 842
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 846
    const-string/jumbo v0, "zen_mode"

    .line 847
    const-wide v2, 0x111000000fcL

    .line 845
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 849
    const-string/jumbo v0, "zen_mode_ringer_level"

    .line 850
    const-wide v2, 0x111000000fdL

    .line 848
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 852
    const-string/jumbo v0, "zen_mode_config_etag"

    .line 853
    const-wide v2, 0x111000000feL

    .line 851
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 855
    const-string/jumbo v0, "heads_up_notifications_enabled"

    .line 856
    const-wide v2, 0x111000000ffL

    .line 854
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 858
    const-string/jumbo v0, "device_name"

    .line 859
    const-wide v2, 0x11100000100L

    .line 857
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 861
    const-string/jumbo v0, "network_scoring_provisioned"

    .line 862
    const-wide v2, 0x11100000101L

    .line 860
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 864
    const-string/jumbo v0, "require_password_to_decrypt"

    .line 865
    const-wide v2, 0x11100000102L

    .line 863
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 867
    const-string/jumbo v0, "volte_vt_enabled"

    .line 868
    const-wide v2, 0x11100000103L

    .line 866
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 870
    const-string/jumbo v0, "vt_ims_enabled"

    .line 871
    const-wide v2, 0x11100000104L

    .line 869
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 873
    const-string/jumbo v0, "wfc_ims_enabled"

    .line 874
    const-wide v2, 0x11100000105L

    .line 872
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 876
    const-string/jumbo v0, "wfc_ims_mode"

    .line 877
    const-wide v2, 0x11100000106L

    .line 875
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 879
    const-string/jumbo v0, "wfc_ims_roaming_mode"

    .line 880
    const-wide v2, 0x11100000107L

    .line 878
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 882
    const-string/jumbo v0, "wfc_ims_roaming_enabled"

    .line 883
    const-wide v2, 0x11100000108L

    .line 881
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 885
    const-string/jumbo v0, "lte_service_forced"

    .line 886
    const-wide v2, 0x11100000109L

    .line 884
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 888
    const-string/jumbo v0, "ephemeral_cookie_max_size_bytes"

    .line 889
    const-wide v2, 0x1110000010aL

    .line 887
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 891
    const-string/jumbo v0, "enable_ephemeral_feature"

    .line 892
    const-wide v2, 0x1110000010bL

    .line 890
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 894
    const-string/jumbo v0, "uninstalled_instant_app_min_cache_period"

    .line 895
    const-wide v2, 0x11100000122L

    .line 893
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 897
    const-string/jumbo v0, "uninstalled_instant_app_max_cache_period"

    .line 898
    const-wide v2, 0x11100000123L

    .line 896
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 900
    const-string/jumbo v0, "installed_instant_app_min_cache_period"

    .line 901
    const-wide v2, 0x1110000010cL

    .line 899
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 903
    const-string/jumbo v0, "installed_instant_app_max_cache_period"

    .line 904
    const-wide v2, 0x11100000121L

    .line 902
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 906
    const-string/jumbo v0, "unused_static_shared_lib_min_cache_period"

    .line 907
    const-wide v2, 0x11100000124L

    .line 905
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 909
    const-string/jumbo v0, "allow_user_switching_when_system_user_locked"

    .line 910
    const-wide v2, 0x1110000010dL

    .line 908
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 912
    const-string/jumbo v0, "boot_count"

    .line 913
    const-wide v2, 0x1110000010eL

    .line 911
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 915
    const-string/jumbo v0, "safe_boot_disallowed"

    .line 916
    const-wide v2, 0x1110000010fL

    .line 914
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 918
    const-string/jumbo v0, "device_demo_mode"

    .line 919
    const-wide v2, 0x11100000110L

    .line 917
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 921
    const-string/jumbo v0, "database_downgrade_reason"

    .line 922
    const-wide v2, 0x11100000112L

    .line 920
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 924
    const-string/jumbo v0, "contacts_database_wal_enabled"

    .line 925
    const-wide v2, 0x11100000113L

    .line 923
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 927
    const-string/jumbo v0, "multi_sim_voice_call"

    .line 928
    const-wide v2, 0x11100000114L

    .line 926
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 930
    const-string/jumbo v0, "multi_sim_voice_prompt"

    .line 931
    const-wide v2, 0x11100000115L

    .line 929
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 933
    const-string/jumbo v0, "multi_sim_data_call"

    .line 934
    const-wide v2, 0x11100000116L

    .line 932
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 936
    const-string/jumbo v0, "multi_sim_sms"

    .line 937
    const-wide v2, 0x11100000117L

    .line 935
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 939
    const-string/jumbo v0, "multi_sim_sms_prompt"

    .line 940
    const-wide v2, 0x11100000118L

    .line 938
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 942
    const-string/jumbo v0, "new_contact_aggregator"

    .line 943
    const-wide v2, 0x11100000119L

    .line 941
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 945
    const-string/jumbo v0, "contact_metadata_sync_enabled"

    .line 946
    const-wide v2, 0x1110000011aL

    .line 944
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 948
    const-string/jumbo v0, "enable_cellular_on_boot"

    .line 949
    const-wide v2, 0x1110000011bL

    .line 947
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 951
    const-string/jumbo v0, "max_notification_enqueue_rate"

    .line 952
    const-wide v2, 0x1110000011cL

    .line 950
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 954
    const-string/jumbo v0, "cell_on"

    .line 955
    const-wide v2, 0x1110000011dL

    .line 953
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 956
    return-void
.end method

.method static dumpProtoLocked(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Landroid/util/proto/ProtoOutputStream;)V
    .locals 6

    .prologue
    const/4 v0, 0x0

    .line 38
    invoke-virtual {p0, v0, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v1

    .line 40
    const-wide v2, 0x11100000002L

    invoke-virtual {p1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 41
    invoke-static {v1, p1}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpProtoGlobalSettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;)V

    .line 42
    invoke-virtual {p1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 45
    invoke-virtual {p0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getKnownUsersLocked()Landroid/util/SparseBooleanArray;

    move-result-object v1

    .line 46
    invoke-virtual {v1}, Landroid/util/SparseBooleanArray;->size()I

    move-result v2

    .line 47
    :goto_0
    if-ge v0, v2, :cond_0

    .line 48
    const-wide v4, 0x21100000001L

    invoke-virtual {p1, v4, v5}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v4

    .line 50
    invoke-virtual {v1, v0}, Landroid/util/SparseBooleanArray;->keyAt(I)I

    move-result v3

    invoke-static {v3}, Landroid/os/UserHandle;->of(I)Landroid/os/UserHandle;

    move-result-object v3

    .line 49
    invoke-static {p0, v3, p1}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpProtoUserSettingsLocked(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Landroid/os/UserHandle;Landroid/util/proto/ProtoOutputStream;)V

    .line 51
    invoke-virtual {p1, v4, v5}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 47
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 53
    :cond_0
    return-void
.end method

.method static dumpProtoSecureSettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;)V
    .locals 4

    .prologue
    .line 979
    const-string/jumbo v0, "android_id"

    .line 980
    const-wide v2, 0x11100000002L

    .line 978
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 982
    const-string/jumbo v0, "default_input_method"

    .line 983
    const-wide v2, 0x11100000003L

    .line 981
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 985
    const-string/jumbo v0, "selected_input_method_subtype"

    .line 986
    const-wide v2, 0x11100000004L

    .line 984
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 988
    const-string/jumbo v0, "input_methods_subtype_history"

    .line 989
    const-wide v2, 0x11100000005L

    .line 987
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 991
    const-string/jumbo v0, "input_method_selector_visibility"

    .line 992
    const-wide v2, 0x11100000006L

    .line 990
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 994
    const-string/jumbo v0, "voice_interaction_service"

    .line 995
    const-wide v2, 0x11100000007L

    .line 993
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 997
    const-string/jumbo v0, "autofill_service"

    .line 998
    const-wide v2, 0x11100000008L

    .line 996
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1000
    const-string/jumbo v0, "user_setup_complete"

    .line 1001
    const-wide v2, 0x1110000000aL

    .line 999
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1003
    const-string/jumbo v0, "suggested.completed_category."

    .line 1004
    const-wide v2, 0x1110000000bL

    .line 1002
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1006
    const-string/jumbo v0, "enabled_input_methods"

    .line 1007
    const-wide v2, 0x1110000000cL

    .line 1005
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1009
    const-string/jumbo v0, "disabled_system_input_methods"

    .line 1010
    const-wide v2, 0x1110000000dL

    .line 1008
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1012
    const-string/jumbo v0, "show_ime_with_hard_keyboard"

    .line 1013
    const-wide v2, 0x1110000000eL

    .line 1011
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1015
    const-string/jumbo v0, "always_on_vpn_app"

    .line 1016
    const-wide v2, 0x1110000000fL

    .line 1014
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1018
    const-string/jumbo v0, "always_on_vpn_lockdown"

    .line 1019
    const-wide v2, 0x11100000010L

    .line 1017
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1021
    const-string/jumbo v0, "install_non_market_apps"

    .line 1022
    const-wide v2, 0x11100000011L

    .line 1020
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1024
    const-string/jumbo v0, "location_mode"

    .line 1025
    const-wide v2, 0x11100000012L

    .line 1023
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1027
    const-string/jumbo v0, "location_previous_mode"

    .line 1028
    const-wide v2, 0x11100000013L

    .line 1026
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1030
    const-string/jumbo v0, "lock_to_app_exit_locked"

    .line 1031
    const-wide v2, 0x11100000014L

    .line 1029
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1033
    const-string/jumbo v0, "lock_screen_lock_after_timeout"

    .line 1034
    const-wide v2, 0x11100000015L

    .line 1032
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1036
    const-string/jumbo v0, "lock_screen_allow_remote_input"

    .line 1037
    const-wide v2, 0x11100000016L

    .line 1035
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1039
    const-string/jumbo v0, "show_note_about_notification_hiding"

    .line 1040
    const-wide v2, 0x11100000017L

    .line 1038
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1042
    const-string/jumbo v0, "trust_agents_initialized"

    .line 1043
    const-wide v2, 0x11100000018L

    .line 1041
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1045
    const-string/jumbo v0, "parental_control_enabled"

    .line 1046
    const-wide v2, 0x11100000019L

    .line 1044
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1048
    const-string/jumbo v0, "parental_control_last_update"

    .line 1049
    const-wide v2, 0x1110000001aL

    .line 1047
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1051
    const-string/jumbo v0, "parental_control_redirect_url"

    .line 1052
    const-wide v2, 0x1110000001bL

    .line 1050
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1054
    const-string/jumbo v0, "settings_classname"

    .line 1055
    const-wide v2, 0x1110000001cL

    .line 1053
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1057
    const-string/jumbo v0, "accessibility_enabled"

    .line 1058
    const-wide v2, 0x1110000001dL

    .line 1056
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1060
    const-string/jumbo v0, "touch_exploration_enabled"

    .line 1061
    const-wide v2, 0x1110000001eL

    .line 1059
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1063
    const-string/jumbo v0, "enabled_accessibility_services"

    .line 1064
    const-wide v2, 0x1110000001fL

    .line 1062
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1066
    const-string/jumbo v0, "touch_exploration_granted_accessibility_services"

    .line 1067
    const-wide v2, 0x11100000020L

    .line 1065
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1069
    const-string/jumbo v0, "speak_password"

    .line 1070
    const-wide v2, 0x11100000021L

    .line 1068
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1072
    const-string/jumbo v0, "high_text_contrast_enabled"

    .line 1073
    const-wide v2, 0x11100000022L

    .line 1071
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1075
    const-string/jumbo v0, "accessibility_display_magnification_enabled"

    .line 1076
    const-wide v2, 0x11100000026L

    .line 1074
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1078
    const-string/jumbo v0, "accessibility_display_magnification_scale"

    .line 1079
    const-wide v2, 0x11100000027L

    .line 1077
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1081
    const-string/jumbo v0, "accessibility_soft_keyboard_mode"

    .line 1082
    const-wide v2, 0x11100000028L

    .line 1080
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1084
    const-string/jumbo v0, "accessibility_captioning_enabled"

    .line 1085
    const-wide v2, 0x11100000029L

    .line 1083
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1087
    const-string/jumbo v0, "accessibility_captioning_locale"

    .line 1088
    const-wide v2, 0x1110000002aL

    .line 1086
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1090
    const-string/jumbo v0, "accessibility_captioning_preset"

    .line 1091
    const-wide v2, 0x1110000002bL

    .line 1089
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1093
    const-string/jumbo v0, "accessibility_captioning_background_color"

    .line 1094
    const-wide v2, 0x1110000002cL

    .line 1092
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1096
    const-string/jumbo v0, "accessibility_captioning_foreground_color"

    .line 1097
    const-wide v2, 0x1110000002dL

    .line 1095
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1099
    const-string/jumbo v0, "accessibility_captioning_edge_type"

    .line 1100
    const-wide v2, 0x1110000002eL

    .line 1098
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1102
    const-string/jumbo v0, "accessibility_captioning_edge_color"

    .line 1103
    const-wide v2, 0x1110000002fL

    .line 1101
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1105
    const-string/jumbo v0, "accessibility_captioning_window_color"

    .line 1106
    const-wide v2, 0x11100000030L

    .line 1104
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1108
    const-string/jumbo v0, "accessibility_captioning_typeface"

    .line 1109
    const-wide v2, 0x11100000031L

    .line 1107
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1111
    const-string/jumbo v0, "accessibility_captioning_font_scale"

    .line 1112
    const-wide v2, 0x11100000032L

    .line 1110
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1114
    const-string/jumbo v0, "accessibility_display_inversion_enabled"

    .line 1115
    const-wide v2, 0x11100000033L

    .line 1113
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1117
    const-string/jumbo v0, "accessibility_display_daltonizer_enabled"

    .line 1118
    const-wide v2, 0x11100000034L

    .line 1116
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1120
    const-string/jumbo v0, "accessibility_display_daltonizer"

    .line 1121
    const-wide v2, 0x11100000035L

    .line 1119
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1123
    const-string/jumbo v0, "accessibility_autoclick_enabled"

    .line 1124
    const-wide v2, 0x11100000036L

    .line 1122
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1126
    const-string/jumbo v0, "accessibility_autoclick_delay"

    .line 1127
    const-wide v2, 0x11100000037L

    .line 1125
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1129
    const-string/jumbo v0, "accessibility_large_pointer_icon"

    .line 1130
    const-wide v2, 0x11100000038L

    .line 1128
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1132
    const-string/jumbo v0, "long_press_timeout"

    .line 1133
    const-wide v2, 0x11100000039L

    .line 1131
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1135
    const-string/jumbo v0, "multi_press_timeout"

    .line 1136
    const-wide v2, 0x1110000003aL

    .line 1134
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1138
    const-string/jumbo v0, "enabled_print_services"

    .line 1139
    const-wide v2, 0x1110000003bL

    .line 1137
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1141
    const-string/jumbo v0, "disabled_print_services"

    .line 1142
    const-wide v2, 0x1110000003cL

    .line 1140
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1144
    const-string/jumbo v0, "display_density_forced"

    .line 1145
    const-wide v2, 0x1110000003dL

    .line 1143
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1147
    const-string/jumbo v0, "tts_default_rate"

    .line 1148
    const-wide v2, 0x1110000003eL

    .line 1146
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1150
    const-string/jumbo v0, "tts_default_pitch"

    .line 1151
    const-wide v2, 0x1110000003fL

    .line 1149
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1153
    const-string/jumbo v0, "tts_default_synth"

    .line 1154
    const-wide v2, 0x11100000040L

    .line 1152
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1156
    const-string/jumbo v0, "tts_default_locale"

    .line 1157
    const-wide v2, 0x11100000041L

    .line 1155
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1159
    const-string/jumbo v0, "tts_enabled_plugins"

    .line 1160
    const-wide v2, 0x11100000042L

    .line 1158
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1162
    const-string/jumbo v0, "connectivity_release_pending_intent_delay_ms"

    .line 1163
    const-wide v2, 0x11100000043L

    .line 1161
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1165
    const-string/jumbo v0, "allowed_geolocation_origins"

    .line 1166
    const-wide v2, 0x11100000044L

    .line 1164
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1168
    const-string/jumbo v0, "preferred_tty_mode"

    .line 1169
    const-wide v2, 0x11100000045L

    .line 1167
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1171
    const-string/jumbo v0, "enhanced_voice_privacy_enabled"

    .line 1172
    const-wide v2, 0x11100000046L

    .line 1170
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1174
    const-string/jumbo v0, "tty_mode_enabled"

    .line 1175
    const-wide v2, 0x11100000047L

    .line 1173
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1177
    const-string/jumbo v0, "backup_enabled"

    .line 1178
    const-wide v2, 0x11100000048L

    .line 1176
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1180
    const-string/jumbo v0, "backup_auto_restore"

    .line 1181
    const-wide v2, 0x11100000049L

    .line 1179
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1183
    const-string/jumbo v0, "backup_provisioned"

    .line 1184
    const-wide v2, 0x1110000004aL

    .line 1182
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1186
    const-string/jumbo v0, "backup_transport"

    .line 1187
    const-wide v2, 0x1110000004bL

    .line 1185
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1189
    const-string/jumbo v0, "last_setup_shown"

    .line 1190
    const-wide v2, 0x1110000004cL

    .line 1188
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1192
    const-string/jumbo v0, "search_global_search_activity"

    .line 1193
    const-wide v2, 0x1110000004dL

    .line 1191
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1195
    const-string/jumbo v0, "search_num_promoted_sources"

    .line 1196
    const-wide v2, 0x1110000004eL

    .line 1194
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1198
    const-string/jumbo v0, "search_max_results_to_display"

    .line 1199
    const-wide v2, 0x1110000004fL

    .line 1197
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1201
    const-string/jumbo v0, "search_max_results_per_source"

    .line 1202
    const-wide v2, 0x11100000050L

    .line 1200
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1204
    const-string/jumbo v0, "search_web_results_override_limit"

    .line 1205
    const-wide v2, 0x11100000051L

    .line 1203
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1207
    const-string/jumbo v0, "search_promoted_source_deadline_millis"

    .line 1208
    const-wide v2, 0x11100000052L

    .line 1206
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1210
    const-string/jumbo v0, "search_source_timeout_millis"

    .line 1211
    const-wide v2, 0x11100000053L

    .line 1209
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1213
    const-string/jumbo v0, "search_prefill_millis"

    .line 1214
    const-wide v2, 0x11100000054L

    .line 1212
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1216
    const-string/jumbo v0, "search_max_stat_age_millis"

    .line 1217
    const-wide v2, 0x11100000055L

    .line 1215
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1219
    const-string/jumbo v0, "search_max_source_event_age_millis"

    .line 1220
    const-wide v2, 0x11100000056L

    .line 1218
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1222
    const-string/jumbo v0, "search_min_impressions_for_source_ranking"

    .line 1223
    const-wide v2, 0x11100000057L

    .line 1221
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1225
    const-string/jumbo v0, "search_min_clicks_for_source_ranking"

    .line 1226
    const-wide v2, 0x11100000058L

    .line 1224
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1228
    const-string/jumbo v0, "search_max_shortcuts_returned"

    .line 1229
    const-wide v2, 0x11100000059L

    .line 1227
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1231
    const-string/jumbo v0, "search_query_thread_core_pool_size"

    .line 1232
    const-wide v2, 0x1110000005aL

    .line 1230
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1234
    const-string/jumbo v0, "search_query_thread_max_pool_size"

    .line 1235
    const-wide v2, 0x1110000005bL

    .line 1233
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1237
    const-string/jumbo v0, "search_shortcut_refresh_core_pool_size"

    .line 1238
    const-wide v2, 0x1110000005cL

    .line 1236
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1240
    const-string/jumbo v0, "search_shortcut_refresh_max_pool_size"

    .line 1241
    const-wide v2, 0x1110000005dL

    .line 1239
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1243
    const-string/jumbo v0, "search_thread_keepalive_seconds"

    .line 1244
    const-wide v2, 0x1110000005eL

    .line 1242
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1246
    const-string/jumbo v0, "search_per_source_concurrent_query_limit"

    .line 1247
    const-wide v2, 0x1110000005fL

    .line 1245
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1249
    const-string/jumbo v0, "mount_play_not_snd"

    .line 1250
    const-wide v2, 0x11100000060L

    .line 1248
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1252
    const-string/jumbo v0, "mount_ums_autostart"

    .line 1253
    const-wide v2, 0x11100000061L

    .line 1251
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1255
    const-string/jumbo v0, "mount_ums_prompt"

    .line 1256
    const-wide v2, 0x11100000062L

    .line 1254
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1258
    const-string/jumbo v0, "mount_ums_notify_enabled"

    .line 1259
    const-wide v2, 0x11100000063L

    .line 1257
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1261
    const-string/jumbo v0, "anr_show_background"

    .line 1262
    const-wide v2, 0x11100000064L

    .line 1260
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1264
    const-string/jumbo v0, "voice_recognition_service"

    .line 1265
    const-wide v2, 0x11100000065L

    .line 1263
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1267
    const-string/jumbo v0, "package_verifier_user_consent"

    .line 1268
    const-wide v2, 0x11100000066L

    .line 1266
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1270
    const-string/jumbo v0, "selected_spell_checker"

    .line 1271
    const-wide v2, 0x11100000067L

    .line 1269
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1273
    const-string/jumbo v0, "selected_spell_checker_subtype"

    .line 1274
    const-wide v2, 0x11100000068L

    .line 1272
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1276
    const-string/jumbo v0, "spell_checker_enabled"

    .line 1277
    const-wide v2, 0x11100000069L

    .line 1275
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1279
    const-string/jumbo v0, "incall_power_button_behavior"

    .line 1280
    const-wide v2, 0x1110000006aL

    .line 1278
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1282
    const-string/jumbo v0, "incall_back_button_behavior"

    .line 1283
    const-wide v2, 0x1110000006bL

    .line 1281
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1285
    const-string/jumbo v0, "wake_gesture_enabled"

    .line 1286
    const-wide v2, 0x1110000006cL

    .line 1284
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1288
    const-string/jumbo v0, "doze_enabled"

    .line 1289
    const-wide v2, 0x1110000006dL

    .line 1287
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1291
    const-string/jumbo v0, "doze_always_on"

    .line 1292
    const-wide v2, 0x1110000006eL

    .line 1290
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1294
    const-string/jumbo v0, "doze_pulse_on_pick_up"

    .line 1295
    const-wide v2, 0x1110000006fL

    .line 1293
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1297
    const-string/jumbo v0, "doze_pulse_on_double_tap"

    .line 1298
    const-wide v2, 0x11100000070L

    .line 1296
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1300
    const-string/jumbo v0, "ui_night_mode"

    .line 1301
    const-wide v2, 0x11100000071L

    .line 1299
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1303
    const-string/jumbo v0, "screensaver_enabled"

    .line 1304
    const-wide v2, 0x11100000072L

    .line 1302
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1306
    const-string/jumbo v0, "screensaver_components"

    .line 1307
    const-wide v2, 0x11100000073L

    .line 1305
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1309
    const-string/jumbo v0, "screensaver_activate_on_dock"

    .line 1310
    const-wide v2, 0x11100000074L

    .line 1308
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1312
    const-string/jumbo v0, "screensaver_activate_on_sleep"

    .line 1313
    const-wide v2, 0x11100000075L

    .line 1311
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1315
    const-string/jumbo v0, "screensaver_default_component"

    .line 1316
    const-wide v2, 0x11100000076L

    .line 1314
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1318
    const-string/jumbo v0, "nfc_payment_default_component"

    .line 1319
    const-wide v2, 0x11100000077L

    .line 1317
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1321
    const-string/jumbo v0, "nfc_payment_foreground"

    .line 1322
    const-wide v2, 0x11100000078L

    .line 1320
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1324
    const-string/jumbo v0, "sms_default_application"

    .line 1325
    const-wide v2, 0x11100000079L

    .line 1323
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1327
    const-string/jumbo v0, "dialer_default_application"

    .line 1328
    const-wide v2, 0x1110000007aL

    .line 1326
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1330
    const-string/jumbo v0, "emergency_assistance_application"

    .line 1331
    const-wide v2, 0x1110000007bL

    .line 1329
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1333
    const-string/jumbo v0, "assist_structure_enabled"

    .line 1334
    const-wide v2, 0x1110000007cL

    .line 1332
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1336
    const-string/jumbo v0, "assist_screenshot_enabled"

    .line 1337
    const-wide v2, 0x1110000007dL

    .line 1335
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1339
    const-string/jumbo v0, "assist_disclosure_enabled"

    .line 1340
    const-wide v2, 0x1110000007eL

    .line 1338
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1342
    const-string/jumbo v0, "enabled_notification_assistant"

    .line 1343
    const-wide v2, 0x1110000007fL

    .line 1341
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1345
    const-string/jumbo v0, "enabled_notification_listeners"

    .line 1346
    const-wide v2, 0x11100000080L

    .line 1344
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1348
    const-string/jumbo v0, "enabled_notification_policy_access_packages"

    .line 1349
    const-wide v2, 0x11100000081L

    .line 1347
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1351
    const-string/jumbo v0, "sync_parent_sounds"

    .line 1352
    const-wide v2, 0x11100000082L

    .line 1350
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1354
    const-string/jumbo v0, "immersive_mode_confirmations"

    .line 1355
    const-wide v2, 0x11100000083L

    .line 1353
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1357
    const-string/jumbo v0, "print_service_search_uri"

    .line 1358
    const-wide v2, 0x11100000084L

    .line 1356
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1360
    const-string/jumbo v0, "payment_service_search_uri"

    .line 1361
    const-wide v2, 0x11100000085L    # 5.79304850999E-312

    .line 1359
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1363
    const-string/jumbo v0, "skip_first_use_hints"

    .line 1364
    const-wide v2, 0x11100000086L    # 5.793048509997E-312

    .line 1362
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1366
    const-string/jumbo v0, "unsafe_volume_music_active_ms"

    .line 1367
    const-wide v2, 0x11100000087L    # 5.79304851E-312

    .line 1365
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1369
    const-string/jumbo v0, "lock_screen_show_notifications"

    .line 1370
    const-wide v2, 0x11100000088L    # 5.793048510007E-312

    .line 1368
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1372
    const-string/jumbo v0, "tv_input_hidden_inputs"

    .line 1373
    const-wide v2, 0x11100000089L

    .line 1371
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1375
    const-string/jumbo v0, "tv_input_custom_labels"

    .line 1376
    const-wide v2, 0x1110000008aL

    .line 1374
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1378
    const-string/jumbo v0, "usb_audio_automatic_routing_disabled"

    .line 1379
    const-wide v2, 0x1110000008bL

    .line 1377
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1381
    const-string/jumbo v0, "sleep_timeout"

    .line 1382
    const-wide v2, 0x1110000008cL

    .line 1380
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1384
    const-string/jumbo v0, "double_tap_to_wake"

    .line 1385
    const-wide v2, 0x1110000008dL

    .line 1383
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1387
    const-string/jumbo v0, "assistant"

    .line 1388
    const-wide v2, 0x1110000008eL

    .line 1386
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1390
    const-string/jumbo v0, "camera_gesture_disabled"

    .line 1391
    const-wide v2, 0x1110000008fL

    .line 1389
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1393
    const-string/jumbo v0, "camera_double_tap_power_gesture_disabled"

    .line 1394
    const-wide v2, 0x11100000090L

    .line 1392
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1396
    const-string/jumbo v0, "camera_double_twist_to_flip_enabled"

    .line 1397
    const-wide v2, 0x11100000091L

    .line 1395
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1399
    const-string/jumbo v0, "night_display_activated"

    .line 1400
    const-wide v2, 0x11100000092L

    .line 1398
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1402
    const-string/jumbo v0, "night_display_auto_mode"

    .line 1403
    const-wide v2, 0x11100000093L

    .line 1401
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1405
    const-string/jumbo v0, "night_display_custom_start_time"

    .line 1406
    const-wide v2, 0x11100000094L

    .line 1404
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1408
    const-string/jumbo v0, "night_display_custom_end_time"

    .line 1409
    const-wide v2, 0x11100000095L

    .line 1407
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1411
    const-string/jumbo v0, "enabled_vr_listeners"

    .line 1412
    const-wide v2, 0x11100000097L

    .line 1410
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1414
    const-string/jumbo v0, "vr_display_mode"

    .line 1415
    const-wide v2, 0x11100000098L

    .line 1413
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1417
    const-string/jumbo v0, "carrier_apps_handled"

    .line 1418
    const-wide v2, 0x11100000099L

    .line 1416
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1420
    const-string/jumbo v0, "managed_profile_contact_remote_search"

    .line 1421
    const-wide v2, 0x1110000009aL

    .line 1419
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1423
    const-string/jumbo v0, "automatic_storage_manager_enabled"

    .line 1424
    const-wide v2, 0x1110000009bL

    .line 1422
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1426
    const-string/jumbo v0, "automatic_storage_manager_days_to_retain"

    .line 1427
    const-wide v2, 0x1110000009cL

    .line 1425
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1429
    const-string/jumbo v0, "automatic_storage_manager_bytes_cleared"

    .line 1430
    const-wide v2, 0x1110000009dL

    .line 1428
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1432
    const-string/jumbo v0, "automatic_storage_manager_last_run"

    .line 1433
    const-wide v2, 0x1110000009eL

    .line 1431
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1435
    const-string/jumbo v0, "system_navigation_keys_enabled"

    .line 1436
    const-wide v2, 0x1110000009fL

    .line 1434
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1438
    const-string/jumbo v0, "sysui_qs_tiles"

    .line 1439
    const-wide v2, 0x111000000a4L

    .line 1437
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1441
    const-string/jumbo v0, "demo_user_setup_complete"

    .line 1442
    const-wide v2, 0x111000000a5L

    .line 1440
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1444
    const-string/jumbo v0, "instant_apps_enabled"

    .line 1445
    const-wide v2, 0x111000000a6L

    .line 1443
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1447
    const-string/jumbo v0, "device_paired"

    .line 1448
    const-wide v2, 0x111000000a7L

    .line 1446
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1450
    const-string/jumbo v0, "notification_badging"

    .line 1451
    const-wide v2, 0x111000000a8L

    .line 1449
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1452
    return-void
.end method

.method private static dumpProtoSystemSettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;)V
    .locals 4

    .prologue
    .line 1457
    const-string/jumbo v0, "end_button_behavior"

    .line 1458
    const-wide v2, 0x11100000002L

    .line 1456
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1460
    const-string/jumbo v0, "advanced_settings"

    .line 1461
    const-wide v2, 0x11100000003L

    .line 1459
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1463
    const-string/jumbo v0, "bluetooth_discoverability"

    .line 1464
    const-wide v2, 0x11100000004L

    .line 1462
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1466
    const-string/jumbo v0, "bluetooth_discoverability_timeout"

    .line 1467
    const-wide v2, 0x11100000005L

    .line 1465
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1469
    const-string/jumbo v0, "font_scale"

    .line 1470
    const-wide v2, 0x11100000006L

    .line 1468
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1472
    const-string/jumbo v0, "system_locales"

    .line 1473
    const-wide v2, 0x11100000007L

    .line 1471
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1475
    const-string/jumbo v0, "screen_off_timeout"

    .line 1476
    const-wide v2, 0x11100000008L

    .line 1474
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1478
    const-string/jumbo v0, "screen_brightness"

    .line 1479
    const-wide v2, 0x11100000009L

    .line 1477
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1481
    const-string/jumbo v0, "screen_brightness_for_vr"

    .line 1482
    const-wide v2, 0x1110000000aL

    .line 1480
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1484
    const-string/jumbo v0, "screen_brightness_mode"

    .line 1485
    const-wide v2, 0x1110000000bL

    .line 1483
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1487
    const-string/jumbo v0, "screen_auto_brightness_adj"

    .line 1488
    const-wide v2, 0x1110000000cL

    .line 1486
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1490
    const-string/jumbo v0, "mode_ringer_streams_affected"

    .line 1491
    const-wide v2, 0x1110000000dL

    .line 1489
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1493
    const-string/jumbo v0, "mute_streams_affected"

    .line 1494
    const-wide v2, 0x1110000000eL

    .line 1492
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1496
    const-string/jumbo v0, "vibrate_on"

    .line 1497
    const-wide v2, 0x1110000000fL

    .line 1495
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1499
    const-string/jumbo v0, "vibrate_input_devices"

    .line 1500
    const-wide v2, 0x11100000010L

    .line 1498
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1502
    const-string/jumbo v0, "volume_ring"

    .line 1503
    const-wide v2, 0x11100000011L

    .line 1501
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1505
    const-string/jumbo v0, "volume_system"

    .line 1506
    const-wide v2, 0x11100000012L

    .line 1504
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1508
    const-string/jumbo v0, "volume_voice"

    .line 1509
    const-wide v2, 0x11100000013L

    .line 1507
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1511
    const-string/jumbo v0, "volume_music"

    .line 1512
    const-wide v2, 0x11100000014L

    .line 1510
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1514
    const-string/jumbo v0, "volume_alarm"

    .line 1515
    const-wide v2, 0x11100000015L

    .line 1513
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1517
    const-string/jumbo v0, "volume_notification"

    .line 1518
    const-wide v2, 0x11100000016L

    .line 1516
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1520
    const-string/jumbo v0, "volume_bluetooth_sco"

    .line 1521
    const-wide v2, 0x11100000017L

    .line 1519
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1523
    const-string/jumbo v0, "volume_master"

    .line 1524
    const-wide v2, 0x11100000018L

    .line 1522
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1526
    const-string/jumbo v0, "master_mono"

    .line 1527
    const-wide v2, 0x11100000019L

    .line 1525
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1529
    const-string/jumbo v0, "vibrate_in_silent"

    .line 1530
    const-wide v2, 0x1110000001aL

    .line 1528
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1532
    const-string/jumbo v0, "_last_audible"

    .line 1533
    const-wide v2, 0x1110000001bL

    .line 1531
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1535
    const-string/jumbo v0, "ringtone"

    .line 1536
    const-wide v2, 0x1110000001cL

    .line 1534
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1538
    const-string/jumbo v0, "ringtone_cache"

    .line 1539
    const-wide v2, 0x1110000001dL

    .line 1537
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1541
    const-string/jumbo v0, "notification_sound"

    .line 1542
    const-wide v2, 0x1110000001eL

    .line 1540
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1544
    const-string/jumbo v0, "notification_sound_cache"

    .line 1545
    const-wide v2, 0x1110000001fL

    .line 1543
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1547
    const-string/jumbo v0, "alarm_alert"

    .line 1548
    const-wide v2, 0x11100000020L

    .line 1546
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1550
    const-string/jumbo v0, "alarm_alert_cache"

    .line 1551
    const-wide v2, 0x11100000021L

    .line 1549
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1553
    const-string/jumbo v0, "media_button_receiver"

    .line 1554
    const-wide v2, 0x11100000022L

    .line 1552
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1556
    const-string/jumbo v0, "auto_replace"

    .line 1557
    const-wide v2, 0x11100000023L

    .line 1555
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1559
    const-string/jumbo v0, "auto_caps"

    .line 1560
    const-wide v2, 0x11100000024L

    .line 1558
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1562
    const-string/jumbo v0, "auto_punctuate"

    .line 1563
    const-wide v2, 0x11100000025L

    .line 1561
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1565
    const-string/jumbo v0, "show_password"

    .line 1566
    const-wide v2, 0x11100000026L

    .line 1564
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1568
    const-string/jumbo v0, "SHOW_GTALK_SERVICE_STATUS"

    .line 1569
    const-wide v2, 0x11100000027L

    .line 1567
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1571
    const-string/jumbo v0, "time_12_24"

    .line 1572
    const-wide v2, 0x11100000028L

    .line 1570
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1574
    const-string/jumbo v0, "date_format"

    .line 1575
    const-wide v2, 0x11100000029L

    .line 1573
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1577
    const-string/jumbo v0, "setup_wizard_has_run"

    .line 1578
    const-wide v2, 0x1110000002aL

    .line 1576
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1580
    const-string/jumbo v0, "accelerometer_rotation"

    .line 1581
    const-wide v2, 0x1110000002bL

    .line 1579
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1583
    const-string/jumbo v0, "user_rotation"

    .line 1584
    const-wide v2, 0x1110000002cL

    .line 1582
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1586
    const-string/jumbo v0, "hide_rotation_lock_toggle_for_accessibility"

    .line 1587
    const-wide v2, 0x1110000002dL

    .line 1585
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1589
    const-string/jumbo v0, "vibrate_when_ringing"

    .line 1590
    const-wide v2, 0x1110000002eL

    .line 1588
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1592
    const-string/jumbo v0, "dtmf_tone"

    .line 1593
    const-wide v2, 0x1110000002fL

    .line 1591
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1595
    const-string/jumbo v0, "dtmf_tone_type"

    .line 1596
    const-wide v2, 0x11100000030L

    .line 1594
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1598
    const-string/jumbo v0, "hearing_aid"

    .line 1599
    const-wide v2, 0x11100000031L

    .line 1597
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1601
    const-string/jumbo v0, "tty_mode"

    .line 1602
    const-wide v2, 0x11100000032L

    .line 1600
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1604
    const-string/jumbo v0, "sound_effects_enabled"

    .line 1605
    const-wide v2, 0x11100000033L

    .line 1603
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1607
    const-string/jumbo v0, "haptic_feedback_enabled"

    .line 1608
    const-wide v2, 0x11100000034L

    .line 1606
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1610
    const-string/jumbo v0, "notification_light_pulse"

    .line 1611
    const-wide v2, 0x11100000035L

    .line 1609
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1613
    const-string/jumbo v0, "pointer_location"

    .line 1614
    const-wide v2, 0x11100000036L

    .line 1612
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1616
    const-string/jumbo v0, "show_touches"

    .line 1617
    const-wide v2, 0x11100000037L

    .line 1615
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1619
    const-string/jumbo v0, "window_orientation_listener_log"

    .line 1620
    const-wide v2, 0x11100000038L

    .line 1618
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1622
    const-string/jumbo v0, "lockscreen_sounds_enabled"

    .line 1623
    const-wide v2, 0x11100000039L

    .line 1621
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1625
    const-string/jumbo v0, "lockscreen.disabled"

    .line 1626
    const-wide v2, 0x1110000003aL

    .line 1624
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1628
    const-string/jumbo v0, "sip_receive_calls"

    .line 1629
    const-wide v2, 0x1110000003bL

    .line 1627
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1631
    const-string/jumbo v0, "sip_call_options"

    .line 1632
    const-wide v2, 0x1110000003cL

    .line 1630
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1634
    const-string/jumbo v0, "SIP_ALWAYS"

    .line 1635
    const-wide v2, 0x1110000003dL

    .line 1633
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1637
    const-string/jumbo v0, "SIP_ADDRESS_ONLY"

    .line 1638
    const-wide v2, 0x1110000003eL

    .line 1636
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1640
    const-string/jumbo v0, "pointer_speed"

    .line 1641
    const-wide v2, 0x1110000003fL

    .line 1639
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1643
    const-string/jumbo v0, "lock_to_app_enabled"

    .line 1644
    const-wide v2, 0x11100000040L

    .line 1642
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1646
    const-string/jumbo v0, "egg_mode"

    .line 1647
    const-wide v2, 0x11100000041L

    .line 1645
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1649
    const-string/jumbo v0, "when_to_make_wifi_calls"

    .line 1650
    const-wide v2, 0x11100000042L

    .line 1648
    invoke-static {p0, p1, v0, v2, v3}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V

    .line 1651
    return-void
.end method

.method private static dumpProtoUserSettingsLocked(Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;Landroid/os/UserHandle;Landroid/util/proto/ProtoOutputStream;)V
    .locals 4

    .prologue
    .line 66
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    const-wide v2, 0x10300000001L

    invoke-virtual {p2, v2, v3, v0}, Landroid/util/proto/ProtoOutputStream;->write(JI)V

    .line 69
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    const/4 v1, 0x2

    .line 68
    invoke-virtual {p0, v1, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 70
    const-wide v2, 0x11100000002L

    invoke-virtual {p2, v2, v3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 71
    invoke-static {v0, p2}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpProtoSecureSettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;)V

    .line 72
    invoke-virtual {p2, v2, v3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 75
    invoke-virtual {p1}, Landroid/os/UserHandle;->getIdentifier()I

    move-result v0

    const/4 v1, 0x1

    .line 74
    invoke-virtual {p0, v1, v0}, Lcom/android/providers/settings/SettingsProvider$SettingsRegistry;->getSettingsLocked(II)Lcom/android/providers/settings/SettingsState;

    move-result-object v0

    .line 76
    const-wide v2, 0x11100000003L

    invoke-virtual {p2, v2, v3}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 77
    invoke-static {v0, p2}, Lcom/android/providers/settings/SettingsProtoDumpUtil;->dumpProtoSystemSettingsLocked(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;)V

    .line 78
    invoke-virtual {p2, v2, v3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 79
    return-void
.end method

.method private static dumpSetting(Lcom/android/providers/settings/SettingsState;Landroid/util/proto/ProtoOutputStream;Ljava/lang/String;J)V
    .locals 7

    .prologue
    .line 961
    invoke-virtual {p0, p2}, Lcom/android/providers/settings/SettingsState;->getSettingLocked(Ljava/lang/String;)Lcom/android/providers/settings/SettingsState$Setting;

    move-result-object v0

    .line 962
    invoke-virtual {p1, p3, p4}, Landroid/util/proto/ProtoOutputStream;->start(J)J

    move-result-wide v2

    .line 963
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getId()Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x10e00000001L

    invoke-virtual {p1, v4, v5, v1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 964
    const-wide v4, 0x10e00000002L

    invoke-virtual {p1, v4, v5, p2}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 965
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    .line 966
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getPackageName()Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x10e00000003L

    invoke-virtual {p1, v4, v5, v1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 968
    :cond_0
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getValue()Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x10e00000004L

    invoke-virtual {p1, v4, v5, v1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 969
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 970
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->getDefaultValue()Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x10e00000005L

    invoke-virtual {p1, v4, v5, v1}, Landroid/util/proto/ProtoOutputStream;->write(JLjava/lang/String;)V

    .line 971
    invoke-virtual {v0}, Lcom/android/providers/settings/SettingsState$Setting;->isDefaultFromSystem()Z

    move-result v0

    const-wide v4, 0x10d00000006L

    invoke-virtual {p1, v4, v5, v0}, Landroid/util/proto/ProtoOutputStream;->write(JZ)V

    .line 973
    :cond_1
    invoke-virtual {p1, v2, v3}, Landroid/util/proto/ProtoOutputStream;->end(J)V

    .line 974
    return-void
.end method
