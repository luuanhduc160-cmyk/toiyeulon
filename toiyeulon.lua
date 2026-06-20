-- XÓA UI CŨ
if game.CoreGui:FindFirstChild("Rayfield") then game.CoreGui.Rayfield:Destroy() end

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()
local StartTime = tick()
local SavedPos = nil -- Thêm biến để lưu vị trí

-- ĐỊNH NGHĨA BIẾN
_G.Speed = 16 _G.Jump = 50 _G.NoClip = false _G.InfJump = false _G.LowGrav = false _G.FOV = false _G.ESP = false _G.ClickTP = false

local Window = Rayfield:CreateWindow({
    Name = "Ultimate Master Hub | Full Version",
    LoadingTitle = "Ultimate Hub Loading...",
    LoadingSubtitle = "by toiyeulon",
    ConfigurationSaving = { Enabled = true, FileName = "UltimateHubConfig" }
})

-- 1. GAME TAB
local GameTab = Window:CreateTab("Game", "gamepad")
GameTab:CreateSection("Keyless Scripts")
local games = {
    {"⚡ Redz Hub (Blox Fruits)", "https://raw.githubusercontent.com/huy384/redzHub/refs/heads/main/redzHub.lua"},
    {"🔥 Spectrum (King Legacy)", "https://raw.githubusercontent.com/spectrumxx/mainfarm/refs/heads/main/loader.lua"},
    {"🏠 Brookhaven Script", "https://raw.githubusercontent.com/realgengar/Main/refs/heads/main/base.lua"},
    {"🌀 Fling Things & People", "https://rawscripts.net/raw/Fling-Things-and-People-FTAP-Hub-79081"},
    {"🌱 Grow a Garden 2", "https://api.luarmor.net/files/v4/loaders/795c7accd08487171484e54a92e75c77.lua"},
    {"⚔️ Forsaken Plus", "https://rawscripts.net/raw/Forsaken-Plus-216770"},
    {"🌙 99 Nights (Foxname)", "https://raw.githubusercontent.com/caomod2077/Script/refs/heads/main/FoxnameHub.lua"},
    {"💎 GTD Script", "https://raw.githubusercontent.com/couldntBeT/Main/refs/heads/main/Main.lua"},
    {"⛵ Build A Boat Auto Farm", "https://rawscripts.net/raw/Build-A-Boat-For-Treasure-Fast-AutoFarm-Keyless-213885"}
}
for _, v in pairs(games) do GameTab:CreateButton({Name = v[1], Callback = function() loadstring(game:HttpGet(v[2]))() end}) end
GameTab:CreateSection("Key Required Scripts")
GameTab:CreateButton({ Name = "🔑 Real Kid Hub (Blox Fruits)", Callback = function() loadstring(game:HttpGet("https://raw.githubusercontent.com/realkidhub/realkid/refs/heads/main/main.lua"))() end })

-- 2. PLAYER TAB
local PlayerTab = Window:CreateTab("Player", "user")
PlayerTab:CreateButton({ Name = "🚀 Fly GUI (Universal)", Callback = function() loadstring(game:HttpGet("https://rawscripts.net/raw/Universal-Script-Better-Fly-GUI-44304"))() end })
PlayerTab:CreateButton({ Name = "🌫️ Clear Fog (No Fog)", Callback = function() game:GetService("Lighting").FogEnd = 999999 end })
PlayerTab:CreateToggle({ Name = "Click TP (Bật/Tắt)", Callback = function(v) _G.ClickTP = v end })
PlayerTab:CreateInput({ Name = "Speed Value", PlaceholderText = "16", Callback = function(v) _G.Speed = tonumber(v) or 16 end })
PlayerTab:CreateInput({ Name = "Jump Power Value", PlaceholderText = "50", Callback = function(v) _G.Jump = tonumber(v) or 50 end })
PlayerTab:CreateButton({ Name = "Apply Speed/Jump Boost", Callback = function() game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = _G.Speed; game.Players.LocalPlayer.Character.Humanoid.JumpPower = _G.Jump end })
PlayerTab:CreateToggle({ Name = "Noclip", Callback = function(v) _G.NoClip = v end })
PlayerTab:CreateToggle({ Name = "Infinite Jump", Callback = function(v) _G.InfJump = v end })
PlayerTab:CreateToggle({ Name = "Low Gravity", Callback = function(v) _G.LowGrav = v end })
PlayerTab:CreateToggle({ Name = "FOV 120", Callback = function(v) _G.FOV = v end })
PlayerTab:CreateToggle({ Name = "X-Ray (Xem xuyên tường)", Callback = function(v) for _,p in pairs(workspace:GetDescendants()) do if p:IsA("BasePart") and not p:IsDescendantOf(game.Players.LocalPlayer.Character) then p.LocalTransparencyModifier = v and 0.5 or 0 end end end })
PlayerTab:CreateToggle({ Name = "Full Bright", Callback = function(v) game:GetService("Lighting").Brightness = v and 2 or 1; game:GetService("Lighting").OutdoorAmbient = v and Color3.fromRGB(255,255,255) or Color3.fromRGB(127,127,127) end })
PlayerTab:CreateButton({ Name = "Infinite Zoom", Callback = function() game.Players.LocalPlayer.CameraMaxZoomDistance = 999999 end })

