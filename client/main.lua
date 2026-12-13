--[[
    KD-Notepad · Koma Development
    ox_inventory calls useNotepad / readNote. The pad opens in NUI while the
    character holds the pad and pencil; reading holds up the paper.
]]

local open = false
local props = {}
local anim

local function notify(msg, kind)
    local ox = Config.Notify == 'ox' or (Config.Notify == 'auto' and GetResourceState('ox_lib') == 'started')
    if ox then return TriggerEvent('ox_lib:notify', { description = msg, type = kind or 'inform' }) end
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(msg)
    EndTextCommandThefeedPostTicker(false, false)
end

RegisterNetEvent('kd_notepad:notify', function(key, kind, ...) notify(L(key, ...), kind) end)

local function stopAnim()
    local ped = PlayerPedId()
    if anim then StopAnimTask(ped, anim.dict, anim.name, 2.0) anim = nil end
    for i = 1, #props do if DoesEntityExist(props[i]) then DeleteEntity(props[i]) end end
    props = {}
end

local function playAnim(a)
    stopAnim()
    local ped = PlayerPedId()
    local limit = GetGameTimer() + 2000
    RequestAnimDict(a.dict)
    while not HasAnimDictLoaded(a.dict) and GetGameTimer() < limit do Wait(0) end
    TaskPlayAnim(ped, a.dict, a.name, 3.0, 3.0, -1, 49, 0.0, false, false, false)
    RemoveAnimDict(a.dict)
    anim = a
    for _, p in ipairs(a.props) do
        local model = joaat(p.model)
        RequestModel(model)
        limit = GetGameTimer() + 2000
        while not HasModelLoaded(model) and GetGameTimer() < limit do Wait(0) end
        if HasModelLoaded(model) then
            local obj = CreateObject(model, GetEntityCoords(ped), true, true, false)
            AttachEntityToEntity(obj, ped, GetPedBoneIndex(ped, p.bone), p.pos.x, p.pos.y, p.pos.z,
                p.rot.x, p.rot.y, p.rot.z, true, true, false, true, 1, true)
            SetModelAsNoLongerNeeded(model)
            props[#props + 1] = obj
        end
    end
end

local function openUi(data)
    if open then return end
    open = true
    data.locale = Config.Locale
    data.maxTitle, data.maxText, data.allowSign = Config.MaxTitle, Config.MaxText, Config.AllowSign
    SetNuiFocus(true, true)
    SendNUIMessage(data)
end

local function close()
    if not open then return end
    open = false
    SetNuiFocus(false, false)
    SendNUIMessage({ action = 'close' })
    stopAnim()
end

-- ox_inventory: client = { export = 'kd_notepad.useNotepad' }
exports('useNotepad', function(_, slot)
    if open or IsPedInAnyVehicle(PlayerPedId(), false) then return end
    local pages = slot.metadata and slot.metadata.pages or Config.Pages
    if Config.Pages > 0 and pages <= 0 then return notify(L('empty_pad'), 'error') end
    playAnim(Config.Anim.write)
    openUi({ action = 'write', slot = slot.slot, pages = Config.Pages > 0 and pages or nil })
end)

-- ox_inventory: client = { export = 'kd_notepad.readNote' }
exports('readNote', function(_, slot)
    if open then return end
    local m = slot.metadata or {}
    playAnim(Config.Anim.read)
    openUi({ action = 'read', title = m.title, text = m.text or '', signed = m.signed, written = m.written })
end)

RegisterNUICallback('tear', function(data, cb)
    cb(1)
    if type(data) == 'table' then
        TriggerServerEvent('kd_notepad:tear', tonumber(data.slot), tostring(data.title or ''), tostring(data.text or ''), data.sign == true)
    end
    close()
end)

RegisterNUICallback('close', function(_, cb) cb(1) close() end)

AddEventHandler('onResourceStop', function(res)
    if res == GetCurrentResourceName() then close() stopAnim() end
end)
