local ESX = exports['es_extended']:getSharedObject()

local allowedGroups = {}
for _, group in ipairs(Config.AllowedGroups) do
    allowedGroups[group] = true
end

local function HasPermission(source)
    -- Konsole (source = 0) immer erlauben
    if source == 0 then return true end
    local xPlayer = ESX.GetPlayerFromId(source)
    if not xPlayer then return false end
    return allowedGroups[xPlayer.getGroup()] == true
end

local function GetTargetId(source, rawArg)
    if rawArg == 'me' then
        if source == 0 then
            return nil
        end
        return source
    end
    return tonumber(rawArg)
end

-- /cuff [id|me]
RegisterCommand('cuff', function(source, args, rawCommand)
    if not HasPermission(source) then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Du hast keine Berechtigung fuer diesen Befehl.')
        end
        return
    end

    if not args[1] then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Verwendung: /cuff [id|me]')
        end
        return
    end

    local targetId = GetTargetId(source, args[1])
    if not targetId then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Ungueltige ID.')
        end
        return
    end

    -- Pruefen ob Zielspieler auf dem Server ist
    if not GetPlayerName(targetId) then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Spieler mit ID ' .. targetId .. ' nicht gefunden.')
        end
        return
    end

    local ok, err = pcall(function()
        exports["jobs_creator"]:setHandcuffs(targetId, true)
    end)

    if not ok then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Export Fehler: ' .. tostring(err))
        end
        return
    end

    local targetName = GetPlayerName(targetId) or ('ID ' .. targetId)

    if source == 0 then
    else
        TriggerClientEvent('esx:showNotification', source, '~g~' .. targetName .. ' (ID: ' .. targetId .. ') wurde gefesselt.')
    end

    TriggerClientEvent('esx:showNotification', targetId, '~r~Du wurdest gefesselt!')
end, false)

-- /uncuff [id|me]
RegisterCommand('uncuff', function(source, args, rawCommand)
    if not HasPermission(source) then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Du hast keine Berechtigung fuer diesen Befehl.')
        end
        return
    end

    if not args[1] then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Verwendung: /uncuff [id|me]')
        end
        return
    end

    local targetId = GetTargetId(source, args[1])
    if not targetId then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Ungueltige ID.')
        end
        return
    end

    if not GetPlayerName(targetId) then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Spieler mit ID ' .. targetId .. ' nicht gefunden.')
        end
        return
    end

    local ok, err = pcall(function()
        exports["jobs_creator"]:setHandcuffs(targetId, false)
    end)

    if not ok then
        if source == 0 then
        else
            TriggerClientEvent('esx:showNotification', source, '~r~Export Fehler: ' .. tostring(err))
        end
        return
    end

    local targetName = GetPlayerName(targetId) or ('ID ' .. targetId)

    if source == 0 then
    else
        TriggerClientEvent('esx:showNotification', source, '~g~' .. targetName .. ' (ID: ' .. targetId .. ') wurde entfesselt.')
    end

    TriggerClientEvent('esx:showNotification', targetId, '~g~Du wurdest entfesselt!')
end, false)