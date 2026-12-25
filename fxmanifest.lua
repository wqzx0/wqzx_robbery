fx_version 'cerulean'
game 'gta5'
lua54 'yes'

author 'wqzx'
description 'Timed shop register and safe robberies.'
version '1.0.0'

dependencies {
    'ox_lib',
    'es_extended',
    'ox_inventory',
    'ox_target',
    '/onesync',
}
shared_scripts {
    '@ox_lib/init.lua',
    '@es_extended/imports.lua',
    'shared/config.lua',
    'shared/locale.lua',
}
client_scripts {
    'client/main.lua',
}
server_scripts {
    'server/main.lua',
}
files {
    'locales/en.json',
    'locales/cs.json',
}
