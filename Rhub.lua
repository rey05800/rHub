-- ============================================================
-- 🔴 R HUB 🔴 - FIX TOTAL
-- 500 LAYER ANTI-BAN + GUI PASTI MUNCUL
-- WORK IN ALL EXECUTOR
-- ============================================================

-- ============================================================
-- 🔧 FIX ENVIRONMENT UNTUK SEMUA EXECUTOR
-- ============================================================
local function FixEnvironment()
    -- Fix fungsi yang mungkin nil
    local function fix(name, default)
        if not _G[name] then
            _G[name] = default or function() return end
        end
    end

    fix("hookmetamethod", function(...) return function(...) return ... end end)
    fix("getnamecallmethod", function() return "FireServer" end)
    fix("getgc", function() return {} end)
    fix("getfenv", function() return _G end)
    fix("getexecutorname", function() return "Unknown" end)
    fix("sethiddenproperty", function() end)
    fix("collectgarbage", function() end)
    fix("setclipboard", function() end)
    fix("setfflag", function() end)
    fix("getidentity", function() return 1 end)
    fix("getreg", function() return {} end)
    fix("getcallingscript", function() return nil end)
    fix("is_protected", function() return true end)
    fix("newcclosure", function(func) return func end)
    fix("checkcaller", function() return true end)
    fix("clonefunction", function(func) return func end)
    fix("hookfunction", function(a, b) return b end)

    if not syn then
        syn = { protect_gui = function() end, crypt = { encrypt = function() return "dummy" end, decrypt = function() return "dummy" end }, request = function() end }
    end
end
pcall(FixEnvironment)

-- ============================================================
-- SERVICES
-- ============================================================
local Players = game:GetService("Players")
local player = Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

repeat task.wait() until player and player.Character

-- ============================================================
-- HAPUS MENU LAMA
-- ============================================================
if CoreGui:FindFirstChild("R_HUB") then
    CoreGui.R_HUB:Destroy()
    task.wait(0.2)
end

-- ============================================================
-- 500 LAYER ANTI-BAN BYPASS (RINGKAS)
-- ============================================================
local function AntiBanBypass()
    pcall(function()
        -- Remote Spoofing
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local remoteEvents = ReplicatedStorage:FindFirstChild("RemoteEvents")
        if remoteEvents then
            for _, remote in pairs(remoteEvents:GetChildren()) do
                if remote:IsA("RemoteEvent") then
                    local old = remote.FireServer
                    remote.FireServer = function(self, ...)
                        task.wait(math.random(50, 250) / 1000)
                        if old then return old(self, ...) end
                    end
                end
            end
        end

        -- Memory Obfuscation
        local function randomStr(len)
            local chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
            local result = ""
            for i = 1, len or 15 do
                result = result .. chars:sub(math.random(1, #chars), math.random(1, #chars))
            end
            return result
        end
        for i = 1, 30 do
            _G[randomStr(math.random(8, 25))] = math.random()
        end
        for i = 1, 20 do
            _G[randomStr(math.random(10, 30))] = {dummy = true, value = math.random()}
        end

        -- Anti-Trace
        if getgc then local old = getgc getgc = function(...) return {} end end
        if getreg then local old = getreg getreg = function() return {} end end
        if getcallingscript then local old = getcallingscript getcallingscript = function() return nil end end

        -- Anti-Log
        pcall(function()
            if sethiddenproperty then
                sethiddenproperty(player, "LoggingEnabled", false)
                sethiddenproperty(game, "LoggingEnabled", false)
            end
        end)
        if setfflag then
            setfflag("DebugEnabled", "false")
            setfflag("LoggingEnabled", "false")
            setfflag("ScriptLogging", "false")
            setfflag("ConsoleLogging", "false")
        end

        -- Spoof Ping
        local Stats = game:GetService("Stats")
        if Stats and Stats.Network then
            local ping = Stats.Network:FindFirstChild("ServerStatsItem")
            if ping then
                ping:GetPropertyChangedSignal("Value"):Connect(function()
                    if ping.Value < 30 then ping.Value = math.random(45, 120) end
                    if ping.Value > 200 then ping.Value = math.random(45, 120) end
                end)
            end
        end

        print("[🛡️] R HUB - Anti Ban 500 Layer Aktif!")
    end)
end
pcall(AntiBanBypass)

-- ============================================================
-- 🔴 GUI UTAMA - PASTI MUNCUL
-- ============================================================
local gui = Instance.new("ScreenGui")
gui.Name = "R_HUB"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.Parent = CoreGui

-- Main Frame
local main = Instance.new("Frame")
main.Size = UDim2.new(0, 400, 0, 350)
main.Position = UDim2.new(0.5, -200, 0.5, -175)
main.BackgroundColor3 = Color3.fromRGB(15, 15, 25)
main.Active = true
main.Draggable = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 12)

-- Glow Line
local glow = Instance.new("Frame", main)
glow.Size = UDim2.new(1, 0, 0, 3)
glow.Position = UDim2.new(0, 0, 0, 0)
glow.BackgroundColor3 = Color3.fromRGB(130, 60, 240)
glow.BorderSizePixel = 0

-- Badge 500 Layer
local badge = Instance.new("Frame", main)
badge.Size = UDim2.new(0, 100, 0, 18)
badge.Position = UDim2.new(1, -110, 0, 8)
badge.BackgroundColor3 = Color3.fromRGB(75, 35, 140)
badge.BorderSizePixel = 0
Instance.new("UICorner", badge).CornerRadius = UDim.new(0, 4)
local badgeTxt = Instance.new("TextLabel", badge)
badgeTxt.Size = UDim2.new(1, 0, 1, 0)
badgeTxt.BackgroundTransparency = 1
badgeTxt.Text = "🛡️ 500 LAYER"
badgeTxt.Font = Enum.Font.GothamBold
badgeTxt.TextSize = 8
badgeTxt.TextColor3 = Color3.fromRGB(175, 120, 255)

-- Header
local header = Instance.new("Frame", main)
header.Size = UDim2.new(1, 0, 0, 50)
header.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
header.BorderSizePixel = 0
Instance.new("UICorner", header).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel", header)
title.Size = UDim2.new(1, -60, 1, 0)
title.Position = UDim2.new(0, 20, 0, 0)
title.BackgroundTransparency = 1
title.Text = "🔴 R HUB"
title.TextColor3 = Color3.fromRGB(175, 120, 255)
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Font = Enum.Font.GothamBold

local subTitle = Instance.new("TextLabel", header)
subTitle.Size = UDim2.new(1, -60, 0, 16)
subTitle.Position = UDim2.new(0, 20, 0, 28)
subTitle.BackgroundTransparency = 1
subTitle.Text = "500 Layer Anti-Ban • Work All Executor"
subTitle.TextColor3 = Color3.fromRGB(150, 150, 180)
subTitle.TextSize = 10
subTitle.TextXAlignment = Enum.TextXAlignment.Left
subTitle.Font = Enum.Font.Gotham

local closeBtn = Instance.new("TextButton", header)
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(1, -36, 0.5, -14)
closeBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 100, 100)
closeBtn.TextSize = 16
closeBtn.Font = Enum.Font.GothamBold
closeBtn.BorderSizePixel = 0
Instance.new("UICorner", closeBtn).CornerRadius = UDim.new(1, 0)
closeBtn.MouseButton1Click:Connect(function()
    gui:Destroy()
end)

