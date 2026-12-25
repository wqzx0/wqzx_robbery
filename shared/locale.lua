-- WQZX edition, modified by WQZX from nwvh/wx_robbery on 2026-12-25. See LICENSE.
local resource = GetCurrentResourceName()
local function readLocale(language)
    local file = LoadResourceFile(resource, ('locales/%s.json'):format(language))
    if not file then return {} end
    local ok, data = pcall(json.decode, file)
    return ok and type(data) == 'table' and data or {}
end

local english = readLocale('en')
local messages = Config.Locale == 'en' and english or readLocale(Config.Locale)

function T(key, ...)
    local message = messages[key] or english[key] or key
    if select('#', ...) == 0 then return message end
    return message:format(...)
end

function DebugLog(message)
    if Config.Debug then print(('[%s] %s'):format(resource, message)) end
end

DebugLog('Loaded locale ' .. Config.Locale)
