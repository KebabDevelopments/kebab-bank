local QBCore = exports['qbx_core']:GetCoreObject()
local PlayerData = {}
local cooldowns = {}
local activeTrolls = {}

-- Helper function to check permissions
local function HasPermission()
    return IsPlayerAceAllowed(PlayerId(), Config.Permission)
end

-- Helper function to log actions via webhook
local function LogTrollAction(targetName, trollType, adminName)
    if not Config.WebhookLogging.enabled or not Config.WebhookLogging.logTrollActions then
        return
    end
    
    local logData = {
        username = 'Troll Menu Logger',
        embeds = {{
            title = '🎭 Troll Action Used',
            color = 16711680, -- Red
            fields = {
                {name = 'Admin', value = Config.WebhookLogging.logAdminName and adminName or 'Hidden', inline = true},
                {name = 'Target', value = targetName, inline = true},
                {name = 'Troll Type', value = trollType, inline = true}
            },
            footer = {
                text = 'Qbox Troll Menu',
                icon_url = ''
            },
            timestamp = os.date('!%Y-%m-%dT%H:%M:%SZ')
        }}
    }
    
    PerformHttpRequest(Config.WebhookLogging.webhookUrl, function(err, text, headers) end, 'POST', json.encode(logData), {['Content-Type'] = 'application/json'})
end

-- Cooldown management
local function CheckCooldown(trollId)
    local currentTime = GetGameTimer()
    if cooldowns[trollId] and (currentTime - cooldowns[trollId]) < Config.Cooldowns[trollId] then
        return false
    end
    cooldowns[trollId] = currentTime
    return true
end

-- Get random element from table
local function GetRandomElement(tbl)
    return tbl[math.random(#tbl)]
end

-- Register command
RegisterCommand('trollmenu', function(source, args, rawCommand)
    if not HasPermission() then
        QBCore.Functions.Notify('You do not have permission to use this command!', 'error')
        return
    end
    OpenTrollMenu()
end, false)

-- Suggest the command
if GetConvarInt('ox_lib:loadMenuCommands', 0) == 0 then
    TriggerEvent('chat:addSuggestion', '/trollmenu', 'Open the troll menu', {})
end

-- Network player spawn handler for OneSync
AddEventHandler('playerSpawned', function()
    -- Player spawned logic if needed
end)

-- Cleanup on resource stop
AddEventHandler('onResourceStop', function(resourceName)
    if resourceName ~= GetCurrentResourceName() then return end
    
    -- Stop all active trolls when resource stops
    for playerId, trollData in pairs(activeTrolls) do
        if trollData.freeze then
            FreezeEntityPosition(GetPlayerPed(playerId), false)
        end
        if trollData.ragdoll then
            SetEntityCoords(GetPlayerPed(playerId), GetEntityCoords(GetPlayerPed(playerId)))
        end
        if trollData.dance then
            StopAnimTask(GetPlayerPed(playerId), trollData.dance.dict, trollData.dance.anim, 1.0)
        end
    end
end)

-- Export functions
exports('HasPermission', HasPermission)
exports('LogTrollAction', LogTrollAction)
