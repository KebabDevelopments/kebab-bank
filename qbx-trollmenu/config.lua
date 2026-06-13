Config = {}

-- Permission settings
Config.Permission = 'trollmenu.admin' -- ACE permission required to use the menu

-- Webhook logging (optional)
Config.WebhookLogging = {
    enabled = false,
    webhookUrl = 'https://discord.com/api/webhooks/YOUR_WEBHOOK_URL',
    logTrollActions = true, -- Log when a troll is used on a player
    logAdminName = true     -- Include admin name in logs
}

-- Troll cooldowns (in milliseconds) to prevent spam
Config.Cooldowns = {
    freeze = 1000,
    ragdoll = 2000,
    launch = 5000,
    teleport = 3000,
    vehicleLaunch = 5000,
    lightning = 3000,
    explosion = 5000,
    fireworks = 10000
}

-- Fake notification messages
Config.FakeMessages = {
    moneyReceived = {
        "You received $1,000,000 from an anonymous donor!",
        "Bank Transfer: +$500,000 (Government Stimulus)",
        "Crypto Wallet: +25 BTC received!",
        "You found a briefcase with $100,000!"
    },
    adminMessages = {
        "ADMIN: Please stop what you're doing immediately.",
        "ADMIN: Your actions have been logged.",
        "ADMIN: A moderator is spectating you.",
        "ADMIN: Final warning before kick."
    },
    serverRestart = {
        "Server restarting in 5 minutes for maintenance.",
        "Server restart scheduled: 3 minutes remaining.",
        "CRITICAL: Server shutdown imminent (2 minutes)."
    },
    playerJoined = {
        "%s joined the server.",
        "VIP Player %s has arrived!",
        "Admin %s is now online."
    },
    playerLeft = {
        "%s disconnected from the server.",
        "%s left the game (Connection Lost).",
        "Player %s was kicked by anti-cheat."
    },
    achievementUnlock = {
        "🏆 Achievement Unlocked: Professional Menace",
        "🏆 Achievement Unlocked: Chaos Agent Level 5",
        "🏆 Achievement Unlocked: Master of Mayhem",
        "🏆 Achievement Unlocked: Public Enemy #1"
    },
    screenshotRequest = {
        "Staff Request: Please take a screenshot (F12) and send it in Discord.",
        "Anti-Cheat: Screenshot verification required within 60 seconds.",
        "Moderation: Submit a screenshot or face temporary suspension."
    },
    bountyAlert = {
        "⚠️ BOUNTY: $50,000 placed on your head!",
        "⚠️ BOUNTY ALERT: Multiple players are hunting you!",
        "⚠️ CONTRACT: Assassin hired to eliminate you."
    },
    wantedLevel = {
        "⭐ WANTED LEVEL INCREASED: 5 Stars",
        "⚠️ POLICE ALERT: All units converge on your location!",
        "🚨 EMERGENCY: SWAT team deployed to your position."
    },
    disconnectWarning = {
        "⚠️ CONNECTION UNSTABLE: Reconnecting in 5 seconds...",
        "ERROR: Lost connection to server. Reconnecting...",
        "⚠️ SERVER TIMEOUT: Please wait while we reconnect you."
    }
}

-- NPC Spawn Models
Config.NPCModels = {
    clown = 'ig_clown',
    chicken = 'a_c_chicken',
    monkey = 'a_c_chimp',
    zombie = 'u_m_y_zombie_01',
    cop = 's_m_p_policeforces_01',
    bodyguard = 's_m_y_bodyguard_01',
    attacker = 'a_m_y_stlat_02',
    invisible = 'mp_m_exoshirt_00'
}

-- Dance animations
Config.DanceAnimations = {
    {dict = 'amb@world_human_strip_watch_stand@male_a@idle_a', anim = 'idle_a'},
    {dict = 'anim@amb@nightclub@mini@dancing@male_02@', anim = 'dance_loop_male_02'},
    {dict = 'anim@amb@nightclub@mini@dancing@male_01@', anim = 'dance_loop_male_01'},
    {dict = 'special_ped@mountain_dancer@monologue_2@mountain_dancer_2', anim = 'dance_move'}
}

-- Sit animations
Config.SitAnimations = {
    {dict = 'anim@amb@business@mg@various@sit@male_a@idle_a', anim = 'idle_a'},
    {dict = 'anim@amb@clubhouse@table@female@base', anim = 'base_female'},
    {dict = 'anim@amb@clubhouse@table@male@base', anim = 'base_male'}
}
