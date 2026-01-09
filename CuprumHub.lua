local Luna = loadstring(game:HttpGet("https://raw.githubusercontent.com/Nebula-Softworks/Luna-Interface-Suite/refs/heads/master/source.lua", true))()
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera

local Window = Luna:CreateWindow({
    Name = "Cuprum Hub",
    Subtitle = "Привет",
    LogoID = "82795327169782",
    LoadingEnabled = true,
    LoadingTitle = "Loading...",
    LoadingSubtitle = "Please Wait",
    ConfigSettings = {
        RootFolder = nil,
        ConfigFolder = "LunaHub"
    },
    KeySystem = false
})

local PlayerTab = Window:CreateTab({
    Name = "Player",
    Icon = "person",
    ImageSource = "Material",
    ShowTitle = true
})

PlayerTab:CreateSection("Player Actions")

PlayerTab:CreateButton({
    Name = "Invisibility",
    Description = nil,
    Callback = function()
        if LocalPlayer.Character then
            for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                if v:IsA("BasePart") or v:IsA("Decal") then
                    v.Transparency = 1
                end
            end
        end
    end
})

local AntiFlingState = false
PlayerTab:CreateToggle({
    Name = "Anti Fling",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        AntiFlingState = Value
    end
}, "AntiFling")

RunService.Stepped:Connect(function()
    if AntiFlingState and LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

local AntiBangState = false
PlayerTab:CreateToggle({
    Name = "Anti Bang",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        AntiBangState = Value
    end
}, "AntiBang")

RunService.Heartbeat:Connect(function()
    if AntiBangState and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        local closest = nil
        local dist = math.huge
        for _, p in pairs(Players:GetPlayers()) do
            if p ~= LocalPlayer and p.Character and p.Character:FindFirstChild("HumanoidRootPart") then
                local mag = (p.Character.HumanoidRootPart.Position - LocalPlayer.Character.HumanoidRootPart.Position).Magnitude
                if mag < dist then
                    dist = mag
                    closest = p
                end
            end
        end
        if closest then
            local lookAt = closest.Character.HumanoidRootPart.Position
            local pos = LocalPlayer.Character.HumanoidRootPart.Position
            LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(pos, Vector3.new(lookAt.X, pos.Y, lookAt.Z))
        end
    end
end)

local AntiVoidState = false
PlayerTab:CreateToggle({
    Name = "Anti Void",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        AntiVoidState = Value
    end
}, "AntiVoid")

RunService.Heartbeat:Connect(function()
    if AntiVoidState and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        if LocalPlayer.Character.HumanoidRootPart.Position.Y < -50 then
            LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame + Vector3.new(0, 100, 0)
            LocalPlayer.Character.HumanoidRootPart.Velocity = Vector3.new(0, 0, 0)
        end
    end
end)

local SpinState = false
local SpinSpeedVal = 10
PlayerTab:CreateToggle({
    Name = "Spin",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        SpinState = Value
    end
}, "Spin")

PlayerTab:CreateSlider({
    Name = "Spin Speed",
    Range = {0, 100},
    Increment = 1,
    CurrentValue = 10,
    Callback = function(Value)
        SpinSpeedVal = Value
    end
}, "SpinSpeed")

RunService.RenderStepped:Connect(function()
    if SpinState and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = LocalPlayer.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(SpinSpeedVal), 0)
    end
end)

PlayerTab:CreateButton({
    Name = "Kawaii Fling",
    Description = nil,
    Callback = function()
        loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-kawaiI-fling-29175"))()
    end
})

local ESPState = false
local ESPFolder = Instance.new("Folder", game.CoreGui)
ESPFolder.Name = "ESP"

