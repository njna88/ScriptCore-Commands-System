local ESX = exports["es_extended"]:getSharedObject()

-- Funktion til at tjekke om en spiller er admin baseret på Config.AdminGroups
local function isAdmin(xPlayer)
    return Config.AdminGroups[xPlayer.getGroup()] ~= nil
end

-- Kommando til at genstarte en specifik resource
ESX.RegisterCommand("genstart", { "superadmin", "admin", "mod" }, function(xPlayer, args, showError)
    local resourceName = args.resource
    
    if resourceName then
        if GetResourceState(resourceName) ~= "missing" then
            ExecuteCommand("ensure " .. resourceName)
            xPlayer.showNotification(string.format(Config.Locale.resource_restarted, resourceName))
            print(("^2[Genstart]^7 Resource %s genstartet af %s"):format(resourceName, xPlayer.getName()))
        else
            xPlayer.showNotification(Config.Locale.resource_not_found)
        end
    else
        xPlayer.showNotification(Config.Locale.usage_restart)
    end
end, true, {
    help = "Genstart en specifik resource",
    validate = true,
    arguments = {
        {name = "resource", help = "Navnet på resourcen", type = "string"}
    }
})

-- Kommando til at genstarte hele serveren (Faktisk genstart via txAdmin)
ESX.RegisterCommand("genstartserver", { "superadmin", "admin", "mod" }, function(xPlayer, args, showError)
    -- Send besked til alle spillere via NUI
    TriggerClientEvent("nj_genstart:client:Announce", -1, Config.Locale.server_restarting, Config.Locale.server_restarting_sub)
    
    print(("^1[SERVER-GENSTART]^7 Hele serveren genstartes af %s"):format(xPlayer.getName()))

    -- Vent 5 sekunder før genstart så folk kan se beskeden
    SetTimeout(5000, function()
        -- Gem alle spillere før genstart for at undgå data-tab
        local xPlayers = ESX.GetExtendedPlayers()
        for _, xTarget in pairs(xPlayers) do
            xTarget.showNotification("Serveren genstarter nu...")
            ESX.SavePlayer(xTarget)
        end
        
        -- Udfører den faktiske genstart via txAdmin
        ExecuteCommand("txadmin:restart")
    end)
end, false, {help = "Genstart hele serveren med 5 sekunders varsel"})

-- Global Announcement kommando
ESX.RegisterCommand("announcement", { "superadmin", "admin", "mod" }, function(xPlayer, args, showError)
    local message = args.msg
    if message then
        TriggerClientEvent("nj_genstart:client:Announce", -1, Config.Locale.announce_title, message)
    else
        xPlayer.showNotification(Config.Locale.usage_announce)
    end
end, true, {
    help = "Send en vigtig besked til alle spillere",
    validate = true,
    arguments = {
        {name = "msg", help = "Beskeden der skal sendes", type = "any"}
    }
})

-- Report kommando for alle spillere - Sender til alle i Config.AdminGroups som notifikation
ESX.RegisterCommand("report", "user", function(xPlayer, args, showError)
    local targetId = args.id
    local reason = args.reason
    local reporterName = xPlayer.getName()
    local reporterId = xPlayer.source

    local xPlayers = ESX.GetExtendedPlayers()
    local reportMsg = string.format("ID: %s | Grund: %s", targetId, reason)
    local reportTitle = string.format("REPORT FRA %s (%s)", reporterName, reporterId)
    
    for _, xAdmin in pairs(xPlayers) do
        if isAdmin(xAdmin) then
            -- Sender notifikation til øverste højre hjørne for admins
            xAdmin.showNotification(reportTitle .. "\n" .. reportMsg)
        end
    end
    
    xPlayer.showNotification(Config.Locale.report_sent)
end, true, {
    help = "Rapporter en spiller til admins",
    validate = true,
    arguments = {
        {name = "id", help = "ID på spilleren du rapporterer", type = "number"},
        {name = "reason", help = "Hvorfor rapporterer du?", type = "any"}
    }
})

-- Support kommando for admins
ESX.RegisterCommand("support", { "superadmin", "admin", "mod" }, function(xPlayer, args, showError)
    local targetId = args.id
    local reason = args.reason
    local xTarget = ESX.GetPlayerFromId(targetId)

    if xTarget then
        TriggerClientEvent("nj_genstart:client:Announce", targetId, "SUPPORT KALDT", "En admin har kaldt dig til support: " .. reason)
        
        TriggerClientEvent("chat:addMessage", targetId, {
            color = {255, 0, 0},
            args = { string.format(Config.Locale.support_prefix, xPlayer.getName(), reason) }
        })
        xPlayer.showNotification("Du har kaldt ID " .. targetId .. " til support.")
    else
        xPlayer.showNotification(string.format(Config.Locale.player_not_found, targetId))
    end
end, true, {
    help = "Kald en spiller til support",
    validate = true,
    arguments = {
        {name = "id", help = "ID på spilleren", type = "number"},
        {name = "reason", help = "Grund til support", type = "any"}
    }
})