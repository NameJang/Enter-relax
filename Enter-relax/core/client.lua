

ESX = nil

local display = false

Citizen.CreateThread(function()
    while ESX == nil do
        TriggerEvent(Config['Routers']['getSharedObject'], function(obj) ESX = obj end)
        Citizen.Wait(0)
    end
end)



RegisterNetEvent('condomwork')
AddEventHandler('condomwork', function()
    SetDisplay(not display)
end)

RegisterNUICallback("exit", function(data)
    SetDisplay(false)
end)

local p = false

RegisterNUICallback("button1", function(data)
    if p==false then

        local playerPed = PlayerPedId()
        local ad = "switch@trevor@jerking_off"
        local anim = "trev_jerking_off_loop"
        p = true
        while (not HasAnimDictLoaded(ad)) do
            RequestAnimDict(ad)
        Wait(1)
        end
        print(p)
        TriggerEvent("mythic_progbar:client:progress", {
            name = "unique_action_name",
            duration = 15 * 1000,
            label = "กำลังผ่อนคลายย.",
            useWhileDead = false,
            canCancel = true,
            controlDisables = {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            },
            animation = {
                animDict = ad,
                anim = anim,
                flags = 3,
            },
        },
        function(status)
        if not status then
            TriggerServerEvent('esx_basicneeds:removeItem', 'condom')
            TriggerEvent('esx_status:add','stress', 200000)
            ClearPedTasksImmediately()
            p = false
        end
        end)
        print('See you')
        SetDisplay(false)
        else
            print('xxxxxx')
            TriggerEvent("pNotify:SendNotification", {
                text = '<strong class="blue-text">กรุณารอ...</strong>',
                type = "error",
                timeout = 3000,
                layout = "bottomCenter",
                queue = "global"
            })
        end
end)

RegisterNUICallback("clean", function(data)
    if p==false then
        local playerPed = PlayerPedId()
        local ad = "timetable@trevor@skull_loving_bear"
        local anim = "skull_loving_bear"
        while (not HasAnimDictLoaded(ad)) do
            RequestAnimDict(ad)
        Wait(1)
        end
        p = true
        TriggerEvent("mythic_progbar:client:progress", {
            name = "unique_action_name",
            duration = 15 * 1000,
            label = "กำลังผ่อนคลายย.",
            useWhileDead = false,
            canCancel = true,
            controlDisables = {
                disableMovement = true,
                disableCarMovement = true,
                disableMouse = false,
                disableCombat = true,
            },
            animation = {
                animDict = ad,
                anim = anim,
                flags = 3,
            },
        },
        function(status)
        if not status then
            p = false
            TriggerServerEvent('esx_basicneeds:removeItem', 'condom')
            TriggerEvent('esx_status:add','stress', 200000)
            ClearPedTasksImmediately()
        end
        end)
        
        print('See you')

        SetDisplay(false)
        else
            print('x1')
            TriggerEvent("pNotify:SendNotification", {
                text = '<strong class="blue-text">กรุณารอ...</strong>',
                type = "error",
                timeout = 3000,
                layout = "bottomCenter",
                queue = "global"
            })
        end

end)


function SetDisplay(bool)
    display = bool
    SetNuiFocus(bool, bool)
    SendNUIMessage({
        type = "ui",
        status = bool,
    })
end



---
-- RegisterCommand("nui1", function(source, args)
--     SetDisplay1(not display1)
-- end)

-- --very important cb 
-- RegisterNUICallback("exit1", function(data)
--     SetDisplay1(false)
-- end)

-- -- this cb is used as the main route to transfer data back 
-- -- and also where we hanld the data sent from js
-- RegisterNUICallback("main1", function(data)
--     RepairKit()
--     SetDisplay1(false)
-- end)

-- RegisterNUICallback("error1", function(data)
--     SetDisplay1(false)
-- end)

-- function SetDisplay1(bool1)
--     display1 = bool1
--     SetNuiFocus(bool1, bool1)
--     SendNUIMessage({
--         type = "ui1",
--         status = bool1,
--     })
-- end

