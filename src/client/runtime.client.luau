local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Framework = require(ReplicatedStorage.Shared.Framework).Client

Framework:AddPath(ReplicatedStorage.Shared.Controllers)
Framework:StartEnv()