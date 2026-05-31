local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ServerScriptService = game:GetService("ServerScriptService")
local Framework = require(ReplicatedStorage.Shared.Framework).Server

Framework:AddPath(ServerScriptService.Server.Services)
Framework:StartEnv()