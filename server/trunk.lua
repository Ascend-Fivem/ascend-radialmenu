local Ascend = exports['ascend-base']:GetCoreObject({ 'Functions', 'Commands' })
local trunkBusy = {}

function IsCloseToTarget(source, target)
    if not DoesPlayerExist(target) then return false end
    return #(GetEntityCoords(GetPlayerPed(source)) - GetEntityCoords(GetPlayerPed(target))) < 2.0
end

RegisterNetEvent('ascend-radialmenu:trunk:server:Door', function(open, plate, door)
    local src = source
    local ped = GetPlayerPed(src)
    if ped <= 0 then return end

    local playerCoords = GetEntityCoords(ped)
    if not playerCoords then return end

    local vehicle = GetClosestVehicle(playerCoords.x, playerCoords.y, playerCoords.z, 10.0, 0, 70)
    if vehicle == 0 then return end

    local targetPlate = Ascend.Shared.Trim(plate)
    local closestVehiclePlate = Ascend.Shared.Trim(GetVehicleNumberPlateText(vehicle))
    if not targetPlate or not closestVehiclePlate or targetPlate ~= closestVehiclePlate then return end

    local vehicleCoords = GetEntityCoords(vehicle)
    if not vehicleCoords then return end
    if #(playerCoords - vehicleCoords) > 2.0 then return end

    TriggerClientEvent('ascend-radialmenu:trunk:client:Door', -1, plate, door, open)
end)

RegisterNetEvent('ascend-trunk:server:setTrunkBusy', function(plate, busy)
    trunkBusy[plate] = busy
end)

RegisterNetEvent('ascend-trunk:server:KidnapTrunk', function(target, closestVehicle)
    local src = source
    if not IsCloseToTarget(src, target) then return end
    TriggerClientEvent('ascend-trunk:client:KidnapGetIn', target, closestVehicle)
end)

Ascend.Functions.CreateCallback('ascend-trunk:server:getTrunkBusy', function(_, cb, plate)
    if trunkBusy[plate] then
        cb(true)
        return
    end
    cb(false)
end)

Ascend.Commands.Add('getintrunk', Lang:t('general.getintrunk_command_desc'), {}, false, function(source)
    TriggerClientEvent('ascend-trunk:client:GetIn', source)
end)

Ascend.Commands.Add('putintrunk', Lang:t('general.putintrunk_command_desc'), {}, false, function(source)
    TriggerClientEvent('ascend-trunk:server:KidnapTrunk', source)
end)
