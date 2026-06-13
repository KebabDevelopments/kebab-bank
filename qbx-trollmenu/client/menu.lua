local menuOpen = false

-- Main menu structure
local function CreatePlayerSubmenu(playerId, playerName)
    local options = {}
    
    -- Player Trolls
    table.insert(options, {
        title = 'Player Trolls',
        description = 'Direct player manipulation trolls',
        icon = 'fa-user',
        arrow = true,
        onSelect = function()
            CreatePlayerTrollMenu(playerId, playerName)
        end
    })
    
    -- Vehicle Trolls
    table.insert(options, {
        title = 'Vehicle Trolls',
        description = 'Mess with their ride',
        icon = 'fa-car',
        arrow = true,
        onSelect = function()
            CreateVehicleTrollMenu(playerId, playerName)
        end
    })
    
    -- Visual Trolls
    table.insert(options, {
        title = 'Visual Trolls',
        description = 'Mind-bending visual effects',
        icon = 'fa-eye',
        arrow = true,
        onSelect = function()
            CreateVisualTrollMenu(playerId, playerName)
        end
    })
    
    -- NPC Trolls
    table.insert(options, {
        title = 'NPC Trolls',
        description = 'Spawn some chaos',
        icon = 'fa-users',
        arrow = true,
        onSelect = function()
            CreateNPCTrollMenu(playerId, playerName)
        end
    })
    
    -- Fun Events
    table.insert(options, {
        title = 'Fun Events',
        description = 'Large scale troll events',
        icon = 'fa-party-horn',
        arrow = true,
        onSelect = function()
            CreateFunEventMenu(playerId, playerName)
        end
    })
    
    lib.registerContext({
        id = ('player_submenu_%s'):format(playerId),
        title = ('🎭 %s'):format(playerName),
        options = options
    })
    
    lib.showContext(('player_submenu_%s'):format(playerId))
end