local function UpdateESP()
    ESPFolder:ClearAllChildren()
    if not ESPState then return end
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer and p.Character then
            local h = Instance.new("Highlight")
            h.Parent = ESPFolder
            h.Adornee = p.Character
            h.FillColor = Color3.fromRGB(255, 0, 0)
            h.OutlineColor = Color3.fromRGB(255, 255, 255)
            
            local b = Instance.new("BillboardGui")
            b.Parent = ESPFolder
            b.Adornee = p.Character:FindFirstChild("Head")
            b.Size = UDim2.new(0, 100, 0, 50)
            b.StudsOffset = Vector3.new(0, 2, 0)
            b.AlwaysOnTop = true
            
            local t = Instance.new("TextLabel")
            t.Parent = b
            t.Size = UDim2.new(1, 0, 1, 0)
            t.BackgroundTransparency = 1
            t.Text = p.Name
            t.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
    end
end

PlayerTab:CreateToggle({
    Name = "ESP",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        ESPState = Value
        UpdateESP()
    end
}, "ESP")

Players.PlayerAdded:Connect(function() if ESPState then UpdateESP() end end)
Players.PlayerRemoving:Connect(function() if ESPState then UpdateESP() end end)

PlayerTab:CreateSection("Target")

local SelectedTarget = nil
local TargetDropdown

local function GetPlayerNames()
    local names = {}
    for _, p in pairs(Players:GetPlayers()) do
        if p ~= LocalPlayer then
            table.insert(names, p.Name)
        end
    end
    return names
end

PlayerTab:CreateButton({
    Name = "Refresh Player List",
    Description = nil,
    Callback = function()
        if TargetDropdown then
            TargetDropdown:Refresh(GetPlayerNames())
        end
    end
})

TargetDropdown = PlayerTab:CreateDropdown({
    Name = "Select Target",
    Description = nil,
    Options = GetPlayerNames(),
    CurrentOption = {},
    MultipleOptions = false,
    Callback = function(Options)
        if type(Options) == "table" then
            SelectedTarget = Players:FindFirstChild(Options[1])
        else
            SelectedTarget = Players:FindFirstChild(Options)
        end
    end
}, "TargetDropdown")

Players.PlayerAdded:Connect(function() if TargetDropdown then TargetDropdown:Refresh(GetPlayerNames()) end end)
Players.PlayerRemoving:Connect(function() if TargetDropdown then TargetDropdown:Refresh(GetPlayerNames()) end end)
PlayerTab:CreateButton({
    Name = "Fling",
    Description = nil,
    Callback = function()
        if SelectedTarget and SelectedTarget.Character and LocalPlayer.Character then
            local tRoot = SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
            local lRoot = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
            if tRoot and lRoot then
                local bv = Instance.new("BodyVelocity")
                bv.MaxForce = Vector3.new(1e9, 1e9, 1e9)
                bv.Velocity = Vector3.new(10000, 10000, 10000)
                bv.Parent = lRoot
                local bav = Instance.new("BodyAngularVelocity")
                bav.MaxTorque = Vector3.new(1e9, 1e9, 1e9)
                bav.AngularVelocity = Vector3.new(999999999999999,999999999999999,999999999999999)
                bav.Parent = lRoot
                
                for i = 1, 100 do
                    if not tRoot or not lRoot then break end
                    lRoot.CFrame = tRoot.CFrame
                    RunService.Heartbeat:Wait()
                end
                bv:Destroy()
                bav:Destroy()
                lRoot.Velocity = Vector3.zero
                lRoot.RotVelocity = Vector3.zero
            end
        end
    end
})

local ViewState = false
PlayerTab:CreateToggle({
    Name = "View",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        ViewState = Value
        if not Value then Camera.CameraSubject = LocalPlayer.Character.Humanoid end
    end
}, "View")

RunService.RenderStepped:Connect(function()
    if ViewState and SelectedTarget and SelectedTarget.Character then
        Camera.CameraSubject = SelectedTarget.Character:FindFirstChild("Humanoid")
    elseif ViewState and (not SelectedTarget or not SelectedTarget.Character) then
        Camera.CameraSubject = LocalPlayer.Character.Humanoid
    end
end)

PlayerTab:CreateButton({
    Name = "Teleport To",
    Description = nil,
    Callback = function()
        if SelectedTarget and SelectedTarget.Character and LocalPlayer.Character then
            LocalPlayer.Character.HumanoidRootPart.CFrame = SelectedTarget.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, 3)
        end
    end
})

