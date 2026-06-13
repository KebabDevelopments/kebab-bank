# qbx-trollmenu

A simple, fun, admin-only troll menu for Qbox servers. This resource provides a comprehensive collection of troll effects that can be used on players for entertainment purposes on your RP server.

## Features

- **Qbox Compatible**: Built specifically for Qbox framework
- **Ox Lib Integration**: Modern, searchable context menu UI
- **ACE Permissions**: Secure permission system using `trollmenu.admin`
- **OneSync Ready**: Full OneSync support for multiplayer functionality
- **Webhook Logging**: Optional Discord webhook logging for admin actions
- **Lightweight**: Optimized code with minimal resource usage

## Requirements

- [Qbox Framework](https://github.com/Qbox-project/qbx_core)
- [Ox Lib](https://github.com/overextended/ox_lib)
- OneSync enabled

## Installation

1. Clone or download this repository into your resources folder:
   ```
   resources/qbx-trollmenu
   ```

2. Add the following to your `server.cfg`:
   ```cfg
   ensure qbx-trollmenu
   ```

3. Set up ACE permissions in your `server.cfg`:
   ```cfg
   add_principal identifier.fivem:YOUR_STEAM_ID qbx-trollmenu.admin
   # Or for Discord:
   add_principal identifier.discord:YOUR_DISCORD_ID qbx-trollmenu.admin
   ```

## Configuration

Edit `config.lua` to customize:

- **Permission Level**: Change the required ACE permission
- **Webhook Logging**: Enable/disable Discord logging and set webhook URL
- **Cooldowns**: Adjust cooldown times for various trolls
- **Fake Messages**: Customize fake notification messages
- **NPC Models**: Configure which ped models spawn for each NPC type

## Usage

### Command

Open the troll menu with:
```
/trollmenu
```

### Menu Structure

```
Troll Menu
└── Online Players
    └── [Player Name]
        ├── Player Trolls
        ├── Vehicle Trolls
        ├── Visual Trolls
        ├── NPC Trolls
        └── Fun Events
```

### Troll Categories

#### Player Trolls
- Freeze / Unfreeze
- Ragdoll / Continuous Ragdoll
- Reverse Controls
- Drunk Movement
- Tiny / Giant Ped
- Force Dance / Sit
- Random Teleport Nearby
- Launch Into Air
- Screen Shake
- Fake Lag
- Disable Sprint / Jump
- Slippery Movement
- Random Falling
- Random Emotes
- Fake Death/Ban/Restart Screens

#### Vehicle Trolls
- Pop All Tires
- Kill Engine
- Lock Vehicle
- Launch / Spin Vehicle
- Horn Spam
- Vehicle Bounce
- Random Colors
- Invisible Vehicle
- Flip Vehicle

#### Visual Trolls
- Black / White Screen
- Rainbow Screen
- Earthquake / Drunk Camera
- Screen Rotation
- UFO Effect
- Alien Vision
- Hallucination Effect
- Random Camera Spin

#### NPC Trolls
- Spawn Angry Clown
- Spawn Angry Chicken
- Spawn Angry Monkey
- Spawn Bodyguards
- Spawn Police Attack
- Spawn Zombie Group
- Spawn Random Attacker
- Spawn Invisible Stalker

#### Fun Events
- Fireworks Display
- Lightning Strike
- Meteor Shower
- UFO Abduction
- Clown Invasion
- Chicken Army
- Ghost Follower
- Explosion Ring
- Haunted Mode
- Alien Invasion

#### Extra Funny Trolls (Fake Notifications)
- Fake Money Received
- Fake Admin Messages
- Fake Server Restart Warnings
- Fake Player Join/Leave Messages
- Fake Achievement Unlocks
- Fake Screenshot Requests
- Fake Bounty Alerts
- Fake Wanted Level Notifications
- Fake Disconnect Warnings

## Security

- All troll actions require the `trollmenu.admin` ACE permission
- Server-side validation prevents unauthorized use
- Attempting to use without permission will result in a kick
- Optional webhook logging tracks all admin actions

## Exports

### Client Exports

```lua
-- Check if player has permission
local hasPermission = exports['qbx-trollmenu']:HasPermission()

-- Log a troll action
exports['qbx-trollmenu']:LogTrollAction(targetName, trollType, adminName)
```

### Server Exports

```lua
-- Check if source has permission
local hasPermission = exports['qbx-trollmenu']:HasPermission(source)

-- Trigger a troll programmatically
local success = exports['qbx-trollmenu']:TriggerTroll(adminSource, targetId, trollType, category)
-- Categories: 'player', 'vehicle', 'visual', 'npc', 'event'
```

## File Structure

```
qbx-trollmenu/
├── fxmanifest.lua      # Resource manifest
├── config.lua          # Configuration file
├── client/
│   ├── main.lua        # Core client functionality
│   ├── menu.lua        # Ox Lib menu definitions
│   └── trolls.lua      # Troll effect implementations
├── server/
│   └── main.lua        # Server-side logic and security
└── README.md           # This file
```

## Troubleshooting

### Menu doesn't open
- Ensure you have the `trollmenu.admin` ACE permission
- Check that Ox Lib is installed and running
- Verify Qbox core is loaded

### Trolls not working on other players
- Ensure OneSync is enabled on your server
- Check that the target player is within network range for certain effects

### Webhook logging not working
- Verify the webhook URL is correct in config.lua
- Ensure the server has internet access
- Check server console for HTTP errors

## Credits

- Developed for Qbox community servers
- Built with Ox Lib for modern UI
- Designed for fun and entertainment on RP servers

## License

This resource is provided as-is for use on FiveM servers. Modify and distribute as needed for your community.

---

**Note**: This is a troll menu designed for entertainment purposes. Use responsibly and ensure all server admins understand appropriate usage guidelines.