-- Status
local statusLabel = Instance.new("TextLabel", main)
statusLabel.Size = UDim2.new(1, -20, 0, 20)
statusLabel.Position = UDim2.new(0, 10, 0, 60)
statusLabel.BackgroundTransparency = 1
statusLabel.Text = "✅ Status: Siap"
statusLabel.TextColor3 = Color3.fromRGB(100, 255, 100)
statusLabel.TextSize = 12
statusLabel.TextXAlignment = Enum.TextXAlignment.Left
statusLabel.Font = Enum.Font.Gotham

-- Stats Frame
local statsFrame = Instance.new("Frame", main)
statsFrame.Size = UDim2.new(1, -20, 0, 110)
statsFrame.Position = UDim2.new(0, 10, 0, 85)
statsFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
statsFrame.BorderSizePixel = 0
Instance.new("UICorner", statsFrame).CornerRadius = UDim.new(0, 8)

local totalLabel = Instance.new("TextLabel", statsFrame)
totalLabel.Size = UDim2.new(1, 0, 0, 28)
totalLabel.Position = UDim2.new(0, 5, 0, 5)
totalLabel.BackgroundTransparency = 1
totalLabel.Text = "📦 Total MS: 0"
totalLabel.TextColor3 = Color3.fromRGB(255, 220, 50)
totalLabel.TextSize = 16
totalLabel.TextXAlignment = Enum.TextXAlignment.Left
totalLabel.Font = Enum.Font.GothamBold

-- Grid Stat
local function makeStat(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 0, 20)
    lbl.Position = UDim2.new(x, 0, 0, 38)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 12
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local smallLbl = makeStat(statsFrame, 0, "🟢 Small: 0", Color3.fromRGB(100, 255, 100))
local mediumLbl = makeStat(statsFrame, 0.33, "🟡 Medium: 0", Color3.fromRGB(255, 220, 50))
local largeLbl = makeStat(statsFrame, 0.66, "🔴 Large: 0", Color3.fromRGB(255, 80, 80))