-- 3. COMBAT TAB
local CombatTab = Window:CreateTab("Combat", "swords")
CombatTab:CreateToggle({ Name = "Bật ESP", Callback = function(v) _G.ESP = v end })
CombatTab:CreateButton({ Name = "Load Aim/Lock Script", Callback = function() loadstring(game:HttpGet("https://pastefy.app/YiGY38uo/raw"))() end })

-- 4. AUTO FARM TAB
local FarmTab = Window:CreateTab("Auto Farm", "tractor")
FarmTab:CreateToggle({ 
    Name = "Auto Farm: Orbit 600 (Height 2000)", 
    Callback = function(v) 
        _G.isAutoFarmActive = v 
        if v then
            local lp = game.Players.LocalPlayer
            if lp.Character and lp.Character:FindFirstChild("HumanoidRootPart") then
                SavedPos = lp.Character.HumanoidRootPart.CFrame -- Lưu vị trí cũ
                task.spawn(function()
                    while _G.isAutoFarmActive do
                        local hrp = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                        if hrp then
                            local angle = tick() * 2
                            hrp.CFrame = CFrame.new(SavedPos.Position.X + math.cos(angle)*600, 2000, SavedPos.Position.Z + math.sin(angle)*600)
                        end
                        task.wait()
                    end
                end)
            end
        else
            if SavedPos and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = SavedPos
                SavedPos = nil
            end
        end
    end 
})

-- 5. UTILITIES TAB
local UtilTab = Window:CreateTab("Utilities", "settings")
UtilTab:CreateButton({ Name = "Rejoin Server", Callback = function() game:GetService("TeleportService"):Teleport(game.PlaceId, game.Players.LocalPlayer) end })
UtilTab:CreateButton({ Name = "Hop Server", Callback = function() game:GetService("TeleportService"):Teleport(game.PlaceId) end })
UtilTab:CreateButton({ Name = "Copy Discord", Callback = function() setclipboard("https://discord.gg/QpPfSDU88") end })

-- 6. SERVER INFO TAB
local InfoTab = Window:CreateTab("Server Info", "info")
local PCount = InfoTab:CreateLabel("Số người chơi: 0")
local STime = InfoTab:CreateLabel("Thời gian server: 00:00:00")
local Uptime = InfoTab:CreateLabel("Bạn đã ở đây: 00:00:00")
local PDrop = InfoTab:CreateDropdown({ Name = "Danh sách người chơi", Options = {}, Callback = function() end })

task.spawn(function()
    while task.wait(1) do
        local players = game.Players:GetPlayers()
        PCount:Set("Số người chơi: " .. #players)
        STime:Set("Thời gian server: " .. os.date("!%X", os.time() - workspace.DistributedGameTime))
        Uptime:Set("Bạn đã ở đây: " .. os.date("!%X", tick() - StartTime))
        local names = {} for _,p in pairs(players) do table.insert(names, p.Name) end PDrop:Refresh(names, true)
    end
end)

-- LOGIC HỆ THỐNG
game:GetService("UserInputService").JumpRequest:Connect(function() if _G.InfJump then game.Players.LocalPlayer.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping") end end)

game:GetService("UserInputService").TouchTapInWorld:Connect(function(pos, gpe)
    if not gpe and _G.ClickTP then
        local ray = workspace.CurrentCamera:ScreenPointToRay(pos.X, pos.Y)
        local res = workspace:Raycast(ray.Origin, ray.Direction * 1000)
        if res and game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then 
            game.Players.LocalPlayer.Character.HumanoidRootPart.CFrame = CFrame.new(res.Position + Vector3.new(0, 3, 0)) 
        end
    end
end)

game:GetService("RunService").RenderStepped:Connect(function()
    local Char = game.Players.LocalPlayer.Character
    if Char and Char:FindFirstChild("HumanoidRootPart") then
        if _G.NoClip then for _, p in pairs(Char:GetDescendants()) do if p:IsA("BasePart") then p.CanCollide = false end end end
        workspace.Gravity = _G.LowGrav and 50 or 196.2
        workspace.CurrentCamera.FieldOfView = _G.FOV and 120 or 70
        if _G.ESP then for _, p in pairs(game.Players:GetPlayers()) do if p ~= game.Players.LocalPlayer and p.Character and not p.Character:FindFirstChild("ESP_HL") then local hl = Instance.new("Highlight", p.Character); hl.Name = "ESP_HL" end end else for _, p in pairs(game.Players:GetPlayers()) do if p.Character and p.Character:FindFirstChild("ESP_HL") then p.Character.ESP_HL:Destroy() end end end
    end
end)
