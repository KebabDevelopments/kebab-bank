-- Troll Effects Implementation
local QBCore = exports['qbx_core']:GetCoreObject()

-- Helper to get random element
local function GetRandomElement(tbl)
    return tbl[math.random(#tbl)]
end

-- Helper to request anim dict
local function RequestAnimDict(dict)
    if not HasAnimDictLoaded(dict) then
        RequestAnimDict(dict)
        local timeout = 0
        while not HasAnimDictLoaded(dict) and timeout < 100 do
            Wait(10)
            timeout = timeout + 1
        end
    end
    return HasAnimDictLoaded(dict)
end

-- Helper to request model
local function RequestModel(model)
    if type(model) == 'string' then
        model = GetHashKey(model)
    end
    if not HasModelLoaded(model) then
        RequestModel(model)
        local timeout = 0
        while not HasModelLoaded(model) and timeout < 100 do
            Wait(10)
            timeout = timeout + 1
        end
    end
    return HasModelLoaded(model)
end

-- =====================
-- PLAYER TROLLS
-- =====================

RegisterNetEvent('qbx-trollmenu:client:freeze')
AddEventHandler('qbx-trollmenu:client:freeze', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        FreezeEntityPosition(ped, true)
        SetEntityInvincible(ped, true)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:unfreeze')
AddEventHandler('qbx-trollmenu:client:unfreeze', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        FreezeEntityPosition(ped, false)
        SetEntityInvincible(ped, false)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:ragdoll')
AddEventHandler('qbx-trollmenu:client:ragdoll', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        SetPedToRagdoll(ped, 3000, 3000, 0, false, false, false)
        SetPedCanRagdoll(ped, true)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:continuousRagdoll')
AddEventHandler('qbx-trollmenu:client:continuousRagdoll', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        for i = 1, 5 do
            Wait(500)
            SetPedToRagdoll(ped, 2000, 2000, 0, false, false, false)
        end
    end
end)

RegisterNetEvent('qbx-trollmenu:client:reverseControls')
AddEventHandler('qbx-trollmenu:client:reverseControls', function(targetId)
    local playerId = GetPlayerFromServerId(targetId)
    local ped = GetPlayerPed(playerId)
    if DoesEntityExist(ped) then
        -- This affects the local player's controls when spectating or in proximity
        -- For actual target, we use a different approach via server
        CreateThread(function()
            for i = 1, 60 do
                if IsControlPressed(0, 32) then -- Move Up
                    DisableControlAction(0, 32, true)
                    SetPedMoveAnimOverride(ped, 'move_f@business@walk', 0)
                end
                Wait(100)
            end
            ClearPedMoveAnimOverride(ped)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:drunkMovement')
AddEventHandler('qbx-trollmenu:client:drunkMovement', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        SetPedMotionBlur(ped, true)
        ShakeGameplayCam('DRUNK_SHAKE', 1.0)
        CreateThread(function()
            Wait(10000)
            SetPedMotionBlur(ped, false)
            StopGameplayCamShaking(false)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:tinyPed')
AddEventHandler('qbx-trollmenu:client:tinyPed', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        SetEntityScale(ped, 0.3)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:giantPed')
AddEventHandler('qbx-trollmenu:client:giantPed', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        SetEntityScale(ped, 3.0)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:forceDance')
AddEventHandler('qbx-trollmenu:client:forceDance', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        local dance = GetRandomElement(Config.DanceAnimations)
        if RequestAnimDict(dance.dict) then
            TaskPlayAnim(ped, dance.dict, dance.anim, 8.0, -8.0, -1, 49, 0, false, false, false)
        end
    end
end)

RegisterNetEvent('qbx-trollmenu:client:forceSit')
AddEventHandler('qbx-trollmenu:client:forceSit', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        local sit = GetRandomElement(Config.SitAnimations)
        if RequestAnimDict(sit.dict) then
            TaskPlayAnim(ped, sit.dict, sit.anim, 8.0, -8.0, -1, 49, 0, false, false, false)
        end
    end
end)

RegisterNetEvent('qbx-trollmenu:client:randomTeleportNearby')
AddEventHandler('qbx-trollmenu:client:randomTeleportNearby', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        local coords = GetEntityCoords(ped)
        local offsetX = math.random(-50, 50)
        local offsetY = math.random(-50, 50)
        local newCoords = vector3(coords.x + offsetX, coords.y + offsetY, coords.z)
        SetEntityCoords(ped, newCoords, false, false, false, true)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:launchIntoAir')
AddEventHandler('qbx-trollmenu:client:launchIntoAir', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        ApplyForceToEntity(ped, 1, 0.0, 0.0, 50.0, 0.0, 0.0, 0.0, 0, false, true, true, false, true)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:screenShake')
AddEventHandler('qbx-trollmenu:client:screenShake', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', 1.0)
        CreateThread(function()
            Wait(3000)
            StopGameplayCamShaking(false)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeLag')
AddEventHandler('qbx-trollmenu:client:fakeLag', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        -- Simulate lag by freezing rendering briefly
        CreateThread(function()
            for i = 1, 10 do
                Wait(100)
                DisableAllControlActions(0)
            end
            EnableAllControlActions(0)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:disableSprint')
AddEventHandler('qbx-trollmenu:client:disableSprint', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        CreateThread(function()
            for i = 1, 30 do
                DisableControlAction(0, 21, true) -- Sprint
                Wait(100)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:disableJump')
AddEventHandler('qbx-trollmenu:client:disableJump', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        CreateThread(function()
            for i = 1, 30 do
                DisableControlAction(0, 22, true) -- Jump
                Wait(100)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:slipperyMovement')
AddEventHandler('qbx-trollmenu:client:slipperyMovement', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        ResetPedMovementClipset(ped)
        SetPedMoveAnimOverride(ped, 'move_m@drunk@verydrunk', 0)
        CreateThread(function()
            Wait(10000)
            ClearPedMoveAnimOverride(ped)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:randomFalling')
AddEventHandler('qbx-trollmenu:client:randomFalling', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        CreateThread(function()
            for i = 1, 5 do
                Wait(math.random(2000, 5000))
                SetPedToRagdoll(ped, 1500, 1500, 0, false, false, false)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:randomEmotes')
AddEventHandler('qbx-trollmenu:client:randomEmotes', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) then
        local emotes = {
            {dict = 'anim@mp_player_intcelebrationmale@air_guitar', anim = 'air_guitar'},
            {dict = 'anim@mp_player_intcelebrationmale@dance', anim = 'dance'},
            {dict = 'anim@mp_player_intcelebrationfemale@twerk', anim = 'twerk'},
            {dict = 'amb@world_human_cheering@male_a', anim = 'base'}
        }
        CreateThread(function()
            for i = 1, 5 do
                local emote = GetRandomElement(emotes)
                if RequestAnimDict(emote.dict) then
                    TaskPlayAnim(ped, emote.dict, emote.anim, 8.0, -8.0, 2000, 49, 0, false, false, false)
                end
                Wait(2500)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeDeathScreen')
AddEventHandler('qbx-trollmenu:client:fakeDeathScreen', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        DoScreenFadeOut(1000)
        Wait(1000)
        SetTimecycleModifier('death')
        Wait(3000)
        SetTimecycleModifier('default')
        DoScreenFadeIn(1000)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeBanScreen')
AddEventHandler('qbx-trollmenu:client:fakeBanScreen', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        -- Display fake ban message using notifications
        QBCore.Functions.Notify('You have been banned from the server', 'error', 10000)
        Wait(2000)
        QBCore.Functions.Notify('Reason: Suspicious Activity Detected', 'error', 10000)
        Wait(2000)
        QBCore.Functions.Notify('Appeal at: discord.gg/fake-ban', 'error', 10000)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeRestartWarning')
AddEventHandler('qbx-trollmenu:client:fakeRestartWarning', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.serverRestart
        for _, msg in ipairs(messages) do
            QBCore.Functions.Notify(msg, 'warning', 5000)
            Wait(2000)
        end
    end
end)

-- =====================
-- VEHICLE TROLLS
-- =====================

RegisterNetEvent('qbx-trollmenu:client:popTires')
AddEventHandler('qbx-trollmenu:client:popTires', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        for i = 0, 7 do
            SetVehicleTyreBurst(vehicle, i, true, 1000.0)
        end
    end
end)

RegisterNetEvent('qbx-trollmenu:client:killEngine')
AddEventHandler('qbx-trollmenu:client:killEngine', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        SetVehicleEngineOn(vehicle, false, false)
        SetVehicleFuelLevel(vehicle, 0.0)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:lockVehicle')
AddEventHandler('qbx-trollmenu:client:lockVehicle', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        SetVehicleDoorsLocked(vehicle, 4) -- Locked completely
    end
end)

RegisterNetEvent('qbx-trollmenu:client:launchVehicle')
AddEventHandler('qbx-trollmenu:client:launchVehicle', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        ApplyForceToEntity(vehicle, 1, 0.0, 0.0, 30.0, 0.0, 0.0, 0.0, 0, false, true, true, false, true)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:spinVehicle')
AddEventHandler('qbx-trollmenu:client:spinVehicle', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        CreateThread(function()
            for i = 1, 20 do
                SetVehicleForwardSpeed(vehicle, 50.0)
                SetVehicleSteerBias(vehicle, 1.0)
                Wait(100)
            end
            SetVehicleSteerBias(vehicle, 0.0)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:hornSpam')
AddEventHandler('qbx-trollmenu:client:hornSpam', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        CreateThread(function()
            for i = 1, 10 do
                StartVehicleHorn(vehicle, 500, 'HELDDOWN', false)
                Wait(300)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:vehicleBounce')
AddEventHandler('qbx-trollmenu:client:vehicleBounce', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        CreateThread(function()
            for i = 1, 10 do
                SetVehicleHydraulicWheels(vehicle, 1, 1.0)
                Wait(200)
                SetVehicleHydraulicWheels(vehicle, 0, 0.0)
                Wait(200)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:randomColors')
AddEventHandler('qbx-trollmenu:client:randomColors', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        SetVehicleCustomPrimaryColour(vehicle, math.random(0, 255), math.random(0, 255), math.random(0, 255))
        SetVehicleCustomSecondaryColour(vehicle, math.random(0, 255), math.random(0, 255), math.random(0, 255))
    end
end)

RegisterNetEvent('qbx-trollmenu:client:invisibleVehicle')
AddEventHandler('qbx-trollmenu:client:invisibleVehicle', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        SetEntityAlpha(vehicle, 0, false)
        SetEntityVisible(vehicle, false, false)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:flipVehicle')
AddEventHandler('qbx-trollmenu:client:flipVehicle', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle and vehicle ~= 0 then
        local heading = GetEntityHeading(vehicle)
        local coords = GetEntityCoords(vehicle)
        SetEntityRotation(vehicle, 0.0, 180.0, heading, 1, true)
    end
end)

-- =====================
-- VISUAL TROLLS
-- =====================

RegisterNetEvent('qbx-trollmenu:client:blackScreen')
AddEventHandler('qbx-trollmenu:client:blackScreen', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        CreateThread(function()
            for i = 1, 50 do
                DrawRect(0.5, 0.5, 2.0, 2.0, 0, 0, 0, 255)
                Wait(0)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:whiteScreen')
AddEventHandler('qbx-trollmenu:client:whiteScreen', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        CreateThread(function()
            for i = 1, 50 do
                DrawRect(0.5, 0.5, 2.0, 2.0, 255, 255, 255, 255)
                Wait(0)
            end
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:rainbowScreen')
AddEventHandler('qbx-trollmenu:client:rainbowScreen', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        CreateThread(function()
            local hue = 0
            for i = 1, 200 do
                local r, g, b = HSLToRGB(hue / 360.0, 1.0, 0.5)
                DrawRect(0.5, 0.5, 2.0, 2.0, r, g, b, 100)
                hue = (hue + 5) % 360
                Wait(0)
            end
        end)
    end
end)

-- Simple HSL to RGB helper
function HSLToRGB(h, s, l)
    local r, g, b
    if s == 0 then
        r, g, b = l, l, l
    else
        local function hue2rgb(p, q, t)
            if t < 0 then t = t + 1 end
            if t > 1 then t = t - 1 end
            if t < 1/6 then return p + (q - p) * 6 * t end
            if t < 1/2 then return q end
            if t < 2/3 then return p + (q - p) * (2/3 - t) * 6 end
            return p
        end
        local q = l < 0.5 and l * (1 + s) or l + s - l * s
        local p = 2 * l - q
        r = hue2rgb(p, q, h + 1/3)
        g = hue2rgb(p, q, h)
        b = hue2rgb(p, q, h - 1/3)
    end
    return math.floor(r * 255), math.floor(g * 255), math.floor(b * 255)
end

RegisterNetEvent('qbx-trollmenu:client:earthquakeCamera')
AddEventHandler('qbx-trollmenu:client:earthquakeCamera', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        ShakeGameplayCam('EARTHQUAKE_SHAKE', 1.0)
        CreateThread(function()
            Wait(5000)
            StopGameplayCamShaking(false)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:drunkCamera')
AddEventHandler('qbx-trollmenu:client:drunkCamera', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        ShakeGameplayCam('DRUNK_SHAKE', 1.5)
        CreateThread(function()
            Wait(10000)
            StopGameplayCamShaking(false)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:screenRotation')
AddEventHandler('qbx-trollmenu:client:screenRotation', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        -- Note: Full screen rotation requires more complex shader work
        -- This is a simplified version using camera manipulation
        local cam = GetRenderingCam()
        if cam ~= -1 then
            CreateThread(function()
                for i = 1, 100 do
                    local rot = GetCamRot(cam, 2)
                    SetCamRot(cam, rot.x, rot.y, rot.z + 5.0, 2)
                    Wait(50)
                end
            end)
        end
    end
end)

RegisterNetEvent('qbx-trollmenu:client:ufoEffect')
AddEventHandler('qbx-trollmenu:client:ufoEffect', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        SetTimecycleModifier('ufo_deathray')
        CreateThread(function()
            Wait(10000)
            ClearTimecycleModifier()
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:alienVision')
AddEventHandler('qbx-trollmenu:client:alienVision', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        SetTimecycleModifier('nightvision')
        CreateThread(function()
            Wait(10000)
            ClearTimecycleModifier()
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:hallucinationEffect')
AddEventHandler('qbx-trollmenu:client:hallucinationEffect', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        SetTimecycleModifier('hud_def_blur_strong')
        ShakeGameplayCam('TRIPPOUT_SHAKE', 1.0)
        CreateThread(function()
            Wait(10000)
            ClearTimecycleModifier()
            StopGameplayCamShaking(false)
        end)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:randomCameraSpin')
AddEventHandler('qbx-trollmenu:client:randomCameraSpin', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local cam = GetRenderingCam()
        if cam ~= -1 then
            CreateThread(function()
                for i = 1, 50 do
                    local rot = GetCamRot(cam, 2)
                    SetCamRot(cam, rot.x + math.random(-10, 10), rot.y + math.random(-10, 10), rot.z + math.random(-30, 30), 2)
                    Wait(100)
                end
            end)
        end
    end
end)

-- =====================
-- NPC TROLLS
-- =====================

RegisterNetEvent('qbx-trollmenu:client:spawnNPC')
AddEventHandler('qbx-trollmenu:client:spawnNPC', function(targetId, npcType)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if not DoesEntityExist(ped) then return end
    
    local coords = GetEntityCoords(ped)
    local model = Config.NPCModels[npcType]
    
    if not model then return end
    
    RequestModel(model)
    Wait(100)
    
    local spawnedPeds = {}
    local count = 1
    
    if npcType == 'bodyguards' then count = 4 end
    if npcType == 'zombie' then count = 5 end
    if npcType == 'police' then count = 3 end
    
    for i = 1, count do
        local offset = vector3(math.random(-5, 5), math.random(-5, 5), 0)
        local spawnCoords = coords + offset
        local newPed = CreatePed(2, model, spawnCoords.x, spawnCoords.y, spawnCoords.z, math.random(0, 360), false, true)
        
        if npcType == 'clown' or npcType == 'attacker' or npcType == 'police' then
            SetPedRelationGroup(newPed, GetPedRelationshipGroupHash(ped))
            SetPedAsEnemy(newPed, ped)
            SetPedCombatAttributes(newPed, 46, true)
            GiveWeaponToPed(newPed, GetHashKey('WEAPON_KNIFE'), 1, false, false)
        end
        
        table.insert(spawnedPeds, newPed)
    end
    
    -- Cleanup after 30 seconds
    CreateThread(function()
        Wait(30000)
        for _, spawnedPed in ipairs(spawnedPeds) do
            if DoesEntityExist(spawnedPed) then
                DeleteEntity(spawnedPed)
            end
        end
    end)
end)

-- =====================
-- FUN EVENTS
-- =====================

RegisterNetEvent('qbx-trollmenu:client:funEvent')
AddEventHandler('qbx-trollmenu:client:funEvent', function(targetId, eventType)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if not DoesEntityExist(ped) then return end
    
    local coords = GetEntityCoords(ped)
    
    if eventType == 'fireworks' then
        for i = 1, 10 do
            local offset = vector3(math.random(-20, 20), math.random(-20, 20), math.random(5, 15))
            local fwCoords = coords + offset
            StartScriptFire(fwCoords.x, fwCoords.y, fwCoords.z, 0, false)
            Wait(200)
        end
    elseif eventType == 'lightning' then
        for i = 1, 5 do
            local offset = vector3(math.random(-10, 10), math.random(-10, 10), 0)
            local strikeCoords = coords + offset
            AddExplosion(strikeCoords.x, strikeCoords.y, strikeCoords.z, 6, 1.0, true, false, 1.0)
            Wait(500)
        end
    elseif eventType == 'meteorShower' then
        for i = 1, 20 do
            local offset = vector3(math.random(-30, 30), math.random(-30, 30), 20)
            local meteorCoords = coords + offset
            AddExplosion(meteorCoords.x, meteorCoords.y, meteorCoords.z, 2, 2.0, true, false, 5.0)
            Wait(100)
        end
    elseif eventType == 'ufoAbduction' then
        -- Lift player into the air with invisible vehicle effect
        ApplyForceToEntity(ped, 1, 0.0, 0.0, 20.0, 0.0, 0.0, 0.0, 0, false, true, true, false, true)
        SetTimecycleModifier('ufo_deathray')
        Wait(5000)
        ClearTimecycleModifier()
    elseif eventType == 'clownInvasion' then
        TriggerEvent('qbx-trollmenu:client:spawnNPC', targetId, 'clown')
        Wait(1000)
        TriggerEvent('qbx-trollmenu:client:spawnNPC', targetId, 'clown')
        Wait(1000)
        TriggerEvent('qbx-trollmenu:client:spawnNPC', targetId, 'clown')
    elseif eventType == 'chickenArmy' then
        for i = 1, 20 do
            local offset = vector3(math.random(-10, 10), math.random(-10, 10), 0)
            local chickenCoords = coords + offset
            local chicken = CreatePed(2, GetHashKey('a_c_chicken'), chickenCoords.x, chickenCoords.y, chickenCoords.z, math.random(0, 360), false, true)
        end
    elseif eventType == 'ghostFollower' then
        local ghost = CreatePed(2, GetHashKey('mp_m_exoshirt_00'), coords.x, coords.y, coords.z, 0.0, true, true)
        SetEntityVisible(ghost, false, false)
        SetEntityAlpha(ghost, 100, false)
        -- Make ghost follow player
        CreateThread(function()
            for i = 1, 600 do
                if DoesEntityExist(ped) and DoesEntityExist(ghost) then
                    local pedCoords = GetEntityCoords(ped)
                    TaskGoToCoordAnyMeans(ghost, pedCoords.x, pedCoords.y, pedCoords.z, 1.0, 0, false, 0, 0.5)
                end
                Wait(100)
            end
            if DoesEntityExist(ghost) then
                DeleteEntity(ghost)
            end
        end)
    elseif eventType == 'explosionRing' then
        for angle = 0, 360, 30 do
            local rad = angle * math.pi / 180
            local offset = vector3(math.cos(rad) * 10, math.sin(rad) * 10, 0)
            local expCoords = coords + offset
            AddExplosion(expCoords.x, expCoords.y, expCoords.z, 0, 1.0, false, true, 0.0)
            Wait(100)
        end
    elseif eventType == 'hauntedMode' then
        SetTimecycleModifier('FIB_b')
        ShakeGameplayCam('SMALL_EXPLOSION_SHAKE', 0.5)
        -- Spawn ghost
        local ghost = CreatePed(2, GetHashKey('mp_m_exoshirt_00'), coords.x, coords.y, coords.z, 0.0, true, true)
        SetEntityVisible(ghost, false, false)
        CreateThread(function()
            Wait(15000)
            ClearTimecycleModifier()
            StopGameplayCamShaking(false)
            if DoesEntityExist(ghost) then
                DeleteEntity(ghost)
            end
        end)
    elseif eventType == 'alienInvasion' then
        SetTimecycleModifier('ufo_deathray')
        for i = 1, 10 do
            local offset = vector3(math.random(-20, 20), math.random(-20, 20), 0)
            local alienCoords = coords + offset
            local alien = CreatePed(2, GetHashKey('s_m_y_swat_01'), alienCoords.x, alienCoords.y, alienCoords.z, math.random(0, 360), false, true)
            GiveWeaponToPed(alien, GetHashKey('WEAPON_RAYPISTOL'), 100, false, false)
        end
        CreateThread(function()
            Wait(30000)
            ClearTimecycleModifier()
        end)
    end
end)

-- =====================
-- EXTRA FUNNY TROLLS (Fake Notifications)
-- =====================

RegisterNetEvent('qbx-trollmenu:client:fakeMoneyNotification')
AddEventHandler('qbx-trollmenu:client:fakeMoneyNotification', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.moneyReceived
        local msg = GetRandomElement(messages)
        QBCore.Functions.Notify(msg, 'success', 5000)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeAdminMessage')
AddEventHandler('qbx-trollmenu:client:fakeAdminMessage', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.adminMessages
        local msg = GetRandomElement(messages)
        QBCore.Functions.Notify(msg, 'error', 5000)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakePlayerJoined')
AddEventHandler('qbx-trollmenu:client:fakePlayerJoined', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.playerJoined
        local msg = GetRandomElement(messages)
        local fakeName = 'FakePlayer_' .. math.random(1000, 9999)
        TriggerEvent('chat:addMessage', {
            color = {0, 255, 0},
            multiline = true,
            args = {'System', msg:format(fakeName)}
        })
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakePlayerLeft')
AddEventHandler('qbx-trollmenu:client:fakePlayerLeft', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.playerLeft
        local msg = GetRandomElement(messages)
        local fakeName = GetPlayerName(PlayerId())
        TriggerEvent('chat:addMessage', {
            color = {255, 0, 0},
            multiline = true,
            args = {'System', msg:format(fakeName)}
        })
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeAchievement')
AddEventHandler('qbx-trollmenu:client:fakeAchievement', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.achievementUnlock
        local msg = GetRandomElement(messages)
        QBCore.Functions.Notify(msg, 'primary', 5000)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeScreenshotRequest')
AddEventHandler('qbx-trollmenu:client:fakeScreenshotRequest', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.screenshotRequest
        local msg = GetRandomElement(messages)
        QBCore.Functions.Notify(msg, 'warning', 10000)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeBountyAlert')
AddEventHandler('qbx-trollmenu:client:fakeBountyAlert', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.bountyAlert
        local msg = GetRandomElement(messages)
        QBCore.Functions.Notify(msg, 'error', 5000)
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeWantedLevel')
AddEventHandler('qbx-trollmenu:client:fakeWantedLevel', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.wantedLevel
        local msg = GetRandomElement(messages)
        QBCore.Functions.Notify(msg, 'error', 5000)
        -- Flash wanted stars
        for i = 1, 5 do
            SetPlayerWantedLevel(PlayerId(), 5, false)
            Wait(500)
            SetPlayerWantedLevel(PlayerId(), 0, false)
            Wait(500)
        end
    end
end)

RegisterNetEvent('qbx-trollmenu:client:fakeDisconnectWarning')
AddEventHandler('qbx-trollmenu:client:fakeDisconnectWarning', function(targetId)
    local ped = GetPlayerPed(GetPlayerFromServerId(targetId))
    if DoesEntityExist(ped) and ped == PlayerPedId() then
        local messages = Config.FakeMessages.disconnectWarning
        local msg = GetRandomElement(messages)
        QBCore.Functions.Notify(msg, 'error', 5000)
        -- Simulate connection issues
        DoScreenFadeOut(500)
        Wait(1000)
        DoScreenFadeIn(500)
    end
end)