-- Player Troll Submenu
function CreatePlayerTrollMenu(playerId, playerName)
    local options = {}
    
    table.insert(options, {
        title = '❄️ Freeze',
        description = 'Freeze the player in place',
        icon = 'fa-snowflake',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'freeze')
        end
    })
    
    table.insert(options, {
        title = '🔥 Unfreeze',
        description = 'Unfreeze the player',
        icon = 'fa-fire',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'unfreeze')
        end
    })
    
    table.insert(options, {
        title = '🧸 Ragdoll',
        description = 'Make the player fall down',
        icon = 'fa-person-falling',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'ragdoll')
        end
    })
    
    table.insert(options, {
        title = '🔄 Continuous Ragdoll',
        description = 'Player keeps falling repeatedly',
        icon = 'fa-arrows-spin',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'continuousRagdoll')
        end
    })
    
    table.insert(options, {
        title = '🔀 Reverse Controls',
        description = 'Invert their movement controls',
        icon = 'fa-retweet',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'reverseControls')
        end
    })
    
    table.insert(options, {
        title = '🍺 Drunk Movement',
        description = 'Make them walk like they\'re drunk',
        icon = 'fa-beer-mug-empty',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'drunkMovement')
        end
    })
    
    table.insert(options, {
        title = '🐜 Tiny Ped',
        description = 'Shrink the player',
        icon = 'fa-compress',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'tinyPed')
        end
    })
    
    table.insert(options, {
        title = '🦕 Giant Ped',
        description = 'Make the player huge',
        icon = 'fa-expand',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'giantPed')
        end
    })
    
    table.insert(options, {
        title = '💃 Force Dance',
        description = 'Make them dance',
        icon = 'fa-music',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'forceDance')
        end
    })
    
    table.insert(options, {
        title = '🪑 Force Sit',
        description = 'Force the player to sit',
        icon = 'fa-chair',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'forceSit')
        end
    })
    
    table.insert(options, {
        title = '🌀 Random Teleport Nearby',
        description = 'Teleport them to a random nearby location',
        icon = 'fa-location-crosshairs',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'randomTeleportNearby')
        end
    })
    
    table.insert(options, {
        title = '🚀 Launch Into Air',
        description = 'Yeet them into the sky',
        icon = 'fa-rocket',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'launchIntoAir')
        end
    })
    
    table.insert(options, {
        title = '📳 Screen Shake',
        description = 'Shake their screen violently',
        icon = 'fa-mobile-screen',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'screenShake')
        end
    })
    
    table.insert(options, {
        title = '📶 Fake Lag',
        description = 'Simulate network lag',
        icon = 'fa-wifi',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'fakeLag')
        end
    })
    
    table.insert(options, {
        title = '🚫 Disable Sprint',
        description = 'Prevent them from sprinting',
        icon = 'fa-person-walking-luggage',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'disableSprint')
        end
    })
    
    table.insert(options, {
        title = '🦘 Disable Jump',
        description = 'Remove their ability to jump',
        icon = 'fa-person-walking-arrow-right',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'disableJump')
        end
    })
    
    table.insert(options, {
        title = '🧊 Slippery Movement',
        description = 'Make the ground icy for them',
        icon = 'fa-skating',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'slipperyMovement')
        end
    })
    
    table.insert(options, {
        title = '📉 Random Falling',
        description = 'Randomly make them fall over',
        icon = 'fa-person-falling-burst',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'randomFalling')
        end
    })
    
    table.insert(options, {
        title = '🎭 Random Emotes',
        description = 'Force random emotes on them',
        icon = 'fa-theater-masks',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'randomEmotes')
        end
    })
    
    table.insert(options, {
        title = '💀 Fake Death Screen',
        description = 'Show them the Wasted screen',
        icon = 'fa-skull',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'fakeDeathScreen')
        end
    })
    
    table.insert(options, {
        title = '🚔 Fake Ban Screen',
        description = 'Fake ban message overlay',
        icon = 'fa-gavel',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'fakeBanScreen')
        end
    })
    
    table.insert(options, {
        title = '⚠️ Fake Restart Warning',
        description = 'Fake server restart countdown',
        icon = 'fa-triangle-exclamation',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollPlayer', playerId, 'fakeRestartWarning')
        end
    })
    
    lib.registerContext({
        id = ('player_trolls_%s'):format(playerId),
        title = ('🎮 %s - Player Trolls'):format(playerName),
        options = options
    })
    
    lib.showContext(('player_trolls_%s'):format(playerId))
end

-- Vehicle Troll Submenu
function CreateVehicleTrollMenu(playerId, playerName)
    local options = {}
    
    table.insert(options, {
        title = '🎈 Pop All Tires',
        description = 'Burst all their tires',
        icon = 'fa-circle-dot',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'popTires')
        end
    })
    
    table.insert(options, {
        title = '🔥 Kill Engine',
        description = 'Turn off their engine',
        icon = 'fa-car-burst',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'killEngine')
        end
    })
    
    table.insert(options, {
        title = '🔒 Lock Vehicle',
        description = 'Lock all doors',
        icon = 'fa-lock',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'lockVehicle')
        end
    })
    
    table.insert(options, {
        title = '🚀 Launch Vehicle',
        description = 'Send their car flying',
        icon = 'fa-jet-fighter',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'launchVehicle')
        end
    })
    
    table.insert(options, {
        title = '🌀 Spin Vehicle',
        description = 'Make their vehicle spin uncontrollably',
        icon = 'fa-dharmachakra',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'spinVehicle')
        end
    })
    
    table.insert(options, {
        title = '📢 Random Horn Spam',
        description = 'Honk horn randomly',
        icon = 'fa-bullhorn',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'hornSpam')
        end
    })
    
    table.insert(options, {
        title = '🏀 Vehicle Bounce',
        description = 'Make the vehicle bounce like lowrider',
        icon = 'fa-basketball',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'vehicleBounce')
        end
    })
    
    table.insert(options, {
        title = '🌈 Random Vehicle Colours',
        description = 'Change to random colors',
        icon = 'fa-palette',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'randomColors')
        end
    })
    
    table.insert(options, {
        title = '👻 Turn Vehicle Invisible',
        description = 'Ghost mode activated',
        icon = 'fa-ghost',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'invisibleVehicle')
        end
    })
    
    table.insert(options, {
        title = '🔄 Flip Vehicle',
        description = 'Flip the vehicle upside down',
        icon = 'fa-refresh',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVehicle', playerId, 'flipVehicle')
        end
    })
    
    lib.registerContext({
        id = ('vehicle_trolls_%s'):format(playerId),
        title = ('🚗 %s - Vehicle Trolls'):format(playerName),
        options = options
    })
    
    lib.showContext(('vehicle_trolls_%s'):format(playerId))
