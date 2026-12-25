-- WQZX edition, modified by WQZX from nwvh/wx_robbery on 2026-12-25. See LICENSE.
local timestamps = {}

local function allowed(id, delay)
    local now = GetGameTimer()
    if timestamps[id] and now - timestamps[id] < delay then return false end
    timestamps[id] = now
    return true
end

AddEventHandler('playerDropped', function()
    timestamps[source] = nil
end)
local function nearby(id, point, range)
    local ped = GetPlayerPed(id)
    return ped ~= 0 and #(GetEntityCoords(ped) - point) <= range
end
local active, reserved, cooldowns = {}, {}, {}
local function release(id)
    local task = active[id]
    if task then reserved[task.index], active[id] = nil, nil end
end

local function validate(id, index)
    if type(index) ~= 'number' or not math.tointeger(index) then return end
    local point = Config.Points[index]
    local player = ESX.GetPlayerFromId(id)
    if not point or not player or not nearby(id, point.pos, Config.Distance)
        or GetEntityHealth(GetPlayerPed(id)) <= 0
        or (not Config.AllowPolice and Config.Police[player.job.name]) then return end
    if point.kind == 'register' and Config.RequireFirearm then
        local weapon = exports.ox_inventory:GetCurrentWeapon(id)
        if not weapon or not weapon.name or not weapon.name:match('^WEAPON_')
            or not weapon.metadata or weapon.metadata.ammo == nil
            or (GetSelectedPedWeapon(GetPlayerPed(id)) & 0xffffffff) ~= (joaat(weapon.name) & 0xffffffff) then
            return
        end
    end
    local data = Config.Rewards[point.kind]
    if data.required and exports.ox_inventory:GetItemCount(id, data.required) < 1 then return end
    return data
end

lib.callback.register('wqzx_robbery:start', function(id, index)
    if not allowed(id, 1000) or active[id] or type(index) ~= 'number' then return false end
    local data = validate(id, index)
    if not data or reserved[index] or (cooldowns[index] or 0) > os.time() then return false end
    local officers = {}
    for _, player in pairs(ESX.GetExtendedPlayers()) do
        if Config.Police[player.job.name] then officers[#officers + 1] = player.source end
    end
    if #officers < Config.MinimumPolice then return false end
    local task = { index = index, start = GetGameTimer() }
    active[id], reserved[index] = task, id
    SetTimeout(data.duration + 15000, function() if active[id] == task then release(id) end end)
    if Config.Dispatch == 'internal' then
        for _, officer in ipairs(officers) do TriggerClientEvent('wqzx_robbery:alert', officer, index) end
    end
    return true
end)

lib.callback.register('wqzx_robbery:finish', function(id, index)
    local task = active[id]
    if not task or task.index ~= index then return false end
    local data = validate(id, index)
    release(id)
    if not data or GetGameTimer() - task.start < data.duration then return false end
    local amount = math.random(data.min, data.max)
    if not exports.ox_inventory:CanCarryItem(id, data.item, amount)
        or not exports.ox_inventory:AddItem(id, data.item, amount) then return false end
    cooldowns[index] = os.time() + Config.Cooldown
    if Config.Log and GetResourceState('wqzx_logs') == 'started' then
        exports.wqzx_logs:SendLog('robbery', {
            title = T(Config.Points[index].kind), description = T('reward', amount)
        })
    end
    return amount
end)

RegisterNetEvent('wqzx_robbery:cancel', function() release(source) end)
AddEventHandler('playerDropped', function() release(source) end)
