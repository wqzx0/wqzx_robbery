-- WQZX edition, modified by WQZX from nwvh/wx_robbery on 2026-12-25. See LICENSE.
local function notify(key, ...)
    lib.notify({ description = T(key, ...), type = key == 'failed' and 'error' or 'inform' })
end
local zones, blips, busy = {}, {}, false
local function rob(index)
    if busy then return end
    busy = true
    if not lib.callback.await('wqzx_robbery:start', false, index) then
        busy = false
        return notify('failed')
    end
    local kind = Config.Points[index].kind
    if Config.Dispatch == 'cd_dispatch' and GetResourceState('cd_dispatch') == 'started' then
        local data = exports.cd_dispatch:GetPlayerInfo()
        local jobs = {}
        for job in pairs(Config.Police) do jobs[#jobs + 1] = job end
        TriggerServerEvent('cd_dispatch:AddNotification', {
            job_table = jobs, coords = Config.Points[index].pos, title = T('alert'),
            message = data.street, unique_id = data.unique_id, sound = 1,
            blip = { sprite = 161, colour = 1, scale = 1.0, text = T(kind), time = 1 }
        })
    elseif Config.Dispatch == 'linden' then
        TriggerServerEvent('wf-alerts:svNotify', { caller = T('alert'), coords = Config.Points[index].pos })
    elseif Config.Dispatch == 'custom' then
        TriggerEvent('wqzx_robbery:dispatch', Config.Points[index].pos, kind)
    end
    local done = lib.progressBar({
        label = T(kind), duration = Config.Rewards[kind].duration, canCancel = true,
        disable = { combat = true, car = true, move = true },
        anim = { dict = 'mini@repair', clip = 'fixing_a_ped' }
    })
    if done then
        local amount = lib.callback.await('wqzx_robbery:finish', false, index)
        if amount then notify('reward', amount) else notify('failed') end
    else
        TriggerServerEvent('wqzx_robbery:cancel')
    end
    busy = false
end

for index, point in ipairs(Config.Points) do
    zones[index] = exports.ox_target:addSphereZone({
        coords = point.pos, radius = 0.6,
        options = {{
            name = 'wqzx_robbery_' .. index, label = T(point.kind), distance = Config.Distance,
            icon = 'fa-solid fa-lock', onSelect = function() rob(index) end
        }}
    })
    if Config.Blips and point.kind == 'safe' then
        local pos = point.pos
        local blip = AddBlipForCoord(pos.x, pos.y, pos.z)
        SetBlipSprite(blip, 186)
        SetBlipScale(blip, 0.55)
        SetBlipAsShortRange(blip, true)
        BeginTextCommandSetBlipName('STRING')
        AddTextComponentString(T('safe'))
        EndTextCommandSetBlipName(blip)
        blips[blip] = true
    end
end

RegisterNetEvent('wqzx_robbery:alert', function(index)
    if source ~= 65535 then return end
    local pos = Config.Points[index].pos
    notify('alert')
    local blip = AddBlipForCoord(pos.x, pos.y, pos.z)
    blips[blip] = true
    SetBlipColour(blip, 1)
    SetBlipRoute(blip, true)
    SetTimeout(60000, function() RemoveBlip(blip) blips[blip] = nil end)
end)
AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    for _, zone in ipairs(zones) do exports.ox_target:removeZone(zone) end
    for blip in pairs(blips) do RemoveBlip(blip) end
end)