end

-- Visual Troll Submenu
function CreateVisualTrollMenu(playerId, playerName)
    local options = {}
    
    table.insert(options, {
        title = '⬛ Black Screen',
        description = 'Turn their screen black',
        icon = 'fa-square',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'blackScreen')
        end
    })
    
    table.insert(options, {
        title = '⬜ White Screen',
        description = 'Blinding white screen',
        icon = 'fa-square-full',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'whiteScreen')
        end
    })
    
    table.insert(options, {
        title = '🌈 Rainbow Screen',
        description = 'Trippy rainbow effect',
        icon = 'fa-rainbow',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'rainbowScreen')
        end
    })
    
    table.insert(options, {
        title = '🌍 Earthquake Camera',
        description = 'Shaky camera effect',
        icon = 'fa-house-crack',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'earthquakeCamera')
        end
    })
    
    table.insert(options, {
        title = '🍺 Drunk Camera',
        description = 'Wobbly drunk vision',
        icon = 'fa-beer-mug-empty',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'drunkCamera')
        end
    })
    
    table.insert(options, {
        title = '🔄 Screen Rotation',
        description = 'Rotate their entire screen',
        icon = 'fa-rotate',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'screenRotation')
        end
    })
    
    table.insert(options, {
        title = '🛸 UFO Effect',
        description = 'Alien abduction vibes',
        icon = 'fa-flying-disc',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'ufoEffect')
        end
    })
    
    table.insert(options, {
        title = '👽 Alien Vision',
        description = 'Thermal/night vision style',
        icon = 'fa-glasses',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'alienVision')
        end
    })
    
    table.insert(options, {
        title = '🌀 Hallucination Effect',
        description = 'Mind-bending visuals',
        icon = 'fa-brain',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'hallucinationEffect')
        end
    })
    
    table.insert(options, {
        title = '🎡 Random Camera Spin',
        description = 'Camera spins around randomly',
        icon = 'fa-fan',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:trollVisual', playerId, 'randomCameraSpin')
        end
    })
    
    lib.registerContext({
        id = ('visual_trolls_%s'):format(playerId),
        title = ('👁️ %s - Visual Trolls'):format(playerName),
        options = options
    })
    
    lib.showContext(('visual_trolls_%s'):format(playerId))
end

-- NPC Troll Submenu
function CreateNPCTrollMenu(playerId, playerName)
    local options = {}
    
    table.insert(options, {
        title = '🤡 Spawn Angry Clown',
        description = 'A menacing clown appears',
        icon = 'fa-face-grin-tongue-wink',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'clown')
        end
    })
    
    table.insert(options, {
        title = '🐔 Spawn Angry Chicken',
        description = 'Aggressive chicken attack',
        icon = 'fa-feather-pointed',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'chicken')
        end
    })
    
    table.insert(options, {
        title = '🐵 Spawn Angry Monkey',
        description = 'Mischievous monkey spawns',
        icon = 'fa-monkey',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'monkey')
        end
    })
    
    table.insert(options, {
        title = '💂 Spawn Bodyguards',
        description = 'Personal security detail',
        icon = 'fa-user-shield',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'bodyguards')
        end
    })
    
    table.insert(options, {
        title = '👮 Spawn Police Attack',
        description = 'Police raid incoming',
        icon = 'fa-person-military-rifle',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'police')
        end
    })
    
    table.insert(options, {
        title = '🧟 Spawn Zombie Group',
        description = 'Zombie apocalypse begins',
        icon = 'fa-person-walking-dashed-line-arrow-right',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'zombie')
        end
    })
    
    table.insert(options, {
        title = '🔫 Spawn Random Attacker',
        description = 'Hostile NPC spawns',
        icon = 'fa-gun',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'attacker')
        end
    })
    
    table.insert(options, {
        title = '👻 Spawn Invisible Stalker',
        description = 'Something invisible follows them',
        icon = 'fa-user-invisible',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:spawnNPC', playerId, 'invisible')
        end
    })
    
    lib.registerContext({
        id = ('npc_trolls_%s'):format(playerId),
        title = ('🧍 %s - NPC Trolls'):format(playerName),
        options = options
    })
    
    lib.showContext(('npc_trolls_%s'):format(playerId))
