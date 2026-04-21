local lastPos = nil

local function hasBlacklistedWeapon(ped)
    for _, weaponName in ipairs(Config.BlacklistedWeapons) do
        local hash = GetHashKey(weaponName)
        if HasPedGotWeapon(ped, hash, false) then
            return weaponName
        end
    end

    return nil
end

local function flag(reason, extra)
    TriggerServerEvent("qb-anticheat:server:flag", reason, extra or "")
end

CreateThread(function()
    Wait(5000)

    while true do
        Wait(Config.ClientCheckInterval)

        local ped = PlayerPedId()
        if ped == 0 or not DoesEntityExist(ped) then
            goto continue
        end

        local badWeapon = hasBlacklistedWeapon(ped)
        if badWeapon then
            flag("Blacklisted weapon", badWeapon)
        end

        local hp = GetEntityHealth(ped)
        local armor = GetPedArmour(ped)

        if hp > Config.MaxHealth then
            flag("Health above limit", ("HP=%s"):format(hp))
        end

        if armor > Config.MaxArmor then
            flag("Armor above limit", ("Armor=%s"):format(armor))
        end

        if not IsPedInAnyVehicle(ped, false) then
            local speed = GetEntitySpeed(ped)
            if speed > Config.MaxFootSpeed and not IsPedFalling(ped) and not IsPedRagdoll(ped) then
                flag("Abnormal foot speed", ("Speed=%.2f"):format(speed))
            end
        end

        local pos = GetEntityCoords(ped)
        if lastPos then
            local dist = #(pos - lastPos)
            if dist > Config.MaxTeleportDistance and not IsPedInAnyVehicle(ped, false) then
                flag("Suspicious teleport", ("Distance=%.2f"):format(dist))
            end
        end
        lastPos = pos

        if IsPedJumping(ped) then
            local zStart = GetEntityCoords(ped).z
            Wait(700)
            local zNow = GetEntityCoords(ped).z
            local zDiff = zNow - zStart
            if zDiff > Config.MaxJumpHeight then
                flag("Super jump suspected", ("JumpHeight=%.2f"):format(zDiff))
            end
        end

        ::continue::
    end
end)
