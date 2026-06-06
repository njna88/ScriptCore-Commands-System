fx_version "cerulean"
game "gta5"

author "ScriptCore.dk"
description "ScriptCore.dk | Commands Script"
version "1.2.0"

shared_script "config.lua"
server_script "server.lua"
client_script "client.lua"

ui_page "html/ui.html"

files {
    "html/ui.html",
    "html/style.css",
    "html/script.js"
}

escrow_ignore{
    "config.lua",
}