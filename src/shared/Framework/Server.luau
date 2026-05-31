local Conf = {
    Changeable = false,
    path = nil
} :: {
    Changeable: boolean,
    path: Instance?
}

local Server = {}

function Server.AddPath(self: Server,path: Instance)
    if not Conf.path or Conf.Changeable then
        Conf.path = path
    end
end

function Server.StartEnv(self: Server)
    for _, Obj in Conf.path:GetChildren() do
        if Obj:IsA("ModuleScript") then
            local Result
            local Success, Err = pcall(function()
                Result = require(Obj)
            end)

            if not Success then
                warn("Failed to load module: " .. Obj.Name .. " with error: " .. Err)
            end

            if Result.Run then
                local RSuc, RErr = pcall(function()
                    Result:Run()
                end)
                if not RSuc then
                    warn("Failed to run module: " .. Obj.Name .. " with error: " .. RErr)
                end
            end
        end
    end
end

type Server = typeof(Server)
return Server :: Server