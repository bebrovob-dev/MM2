-- MM2 Script by Dexst3rmorgan
-- For Delta Executor (Android/iOS)

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
    Name = "Dexst3rmorgan | MM2",
    Icon = 0,
    LoadingTitle = "Dexst3rmorgan Hub",
    LoadingSubtitle = "by Dexst3rmorgan",
    Theme = "Default",
    ToggleUIKeybind = "K",
    ConfigurationSaving = {
        Enabled = false
    },
    KeySystem = false
})

local MainTab = Window:CreateTab("🔪 MM2", nil)

local function KillAll()
    if game.Players.LocalPlayer.Character then
        local players = game.Players:GetPlayers()
        for i, v in pairs(players) do
            if v ~= game.Players.LocalPlayer and v.Character and v.Character:FindFirstChild("Humanoid") then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Character.HumanoidRootPart.CFrame
                task.wait(0.1)
                game:GetService("ReplicatedStorage"):WaitForChild("KnifeHit"):FireServer(v.Character)
                task.wait(0.05)
            end
        end
    end
end

local function ShootMurderer()
    for i, v in pairs(game.Players:GetPlayers()) do
        if v ~= game.Players.LocalPlayer and v.Character then
            if v.Character:FindFirstChild("Knife") then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Character.HumanoidRootPart.CFrame
                task.wait(0.1)
                game:GetService("ReplicatedStorage"):WaitForChild("GunHit"):FireServer(v.Character)
                break
            end
        end
    end
end

local function TeleportToGun()
    for i, v in pairs(workspace:GetDescendants()) do
        if v:IsA("Tool") and (v.Name == "Gun" or v.Name == "Knife") then
            if game.Players.LocalPlayer.Character then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = v.Handle.CFrame
                task.wait(0.2)
                game.Players.LocalPlayer.Character.Humanoid:EquipTool(v)
                break
            end
        end
    end
end

local NoclipEnabled = false
local function ToggleNoclip()
    NoclipEnabled = not NoclipEnabled
    if NoclipEnabled then
        game:GetService("RunService").Stepped:Connect(function()
            if game.Players.LocalPlayer.Character then
                for _, v in pairs(game.Players.LocalPlayer.Character:GetDescendants()) do
                    if v:IsA("BasePart") then
                        v.CanCollide = false
                    end
                end
            end
        end)
    else
        game.Players.LocalPlayer.Character:BreakJoints()
    end
end

local function SetSpeed(speed)
    if game.Players.LocalPlayer.Character then
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = speed
    end
end

MainTab:CreateButton({
    Name = "🗡️ Kill All",
    Callback = KillAll,
})

MainTab:CreateButton({
    Name = "🔫 Shoot Murderer",
    Callback = ShootMurderer,
})

MainTab:CreateButton({
    Name = "🎯 Teleport to Weapon",
    Callback = TeleportToGun,
})

MainTab:CreateButton({
    Name = "👻 Toggle Noclip",
    Callback = ToggleNoclip,
})

MainTab:CreateButton({
    Name = "⚡ Speed Boost",
    Callback = function() SetSpeed(50) end,
})

MainTab:CreateButton({
    Name = "🔄 Reset Speed",
    Callback = function() SetSpeed(16) end,
})

local function SpawnAnimeGirl()
    local model = Instance.new("Model")
    model.Name = "AnimeGirl"
    
    local torso = Instance.new("Part")
    torso.Size = Vector3.new(2, 2.5, 1)
    torso.Position = game.Players.LocalPlayer.Character.HumanoidRootPart.Position + Vector3.new(0, 3, 5)
    torso.Material = Enum.Material.SmoothPlastic
    torso.Color = Color3.fromRGB(255, 150, 200)
    torso.Transparency = 0.5
    torso.Anchored = true
    torso.Parent = model
    
    local head = Instance.new("Part")
    head.Size = Vector3.new(1.5, 1.5, 1.5)
    head.Position = torso.Position + Vector3.new(0, 2, 0)
    head.Material = Enum.Material.SmoothPlastic
    head.Color = Color3.fromRGB(255, 200, 220)
    head.Transparency = 0.5
    head.Shape = Enum.PartType.Ball
    head.Anchored = true
    head.Parent = model
    
    local hair = Instance.new("Part")
    hair.Size = Vector3.new(1.8, 0.3, 1.8)
    hair.Position = head.Position + Vector3.new(0, 0.9, 0)
    hair.Material = Enum.Material.SmoothPlastic
    hair.Color = Color3.fromRGB(255, 100, 150)
    hair.Transparency = 0.4
    hair.Anchored = true
    hair.Parent = model
    
    local dress = Instance.new("Part")
    dress.Size = Vector3.new(1.8, 2, 1.2)
    dress.Position = torso.Position + Vector3.new(0, -1.5, 0)
    dress.Material = Enum.Material.SmoothPlastic
    dress.Color = Color3.fromRGB(100, 200, 255)
    dress.Transparency = 0.5
    dress.Anchored = true
    dress.Parent = model
    
    local emote = Instance.new("BillboardGui")
    emote.Size = UDim2.new(0, 4, 0, 4)
    emote.Adornee = head
    emote.Parent = head
    
    local text = Instance.new("TextLabel")
    text.Size = UDim2.new(1, 0, 1, 0)
    text.BackgroundTransparency = 1
    text.Text = "🥺"
    text.TextScaled = true
    text.TextColor3 = Color3.fromRGB(255, 255, 255)
    text.Parent = emote
    
    model.Parent = workspace
end

MainTab:CreateButton({
    Name = "✨ Spawn Anime Girl",
    Callback = SpawnAnimeGirl,
})

MainTab:CreateButton({
    Name = "🗑️ Remove Anime Girl",
    Callback = function()
        if workspace:FindFirstChild("AnimeGirl") then
            workspace.AnimeGirl:Destroy()
        end
    end,
})

Rayfield:Notify({
    Title = "Dexst3rmorgan MM2",
    Content = "Script loaded! Press K to toggle menu",
    Duration = 5,
})
