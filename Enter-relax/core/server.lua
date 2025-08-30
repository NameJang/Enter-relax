TriggerEvent(Config['Routers']['getSharedObject'], function(obj) ESX = obj end)


RegisterServerEvent('esx_basicneeds:removeItem')
AddEventHandler('esx_basicneeds:removeItem', function(item)
    local _source = source
    local xPlayer = ESX.GetPlayerFromId(_source)
    xPlayer.removeInventoryItem(item, 1)
end)

ESX.RegisterUsableItem('condom', function(source)
	local xPlayer = ESX.GetPlayerFromId(source)
		--xPlayer.removeInventoryItem('cigarett', 1)
		--TriggerClientEvent('esx_status:add', source, 'stress', -150000)
		TriggerClientEvent('condomwork', source)
end)
