RegisterNetEvent('ascend-radialmenu:server:RemoveStretcher', function(pos, stretcherObject)
    TriggerClientEvent('ascend-radialmenu:client:RemoveStretcherFromArea', -1, pos, stretcherObject)
end)

RegisterNetEvent('ascend-radialmenu:Stretcher:BusyCheck', function(target, type)
    local src = source
    if not IsCloseToTarget(src, target) then return end
    TriggerClientEvent('ascend-radialmenu:Stretcher:client:BusyCheck', target, source, type)
end)

RegisterNetEvent('ascend-radialmenu:server:BusyResult', function(isBusy, target, type)
    local src = source
    if not IsCloseToTarget(src, target) then return end
    TriggerClientEvent('ascend-radialmenu:client:Result', target, isBusy, type)
end)
