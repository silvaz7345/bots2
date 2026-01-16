---@diagnostic disable: undefined-global

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer

local event = ReplicatedStorage:WaitForChild("SpawnBotEvent")

-- GUI
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
ScreenGui.Name = "BotFollowerGUI"

local Frame = Instance.new("Frame", ScreenGui)
Frame.Size = UDim2.new(0, 300, 0, 160)
Frame.Position = UDim2.new(0.05,0,0.3,0)
Frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
Frame.Active = true
Frame.Draggable = true

local Title = Instance.new("TextLabel", Frame)
Title.Size = UDim2.new(1,0,0,30)
Title.BackgroundColor3 = Color3.fromRGB(35,35,35)
Title.Text = "Bot Follower (Server)"
Title.TextColor3 = Color3.new(1,1,1)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16

local TextBox = Instance.new("TextBox", Frame)
TextBox.PlaceholderText = "Nome do jogador"
TextBox.Size = UDim2.new(0.9,0,0,30)
TextBox.Position = UDim2.new(0.05,0,0,50)
TextBox.BackgroundColor3 = Color3.fromRGB(45,45,45)
TextBox.TextColor3 = Color3.new(1,1,1)

local Button = Instance.new("TextButton", Frame)
Button.Size = UDim2.new(0.9,0,0,35)
Button.Position = UDim2.new(0.05,0,0,95)
Button.Text = "Spawn Bot"
Button.BackgroundColor3 = Color3.fromRGB(60,120,60)
Button.TextColor3 = Color3.new(1,1,1)

Button.MouseButton1Click:Connect(function()
    local name = TextBox.Text
    if name ~= "" then
        event:FireServer(name)
    end
end)
