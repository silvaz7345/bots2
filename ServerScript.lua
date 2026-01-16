-- Server Script: Coloque em ServerScriptService
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")

-- Criar RemoteEvent se não existir
local event = ReplicatedStorage:FindFirstChild("SpawnBotEvent")
if not event then
    event = Instance.new("RemoteEvent")
    event.Name = "SpawnBotEvent"
    event.Parent = ReplicatedStorage
end

-- Tabela para armazenar bots
local Bots = {}

-- Função para criar bot
local function CreateBot(targetName, spawner)
    local target = Players:FindFirstChild(targetName)
    if not target or not target.Character or not target.Character:FindFirstChild("HumanoidRootPart") then return end

    local model = Instance.new("Model")
    model.Name = spawner.Name.."_Bot_"..math.random(1000,9999)
    model.Parent = workspace

    -- HumanoidRootPart
    local hrp = Instance.new("Part")
    hrp.Name = "HumanoidRootPart"
    hrp.Size = Vector3.new(2,2,1)
    hrp.Position = spawner.Character.HumanoidRootPart.Position + Vector3.new(3,0,3)
    hrp.Anchored = false
    hrp.CanCollide = true
    hrp.Parent = model

    -- Head
    local head = Instance.new("Part")
    head.Name = "Head"
    head.Size = Vector3.new(2,1,1)
    head.Position = hrp.Position + Vector3.new(0,2,0)
    head.Parent = model

    local weld = Instance.new("WeldConstraint")
    weld.Part0 = hrp
    weld.Part1 = head
    weld.Parent = hrp

    -- Humanoid
    local humanoid = Instance.new("Humanoid")
    humanoid.WalkSpeed = 14
    humanoid.Parent = model

    model.PrimaryPart = hrp

    -- Seguir jogador
    local followConn
    followConn = RunService.Heartbeat:Connect(function()
        if humanoid and hrp and target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            humanoid:MoveTo(target.Character.HumanoidRootPart.Position)
        else
            -- Desconecta se alvo sumir
            followConn:Disconnect()
        end
    end)

    -- Guardar na tabela
    table.insert(Bots, {Model=model, Connection=followConn})
end

-- Evento do RemoteEvent
event.OnServerEvent:Connect(function(player, targetName)
    CreateBot(targetName, player)
end)