local AimAtState = false
local AimMode = "Camera"
PlayerTab:CreateToggle({
    Name = "Aim At",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        AimAtState = Value
    end
}, "AimAt")

PlayerTab:CreateDropdown({
    Name = "Aim Mode",
    Description = nil,
    Options = {"Camera", "Body"},
    CurrentOption = {"Camera"},
    MultipleOptions = false,
    Callback = function(Options)
        if type(Options) == "table" then AimMode = Options[1] else AimMode = Options end
    end
}, "AimMode")

RunService.RenderStepped:Connect(function()
    if AimAtState and SelectedTarget and SelectedTarget.Character then
        local tPart = SelectedTarget.Character:FindFirstChild("Head") or SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
        if tPart then
            if AimMode == "Camera" then
                Camera.CFrame = CFrame.new(Camera.CFrame.Position, tPart.Position)
            else
                local lRoot = LocalPlayer.Character.HumanoidRootPart
                lRoot.CFrame = CFrame.new(lRoot.Position, Vector3.new(tPart.Position.X, lRoot.Position.Y, tPart.Position.Z))
            end
        end
    end
end)

local FollowState = false
PlayerTab:CreateToggle({
    Name = "Follow",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        FollowState = Value
    end
}, "Follow")

RunService.Heartbeat:Connect(function()
    if FollowState and SelectedTarget and SelectedTarget.Character and LocalPlayer.Character then
        local hum = LocalPlayer.Character:FindFirstChild("Humanoid")
        local tRoot = SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
        if hum and tRoot then
            hum:MoveTo(tRoot.Position)
        end
    end
end)

local OrbitState = false
local OrbitAngle = 0
PlayerTab:CreateToggle({
    Name = "Orbit",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        OrbitState = Value
    end
}, "Orbit")

RunService.RenderStepped:Connect(function()
    if OrbitState and SelectedTarget and SelectedTarget.Character and LocalPlayer.Character then
        local tRoot = SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
        local lRoot = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if tRoot and lRoot then
            OrbitAngle = OrbitAngle + 0.05
            local offset = Vector3.new(math.cos(OrbitAngle) * 5, 0, math.sin(OrbitAngle) * 5)
            lRoot.CFrame = CFrame.new(tRoot.Position + offset, tRoot.Position)
        end
    end
end)

local StandState = false
PlayerTab:CreateToggle({
    Name = "Stand",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        StandState = Value
    end
}, "Stand")

RunService.RenderStepped:Connect(function()
    if StandState and SelectedTarget and SelectedTarget.Character and LocalPlayer.Character then
        local tRoot = SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
        local lRoot = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if tRoot and lRoot then
            lRoot.CFrame = tRoot.CFrame * CFrame.new(-3, 0, 3)
        end
    end
end)

local CarpetState = false
PlayerTab:CreateToggle({
    Name = "Carpet",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        CarpetState = Value
    end
}, "Carpet")

RunService.RenderStepped:Connect(function()
    if CarpetState and SelectedTarget and SelectedTarget.Character and LocalPlayer.Character then
        local tRoot = SelectedTarget.Character:FindFirstChild("HumanoidRootPart")
        local lRoot = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        if tRoot and lRoot then
            lRoot.CFrame = tRoot.CFrame * CFrame.new(0, -3, 0) * CFrame.Angles(math.rad(90), 0, 0)
            lRoot.Velocity = Vector3.zero
        end
    end
end)

local HeadStandState = false
local HeadStandMode = "Stand"
PlayerTab:CreateToggle({
    Name = "HeadStand",
    Description = nil,
    CurrentValue = false,
    Callback = function(Value)
        HeadStandState = Value
    end
}, "HeadStand")

PlayerTab:CreateDropdown({
    Name = "HeadStand Pos",
    Description = nil,
    Options = {"Stand", "Sit"},
    CurrentOption = {"Stand"},
    MultipleOptions = false,
    Callback = function(Options)
        if type(Options) == "table" then HeadStandMode = Options[1] else HeadStandMode = Options end
    end
}, "HeadStandPos")

