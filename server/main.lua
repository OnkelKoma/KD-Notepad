--[[
    KD-Notepad · Koma Development
    Turns a page of the player's notepad into a `note` item. The server
    re-checks the slot, length, pages and cooldown; the client only sends text.
]]

local ox = exports.ox_inventory
local last = {}

local function notify(src, key, kind, ...)
    TriggerClientEvent('kd_notepad:notify', src, key, kind or 'error', ...)
end

-- Character name for signatures (ESX, QBCore, Qbox, else the FiveM name)
local function charName(src)
    if GetResourceState('es_extended') == 'started' then
        local x = exports.es_extended:getSharedObject().GetPlayerFromId(src)
        if x then return x.getName() end
    end
    local p
    if GetResourceState('qbx_core') == 'started' then p = exports.qbx_core:GetPlayer(src)
    elseif GetResourceState('qb-core') == 'started' then p = exports['qb-core']:GetCoreObject().Functions.GetPlayer(src) end
    local c = p and p.PlayerData and p.PlayerData.charinfo
    if c then return ('%s %s'):format(c.firstname, c.lastname) end
    return GetPlayerName(src)
end

-- Strip control characters but keep line breaks
local function clean(s, max)
    if type(s) ~= 'string' then return '' end
    s = s:gsub('\r', ''):gsub('[%z\1-\9\11-\31]', '')
    return s:match('^%s*(.-)%s*$'), (utf8.len(s) or #s) > max
end

RegisterNetEvent('kd_notepad:tear', function(slot, title, text, sign)
    local src = source
    local now = os.time()
    if last[src] and now - last[src] < Config.Cooldown then return notify(src, 'cooldown') end

    local pad = type(slot) == 'number' and ox:GetSlot(src, slot)
    if not pad or pad.name ~= Config.Items.notepad then return notify(src, 'no_pad') end

    local tooLongTitle, tooLongText
    title, tooLongTitle = clean(title, Config.MaxTitle)
    text, tooLongText = clean(text, Config.MaxText)
    if tooLongTitle or tooLongText then return notify(src, 'too_long') end
    if text == '' then return notify(src, 'empty') end

    local pages = pad.metadata and pad.metadata.pages or Config.Pages
    if Config.Pages > 0 and pages <= 0 then return notify(src, 'empty_pad') end

    local signed = Config.AllowSign and sign == true and charName(src) or nil
    local meta = {
        label = title ~= '' and ('%s: %s'):format(L('note_label'), title) or L('note_label'),
        description = text:sub(1, 60):gsub('\n', ' ') .. (#text > 60 and '…' or ''),
        title = title ~= '' and title or nil,
        text = text,
        signed = signed,
        written = os.date('%d/%m/%Y'),
    }
    if not ox:CanCarryItem(src, Config.Items.note, 1, meta) then return notify(src, 'no_space') end
    last[src] = now

    if Config.Pages > 0 then
        pages = pages - 1
        if pages <= 0 then
            ox:RemoveItem(src, Config.Items.notepad, 1, nil, slot)
        else
            local m = pad.metadata or {}
            m.pages = pages
            m.description = L('pages_left', pages)
            ox:SetMetadata(src, slot, m)
        end
    end
    ox:AddItem(src, Config.Items.note, 1, meta)
    notify(src, 'torn', 'success')
end)

AddEventHandler('playerDropped', function() last[source] = nil end)
