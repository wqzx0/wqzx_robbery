-- WQZX edition, modified by WQZX from nwvh/wx_robbery on 2026-12-25. See LICENSE.
Config = {}
Config.Locale = 'en' -- en or cs, with English fallback
Config.Debug = false -- Enable diagnostic output
Config.Police = { police = true, sheriff = true, trooper = true }
Config.MinimumPolice = 0
Config.RequireFirearm = true -- Registers only
Config.Dispatch = 'internal' -- internal, cd_dispatch, linden or custom
Config.Log = false -- Optional wqzx_logs channel named robbery
Config.AllowPolice = false
Config.Cooldown = 900 -- Seconds
Config.Distance = 2.5
Config.Blips = true
Config.Rewards = {
    safe = { item = 'black_money', required = 'lockpick', min = 5000, max = 15000, duration = 18000 },
    register = { item = 'money', min = 2500, max = 8000, duration = 10000 }
}
Config.Points = {
    { kind = 'safe', pos = vector3(-43.3865, -1748.3951, 29.4210) },
    { kind = 'safe', pos = vector3(-1478.94, -375.5, 39.16) },
    { kind = 'safe', pos = vector3(-1220.85, -916.05, 11.32) },
    { kind = 'safe', pos = vector3(-709.74, -904.15, 19.21) },
    { kind = 'safe', pos = vector3(28.21, -1339.14, 29.49) },
    { kind = 'safe', pos = vector3(1126.77, -980.1, 45.41) },
    { kind = 'safe', pos = vector3(1159.46, -314.05, 69.2) },
    { kind = 'safe', pos = vector3(378.17, 333.44, 103.56) },
    { kind = 'safe', pos = vector3(-1829.27, 798.76, 138.19) },
    { kind = 'safe', pos = vector3(-2959.64, 387.08, 14.04) },
    { kind = 'safe', pos = vector3(-3047.88, 585.61, 7.9) },
    { kind = 'safe', pos = vector3(-3250.02, 1004.43, 12.83) },
    { kind = 'safe', pos = vector3(546.41, 2662.8, 42.15) },
    { kind = 'safe', pos = vector3(1169.31, 2717.79, 37.15) },
    { kind = 'safe', pos = vector3(2672.69, 3286.63, 55.24) },
    { kind = 'safe', pos = vector3(1959.26, 3748.92, 32.34) },
    { kind = 'safe', pos = vector3(1734.78, 6420.84, 35.03) },
    { kind = 'register', pos = vector3(-47.24, -1757.65, 29.53) },
    { kind = 'register', pos = vector3(-48.58, -1759.21, 29.59) },
    { kind = 'register', pos = vector3(-1486.26, -378.0, 40.16) },
    { kind = 'register', pos = vector3(-1222.03, -908.32, 12.32) },
    { kind = 'register', pos = vector3(-706.08, -915.42, 19.21) },
    { kind = 'register', pos = vector3(-706.16, -913.5, 19.21) },
    { kind = 'register', pos = vector3(24.47, -1344.99, 29.49) },
    { kind = 'register', pos = vector3(24.45, -1347.37, 29.49) },
    { kind = 'register', pos = vector3(1134.15, -982.53, 46.41) },
    { kind = 'register', pos = vector3(1165.05, -324.49, 69.2) },
    { kind = 'register', pos = vector3(1164.7, -322.58, 69.2) },
    { kind = 'register', pos = vector3(373.14, 328.62, 103.56) },
    { kind = 'register', pos = vector3(372.57, 326.42, 103.56) },
    { kind = 'register', pos = vector3(-1818.9, 792.9, 138.08) },
    { kind = 'register', pos = vector3(-1820.17, 794.28, 138.08) },
    { kind = 'register', pos = vector3(-2966.46, 390.89, 15.04) },
    { kind = 'register', pos = vector3(-3041.14, 583.87, 7.9) },
    { kind = 'register', pos = vector3(-3038.92, 584.5, 7.9) },
    { kind = 'register', pos = vector3(-3244.56, 1000.14, 12.83) },
    { kind = 'register', pos = vector3(-3242.24, 999.98, 12.83) },
    { kind = 'register', pos = vector3(549.42, 2669.06, 42.15) },
    { kind = 'register', pos = vector3(549.05, 2671.39, 42.15) },
    { kind = 'register', pos = vector3(1165.9, 2710.81, 38.15) },
    { kind = 'register', pos = vector3(2676.02, 3280.52, 55.24) },
    { kind = 'register', pos = vector3(2678.07, 3279.39, 55.24) },
    { kind = 'register', pos = vector3(1958.96, 3741.98, 32.34) },
    { kind = 'register', pos = vector3(1960.13, 3740.0, 32.34) },
    { kind = 'register', pos = vector3(1728.86, 6417.26, 35.03) },
    { kind = 'register', pos = vector3(1727.85, 6415.14, 35.03) },
    { kind = 'register', pos = vector3(-161.07, 6321.23, 31.5) },
    { kind = 'register', pos = vector3(160.52, 6641.74, 31.6) },
    { kind = 'register', pos = vector3(162.16, 6643.22, 31.6) },
}