RunService.RenderStepped:Connect(function()
    if HeadStandState and SelectedTarget and SelectedTarget.Character and LocalPlayer.Character then
        local tHead = SelectedTarget.Character:FindFirstChild("Head")
        local lRoot = LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local lHum = LocalPlayer.Character:FindFirstChild("Humanoid")
        if tHead and lRoot and lHum then
            lRoot.CFrame = tHead.CFrame * CFrame.new(0, 3, 0)
            lRoot.Velocity = Vector3.zero
            if HeadStandMode == "Sit" then lHum.Sit = true else lHum.Sit = false end
        end
    end
end)

local UniversalTab = Window:CreateTab({
    Name = "Universal Scripts",
    Icon = "extension",
    ImageSource = "Material",
    ShowTitle = true
})

UniversalTab:CreateSection("Scripts")

local ScriptsList = {
    {Name = "Infinite Yield", Url = "https://raw.githubusercontent.com/EdgeIY/infiniteyield/master/source"},
    {Name = "CMD-X", Url = "https://raw.githubusercontent.com/CMD-X/CMD-X/master/Source"},
    {Name = "Fates Admin", Url = "https://raw.githubusercontent.com/fatesc/fates-admin/main/main.lua"},
    {Name = "Nameless Admin", Url = "https://raw.githubusercontent.com/FilteringEnabled/NamelessAdmin/main/Source"},
    {Name = "Dark Dex V3", Url = "https://raw.githubusercontent.com/Babyhamsta/RBLX_Scripts/main/Universal/BypassedDarkDexV3.lua"},
    {Name = "Simple Spy", Url = "https://raw.githubusercontent.com/exxtremestuffs/SimpleSpySource/master/SimpleSpy.lua"},
    {Name = "Unnamed ESP", Url = "https://raw.githubusercontent.com/ic3w0lf22/Unnamed-ESP/master/UnnamedESP.lua"},
    {Name = "Orca", Url = "https://raw.githubusercontent.com/richie0866/orca/master/public/latest.lua"},
    {Name = "OwlHub", Url = "https://raw.githubusercontent.com/CriShoux/OwlHub/master/OwlHub.txt"},
    {Name = "GhostHub", Url = "https://raw.githubusercontent.com/GhostPlayer352/Test4/main/GhostHub"},
    {Name = "Keyboard", Url = "https://raw.githubusercontent.com/advxzivhsjj9/Keyboard-Script/main/Source.lua"},
    {Name = "FlyGui", Url = "https://raw.githubusercontent.com/XNEOFF/FlyGuiV3/main/FlyGuiV3.txt"},
    {Name = "Anti AFK", Url = "https://raw.githubusercontent.com/K0t1n/Public/main/Anti-AFK"},
    {Name = "Chat Bypass", Url = "https://raw.githubusercontent.com/Synergy-Networks/products/main/BetterBypass/loader.lua"},
    {Name = "RTX", Url = "https://pastebin.com/raw/10n435s4"},
    {Name = "Shiftlock", Url = "https://pastebin.com/raw/yXUjGf0s"},
    {Name = "Fullbright", Url = "https://pastebin.com/raw/06iG6YkU"},
    {Name = "Emotes", Url = "https://pastebin.com/raw/eC8w336M"},
    {Name = "Animation", Url = "https://raw.githubusercontent.com/0000000000000000/New-Anim/main/Source"},
    {Name = "Reviz", Url = "https://raw.githubusercontent.com/Pixeluted/Reviz-Admin-V2/master/Source"}
}

for _, s in ipairs(ScriptsList) do
    UniversalTab:CreateButton({
        Name = s.Name,
        Description = nil,
        Callback = function()
            loadstring(game:HttpGet(s.Url))()
        end
    })
end

local UniversalListTab = Window:CreateTab({
    Name = "Universal",
    Icon = "list",
    ImageSource = "Material",
    ShowTitle = true
})

UniversalListTab:CreateSection("Universal List")

for i = 1, 20 do
    UniversalListTab:CreateButton({
        Name = ScriptsList[i].Name .. " (Dup)",
        Description = nil,
        Callback = function()
            loadstring(game:HttpGet(ScriptsList[i].Url))()
        end
    })
end