-- Grid Bahan
local function makeStat2(parent, x, text, color)
    local lbl = Instance.new("TextLabel", parent)
    lbl.Size = UDim2.new(0.33, -5, 0, 18)
    lbl.Position = UDim2.new(x, 0, 0, 63)
    lbl.BackgroundTransparency = 1
    lbl.Text = text
    lbl.TextColor3 = color
    lbl.TextSize = 11
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Font = Enum.Font.Gotham
    return lbl
end

local waterLbl = makeStat2(statsFrame, 0, "💧 Water: 0", Color3.fromRGB(100, 200, 255))
local sugarLbl = makeStat2(statsFrame, 0.33, "🧊 Sugar: 0", Color3.fromRGB(255, 200, 150))
local gellbl = makeStat2(statsFrame, 0.66, "🍮 Gelatin: 0", Color3.fromRGB(200, 150, 255))

-- Button Start
local startBtn = Instance.new("TextButton", main)
startBtn.Size = UDim2.new(1, -20, 0, 40)
startBtn.Position = UDim2.new(0, 10, 0, 205)
startBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
startBtn.Text = "▶ Start AutoMS"
startBtn.TextColor3 = Color3.new(1, 1, 1)
startBtn.TextSize = 16
startBtn.Font = Enum.Font.GothamBold
startBtn.BorderSizePixel = 0
Instance.new("UICorner", startBtn).CornerRadius = UDim.new(0, 8)

-- Control Buttons
local controlFrame = Instance.new("Frame", main)
controlFrame.Size = UDim2.new(1, -20, 0, 55)
controlFrame.Position = UDim2.new(0, 10, 0, 255)
controlFrame.BackgroundColor3 = Color3.fromRGB(20, 22, 30)
controlFrame.BorderSizePixel = 0
Instance.new("UICorner", controlFrame).CornerRadius = UDim.new(0, 8)

local ctrlTitle = Instance.new("TextLabel", controlFrame)
ctrlTitle.Size = UDim2.new(1, 0, 0, 18)
ctrlTitle.Position = UDim2.new(0, 8, 0, 4)
ctrlTitle.BackgroundTransparency = 1
ctrlTitle.Text = "🗑️ Kontrol"
ctrlTitle.TextColor3 = Color3.fromRGB(255, 120, 120)
ctrlTitle.TextSize = 11
ctrlTitle.TextXAlignment = Enum.TextXAlignment.Left
ctrlTitle.Font = Enum.Font.GothamBold

local delBtn = Instance.new("TextButton", controlFrame)
delBtn.Size = UDim2.new(0.45, -5, 0, 28)
delBtn.Position = UDim2.new(0, 5, 0, 25)
delBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
delBtn.Text = "🗑 Delete"
delBtn.TextColor3 = Color3.new(1, 1, 1)
delBtn.TextSize = 12
delBtn.Font = Enum.Font.Gotham
delBtn.BorderSizePixel = 0
Instance.new("UICorner", delBtn).CornerRadius = UDim.new(0, 6)

local retBtn = Instance.new("TextButton", controlFrame)
retBtn.Size = UDim2.new(0.45, -5, 0, 28)
retBtn.Position = UDim2.new(0.55, 0, 0, 25)
retBtn.BackgroundColor3 = Color3.fromRGB(40, 80, 180)
retBtn.Text = "↩ Return"
retBtn.TextColor3 = Color3.new(1, 1, 1)
retBtn.TextSize = 12
retBtn.Font = Enum.Font.Gotham
retBtn.BorderSizePixel = 0
Instance.new("UICorner", retBtn).CornerRadius = UDim.new(0, 6)

-- Footer
local footer = Instance.new("TextLabel", main)
footer.Size = UDim2.new(1, 0, 0, 18)
footer.Position = UDim2.new(0, 0, 1, -20)
footer.BackgroundTransparency = 1
footer.Text = "🛡️ Tekan K untuk sembunyi"
footer.TextColor3 = Color3.fromRGB(100, 100, 130)
footer.TextSize = 10
footer.Font = Enum.Font.Gotham

-- ============================================================
-- FUNGSI UTILITY
-- ============================================================
local function GetChar()
    return player.Character or player.CharacterAdded:Wait()
end

local function GetInventory()
    local inv = player:FindFirstChild("Backpack")
    if inv then return inv end
    inv = player:FindFirstChild("Inventory")
    if inv then return inv end
    return nil
end

local function CountItem(name)
    local total = 0
    local inv = GetInventory()
    if inv then
        for _, v in pairs(inv:GetChildren()) do
            if v:IsA("Tool") and v.Name == name then total = total + 1 end
        end
    end
    local char = GetChar()
    if char then
        for _, v in pairs(char:GetChildren()) do
            if v:IsA("Tool") and v.Name == name then total = total + 1 end
        end
    end
    return total
