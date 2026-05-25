fx_version 'cerulean'
game 'gta5'

author 'Frezzy'
description 'Admin Cuff/Uncuff Script (ESX 1.13.4 + jobs_creator)'
version '1.0.0'

shared_scripts {
    '@es_extended/imports.lua',
    'config.lua'
}

client_scripts {
    'client/main.lua'
}

server_scripts {
    '@oxmysql/lib/MySQL.lua',
    'server/main.lua'
}
