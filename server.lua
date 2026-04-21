local QBCore = exports["qb-core"]:GetCoreObject()

local function sendDiscordLog(title, description)
    if not Config.DiscordWebhook or Config.DiscordWebhook == "" then
        return
    end

    local payload = {
        username = Config.DiscordBotName or "qb-anticheat",
        embeds = {
            {
                title = title,
                description = description,
                color = Config.DiscordEmbedColor or 16711680,
                footer = {
                    text = os.date("%Y-%m-%d %H:%M:%S")
                }
            }
        }
    }

    PerformHttpRequest(Config.DiscordWebhook, function() end, "POST", json.encode(payload), {
        ["Content-Type"] = "application/json"
    })
end

local function logDetection(src, reason, extra)
    local name = GetPlayerName(src) or "unknown"
    local identifiers = GetPlayerIdentifiers(src)
    local license = "unknown"

    for _, id in ipairs(identifiers) do
        if id:find("license:") then
            license = id
            break
        end
    end

    local message = ("[AC] %s (%s | %s): %s %s"):format(name, src, license, reason, extra or "")
    print(message)
    sendDiscordLog("AntiCheat Detection", message)
end

local function hasBypass(src)
    return IsPlayerAceAllowed(src, Config.BypassAce)
end

local function punish(src, reason)
    logDetection(src, "PUNISH", reason)
    sendDiscordLog("AntiCheat Action", ("Player %s was punished: %s"):format(src, reason))

    if Config.Action == "ban" then
        -- Hook your ban system here
        DropPlayer(src, ("[AntiCheat] Banned: %s"):format(reason))
    else
        DropPlayer(src, ("[AntiCheat] Kicked: %s"):format(reason))
    end
end

RegisterNetEvent("qb-anticheat:server:flag", function(reason, extra)
    local src = source
    if not src then
        return
    end

    if hasBypass(src) then
        return
    end

    logDetection(src, reason or "Unknown reason", extra or "")
    punish(src, reason or "Unknown reason")
end)

AddEventHandler("explosionEvent", function(sender, ev)
    if not sender or hasBypass(sender) then
        return
    end

    if not ev then
        return
    end

    if Config.BlockedExplosionTypes[ev.explosionType] then
        CancelEvent()
        punish(sender, ("Blocked explosion type: %s"):format(ev.explosionType))
    end
end)

AddEventHandler("entityCreating", function(entity)
    if not DoesEntityExist(entity) then
        return
    end

    local owner = NetworkGetEntityOwner(entity)
    if owner == 0 or hasBypass(owner) then
        return
    end

    local entType = GetEntityType(entity)
    if entType == 3 then
        -- Optional: inspect model hash and block malicious objects here.
    end
end)

QBCore.Commands.Add("actest", "Test anticheat self-flag", {}, false, function(source)
    if source == 0 then
        return
    end

    TriggerEvent("qb-anticheat:server:flag", "Manual test command")
end, "admin")
