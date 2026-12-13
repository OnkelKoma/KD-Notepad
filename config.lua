--[[
    KD-Notepad · Koma Development
    https://komadev.dk · discord.gg/komadev
]]

Config = {}

Config.Locale = 'da'      -- 'da' or 'en'
Config.Notify = 'auto'    -- 'auto' | 'ox' | 'native'

Config.Items = {
    notepad = 'notepad',  -- the pad you write in
    note    = 'note',     -- the page you tear off
}

Config.Pages      = 20    -- pages in a new notepad (0 = never runs out)
Config.MaxTitle   = 40    -- characters
Config.MaxText    = 800   -- characters
Config.AllowSign  = true  -- players can sign with their character name
Config.Cooldown   = 3     -- seconds between tearing off pages

-- Animations and props
Config.Anim = {
    write = {
        dict = 'missheistdockssetup1clipboard@base', name = 'base',
        props = {
            { model = 'prop_notepad_01', bone = 18905, pos = vec3(0.10, 0.02, 0.05), rot = vec3(10.0, 0.0, 0.0) },
            { model = 'prop_pencil_01',  bone = 58866, pos = vec3(0.11, -0.02, 0.001), rot = vec3(-120.0, 0.0, 0.0) },
        },
    },
    read = {
        dict = 'cellphone@', name = 'cellphone_text_read_base',
        props = {
            { model = 'prop_cd_paper_pile1', bone = 28422, pos = vec3(0.0, 0.0, 0.0), rot = vec3(0.0, 0.0, 0.0) },
        },
    },
}