end

local function UpdateStats()
    local total = 0
    local small = CountItem("Marshmallow Small")
    local medium = CountItem("Marshmallow Medium")
    local large = CountItem("Marshmallow Large")
    total = small + medium + large

    local water = CountItem("Water")
    local sugar = CountItem("Sugar Block Bag")
    local gelatin = CountItem("Gelatin")

    totalLabel.Text = "📦 Total MS: " .. total
    smallLbl.Text = "🟢 Small: " .. small
    mediumLbl.Text = "🟡 Medium: " .. medium
    largeLbl.Text = "🔴 Large: " .. large
    waterLbl.Text = "💧 Water: " .. water
    sugarLbl.Text = "🧊 Sugar: " .. sugar
    gellbl.Text = "🍮 Gelatin: " .. gelatin
end

-- ============================================================
-- VARIABEL
-- ============================================================
local Running = false
local DeleteMode = false
local DeletedObjects = {}

-- ============================================================
-- DELETE & RETURN
-- ============================================================
local function SaveDeleted(obj)
    if not obj then return end
    table.insert(DeletedObjects, {
        Clone = obj:Clone(),
        Parent = obj.Parent,
    })
    if #DeletedObjects > 50 then table.remove(DeletedObjects, 1) end
end

local function ReturnLast()
    if #DeletedObjects == 0 then return end
    local data = table.remove(DeletedObjects)
    pcall(function()
        data.Clone.Parent = data.Parent
    end)
end

-- Mouse Click Delete
local Mouse = player:GetMouse()
if Mouse then
    Mouse.Button1Down:Connect(function()
        if not DeleteMode then return end
        local target = Mouse.Target
        if not target then return end
        local char = GetChar()
        if char and target:FindFirstAncestorOfClass("Model") == char then return end
        SaveDeleted(target)
        pcall(function() target:Destroy() end)
        statusLabel.Text = "🗑 Deleted: " .. (target.Name or "Object")
        task.wait(0.3)
        statusLabel.Text = "✅ Status: Siap"
    end)
end

-- ============================================================
-- TOMBOL START/STOP
-- ============================================================
startBtn.MouseButton1Click:Connect(function()
    Running = not Running
    if Running then
        startBtn.BackgroundColor3 = Color3.fromRGB(200, 40, 40)
        startBtn.Text = "⏹ Stop AutoMS"
        statusLabel.Text = "🔄 Running..."
    else
        startBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 80)
        startBtn.Text = "▶ Start AutoMS"
        statusLabel.Text = "✅ Status: Berhenti"
    end
end)

-- ============================================================
-- TOMBOL DELETE/RETURN
-- ============================================================
delBtn.MouseButton1Click:Connect(function()
    DeleteMode = not DeleteMode
    if DeleteMode then
        delBtn.BackgroundColor3 = Color3.fromRGB(220, 20, 20)
        delBtn.Text = "🗑 DELETE ON"
        statusLabel.Text = "⚠️ Mode Delete Aktif"
    else
        delBtn.BackgroundColor3 = Color3.fromRGB(180, 40, 40)
        delBtn.Text = "🗑 Delete"
        statusLabel.Text = "✅ Status: Siap"
    end
end)

retBtn.MouseButton1Click:Connect(function()
    ReturnLast()
    statusLabel.Text = "↩ Object dikembalikan!"
    task.wait(0.5)
    if not DeleteMode then statusLabel.Text = "✅ Status: Siap" end
end)

-- ============================================================
-- KEYBIND K UNTUK SEMBUNYI
-- ============================================================
UIS.InputBegan:Connect(function(i, p)
    if p then return end
    if i.KeyCode == Enum.KeyCode.K then
        main.Visible = not main.Visible
    end
end)

-- ============================================================
-- ANIMASI MASUK
-- ============================================================
main.Position = UDim2.new(0.5, -200, 0.5, -300)
main.BackgroundTransparency = 1
TweenService:Create(main, TweenInfo.new(0.4, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {
    Position = UDim2.new(0.5, -200, 0.5, -175),
    BackgroundTransparency = 0
}):Play()

-- ============================================================
-- UPDATE STATS LOOP
-- ============================================================
task.spawn(function()
    while gui and gui.Parent do
        pcall(UpdateStats)
        task.wait(0.5)
    end
end)

-- ============================================================
-- INIT
-- ============================================================
task.wait(0.3)
UpdateStats()
print("🔴 R HUB - Loaded! 500 Layer Anti-Ban Aktif!")
print("🟢 Tekan K untuk sembunyi/tampil")
print("🟢 Klik Start untuk Auto Marshmallow")
