local ESX = exports["es_extended"]:getSharedObject()

RegisterNetEvent("nj_genstart:client:Announce", function(title, msg)
    -- Send besked til NUI (top display)
    SendNUIMessage({
        action = "announce",
        title = title,
        message = msg,
        duration = 10000 -- Vises i 10 sekunder
    })
    
    -- LYD FJERNET efter ønske
end)

-- Event til reports (Lyd fjernet)
RegisterNetEvent("nj_genstart:client:PlayReportSound", function()
    -- LYD FJERNET efter ønske
end)