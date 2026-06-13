local QBCore = exports['qbx_core']:GetCoreObject()

-- Permission check helper
local function HasPermission(source)
    return IsPlayerAceAllowed(source, Config.Permission)
end

-- Get admin name for logging
local function GetAdminName(source)
    local player = QBCore.Functions.GetPlayer(source)
    if player then
        return player.PlayerData.name
    end
    return 'Unknown'
end

-- Log troll action via webhook
local function LogTrollAction(adminSource, targetName, trollType)
    if not Config.WebhookLogging.enabled or not Config.WebhookLogging.logTrollActions then
        return
    end
    
    local adminName = GetAdminName(adminSource)
    local logData = {
        username = 'Troll Menu Logger',
        embeds = {{
            title = '🎭 Troll Action Used',
            color = 16711680,
            fields = {
                {name = 'Admin', value = Config.WebhookLogging.logAdminName and adminName or 'Hidden', inline = true},
                {name = 'Target', value = targetName, inline = true},
                {name = 'Troll Type', value = trollType, inline = true}
            },
            footer = {
                text = 'Qbox Troll Menu'
            },
            timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ')
        }}
    }
    
    PerformHttpRequest(Config.WebhookLogging.webhookUrl, function(err, text, headers) end, 'POST', json.encode(logData), {['Content-Type'] = 'application/json'})
end

-- Register server events for player trolls
RegisterNetEvent('qbx-trollmenu:server:trollPlayer', function(targetId, trollType)
    local source = source
    if not HasPermission(source) then
        DropPlayer(source, 'Attempted to use troll menu without permission')
        return
    end
    
    local targetName = GetPlayerName(targetId)
    LogTrollAction(source, targetName, 'Player Troll: ' .. trollType)
    
    -- Map troll types to event names
    local eventMap = {
        freeze = 'qbx-trollmenu:client:freeze',
        unfreeze = 'qbx-trollmenu:client:unfreeze',
        ragdoll = 'qbx-trollmenu:client:ragdoll',
        continuousRagdoll = 'qbx-trollmenu:client:continuousRagdoll',
        reverseControls = 'qbx-trollmenu:client:reverseControls',
        drunkMovement = 'qbx-trollmenu:client:drunkMovement',
        tinyPed = 'qbx-trollmenu:client:tinyPed',
        giantPed = 'qbx-trollmenu:client:giantPed',
        forceDance = 'qbx-trollmenu:client:forceDance',
        forceSit = 'qbx-trollmenu:client:forceSit',
        randomTeleportNearby = 'qbx-trollmenu:client:randomTeleportNearby',
        launchIntoAir = 'qbx-trollmenu:client:launchIntoAir',
        screenShake = 'qbx-trollmenu:client:screenShake',
        fakeLag = 'qbx-trollmenu:client:fakeLag',
        disableSprint = 'qbx-trollmenu:client:disableSprint',
        disableJump = 'qbx-trollmenu:client:disableJump',
        slipperyMovement = 'qbx-trollmenu:client:slipperyMovement',
        randomFalling = 'qbx-trollmenu:client:randomFalling',
        randomEmotes = 'qbx-trollmenu:client:randomEmotes',
        fakeDeathScreen = 'qbx-trollmenu:client:fakeDeathScreen',
        fakeBanScreen = 'qbx-trollmenu:client:fakeBanScreen',
        fakeRestartWarning = 'qbx-trollmenu:client:fakeRestartWarning'
    }
    
    if eventMap[trollType] then
        TriggerClientEvent(eventMap[trollType], targetId, targetId)
    end
end)

-- Register server events for vehicle trolls
RegisterNetEvent('qbx-trollmenu:server:trollVehicle', function(targetId, trollType)
    local source = source
    if not HasPermission(source) then
        DropPlayer(source, 'Attempted to use troll menu without permission')
        return
    end
    
    local targetName = GetPlayerName(targetId)
    LogTrollAction(source, targetName, 'Vehicle Troll: ' .. trollType)
    
    local eventMap = {
        popTires = 'qbx-trollmenu:client:popTires',
        killEngine = 'qbx-trollmenu:client:killEngine',
        lockVehicle = 'qbx-trollmenu:client:lockVehicle',
        launchVehicle = 'qbx-trollmenu:client:launchVehicle',
        spinVehicle = 'qbx-trollmenu:client:spinVehicle',
        hornSpam = 'qbx-trollmenu:client:hornSpam',
        vehicleBounce = 'qbx-trollmenu:client:vehicleBounce',
        randomColors = 'qbx-trollmenu:client:randomColors',
        invisibleVehicle = 'qbx-trollmenu:client:invisibleVehicle',
        flipVehicle = 'qbx-trollmenu:client:flipVehicle'
    }
    
    if eventMap[trollType] then
        TriggerClientEvent(eventMap[trollType], targetId, targetId)
    end
end)

