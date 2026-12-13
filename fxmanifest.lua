fx_version 'cerulean'
game 'gta5'
lua54 'yes'

name 'kd_notepad'
author 'Koma Development · komadev.dk'
description 'KD-Notepad: write a note, tear it off and hand it over. Real paper items for ox_inventory, 0.00 ms idle.'
version '1.0.0'
distribution 'free' -- free (MIT, GitHub) | paid (Tebex) | koma-club (Koma Club only, never on GitHub)

dependency 'ox_inventory'

ui_page 'web/index.html'

files {
    'web/index.html',
    'web/style.css',
    'web/app.js',
    'web/locales/*.js',
}

shared_scripts {
    'config.lua',
    'shared/locale.lua',
    'locales/*.lua',
}

client_scripts {
    'client/main.lua',
}

server_scripts {
    'server/main.lua',
}
