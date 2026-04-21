Config = {}

Config.Debug = false

-- Discord webhook logging
Config.DiscordWebhook = ""
Config.DiscordBotName = "qb-anticheat"
Config.DiscordEmbedColor = 16711680

-- Action mode: "kick" or "ban"
Config.Action = "kick"

-- Detection intervals (ms)
Config.ClientCheckInterval = 2000

-- Thresholds
Config.MaxFootSpeed = 11.0 -- normal sprint ~= 7-8
Config.MaxJumpHeight = 8.0
Config.MaxTeleportDistance = 150.0

-- Godmode checks
Config.MaxHealth = 200
Config.MaxArmor = 100

-- Allowlisted ACE for bypass
Config.BypassAce = "anticheat.bypass"

-- Blacklisted weapons
Config.BlacklistedWeapons = {
    "WEAPON_RAILGUN",
    "WEAPON_MINIGUN",
    "WEAPON_RPG",
    "WEAPON_HOMINGLAUNCHER",
    "WEAPON_GRENADELAUNCHER",
    "WEAPON_COMPACTLAUNCHER"
}

-- Blocked explosions by type
Config.BlockedExplosionTypes = {
    [0] = true,
    [1] = true,
    [2] = true,
    [4] = true,
    [32] = true,
    [37] = true
}