-- Register server events for visual trolls
RegisterNetEvent('qbx-trollmenu:server:trollVisual', function(targetId, trollType)
    local source = source
    if not HasPermission(source) then
        DropPlayer(source, 'Attempted to use troll menu without permission')
        return
    end
    
    local targetName = GetPlayerName(targetId)
    LogTrollAction(source, targetName, 'Visual Troll: ' .. trollType)
    
    local eventMap = {
        blackScreen = 'qbx-trollmenu:client:blackScreen',
        whiteScreen = 'qbx-trollmenu:client:whiteScreen',
        rainbowScreen = 'qbx-trollmenu:client:rainbowScreen',
        earthquakeCamera = 'qbx-trollmenu:client:earthquakeCamera',
        drunkCamera = 'qbx-trollmenu:client:drunkCamera',
        screenRotation = 'qbx-trollmenu:client:screenRotation',
        ufoEffect = 'qbx-trollmenu:client:ufoEffect',
        alienVision = 'qbx-trollmenu:client:alienVision',
        hallucinationEffect = 'qbx-trollmenu:client:hallucinationEffect',
        randomCameraSpin = 'qbx-trollmenu:client:randomCameraSpin'
    }
    
    if eventMap[trollType] then
        TriggerClientEvent(eventMap[trollType], targetId, targetId)
    end
end)

-- Register server events for NPC spawns
RegisterNetEvent('qbx-trollmenu:server:spawnNPC', function(targetId, npcType)
    local source = source
    if not HasPermission(source) then
        DropPlayer(source, 'Attempted to use troll menu without permission')
        return
    end
    
    local targetName = GetPlayerName(targetId)
    LogTrollAction(source, targetName, 'NPC Spawn: ' .. npcType)
    
    TriggerClientEvent('qbx-trollmenu:client:spawnNPC', targetId, targetId, npcType)
end)

-- Register server events for fun events
RegisterNetEvent('qbx-trollmenu:server:funEvent', function(targetId, eventType)
    local source = source
    if not HasPermission(source) then
        DropPlayer(source, 'Attempted to use troll menu without permission')
        return
    end
    
    local targetName = GetPlayerName(targetId)
    LogTrollAction(source, targetName, 'Fun Event: ' .. eventType)
    
    TriggerClientEvent('qbx-trollmenu:client:funEvent', targetId, targetId, eventType)
end)

-- Extra funny trolls (fake notifications)
RegisterNetEvent('qbx-trollmenu:server:fakeNotification', function(targetId, notificationType)
    local source = source
    if not HasPermission(source) then
        DropPlayer(source, 'Attempted to use troll menu without permission')
        return
    end
    
    local targetName = GetPlayerName(targetId)
    LogTrollAction(source, targetName, 'Fake Notification: ' .. notificationType)
    
    local eventMap = {
        money = 'qbx-trollmenu:client:fakeMoneyNotification',
        admin = 'qbx-trollmenu:client:fakeAdminMessage',
        joined = 'qbx-trollmenu:client:fakePlayerJoined',
        left = 'qbx-trollmenu:client:fakePlayerLeft',
        achievement = 'qbx-trollmenu:client:fakeAchievement',
        screenshot = 'qbx-trollmenu:client:fakeScreenshotRequest',
        bounty = 'qbx-trollmenu:client:fakeBountyAlert',
        wanted = 'qbx-trollmenu:client:fakeWantedLevel',
        disconnect = 'qbx-trollmenu:client:fakeDisconnectWarning'
    }
    
    if eventMap[notificationType] then
        TriggerClientEvent(eventMap[notificationType], targetId, targetId)
    end
end)

-- Command to open menu (also handled client-side for Ox Lib)
RegisterCommand('trollmenu', function(source, args, rawCommand)
    if not HasPermission(source) then
        TriggerClientEvent('QBCore:Notify', source, 'You do not have permission to use this command!', 'error')
        return
    end
    -- Client handles the menu opening
end, false)

-- Export for external resources
exports('HasPermission', function(source)
    return HasPermission(source)
end)

exports('TriggerTroll', function(adminSource, targetId, trollType, category)
    if not HasPermission(adminSource) then
        return false
    end
    
    local categories = {
        player = 'qbx-trollmenu:server:trollPlayer',
        vehicle = 'qbx-trollmenu:server:trollVehicle',
        visual = 'qbx-trollmenu:server:trollVisual',
        npc = 'qbx-trollmenu:server:spawnNPC',
        event = 'qbx-trollmenu:server:funEvent'
    }
    
    if categories[category] then
        TriggerEvent(categories[category], targetId, trollType)
        return true
    end
    
    return false
end)
