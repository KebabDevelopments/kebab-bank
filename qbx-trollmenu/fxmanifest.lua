fx_version '1'
game 'gta5'
lua54 'yes'

name 'qbx-trollmenu'
description 'A simple, fun, admin-only troll menu for Qbox servers'
author 'Qbox'
version '1.0.0'

dependencies {
    '/server:5186',
    '/onesync',
    'ox_lib',
    'qbx_core'
}

shared_scripts {
    '@ox_lib/init.lua',
    'config.lua'
}

client_scripts {
    'client/main.lua',
    'client/menu.lua',
    'client/trolls.lua'
}

server_scripts {
    'server/main.lua'
}

files {
    'README.md'
}