end

-- Fun Event Submenu
function CreateFunEventMenu(playerId, playerName)
    local options = {}
    
    table.insert(options, {
        title = '🎆 Fireworks Around Player',
        description = 'Celebratory fireworks display',
        icon = 'fa-sparkles',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'fireworks')
        end
    })
    
    table.insert(options, {
        title = '⚡ Lightning Strike Nearby',
        description = 'Zeus strikes close by',
        icon = 'fa-bolt',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'lightning')
        end
    })
    
    table.insert(options, {
        title = '☄️ Meteor Shower Effect',
        description = 'Incoming meteor shower',
        icon = 'fa-meteor',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'meteorShower')
        end
    })
    
    table.insert(options, {
        title = '🛸 UFO Abduction Effect',
        description = 'Beam me up Scotty!',
        icon = 'fa-flying-disc',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'ufoAbduction')
        end
    })
    
    table.insert(options, {
        title = '🤡 Clown Invasion',
        description = 'Clowns everywhere!',
        icon = 'fa-people-group',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'clownInvasion')
        end
    })
    
    table.insert(options, {
        title = '🐔 Chicken Army',
        description = 'An army of chickens appears',
        icon = 'fa-dove',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'chickenArmy')
        end
    })
    
    table.insert(options, {
        title = '👻 Ghost Follower',
        description = 'Haunted by a ghost',
        icon = 'fa-ghost',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'ghostFollower')
        end
    })
    
    table.insert(options, {
        title = '💥 Random Explosion Ring',
        description = 'Explosions in a circle',
        icon = 'fa-bomb',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'explosionRing')
        end
    })
    
    table.insert(options, {
        title = '🏚️ Haunted Mode',
        description = 'Spooky paranormal activity',
        icon = 'fa-house-chimney-crack',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'hauntedMode')
        end
    })
    
    table.insert(options, {
        title = '👾 Alien Invasion',
        description = 'They\'re among us!',
        icon = 'fa-robot',
        onSelect = function()
            TriggerServerEvent('qbx-trollmenu:server:funEvent', playerId, 'alienInvasion')
        end
    })
    
    lib.registerContext({
        id = ('fun_events_%s'):format(playerId),
        title = ('🎉 %s - Fun Events'):format(playerName),
        options = options
    })
    
    lib.showContext(('fun_events_%s'):format(playerId))
end

-- Main function to open the troll menu
function OpenTrollMenu()
    if menuOpen then return end
    
    local players = {}
    local onlinePlayers = GetActivePlayers()
    
    for _, playerId in ipairs(onlinePlayers) do
        if playerId ~= PlayerId() then
            local playerName = GetPlayerName(playerId)
            table.insert(players, {
                title = playerName,
                description = ('Server ID: %s'):format(GetPlayerServerId(playerId)),
                icon = 'fa-user',
                arrow = true,
                onSelect = function()
                    CreatePlayerSubmenu(playerId, playerName)
                end
            })
        end
    end
    
    if #players == 0 then
        QBCore.Functions.Notify('No other players online!', 'error')
        return
    end
    
    lib.registerContext({
        id = 'trollmenu_main',
        title = '🎭 Troll Menu',
        options = players
    })
    
    lib.showContext('trollmenu_main')
    menuOpen = true
end

-- Close menu handler
RegisterNUICallback('closeContext', function(data, cb)
    menuOpen = false
    cb('ok')
end)
