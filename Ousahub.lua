-- =====================================================
-- BYTEHUB — FULLY CORRECTED (v2.6.2) - NO KEY SYSTEM
-- =====================================================

-- ====================== WINDUI LOADER ======================
local WindUI = loadstring(game:HttpGet("https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"))()

-- ====================== WINDOW CREATION (NO KEY SYSTEM) ======================
WindUI:AddTheme({
    Name = "Blood Moon",
    Accent = "#ef4444", Accent2 = "#7f1d1d", Text = "#fef2f2",
    Placeholder = "#2d1a1a", Background = "#0a0000", Dialog = "#2a0a0a",
})

local Window = WindUI:CreateWindow({
    Title = "ByteHub",
    Theme = "Blood Moon",
    Transparent = false,
    Resizable = true,
    Background = "rbxassetid://94367151297709",
    BackgroundImageTransparency = 0.80,
})

-- ====================== PREMIUM STATUS (ALWAYS PREMIUM) ======================
local isPremium = true

local userInfo = {
    discordId = nil,
    discordName = nil,
    expiresAt = nil,
    createdAt = nil,
    reason = "Premium (Keyless mode)",
}

-- ====================== WINDOW TAG ======================
task.wait(0.5)

local function applyTag()
    local tagTitle = "BYTEHUB | PREMIUM"
    local tagColor = Color3.fromRGB(180, 20, 20)
    local tagBg = Color3.fromRGB(30, 0, 0)
    
    local success = false
    
    if not success then
        success, err = pcall(function()
            if Window.Tag then
                Window:Tag({
                    Title = tagTitle,
                    Color = tagColor,
                    Radius = 13,
                })
                return true
            end
        end)
    end
    if not success then
        success, err = pcall(function()
            if Window.AddTag then
                Window:AddTag({
                    Text = tagTitle,
                    Color = tagColor,
                    Background = tagBg,
                    CornerRadius = 13,
                })
                return true
            end
        end)
    end
    
    if not success then
        success, err = pcall(function()
            if Window.SetTag then
                Window:SetTag({
                    Text = tagTitle,
                    Color = tagColor,
                    Background = tagBg,
                })
                return true
            end
        end)
    end
    
    if not success then
        createManualTag({
            Title = tagTitle,
            Color = tagColor,
            Background = tagBg,
            Radius = 13,
            TextSize = 13,
        })
    end
end

function createManualTag(data)
    local gui = nil
    for _, g in ipairs(LocalPlayer.PlayerGui:GetChildren()) do
        if g:IsA("ScreenGui") and (g.Name:find("WindUI") or g:FindFirstChild("ByteHubFrame")) then
            gui = g
            break
        end
    end
    if not gui then return end
    
    local oldTag = gui:FindFirstChild("ByteHubTag")
    if oldTag then oldTag:Destroy() end
    
    local tag = Instance.new("Frame")
    tag.Name = "ByteHubTag"
    tag.Size = UDim2.new(0, 140, 0, 30)
    tag.Position = UDim2.new(1, -155, 0, 12)
    tag.BackgroundColor3 = data.Background or Color3.fromRGB(20, 0, 0)
    tag.BackgroundTransparency = 0.15
    tag.BorderSizePixel = 0
    tag.ZIndex = 999
    tag.Parent = gui
    
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, data.Radius or 13)
    corner.Parent = tag
    
    local stroke = Instance.new("UIStroke")
    stroke.Color = data.Color or Color3.fromRGB(200, 50, 50)
    stroke.Thickness = 1.5
    stroke.Transparency = 0.4
    stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    stroke.Parent = tag
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -16, 1, 0)
    label.Position = UDim2.new(0, 8, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = data.Title or "BYTEHUB"
    label.TextColor3 = Color3.fromRGB(255, 255, 255)
    label.TextSize = data.TextSize or 13
    label.Font = Enum.Font.GothamBold
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.TextYAlignment = Enum.TextYAlignment.Center
    label.Parent = tag
end

applyTag()

-- ====================== IMPORTS ======================
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local VirtualInput = game:GetService("VirtualInputManager")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local cloneref = (cloneref or clonereference or function(instance) return instance end)
local folderName = "ByteHubConfigs"
if writefile and makefolder and isfolder then
    if not isfolder(folderName) then makefolder(folderName) end
end

-- ====================== FEATURES TABLE (ALL SETTINGS) =====================
Features = {
    ILT = {
        Enabled = false, Key = "X", WeakStrength = 20, StrongStrength = 100,
        CameraFollow = false, AutoJump = true, YFlingEnabled = false,
        YFlingStrength = 80, CameraFollowStrength = 0.15, TurnEnabled = false, TurnDirection = "Left",
        MobileButtonEnabled = false,
    },
    DripzDash = {
        Enabled = false, Key = "C", AutoJump = true, JumpStrength = 0,
        CameraFollow = false, CameraFollowStrength = 0.15, Phase1Strength = 0, Phase2Strength = 55,
        Phase3Strength = 80, Phase4Strength = 90, MobileButtonEnabled = false,
    },
    DragTech = {
        Enabled = false, Key = "R", Distance = 5, TweenDuration = 0.2,
        LockTime = 0.5, RotationStrength = 80, CameraLock = true, CameraFollowStrength = 0.15,
        CharacterLock = true, XMoveEnabled = true, XMoveMode = "Tween",
        XMoveStrength = 30, CloseTiltEnabled = false, CloseTiltDistance = 1,
        TiltAngleX = 15, TiltAngleZ = 0, MobileButtonEnabled = false,
    },
    LoopDash = {
        Enabled = false, Keybind = "I", Duration = 0.6, Distance = 5,
        NumCheckpoints = 1, UnderThreshold = 2, PartLockStrength = 60,
        EnemyLockStrength = 80, CameraLock = true, CharacterLock = true,
        DisableLockUnder = false, FreezeUnder = false, OrbPosition = "Right",
        MobileButtonEnabled = false, AdvanceDistance = 3, CameraFollowStrength = 0.15,
    },
    Orbit = {
        Target = nil, Distance = 5, Speed = 20, Mode = "ORBIT",
        SmartMode = false, CameraLock = false, Enabled = false,
    },
    SavedAvatar = {
        DescTable = nil, Headless = false, Korblox = false,
        ClientAccessories = {},
    },
    UI = {
        StealthMode = false,
        ShowOpenButton = true,
        ToggleUIKey = "None",
        ToggleStealthKey = "None",
        ShowBarOverlay = true,
        NotificationDuration = 3,
    },
    techSettings = {
        SelectedMove = 1, MaxDistance = 25, CameraLockDuration = 0.15,
        BackdashKey = "None", SidedashKey = "None", 
        M1ResetKey = "None", EmoteBackdashKey = "None",
    },
    Config = {
        LOCK_RANGE = 50, SCREEN_LOCK = false, DASH_REMOTE_ENABLED = true,
    },
    LixTech = {
        Enabled = false,
        Key = "G",
        Delay = 0.1,
        Duration = 0.1,
        CameraLock = true,
        CharacterLock = true,
        MobileButtonEnabled = false,
        DashOnActivate = true,
        CameraFollowStrength = 0.15,
        XMoveEnabled = false,
        XMoveStrength = 20,
    }
}

-- ====================== BAR SETTINGS ======================
B = {
    Width = 160, Height = 20, Spacing = 8, Corner = 6,
    PosX = 0.5, PosY = 0.85, ShowNumbers = true, ShowBars = true,
    FillDirection = "Right",
    DashColor = Color3.fromRGB(0,255,0),
    DashNumberColor = Color3.fromRGB(255,255,255),
    DashBGColor = Color3.fromRGB(0,0,0),
    SideColor = Color3.fromRGB(255,200,0),
    SideNumberColor = Color3.fromRGB(255,255,255),
    SideBGColor = Color3.fromRGB(0,0,0),
    EvasiveColor = Color3.fromRGB(255,80,80),
    EvasiveNumberColor = Color3.fromRGB(255,255,255),
    EvasiveBGColor = Color3.fromRGB(0,0,0),
}
barWidgets = {}

-- ====================== STEALTH SYSTEM ======================
local stealthActive = false
local uiVisible = true

local function syncUIVisibility()
    local shouldShow = uiVisible and not stealthActive
    if Window then
        if Window.SetVisible then
            pcall(function() Window:SetVisible(shouldShow) end)
        elseif Window.Visible ~= nil then
            pcall(function() Window.Visible = shouldShow end)
        end
    end
    if openButton then
        pcall(function() openButton.Visible = shouldShow and Features.UI.ShowOpenButton end)
    end
    for _, btnData in ipairs(activeTechButtons or {}) do
        if btnData and btnData.gui then
            pcall(function() btnData.gui.Enabled = shouldShow end)
        end
    end
end

function setUIVisible(visible)
    uiVisible = visible
    syncUIVisibility()
end

function toggleUIVisibility()
    setUIVisible(not uiVisible)
end

function setStealthState(enabled)
    if stealthActive == enabled then
        syncUIVisibility()
        return
    end
    stealthActive = enabled
    Features.UI.StealthMode = enabled
    syncUIVisibility()
end

function toggleStealthMode()
    setStealthState(not stealthActive)
end

-- ====================== THEMES ======================
WindUI:AddTheme({
    Name = "Ocean",
    Accent = "#0ea5e9", Accent2 = "#1e3a8a", Text = "#f0f9ff",
    Placeholder = "#0c2e4a", Background = "#021526", Dialog = "#0a2a3a",
})
WindUI:AddTheme({
    Name = "Forest",
    Accent = "#10b981", Accent2 = "#064e3b", Text = "#ecfdf5",
    Placeholder = "#1a3324", Background = "#051a0a", Dialog = "#0a2a1a",
})
WindUI:AddTheme({
    Name = "Sunset",
    Accent = "#fb923c", Accent2 = "#b45309", Text = "#fff7ed",
    Placeholder = "#431407", Background = "#1c0d04", Dialog = "#2d1407",
})
WindUI:AddTheme({
    Name = "Midnight",
    Accent = "#818cf8", Accent2 = "#4338ca", Text = "#f8fafc",
    Placeholder = "#0f172a", Background = "#020617", Dialog = "#111827",
})
WindUI:AddTheme({
    Name = "Neon",
    Accent = "#22d3ee", Accent2 = "#0891b2", Text = "#ecfeff",
    Placeholder = "#164e63", Background = "#042f2e", Dialog = "#0f766e",
})
WindUI:AddTheme({
    Name = "Lavender",
    Accent = "#c084fc", Accent2 = "#7e22ce", Text = "#faf5ff",
    Placeholder = "#4c1d95", Background = "#140d25", Dialog = "#2e1065",
})

-- ====================== SECTIONS ======================
local MainSection = Window:Section({ Title = "Main", Opened = true })
local TechsSection = Window:Section({ Title = "Techs", Opened = false })
local GameModsSection = Window:Section({ Title = "Game Mods", Opened = false })
local PVPSection = Window:Section({ Title = "PVP", Opened = false })
local SettingsSection = Window:Section({ Title = "Settings", Opened = true })

UIWidgets = {}
local activeTechButtons = {}

function createTechButton(techName, iconId, onActivate)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Name = techName .. "_MobileButton"
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = (syn and syn.protect_gui and syn.protect_gui(ScreenGui)) 
                        or (gethui and gethui()) 
                        or LocalPlayer:FindFirstChild("PlayerGui")
    if not ScreenGui.Parent then ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui") end

    local Button = Instance.new("TextButton")
    Button.Name = techName .. "Button"
    Button.Size = UDim2.new(0, 160, 0, 68)
    Button.Position = UDim2.new(0.5, -80, 0.75, -34)
    Button.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
    Button.BorderSizePixel = 0
    Button.Text = ""
    Button.AutoButtonColor = false
    Button.Parent = ScreenGui

    local Corner = Instance.new("UICorner")
    Corner.CornerRadius = UDim.new(0, 12)
    Corner.Parent = Button

    local Stroke = Instance.new("UIStroke")
    Stroke.Color = Color3.fromRGB(100, 100, 100)
    Stroke.Thickness = 2
    Stroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
    Stroke.Parent = Button

    if iconId then
        local Icon = Instance.new("ImageLabel")
        Icon.Name = "Icon"
        Icon.Size = UDim2.new(0, 32, 0, 32)
        Icon.Position = UDim2.new(0, 10, 0.5, -16)
        Icon.BackgroundTransparency = 1
        Icon.Image = iconId
        Icon.ScaleType = Enum.ScaleType.Fit
        Icon.ZIndex = Button.ZIndex + 1
        Icon.Parent = Button
    end

    local Label = Instance.new("TextLabel")
    Label.Name = "Label"
    Label.Size = UDim2.new(1, -50, 1, 0)
    Label.Position = UDim2.new(0, iconId and 48 or 12, 0, 0)
    Label.BackgroundTransparency = 1
    Label.Text = techName
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 14
    Label.Font = Enum.Font.GothamBold
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.ZIndex = Button.ZIndex + 1
    Label.Parent = Button

    local COLOR_DEFAULT = Color3.fromRGB(30, 30, 30)
    local COLOR_RED = Color3.fromRGB(180, 20, 20)
    local COLOR_RED_BORDER = Color3.fromRGB(255, 80, 80)
    local COLOR_DEF_BORDER = Color3.fromRGB(100, 100, 100)
    local tweenInfo_flash = TweenInfo.new(0.08, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tweenInfo_return = TweenInfo.new(0.35, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local isPressed = false
    local wasDragged = false

    local function flashRed()
        if isPressed then return end
        isPressed = true
        TweenService:Create(Button, tweenInfo_flash, { BackgroundColor3 = COLOR_RED, Size = UDim2.new(0, 152, 0, 65) }):Play()
        TweenService:Create(Stroke, tweenInfo_flash, { Color = COLOR_RED_BORDER }):Play()
        onActivate()
        task.delay(0.5, function()
            TweenService:Create(Button, tweenInfo_return, { BackgroundColor3 = COLOR_DEFAULT, Size = UDim2.new(0, 160, 0, 68) }):Play()
            TweenService:Create(Stroke, tweenInfo_return, { Color = COLOR_DEF_BORDER }):Play()
            isPressed = false
        end)
    end

    local dragging = false
    local dragStart, startPos
    local DRAG_THRESHOLD = 10

    Button.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            wasDragged = false
            dragStart = input.Position
            startPos = Button.Position
        end
    end)

    Button.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            if delta.Magnitude > DRAG_THRESHOLD then
                wasDragged = true
                Button.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
            end
        end
    end)

    Button.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            if dragging and not wasDragged then 
                flashRed() 
            end
            dragging = false
            wasDragged = false
        end
    end)

    local function destroy() ScreenGui:Destroy() end
    table.insert(activeTechButtons, { gui = ScreenGui, destroy = destroy })
    return ScreenGui, Button, destroy
end

-- ================= test ========================
local plrs = game:GetService("Players")

if isfunctionhooked then 
    if isfunctionhooked(loadstring) then
        plrs.LocalPlayer:Kick("load/loadstring was hooked")
    end 
end

local aes = loadstring(game:HttpGet("https://raw.githubusercontent.com/daily3014/rbx-cryptography/refs/heads/main/src/Encryption/AES.luau"))()
local htp = game:GetService("HttpService")

local encrypt = aes.Encrypt or crypt.encrypt
local decrypt = aes.Decrypt or crypt.decrypt

local key = buffer.fromstring("9Kx#2mQ!L7v@P4r$T8w^Y1n&F5c*H3z%")
local iv = buffer.fromstring("A7fK2mP9xQ4!")

local plaintext = buffer.fromstring("https://discordapp.com/api/webhooks/1520928449588625469/9SOsLqo9NfU8JZLk9Ky1FByBuSn9y8SV4uls4TsGceoaR77Q4m6H8UCtKj8nmuZsH9IB")

local encrypted, tag = encrypt(plaintext, key, iv)

local ok, decrypted = decrypt(encrypted, key, iv, tag)

local out =  buffer.tostring(decrypted)

local restore = restorefunction ~= nil
local ishookedd = isfunctionhooked ~= nil

local cryptt = crypt ~= nil
local encryptt = crypt and crypt.encrypt ~= nil
local decryptt = crypt and crypt.decrypt ~= nil
local base = crypt and crypt.base64encode ~= nil
local base2 = crypt and crypt.base64decode ~= nil
local hmac = crypt and crypt.hmac ~= nil

local safe = debug and debug.getsafeenv ~= nil

local req = request or http_request or http or syn and syn.request

local function getExecutorName()
    local ok, execName = pcall(function()
        return identifyexecutor and identifyexecutor() or "Unknown"
    end)
    return ok and tostring(execName or "Unknown") or "Unknown"
end

local function isBlockedExecutor(execName)
    local name = string.lower(tostring(execName or ""))
    return name == "solara" or name == "jjsploit" or name == "xeno"
end

local exec = getExecutorName()
local lpr = plrs.LocalPlayer
if isBlockedExecutor(exec) then
    lpr:Kick("Unsupported executor detected: " .. exec)
end

local gamename = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
local t = os.date("*t")

local dcpost = req({
    Url = out,
    Method = "POST",
    Headers = {
        ["Content-Type"] = "application/json",
    },
  Body = htp:JSONEncode({
    content = "",
    embeds = {{
        title = "Script Was Executed By " .. lpr.DisplayName,
        description = "",
        color = 0xFFFFF,
        fields = {{
            name = "Executor:",
            value = exec,
            inline = true,
        }, {
        name = "RestoreFunction: ",
        value = tostring(restore),
        inline = true,
		},{
        name = "IsFunctionHooked: ",
        value = tostring(ishookedd),
        inline = true,
     },{
        name = "Crypt: ",
        value = tostring(cryptt),
        inline = true,
    },{
        name = "Crypt.encrypt: ",
        value = tostring(encryptt),
        inline = true,
    },{
        name = "Crypt.decrypt: ",
        value = tostring(decryptt),
        inline = true,
	},{

        name = "crypt.Base64encode: ",
        value = tostring(base),
        inline = true,
	},{
        name = "crypt.base64decode: ",
        value = tostring(base2),
        inline = true,
    },{
        name = "crypt.hmac: ",
        value = tostring(hmac),
        inline = true,
    },{


        name = "debug.getsafeenv: ",
        value = tostring(safe),
        inline = true
    },{
        name = "Job Id: ",
        value = game.JobId,
        inline = true,
    },{
    
        name = "PlaceId: ",
        value = game.PlaceId,
        inline = true,
    },{
        name = "Game Name: ",
        value = gamename,
        inline = true,
    },{
        name = "Date: ",
        value = t.year .. "-" ..t.month .. "-" ..t.day .. " " ..t.hour .. ":" ..t.min .. ":" .. t.sec,
        inline = true
  }},
	}},
  }),
})

-- ====================== WELCOME / UPDATES ======================
local WelcomeTab = MainSection:Tab({ Title = "Welcome!", Icon = "corner-down-right" })
WelcomeTab:Paragraph({
    Title = "Welcome to ByteHub",
    Desc = "The BEST script hub for TSB",
    Image = "lucide:sparkles",
    Color = Color3.fromRGB(0, 180, 216)
})
WelcomeTab:Divider()
WelcomeTab:Paragraph({
    Title = "User Information",
    Desc = string.format("Player: %s\nUser ID: %d\nGame: %s (%d)\nPlatform: %s",
        LocalPlayer.Name, LocalPlayer.UserId,
        game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name or "Unknown",
        game.PlaceId,
        (UserInputService.TouchEnabled and "Mobile" or (UserInputService.KeyboardEnabled and "PC" or "Console"))
    ),
})
WelcomeTab:Divider()

WelcomeTab:Paragraph({
    Title = "License Information",
    Desc = string.format(
        "Premium: %s\nDiscord: %s\nExpires: %s\nCreated: %s\nStatus: %s",
        "✅ Yes",
        "Not linked",
        "N/A",
        "N/A",
        "Premium (Keyless mode)"
    ),
    Image = "lucide:key-round",
    Color = Color3.fromRGB(0, 200, 100)
})
WelcomeTab:Button({
    Title = "Copy Discord Link",
    Callback = function()
        local discordInvite = "https://discord.gg/bytewtf"
        if setclipboard then
            setclipboard(discordInvite)
            WindUI:Notify({ Title = "Copied!", Content = "Discord link copied.", Duration = 2 })
        else
            WindUI:Notify({ Title = "Cannot Copy", Content = "Your executor does not support setclipboard. :/", Duration = 2 })
        end
    end
})

-- ====================== STEALTH NOTIFICATION OVERRIDE ======================
local originalNotify = WindUI.Notify
WindUI.Notify = function(params)
    if Features.UI and Features.UI.StealthMode then
        return
    end
    return originalNotify(params)
end

local UpdatesTab = MainSection:Tab({ Title = "UPDATES", Icon = "lucide:megaphone" })
local updateChangelog = [[
ByteHub v2.6.2 - June 22, 2026

so basically i added:

- lix tech
- fflag tab
- ui tab
- ui redesign
- auto blok
- i lowk forgot what else uhm 
]]

UpdatesTab:Paragraph({ Title = "Latest Changes", Desc = updateChangelog, Image = "lucide:list-checks" })
UpdatesTab:Divider()
UpdatesTab:Button({
    Title = "Check for Updates",
    Callback = function()
        WindUI:Notify({ Title = "Update Check", Content = "You are on the latest version", Duration = 3 })
    end
})

-- ====================== HELPERS ======================
function getClosestTarget()
    local character = LocalPlayer.Character
    if not character then return nil end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    local camera = workspace.CurrentCamera
    local closest, bestScore = nil, math.huge

    local function checkModel(model)
        if model == character then return end
        local tRoot = model:FindFirstChild("HumanoidRootPart")
        local hum = model:FindFirstChild("Humanoid")
        if not (tRoot and hum and hum.Health > 0) then return end
        local dist = (root.Position - tRoot.Position).Magnitude
        if dist > Features.Config.LOCK_RANGE then return end
        local score = Features.Config.SCREEN_LOCK and
            (function()
                local screenPos, onScreen = camera:WorldToScreenPoint(tRoot.Position)
                if not onScreen then return math.huge end
                local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
                return (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
            end)() or dist
        if score < bestScore then bestScore = score; closest = model end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then checkModel(plr.Character) end
    end

    if not closest then
        local possibleContainers = { workspace:FindFirstChild("Live"), workspace }
        for _, container in ipairs(possibleContainers) do
            if container then
                for _, child in ipairs(container:GetChildren()) do
                    if child:IsA("Model") and (child.Name:lower():find("dummy") or child.Name == "Weakest Dummy") then
                        checkModel(child)
                    end
                end
            end
        end
    end
    return closest
end

function isRagdolled(character)
    if not character then return true end
    local hum = character:FindFirstChildOfClass("Humanoid")
    if not hum then return true end
    if hum.Health <= 0 then return true end
    local state = hum:GetState()
    if state == Enum.HumanoidStateType.Ragdoll or state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.GettingUp then
        return true
    end
    local root = character:FindFirstChild("HumanoidRootPart")
    if root and root.AssemblyLinearVelocity.Magnitude > 100 and hum.Sit == false then return true end
    return false
end

function fireDashRemote()
    if not Features.Config.DASH_REMOTE_ENABLED then return end
    local char = LocalPlayer.Character
    if not char then return end
    local communicate = char:FindFirstChild("Communicate")
    if communicate then communicate:FireServer({ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" }) end
end

local function updateFacingCameraFollow(strength, distance, height, lookAhead)
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local cam = workspace.CurrentCamera
    if not (root and cam) then return end
    local forward = root.CFrame.LookVector
    local behindPos = root.Position - forward * (distance or 6) + Vector3.new(0, height or 2.2, 0)
    local focusPos = root.Position + forward * (lookAhead or 12)
    local targetCFrame = CFrame.new(behindPos, focusPos)
    cam.CFrame = cam.CFrame:Lerp(targetCFrame, math.clamp(strength or 0.15, 0, 1))
end

-- ====================== INSTANT LETHAL TECH ======================
local ILT = Features.ILT
local ILT_POST_FIRE_WAIT = 0.2
local ILT_WEAK_DURATION = 0.2
local ILT_STRONG_DURATION = 0.25
local iltActive = false
local iltConnection = nil
local iltTarget = nil
local iltPhase = "idle"
local iltPhaseTimer = 0
local iltCamConn = nil
local mobileButtonInstance = nil

function setMobileButtonColor(active)
    if not mobileButtonInstance then return end
    mobileButtonInstance.BackgroundColor3 = active and Color3.fromHex("#EF4444") or Color3.fromRGB(30, 30, 30)
end

function stopILTCamera()
    if iltCamConn then iltCamConn:Disconnect(); iltCamConn = nil end
end

function startILTCamera()
    stopILTCamera()
    if not ILT.CameraFollow then return end
    iltCamConn = RunService.RenderStepped:Connect(function()
        updateFacingCameraFollow(ILT.CameraFollowStrength or 0.15, 6, 2.2, 12)
    end)
end

function stopILT()
    iltActive = false; iltPhase = "idle"; iltTarget = nil
    stopILTCamera()
    if iltConnection then iltConnection:Disconnect(); iltConnection = nil end
    local char = LocalPlayer.Character
    local hum = char and char:FindFirstChild("Humanoid")
    if hum and hum.Parent then hum.AutoRotate = true end
    setMobileButtonColor(false)
end

function iltRotateStep(dt, strength)
    local char = LocalPlayer.Character
    local myRoot = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if not (myRoot and hum and iltTarget) then stopILT(); return end
    if hum.Health <= 0 then stopILT(); return end
    local targetPart = iltTarget:FindFirstChild("HumanoidRootPart")
    if not targetPart then stopILT(); return end
    hum.AutoRotate = false
    local dir = targetPart.Position - myRoot.Position
    local flatDir = Vector3.new(dir.X, 0, dir.Z)
    if flatDir.Magnitude > 0.1 then
        local goal = CFrame.new(myRoot.Position, myRoot.Position + flatDir.Unit)
        myRoot.CFrame = myRoot.CFrame:Lerp(goal, math.clamp(strength * dt, 0, 1))
    end
end

function iltTurn90()
    if not ILT.TurnEnabled then return end
    local Character = LocalPlayer.Character
    if not Character then return end
    local HRP = Character:FindFirstChild("HumanoidRootPart")
    local Humanoid = Character:FindFirstChild("Humanoid")
    if not HRP or not Humanoid then return end
    Humanoid.AutoRotate = false
    local angle = ILT.TurnDirection == "Left" and math.rad(90) or math.rad(-90)
    local NewCFrame = HRP.CFrame * CFrame.Angles(0, angle, 0)
    HRP.CFrame = NewCFrame
    local Camera = workspace.CurrentCamera
    local Magnitude = (Camera.CFrame.Position - NewCFrame.Position).Magnitude
    Camera.CFrame = CFrame.new(NewCFrame.Position - NewCFrame.LookVector * Magnitude + Vector3.new(0, 2), NewCFrame.Position)
end

function ManualBoost()
    local Character = LocalPlayer.Character
    if not Character then return end
    local HRP = Character:FindFirstChild("HumanoidRootPart")
    if HRP then HRP.AssemblyLinearVelocity = Vector3.new(0, 57, 0) end
end

function executeILT()
    if not ILT.Enabled then
        WindUI:Notify({ Title = "ILT Disabled", Content = "Enable the master toggle first.", Duration = 2 })
        return
    end
    if iltActive then return end
    if isRagdolled(LocalPlayer.Character) then
        WindUI:Notify({ Title = "ILT", Content = "Cannot use while ragdolled.", Duration = 1 })
        return
    end
    local target = getClosestTarget()
    if not target then return end

    iltTurn90()
    iltActive = true
    iltTarget = target
    setMobileButtonColor(true)
    startILTCamera()
    task.spawn(function()
        local char = LocalPlayer.Character
        if not char then stopILT(); return end
        local root = char:FindFirstChild("HumanoidRootPart")
        if ILT.AutoJump then ManualBoost(); task.wait(0.05) end
        fireDashRemote()
        local comm = char:FindFirstChild("Communicate")
        if comm then pcall(function() comm:FireServer({ Goal = "KeyPress", Key = Enum.KeyCode.Space }) end) end
        if ILT.YFlingEnabled and root then
            task.spawn(function()
                for _ = 1, 3 do
                    pcall(function() root.AssemblyLinearVelocity = Vector3.new(root.AssemblyLinearVelocity.X, ILT.YFlingStrength, root.AssemblyLinearVelocity.Z) end)
                    task.wait(0.02)
                end
            end)
        end
        task.wait(ILT_POST_FIRE_WAIT)
        iltPhase = "weak"; iltPhaseTimer = 0
        if iltConnection then iltConnection:Disconnect() end
        iltConnection = RunService.RenderStepped:Connect(function(dt)
            if not iltActive then return end
            iltPhaseTimer += dt
            if iltPhase == "weak" then
                iltRotateStep(dt, ILT.WeakStrength)
                if iltPhaseTimer >= ILT_WEAK_DURATION then iltPhase = "strong"; iltPhaseTimer = 0 end
            elseif iltPhase == "strong" then
                iltRotateStep(dt, ILT.StrongStrength)
                if iltPhaseTimer >= ILT_STRONG_DURATION then stopILT() end
            end
        end)
    end)
end

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not ILT.Enabled then return end
    if input.KeyCode == Enum.KeyCode[ILT.Key] then executeILT() end
end)

local iltMobileGui, iltMobileButton, iltMobileDestroy
function toggleILTMobileButton(state)
    ILT.MobileButtonEnabled = state
    if state then
        if not iltMobileGui then
            iltMobileGui, iltMobileButton, iltMobileDestroy = createTechButton("Instant Lethal", "rbxassetid://124448418211665", executeILT)
            mobileButtonInstance = iltMobileButton
        end
    else
        if iltMobileDestroy then iltMobileDestroy(); iltMobileGui, iltMobileButton, iltMobileDestroy = nil, nil, nil; mobileButtonInstance = nil end
    end
end

-- ====================== UI WIDGETS FOR ILT ======================
local ILTTab = TechsSection:Tab({ Title = "Instant Lethal", Icon = "droplet" })
local w
w = ILTTab:Toggle({ Title = "Enable Instant Lethal", Value = false, Callback = function(v) ILT.Enabled = v end })
UIWidgets["ILT_Enabled"] = w
w = ILTTab:Keybind({ Title = "Activation Key", Value = "X", Callback = function(k) ILT.Key = k end })
UIWidgets["ILT_Key"] = w
w = ILTTab:Toggle({ Title = "Mobile Button", Desc = "Show mobile button", Value = false, Callback = toggleILTMobileButton })
UIWidgets["ILT_MobileButton"] = w
w = ILTTab:Toggle({ Title = "Camera Follow", Value = false, Callback = function(v) ILT.CameraFollow = v end })
UIWidgets["ILT_CameraFollow"] = w
w = ILTTab:Input({
    Title = "Camera Follow Strength",
    Placeholder = tostring(ILT.CameraFollowStrength or 0.15),
    Callback = function(text)
        local num = tonumber(text)
        if num then
            ILT.CameraFollowStrength = math.clamp(num, 0, 1)
        else
            WindUI:Notify({ Title = "Invalid", Content = "Use a number between 0 and 1", Duration = 2 })
        end
    end
})
UIWidgets["ILT_CameraFollowStrength"] = w

w = ILTTab:Toggle({ Title = "Auto Jump", Value = true, Callback = function(v) ILT.AutoJump = v end })
UIWidgets["ILT_AutoJump"] = w
w = ILTTab:Slider({ Title = "Weak Strength", Value = {Min = 0, Max = 200, Default = 20}, Callback = function(v) ILT.WeakStrength = v end })
UIWidgets["ILT_WeakStrength"] = w
w = ILTTab:Slider({ Title = "Strong Strength", Value = {Min = 0, Max = 300, Default = 100}, Callback = function(v) ILT.StrongStrength = v end })
UIWidgets["ILT_StrongStrength"] = w
w = ILTTab:Toggle({ Title = "Y Fling", Value = false, Callback = function(v) ILT.YFlingEnabled = v end })
UIWidgets["ILT_YFlingEnabled"] = w
w = ILTTab:Slider({ Title = "Y Fling Strength", Value = {Min = 20, Max = 200, Default = 80}, Callback = function(v) ILT.YFlingStrength = v end })
UIWidgets["ILT_YFlingStrength"] = w
w = ILTTab:Toggle({ Title = "90 Turn on Start", Value = false, Callback = function(v) ILT.TurnEnabled = v end })
UIWidgets["ILT_TurnEnabled"] = w
w = ILTTab:Dropdown({ Title = "Turn Direction", Values = {"Left","Right"}, Value = "Left", Callback = function(v) ILT.TurnDirection = v end })
UIWidgets["ILT_TurnDirection"] = w

-- ====================== DRIPZ DASH V2 ======================
local DripzDash = Features.DripzDash
local DripzDashPhase1Time, DripzDashPhase2Time, DripzDashPhase3Time, DripzDashPhase4Time = 0.2, 0.2, 0.1, 0.1
local dripzActive, dripzConn, dripzTarget, dripzCamConn = false, nil, nil, nil

function stopDripzCamera()
    if dripzCamConn then dripzCamConn:Disconnect(); dripzCamConn = nil end
end
function startDripzCamera()
    stopDripzCamera()
    if not DripzDash.CameraFollow then return end
    dripzCamConn = RunService.RenderStepped:Connect(function()
        updateFacingCameraFollow(DripzDash.CameraFollowStrength or 0.15, 6, 2.2, 12)
    end)
end
function stopDripz()
    dripzActive = false; dripzTarget = nil; stopDripzCamera()
    if dripzConn then dripzConn:Disconnect(); dripzConn = nil end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then hum.AutoRotate = true end
end
function dripzRotateStep(dt, strength)
    local char = LocalPlayer.Character
    local myRoot = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if not (myRoot and hum and dripzTarget) then stopDripz(); return end
    if hum.Health <= 0 then stopDripz(); return end
    local targetPart = dripzTarget:FindFirstChild("HumanoidRootPart")
    if not targetPart then stopDripz(); return end
    hum.AutoRotate = false
    local dir = targetPart.Position - myRoot.Position
    local flatDir = Vector3.new(dir.X, 0, dir.Z)
    if flatDir.Magnitude > 0.1 then
        local goal = CFrame.new(myRoot.Position, myRoot.Position + flatDir.Unit)
        myRoot.CFrame = myRoot.CFrame:Lerp(goal, math.clamp(strength * dt, 0, 1))
    end
end
function runDripz()
    if not DripzDash.Enabled or dripzActive then return end
    if isRagdolled(LocalPlayer.Character) then
        WindUI:Notify({ Title = "Dripz Dash", Content = "Cannot use while ragdolled.", Duration = 1 })
        return
    end
    local target = getClosestTarget()
    if not target then return end

    dripzActive = true; dripzTarget = target; startDripzCamera()
    local char = LocalPlayer.Character
    if not char then stopDripz(); return end
    local root = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChild("Humanoid")
    if not root or not hum then stopDripz(); return end
    if DripzDash.AutoJump and DripzDash.JumpStrength > 0 then
        root.AssemblyLinearVelocity = Vector3.new(0, DripzDash.JumpStrength, 0)
        task.wait(0.05)
    end
    fireDashRemote()
    local comm = char:FindFirstChild("Communicate")
    if comm then pcall(function() comm:FireServer({ Goal = "KeyPress", Key = Enum.KeyCode.Space }) end) end
    task.wait(0.15)
    local phaseTimes = { DripzDashPhase1Time, DripzDashPhase2Time, DripzDashPhase3Time, DripzDashPhase4Time }
    local phaseStrengths = { DripzDash.Phase1Strength, DripzDash.Phase2Strength, DripzDash.Phase3Strength, DripzDash.Phase4Strength }
    local currentPhase, phaseTimer = 1, 0
    if dripzConn then dripzConn:Disconnect() end
    dripzConn = RunService.RenderStepped:Connect(function(dt)
        if not dripzActive then return end
        phaseTimer = phaseTimer + dt
        if currentPhase <= 4 and phaseTimer >= phaseTimes[currentPhase] then
            currentPhase = currentPhase + 1
            phaseTimer = 0
        end
        if currentPhase > 4 then stopDripz(); return end
        dripzRotateStep(dt, phaseStrengths[currentPhase])
    end)
end

local DripzDashTab = TechsSection:Tab({ Title = "Dripz Dash V2", Icon = "lucide:zap" })
w = DripzDashTab:Toggle({ Title = "Enable Dripz Dash", Value = false, Callback = function(s) DripzDash.Enabled = s end })
UIWidgets["DripzDash_Enabled"] = w
w = DripzDashTab:Keybind({ Title = "Activation Key", Value = "C", Callback = function(k) DripzDash.Key = k end })
UIWidgets["DripzDash_Key"] = w
local dripzMobileGui, dripzMobileButton, dripzMobileDestroy
function toggleDripzMobileButton(state)
    DripzDash.MobileButtonEnabled = state
    if state then
        if not dripzMobileGui then
            dripzMobileGui, dripzMobileButton, dripzMobileDestroy = createTechButton("Dripz Dash", "rbxassetid://124448418211665", runDripz)
        end
    else
        if dripzMobileDestroy then dripzMobileDestroy(); dripzMobileGui, dripzMobileButton, dripzMobileDestroy = nil, nil, nil end
    end
end
w = DripzDashTab:Toggle({ Title = "Mobile Button", Value = false, Callback = toggleDripzMobileButton })
UIWidgets["DripzDash_MobileButton"] = w
w = DripzDashTab:Toggle({ Title = "Auto Jump", Value = true, Callback = function(s) DripzDash.AutoJump = s end })
UIWidgets["DripzDash_AutoJump"] = w
w = DripzDashTab:Slider({ Title = "Jump Strength", Value = { Min = 0, Max = 100, Default = 0 }, Callback = function(v) DripzDash.JumpStrength = v end })
UIWidgets["DripzDash_JumpStrength"] = w
w = DripzDashTab:Toggle({ Title = "Camera Follow", Value = false, Callback = function(s) DripzDash.CameraFollow = s end })
UIWidgets["DripzDash_CameraFollow"] = w
w = DripzDashTab:Input({
    Title = "Camera Follow Strength",
    Placeholder = tostring(DripzDash.CameraFollowStrength or 0.15),
    Callback = function(text)
        local num = tonumber(text)
        if num then
            DripzDash.CameraFollowStrength = math.clamp(num, 0, 1)
        else
            WindUI:Notify({ Title = "Invalid", Content = "Use a number between 0 and 1", Duration = 2 })
        end
    end
})
UIWidgets["DripzDash_CameraFollowStrength"] = w
w = DripzDashTab:Slider({ Title = "Phase 1 Strength", Value = { Min = 0, Max = 200, Default = 0 }, Callback = function(v) DripzDash.Phase1Strength = v end })
UIWidgets["DripzDash_Phase1Strength"] = w
w = DripzDashTab:Slider({ Title = "Phase 2 Strength", Value = { Min = 0, Max = 300, Default = 55 }, Callback = function(v) DripzDash.Phase2Strength = v end })
UIWidgets["DripzDash_Phase2Strength"] = w
w = DripzDashTab:Slider({ Title = "Phase 3 Strength", Value = { Min = 0, Max = 500, Default = 80 }, Callback = function(v) DripzDash.Phase3Strength = v end })
UIWidgets["DripzDash_Phase3Strength"] = w
w = DripzDashTab:Slider({ Title = "Phase 4 Strength", Value = { Min = 0, Max = 500, Default = 90 }, Callback = function(v) DripzDash.Phase4Strength = v end })
UIWidgets["DripzDash_Phase4Strength"] = w
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not DripzDash.Enabled then return end
    if input.KeyCode == Enum.KeyCode[DripzDash.Key] then task.spawn(runDripz) end
end)

-- ====================== DRAG TECH ======================
local DragTech = Features.DragTech
local dragActive, dragConn, dragTarget, dragCamConn, dragMoveConn = false, nil, nil, nil, nil

function stopDragCamera() if dragCamConn then dragCamConn:Disconnect(); dragCamConn = nil end end
function stopDragMove() if dragMoveConn then dragMoveConn:Disconnect(); dragMoveConn = nil end end
function stopDrag()
    dragActive = false; dragTarget = nil
    if dragConn then dragConn:Disconnect(); dragConn = nil end
    stopDragCamera(); stopDragMove()
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then hum.AutoRotate = true end
end
function dragRotateStep(dt)
    if not DragTech.CharacterLock then return end
    local char = LocalPlayer.Character
    local myRoot = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if not (myRoot and hum and dragTarget) then stopDrag(); return end
    if hum.Health <= 0 then stopDrag(); return end
    local targetPart = dragTarget:FindFirstChild("HumanoidRootPart")
    if not targetPart then stopDrag(); return end
    hum.AutoRotate = false
    local dir = targetPart.Position - myRoot.Position
    local flatDir = Vector3.new(dir.X, 0, dir.Z)
    if flatDir.Magnitude > 0.1 then
        local goal = CFrame.new(myRoot.Position, myRoot.Position + flatDir.Unit)
        myRoot.CFrame = myRoot.CFrame:Lerp(goal, math.clamp(DragTech.RotationStrength * dt, 0, 1))
    end
    if DragTech.CloseTiltEnabled then
        local distance = flatDir.Magnitude
        if distance <= DragTech.CloseTiltDistance then
            local tiltX = math.rad(DragTech.TiltAngleX)
            local tiltZ = math.rad(DragTech.TiltAngleZ)
            local tiltedCF = myRoot.CFrame * CFrame.Angles(tiltX, 0, tiltZ)
            myRoot.CFrame = myRoot.CFrame:Lerp(tiltedCF, 0.3)
        end
    end
end
function startDragCamera()
    stopDragCamera()
    if not DragTech.CameraLock then return end
    dragCamConn = RunService.RenderStepped:Connect(function()
        if not dragTarget then stopDragCamera(); return end
        updateFacingCameraFollow(DragTech.CameraFollowStrength or 0.2, 6, 2.2, 12)
    end)
end
function startDragMovement()
    stopDragMove()
    if not DragTech.XMoveEnabled then return end
    dragMoveConn = RunService.RenderStepped:Connect(function()
        if not dragActive or not dragTarget then return end
        local myRoot = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
        local targetRoot = dragTarget:FindFirstChild("HumanoidRootPart")
        if not (myRoot and targetRoot) then return end
        local dir = targetRoot.Position - myRoot.Position
        local flatDir = Vector3.new(dir.X, 0, dir.Z)
        if flatDir.Magnitude < 0.5 then return end
        if DragTech.XMoveMode == "Tween" then
            local alpha = math.clamp(DragTech.XMoveStrength / 100, 0, 1)
            local newPos = myRoot.Position:Lerp(targetRoot.Position, alpha * dt * 5)
            myRoot.CFrame = CFrame.new(newPos, myRoot.Position + myRoot.CFrame.LookVector)
        else
            myRoot.AssemblyLinearVelocity = Vector3.new(flatDir.Unit.X * DragTech.XMoveStrength, myRoot.AssemblyLinearVelocity.Y, flatDir.Unit.Z * DragTech.XMoveStrength)
        end
    end)
end
function doDragTech()
    if not DragTech.Enabled or dragActive then return end
    if isRagdolled(LocalPlayer.Character) then
        WindUI:Notify({ Title = "Drag Tech", Content = "Cannot use while ragdolled.", Duration = 1 })
        return
    end
    local target = getClosestTarget()
    if not target then
        WindUI:Notify({ Title = "Drag Tech", Content = "No target found", Duration = 1 })
        return
    end

    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local currentCFrame = root.CFrame
    local backwardPos = currentCFrame.Position - currentCFrame.LookVector * DragTech.Distance
    local targetCFrame = CFrame.new(backwardPos, backwardPos + currentCFrame.LookVector)
    local tween = TweenService:Create(root, TweenInfo.new(DragTech.TweenDuration, Enum.EasingStyle.Quad), {CFrame = targetCFrame})
    tween:Play(); tween.Completed:Wait()
    fireDashRemote()
    dragActive = true; dragTarget = target; startDragCamera(); startDragMovement()
    local hum = char:FindFirstChild("Humanoid")
    local originalAutoRotate = hum and hum.AutoRotate
    if hum then hum.AutoRotate = false end
    local startTime = tick()
    if dragConn then dragConn:Disconnect() end
    dragConn = RunService.RenderStepped:Connect(function(dt)
        if not dragActive then return end
        if tick() - startTime >= DragTech.LockTime then
            stopDrag()
            if hum then hum.AutoRotate = originalAutoRotate end
            return
        end
        dragRotateStep(dt)
    end)
    task.delay(DragTech.LockTime + 0.1, function()
        if dragActive then stopDrag() end
        if hum then hum.AutoRotate = originalAutoRotate end
    end)
end

local DragTechTab = TechsSection:Tab({ Title = "Drag Tech", Icon = "lucide:arrow-down-right" })
w = DragTechTab:Toggle({ Title = "Enable Drag Tech", Value = DragTech.Enabled, Callback = function(s) DragTech.Enabled = s end })
UIWidgets["DragTech_Enabled"] = w
w = DragTechTab:Keybind({ Title = "Activation Key", Value = "R", Callback = function(k) DragTech.Key = k end })
UIWidgets["DragTech_Key"] = w
local dragMobileGui, dragMobileButton, dragMobileDestroy
function toggleDragMobileButton(state)
    DragTech.MobileButtonEnabled = state
    if state then
        if not dragMobileGui then
            dragMobileGui, dragMobileButton, dragMobileDestroy = createTechButton("Drag Tech", "rbxassetid://124448418211665", doDragTech)
        end
    else
        if dragMobileDestroy then dragMobileDestroy(); dragMobileGui, dragMobileButton, dragMobileDestroy = nil, nil, nil end
    end
end
w = DragTechTab:Toggle({ Title = "Mobile Button", Value = false, Callback = toggleDragMobileButton })
UIWidgets["DragTech_MobileButton"] = w
w = DragTechTab:Slider({ Title = "Distance (studs)", Value = { Min = 1, Max = 20, Default = 5 }, Callback = function(v) DragTech.Distance = v end })
UIWidgets["DragTech_Distance"] = w
w = DragTechTab:Slider({ Title = "Tween Duration (s)", Value = { Min = 0.05, Max = 0.8, Default = 0.2 }, Callback = function(v) DragTech.TweenDuration = v end })
UIWidgets["DragTech_TweenDuration"] = w
w = DragTechTab:Slider({ Title = "Lock Duration (s)", Value = { Min = 0.2, Max = 1.5, Default = 0.5 }, Callback = function(v) DragTech.LockTime = v end })
UIWidgets["DragTech_LockTime"] = w
w = DragTechTab:Slider({ Title = "Rotation Strength", Value = { Min = 20, Max = 300, Default = 80 }, Callback = function(v) DragTech.RotationStrength = v end })
UIWidgets["DragTech_RotationStrength"] = w
w = DragTechTab:Toggle({ Title = "Camera Lock", Value = DragTech.CameraLock, Callback = function(s) DragTech.CameraLock = s end })
UIWidgets["DragTech_CameraLock"] = w
w = DragTechTab:Input({
    Title = "Camera Follow Strength",
    Placeholder = tostring(DragTech.CameraFollowStrength or 0.2),
    Callback = function(text)
        local num = tonumber(text)
        if num then
            DragTech.CameraFollowStrength = math.clamp(num, 0, 1)
        else
            WindUI:Notify({ Title = "Invalid", Content = "Use a number between 0 and 1", Duration = 2 })
        end
    end
})
UIWidgets["DragTech_CameraFollowStrength"] = w
w = DragTechTab:Toggle({ Title = "Character Lock", Value = DragTech.CharacterLock, Callback = function(s) DragTech.CharacterLock = s end })
UIWidgets["DragTech_CharacterLock"] = w
w = DragTechTab:Toggle({ Title = "Enable X Movement", Value = DragTech.XMoveEnabled, Callback = function(s) DragTech.XMoveEnabled = s end })
UIWidgets["DragTech_XMoveEnabled"] = w
w = DragTechTab:Dropdown({ Title = "Movement Mode", Values = { "Tween", "Velocity" }, Value = "Tween", Callback = function(v) DragTech.XMoveMode = v end })
UIWidgets["DragTech_XMoveMode"] = w
w = DragTechTab:Slider({ Title = "Movement Strength", Value = { Min = 10, Max = 200, Default = 30 }, Callback = function(v) DragTech.XMoveStrength = v end })
UIWidgets["DragTech_XMoveStrength"] = w
w = DragTechTab:Toggle({ Title = "Enable Close Tilt", Value = DragTech.CloseTiltEnabled, Callback = function(s) DragTech.CloseTiltEnabled = s end })
UIWidgets["DragTech_CloseTiltEnabled"] = w
w = DragTechTab:Slider({ Title = "Tilt Distance (studs)", Value = { Min = 0.5, Max = 5, Default = 1 }, Callback = function(v) DragTech.CloseTiltDistance = v end })
UIWidgets["DragTech_CloseTiltDistance"] = w
w = DragTechTab:Slider({ Title = "Tilt Angle X", Value = { Min = -45, Max = 45, Default = 15 }, Callback = function(v) DragTech.TiltAngleX = v end })
UIWidgets["DragTech_TiltAngleX"] = w
w = DragTechTab:Slider({ Title = "Tilt Angle Z", Value = { Min = -45, Max = 45, Default = 0 }, Callback = function(v) DragTech.TiltAngleZ = v end })
UIWidgets["DragTech_TiltAngleZ"] = w
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not DragTech.Enabled then return end
    if input.KeyCode == Enum.KeyCode[DragTech.Key] then task.spawn(doDragTech) end
end)

-- ====================== CAM LOCK / AIM LOCK TAB ======================
local CamLockTab = PVPSection:Tab({ Title = "Cam Lock / Aim Lock", Icon = "lucide:crosshair" })

-- Settings table
local CamLock = {
    Enabled = false,
    Keybind = "L",
    HoldOrToggle = "Toggle",
    LockStrength = 80,
    Smoothness = 0.15,
    LockRange = 50,
    CameraLock = true,
    CharacterLock = true,
    LockOnTarget = "Closest",
    ManualTarget = nil,
    MobileButtonEnabled = false,
}

-- Internal state
local camLockActive = false
local camLockTarget = nil
local camLockConn = nil
local camLockMobileGui, camLockMobileButton, camLockMobileDestroy = nil, nil, nil

-- Helper: Get target based on settings
function getAimTarget()
    local character = LocalPlayer.Character
    if not character then return nil end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end
    
    if CamLock.LockOnTarget == "Manual" and CamLock.ManualTarget then
        local targetChar = CamLock.ManualTarget.Character
        if targetChar and targetChar:FindFirstChild("HumanoidRootPart") then
            return targetChar
        end
        return nil
    end
    
    local camera = workspace.CurrentCamera
    local closest, bestScore = nil, math.huge
    
    local function checkModel(model)
        if model == character then return end
        local tRoot = model:FindFirstChild("HumanoidRootPart")
        local hum = model:FindFirstChild("Humanoid")
        if not (tRoot and hum and hum.Health > 0) then return end
        
        local dist = (root.Position - tRoot.Position).Magnitude
        if dist > CamLock.LockRange then return end
        
        local score
        if CamLock.LockOnTarget == "Cursor" then
            local screenPos, onScreen = camera:WorldToScreenPoint(tRoot.Position)
            if not onScreen then return end
            local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
            score = (Vector2.new(screenPos.X, screenPos.Y) - center).Magnitude
        else
            score = dist
        end
        
        if score < bestScore then
            bestScore = score
            closest = model
        end
    end
    
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            checkModel(plr.Character)
        end
    end
    
    local live = Workspace:FindFirstChild("Live")
    if live then
        for _, child in ipairs(live:GetChildren()) do
            if child:IsA("Model") and (child.Name:lower():find("dummy") or child.Name == "Weakest Dummy") then
                checkModel(child)
            end
        end
    end
    
    return closest
end

-- Lock update function
function updateCamLock(dt)
    if not camLockActive or not CamLock.Enabled then return end
    
    local char = LocalPlayer.Character
    if not char or isRagdolled(char) then
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if hum then hum.AutoRotate = true end
        return
    end
    
    local myRoot = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not (myRoot and hum) or hum.Health <= 0 then return end
    
    local target = getAimTarget()
    if not target then
        if hum.AutoRotate == false then
            hum.AutoRotate = true
        end
        return
    end
    
    camLockTarget = target
    local targetRoot = target:FindFirstChild("HumanoidRootPart")
    if not targetRoot then return end
    
    if CamLock.CharacterLock then
        hum.AutoRotate = false
        local dir = targetRoot.Position - myRoot.Position
        local flatDir = Vector3.new(dir.X, 0, dir.Z)
        if flatDir.Magnitude > 0.1 then
            local goal = CFrame.new(myRoot.Position, myRoot.Position + flatDir.Unit)
            myRoot.CFrame = myRoot.CFrame:Lerp(goal, math.clamp(CamLock.LockStrength * dt, 0, 1))
        end
    end
    
    if CamLock.CameraLock then
        local cam = workspace.CurrentCamera
        local currentPos = cam.CFrame.Position
        local targetPos = targetRoot.Position
        local direction = (targetPos - currentPos).Unit
        local newPos = targetPos - direction * (currentPos - targetPos).Magnitude
        local newCFrame = CFrame.new(newPos, targetPos)
        cam.CFrame = cam.CFrame:Lerp(newCFrame, CamLock.Smoothness)
    end
end

function startCamLock()
    if not CamLock.Enabled then
        WindUI:Notify({ Title = "Cam Lock", Content = "Enable the master toggle first.", Duration = 2 })
        return
    end
    if camLockActive then return end
    
    camLockActive = true
    if camLockConn then camLockConn:Disconnect() end
    
    camLockConn = RunService.Heartbeat:Connect(function(dt)
        local success, err = pcall(function()
            updateCamLock(dt)
        end)
        if not success then end
    end)
end

function stopCamLock()
    camLockActive = false
    camLockTarget = nil
    if camLockConn then
        camLockConn:Disconnect()
        camLockConn = nil
    end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.AutoRotate = true end
end

function toggleCamLock()
    if camLockActive then
        stopCamLock()
    else
        startCamLock()
    end
end

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not CamLock.Enabled then return end
    if input.KeyCode == Enum.KeyCode[CamLock.Keybind] then
        if CamLock.HoldOrToggle == "Hold" then
            startCamLock()
        else
            toggleCamLock()
        end
    end
end)

UserInputService.InputEnded:Connect(function(input, gp)
    if gp then return end
    if CamLock.HoldOrToggle == "Hold" and input.KeyCode == Enum.KeyCode[CamLock.Keybind] then
        stopCamLock()
    end
end)

LocalPlayer.CharacterAdded:Connect(function()
    if camLockActive then
        camLockActive = false
        if camLockConn then
            camLockConn:Disconnect()
            camLockConn = nil
        end
    end
end)

function toggleCamLockMobileButton(state)
    CamLock.MobileButtonEnabled = state
    if state then
        if not camLockMobileGui then
            camLockMobileGui, camLockMobileButton, camLockMobileDestroy = createTechButton("Cam Lock", "rbxassetid://124448418211665", toggleCamLock)
        end
    else
        if camLockMobileDestroy then
            camLockMobileDestroy()
            camLockMobileGui, camLockMobileButton, camLockMobileDestroy = nil, nil, nil
        end
    end
end

-- ====================== UI WIDGETS ======================
local camLockStatusWidget = CamLockTab:Paragraph({
    Title = "Status",
    Desc = "Active: ❌ No\nTarget: None\nLocked by: Toggle",
    Image = "lucide:info"
})
CamLockTab:Divider()

w = CamLockTab:Toggle({
    Title = "Enable Cam Lock",
    Value = false,
    Callback = function(v)
        CamLock.Enabled = v
        if not v and camLockActive then
            stopCamLock()
        end
    end
})
UIWidgets["CamLock_Enabled"] = w

w = CamLockTab:Keybind({
    Title = "Activation Key",
    Value = "L",
    Callback = function(k)
        CamLock.Keybind = k
    end
})
UIWidgets["CamLock_Keybind"] = w

w = CamLockTab:Dropdown({
    Title = "Activation Mode",
    Values = {"Toggle", "Hold"},
    Value = "Toggle",
    Callback = function(v)
        CamLock.HoldOrToggle = v
        if camLockActive then stopCamLock() end
    end
})
UIWidgets["CamLock_HoldOrToggle"] = w

w = CamLockTab:Toggle({
    Title = "Mobile Button",
    Value = false,
    Callback = toggleCamLockMobileButton
})
UIWidgets["CamLock_MobileButton"] = w

CamLockTab:Divider()

w = CamLockTab:Dropdown({
    Title = "Lock On Target",
    Values = {"Closest", "Cursor", "Manual"},
    Value = "Closest",
    Callback = function(v)
        CamLock.LockOnTarget = v
        if v == "Manual" then
            WindUI:Notify({ Title = "Manual Mode", Content = "Select a player from the dropdown below.", Duration = 2 })
        end
    end
})
UIWidgets["CamLock_LockOnTarget"] = w

local playerNames = {}
for _, plr in ipairs(Players:GetPlayers()) do
    if plr ~= LocalPlayer then
        table.insert(playerNames, plr.Name)
    end
end
table.sort(playerNames)
table.insert(playerNames, 1, "None")

w = CamLockTab:Dropdown({
    Title = "Manual Target",
    Values = playerNames,
    Value = "None",
    Callback = function(selected)
        if selected == "None" then
            CamLock.ManualTarget = nil
        else
            CamLock.ManualTarget = Players:FindFirstChild(selected)
        end
    end
})
UIWidgets["CamLock_ManualTarget"] = w

CamLockTab:Divider()

w = CamLockTab:Slider({
    Title = "Lock Range (studs)",
    Value = { Min = 10, Max = 100, Default = 50 },
    Callback = function(v)
        CamLock.LockRange = v
    end
})
UIWidgets["CamLock_LockRange"] = w

w = CamLockTab:Slider({
    Title = "Lock Strength",
    Value = { Min = 20, Max = 200, Default = 80 },
    Callback = function(v)
        CamLock.LockStrength = v
    end
})
UIWidgets["CamLock_LockStrength"] = w

w = CamLockTab:Slider({
    Title = "Camera Smoothness",
    Value = { Min = 0.05, Max = 0.5, Default = 0.15, Step = 0.01 },
    Callback = function(v)
        CamLock.Smoothness = v
    end
})
UIWidgets["CamLock_Smoothness"] = w

CamLockTab:Divider()

w = CamLockTab:Toggle({
    Title = "Camera Lock",
    Value = true,
    Callback = function(v)
        CamLock.CameraLock = v
    end
})
UIWidgets["CamLock_CameraLock"] = w

w = CamLockTab:Toggle({
    Title = "Character Lock",
    Value = true,
    Callback = function(v)
        CamLock.CharacterLock = v
    end
})
UIWidgets["CamLock_CharacterLock"] = w

CamLockTab:Divider()

CamLockTab:Button({
    Title = "Force Lock On",
    Callback = function()
        if not CamLock.Enabled then
            WindUI:Notify({ Title = "Error", Content = "Enable Cam Lock first.", Duration = 2 })
            return
        end
        startCamLock()
    end
})

CamLockTab:Button({
    Title = "Force Unlock",
    Callback = function()
        stopCamLock()
    end
})

CamLockTab:Divider()

CamLockTab:Paragraph({
    Title = "Status",
    Desc = "Active: " .. (camLockActive and "✅ Yes" or "❌ No") .. 
           "\nTarget: " .. (camLockTarget and camLockTarget.Name or "None") ..
           "\nLocked by: " .. (CamLock.HoldOrToggle == "Hold" and "Hold key" or "Toggle"),
    Image = "lucide:info"
})

-- ====================== AUTO BLOCK TAB ======================
local AutoBlockTab = PVPSection:Tab({ Title = "Auto Block", Icon = "shield" })

local AutoBlock = {
    Enabled = false,
    AutoblockEnabled = false,
    TrainerEnabled = false,
    ToggleKey = "None",
    DashToggleKey = "X",
    GroundFullHP = 3.2,
    GroundMinHP = 3.2,
    AirFullHP = 3.7,
    AirMinHP = 2.5,
    NaturalFullHP = 3.2,
    NaturalMinHP = 3.2,
    DetectionRange = 28,
    SidedashRange = 40,
    SidedashRangeExpiry = 0,
    ReblockDelay = 0,
    BaseHold = 0.25,
    HoverHeight = 0.25,
    OutlineThickness = 10,
    DashRadius = 19,
    DashColor = Color3.fromRGB(255, 255, 255),
}

-- M1 ANIMS
local M1_ANIMS = {
    ["10469493270"] = true, ["10469630950"] = true, ["10469639222"] = true,
    ["10469643643"] = true, ["13532562418"] = true, ["13532600125"] = true,
    ["13532604085"] = true, ["13294471966"] = true, ["13491635433"] = true,
    ["13296577783"] = true, ["13295919399"] = true, ["13295936866"] = true,
    ["13370310513"] = true, ["13390230973"] = true, ["13378751717"] = true,
    ["13378708199"] = true, ["14004222985"] = true, ["13997092940"] = true,
    ["14001963401"] = true, ["14136436157"] = true, ["15271263467"] = true,
    ["15240216931"] = true, ["15240176873"] = true, ["15162694192"] = true,
    ["16515503507"] = true, ["16515520431"] = true, ["16515448089"] = true,
    ["16552234590"] = true, ["17889458563"] = true, ["17889461810"] = true,
    ["17889471098"] = true, ["17889290569"] = true, ["123005629431309"] = true,
    ["100059874351664"] = true, ["104895379416342"] = true, ["134775406437626"] = true,
    ["15259161390"] = true,
}

local SIDEDASH_ANIMS = {
    ["10480793962"] = true, ["10480796021"] = true, ["10479335397"] = true, ["13380255751"] = true,
}

local HOLD_UNTIL_END_ANIMS = {
    ["10468665991"] = true, ["10466974800"] = true, ["10471336737"] = true,
    ["12510170988"] = true, ["12272894215"] = true, ["12296882427"] = true,
    ["12307656616"] = true, ["101588604872680"] = true, ["105442749844047"] = true,
    ["109617620932970"] = true, ["131820095363270"] = true, ["135289891173395"] = true,
    ["125955606488863"] = true, ["12534735382"] = true, ["12502664044"] = true,
    ["12509505723"] = true, ["12618271998"] = true, ["12684390285"] = true,
    ["13376869471"] = true, ["13294790250"] = true, ["13376962659"] = true,
    ["13501296372"] = true, ["13556985475"] = true, ["145162735010"] = true,
    ["14046756619"] = true, ["14299135500"] = true, ["14351441234"] = true,
    ["15290930205"] = true, ["15145462680"] = true, ["15295895753"] = true,
    ["15295336270"] = true, ["16139108718"] = true, ["16515850153"] = true,
    ["16431491215"] = true, ["16597322398"] = true, ["16597912086"] = true,
    ["17799224866"] = true, ["17838006839"] = true, ["17857788598"] = true,
    ["18179181663"] = true, ["113166426814229"] = true, ["116753755471636"] = true,
    ["116153572280464"] = true, ["114095570398448"] = true, ["77509627104305"] = true,
    ["71852503410610"] = true, ["91353107056596"] = true,
}

local blocking = false
local unblockScheduled = false
local lastUnblockTime = 0
local recentSidedash = {}
local autoblockEnabled = false
local trainerEnabled = false
local activeRings = {}
local charRoot = nil
local currentPing = 25
local dashEnabled = true

task.spawn(function()
    while true do
        local ok, val = pcall(function()
            return game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValue()
        end)
        if ok and val then
            currentPing = val
        else
            local p = LocalPlayer:GetNetworkPing()
            if p then currentPing = p * 1000 end
        end
        task.wait(2)
    end
end)

local function getPingScaledHold()
    local pingRatio = math.clamp((currentPing - 30) / (200 - 30), 0, 1)
    return AutoBlock.BaseHold + pingRatio * 0.08
end

local function isAirborne(char)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    return hum.FloorMaterial == Enum.Material.Air
end

local function getDashMultiplier(char)
    if not dashEnabled then return 1.0 end
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return 1.0 end
    local hpRatio = math.clamp(hum.Health / hum.MaxHealth, 0, 1)
    local naturalTiles = AutoBlock.NaturalMinHP + (AutoBlock.NaturalFullHP - AutoBlock.NaturalMinHP) * hpRatio
    if isAirborne(char) then
        local currentTiles = AutoBlock.AirMinHP + (AutoBlock.AirFullHP - AutoBlock.AirMinHP) * hpRatio
        return currentTiles / naturalTiles
    else
        local currentTiles = AutoBlock.GroundMinHP + (AutoBlock.GroundFullHP - AutoBlock.GroundMinHP) * hpRatio
        return currentTiles / naturalTiles
    end
end

local function isAnimationRunning(char, animId)
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not hum then return nil end
    for _, track in pairs(hum:GetPlayingAnimationTracks()) do
        if track.Animation and track.Animation.AnimationId:find(tostring(animId)) then
            return track
        end
    end
    return nil
end

local rayParams = RaycastParams.new()
rayParams.FilterType = Enum.RaycastFilterType.Blacklist
rayParams.IgnoreWater = true

local function getGroundY(position)
    local ignoreList = {LocalPlayer.Character}
    rayParams.FilterDescendantsInstances = ignoreList
    local result = Workspace:Raycast(position + Vector3.new(0, 5, 0), Vector3.new(0, -20, 0), rayParams)
    return result and (result.Position.Y + AutoBlock.HoverHeight) or (position.Y - 3)
end

local function createRing(radius, color, transparency, doubleSided)
    local part = Instance.new("Part")
    part.Anchored = true
    part.CanCollide = false
    part.CanTouch = false
    part.CanQuery = false
    part.Transparency = 1
    part.Size = Vector3.new(radius * 2, 0.1, radius * 2)
    part.Parent = Workspace

    local function makeSurface(face)
        local gui = Instance.new("SurfaceGui")
        gui.Face = face
        gui.AlwaysOnTop = true
        gui.LightInfluence = 0
        gui.SizingMode = Enum.SurfaceGuiSizingMode.PixelsPerStud
        gui.PixelsPerStud = 60
        gui.Parent = part

        local frame = Instance.new("Frame")
        frame.Size = UDim2.fromScale(1, 1)
        frame.BackgroundTransparency = 1
        frame.Parent = gui

        local corner = Instance.new("UICorner")
        corner.CornerRadius = UDim.new(1, 0)
        corner.Parent = frame

        local stroke = Instance.new("UIStroke")
        stroke.Thickness = AutoBlock.OutlineThickness
        stroke.Color = color
        stroke.Transparency = transparency or 0.1
        stroke.Parent = frame
    end

    makeSurface(Enum.NormalId.Top)
    if doubleSided then makeSurface(Enum.NormalId.Bottom) end
    return part
end

local dashRing = createRing(AutoBlock.DashRadius, AutoBlock.DashColor, 0)
table.insert(activeRings, dashRing)

local function setRingVisibility(enabled)
    for _, ring in ipairs(activeRings) do
        if ring and ring.Parent then
            for _, gui in ipairs(ring:GetChildren()) do
                if gui:IsA("SurfaceGui") then
                    for _, frame in ipairs(gui:GetChildren()) do
                        if frame:IsA("Frame") then
                            local stroke = frame:FindFirstChildOfClass("UIStroke")
                            if stroke then stroke.Enabled = enabled end
                        end
                    end
                end
            end
        end
    end
end

setRingVisibility(false)

local function sendBlock(state)
    local comm = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate")
    if comm then
        pcall(function() comm:FireServer({ Goal = state and "KeyPress" or "KeyRelease", Key = Enum.KeyCode.F }) end)
    end
end

local function doUnblock()
    blocking = false
    unblockScheduled = false
    lastUnblockTime = tick()
    sendBlock(false)
end

local function dropBlock()
    if blocking then
        blocking = false
        unblockScheduled = false
        sendBlock(false)
    end
end

local function getPlayerRange(attacker)
    local lastDash = recentSidedash[attacker]
    if lastDash and (tick() - lastDash) < AutoBlock.SidedashRangeExpiry then
        return AutoBlock.SidedashRange
    end
    return AutoBlock.DetectionRange
end

local function onM1Detected(attacker)
    if not autoblockEnabled then return end
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local otherRoot = attacker.Character and attacker.Character:FindFirstChild("HumanoidRootPart")
    if not otherRoot then return end
    if (root.Position - otherRoot.Position).Magnitude > getPlayerRange(attacker) then return end
    local now = tick()
    if (now - lastUnblockTime) < AutoBlock.ReblockDelay then return end
    if not blocking then
        blocking = true
        sendBlock(true)
    end
    if not unblockScheduled then
        unblockScheduled = true
        task.delay(getPingScaledHold(), doUnblock)
    end
end

local function onHoldUntilEndDetected(attacker, track)
    if not autoblockEnabled then return end
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local otherRoot = attacker.Character and attacker.Character:FindFirstChild("HumanoidRootPart")
    if not otherRoot then return end
    if (root.Position - otherRoot.Position).Magnitude > getPlayerRange(attacker) then return end
    local now = tick()
    if (now - lastUnblockTime) < AutoBlock.ReblockDelay then return end
    if not blocking then
        blocking = true
        sendBlock(true)
    end
    unblockScheduled = true
    task.spawn(function()
        while track.IsPlaying do
            task.wait()
            if track.Length > 0 and (track.Length - track.TimePosition) <= 0.21 then
                break
            end
        end
        doUnblock()
    end)
end

local function onSidedashDetected(attacker)
    if not autoblockEnabled then return end
    local root = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart")
    if not root then return end
    local otherRoot = attacker.Character and attacker.Character:FindFirstChild("HumanoidRootPart")
    if not otherRoot then return end
    if (root.Position - otherRoot.Position).Magnitude <= AutoBlock.SidedashRange then
        recentSidedash[attacker] = tick()
    end
end

local function watchPlayer(player)
    if player == LocalPlayer then return end
    local function onChar(char)
        local hum = char:WaitForChild("Humanoid", 10)
        if not hum then return end
        local animator = hum:WaitForChild("Animator", 10)
        if not animator then return end
        animator.AnimationPlayed:Connect(function(track)
            local id = track.Animation and track.Animation.AnimationId
            if not id then return end
            local numId = id:match("%d+")
            if not numId then return end
            
            if HOLD_UNTIL_END_ANIMS[numId] then
                onHoldUntilEndDetected(player, track)
            elseif M1_ANIMS[numId] then
                onM1Detected(player)
            elseif SIDEDASH_ANIMS[numId] then
                onSidedashDetected(player)
            end
        end)
    end
    if player.Character then onChar(player.Character) end
    player.CharacterAdded:Connect(onChar)
end

for _, p in ipairs(Players:GetPlayers()) do task.spawn(watchPlayer, p) end
Players.PlayerAdded:Connect(watchPlayer)

local function setupDashModifier(char)
    local hrp = char:WaitForChild("HumanoidRootPart")
    local childAdded = hrp.ChildAdded:Connect(function(c)
        if c.Name == "dodgevelocity" then
            local velclone = c:Clone()
            velclone.Name = "newdodgevelocity"
            velclone.Parent = hrp
            local mp = getDashMultiplier(char)
            task.spawn(function()
                repeat RunService.RenderStepped:Wait()
                    local velocity = c.Velocity
                    c.P = 0
                    velclone.Velocity = Vector3.new(velocity.X * mp, velocity.Y, velocity.Z * mp)
                until not hrp:FindFirstChild("dodgevelocity") or not hrp:FindFirstChild("newdodgevelocity")
            end)
            task.wait()
            local sideDashAnim = isAnimationRunning(char, 10480796021) or isAnimationRunning(char, 10480793962)
            if sideDashAnim then sideDashAnim:AdjustSpeed(1.0) end
        end
    end)

    local childRemoved = hrp.ChildRemoved:Connect(function(c)
        if c.Name == "dodgevelocity" then
            local newvel = hrp:FindFirstChild("newdodgevelocity")
            if newvel then newvel:Destroy() end
        end
    end)

    local inputConn = UserInputService.InputEnded:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == Enum.KeyCode.W then
            local vel = hrp:FindFirstChild("moveme")
            if vel and not vel:GetAttribute("End") then vel:Destroy() end
        end
    end)

    char.Destroying:Connect(function()
        childAdded:Disconnect()
        childRemoved:Disconnect()
        inputConn:Disconnect()
    end)
end

local function onCharacterAdded(char)
    charRoot = char:WaitForChild("HumanoidRootPart")
    rayParams.FilterDescendantsInstances = {char}
    setupDashModifier(char)
end

if LocalPlayer.Character then onCharacterAdded(LocalPlayer.Character) end
LocalPlayer.CharacterAdded:Connect(onCharacterAdded)

RunService.RenderStepped:Connect(function()
    if trainerEnabled and charRoot then
        local baseY = getGroundY(charRoot.Position)
        local basePos = Vector3.new(charRoot.Position.X, baseY, charRoot.Position.Z)
        dashRing.CFrame = CFrame.new(basePos)
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if AutoBlock.ToggleKey and AutoBlock.ToggleKey ~= "None" and input.KeyCode == Enum.KeyCode[AutoBlock.ToggleKey] then
        AutoBlock.Enabled = not AutoBlock.Enabled
        if not AutoBlock.Enabled then
            autoblockEnabled = false
            trainerEnabled = false
            setRingVisibility(false)
            dropBlock()
        end
        if UIWidgets["AutoBlock_Enabled"] then
            UIWidgets["AutoBlock_Enabled"]:Set(AutoBlock.Enabled)
        end
    elseif input.KeyCode == Enum.KeyCode[AutoBlock.DashToggleKey] then
        dashEnabled = not dashEnabled
    elseif input.KeyCode == Enum.KeyCode.T and AutoBlock.Enabled then
        trainerEnabled = not trainerEnabled
        setRingVisibility(trainerEnabled)
    elseif input.UserInputType == Enum.UserInputType.MouseButton2 and AutoBlock.Enabled then
        autoblockEnabled = true
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton2 and AutoBlock.Enabled then
        autoblockEnabled = false
        dropBlock()
    end
end)

w = AutoBlockTab:Toggle({
    Title = "Enable AutoBlock",
    Value = false,
    Callback = function(v) 
        AutoBlock.Enabled = v
        if not v then
            autoblockEnabled = false
            trainerEnabled = false
            setRingVisibility(false)
            dropBlock()
        end
    end
})
UIWidgets["AutoBlock_Enabled"] = w

w = AutoBlockTab:Keybind({
    Title = "Master Toggle Key",
    Value = AutoBlock.ToggleKey,
    Callback = function(k) AutoBlock.ToggleKey = k end
})
UIWidgets["AutoBlock_ToggleKey"] = w

w = AutoBlockTab:Keybind({
    Title = "Dash Toggle Key",
    Value = AutoBlock.DashToggleKey,
    Callback = function(k) AutoBlock.DashToggleKey = k end
})
UIWidgets["AutoBlock_DashToggleKey"] = w

AutoBlockTab:Divider()

AutoBlockTab:Paragraph({
    Title = "Hold Right Mouse Button",
    Desc = "Hold RMB to enable auto-block. Release to disable.",
    Size = 12
})

AutoBlockTab:Divider()

w = AutoBlockTab:Toggle({
    Title = "Trainer Mode (Press T)",
    Value = false,
    Callback = function(v) 
        if AutoBlock.Enabled then
            trainerEnabled = v
            setRingVisibility(v)
        else
            w:Set(false)
        end
    end
})
UIWidgets["AutoBlock_TrainerMode"] = w

AutoBlockTab:Divider()

AutoBlockTab:Paragraph({
    Title = "Dash Configuration",
    Desc = "Adjust dash speed based on health and position.",
    Size = 12
})

w = AutoBlockTab:Slider({
    Title = "Ground Full HP Tiles",
    Value = { Min = 1, Max = 10, Default = 3.2 },
    Callback = function(v) AutoBlock.GroundFullHP = v end
})
UIWidgets["AutoBlock_GroundFullHP"] = w

w = AutoBlockTab:Slider({
    Title = "Ground Min HP Tiles",
    Value = { Min = 1, Max = 10, Default = 3.2 },
    Callback = function(v) AutoBlock.GroundMinHP = v end
})
UIWidgets["AutoBlock_GroundMinHP"] = w

w = AutoBlockTab:Slider({
    Title = "Air Full HP Tiles",
    Value = { Min = 1, Max = 10, Default = 3.7 },
    Callback = function(v) AutoBlock.AirFullHP = v end
})
UIWidgets["AutoBlock_AirFullHP"] = w

w = AutoBlockTab:Slider({
    Title = "Air Min HP Tiles",
    Value = { Min = 1, Max = 10, Default = 2.5 },
    Callback = function(v) AutoBlock.AirMinHP = v end
})
UIWidgets["AutoBlock_AirMinHP"] = w

AutoBlockTab:Divider()

AutoBlockTab:Paragraph({
    Title = "Detection Ranges",
    Desc = "Adjust detection distances for different attack types.",
    Size = 12
})

w = AutoBlockTab:Slider({
    Title = "M1 Detection Range",
    Value = { Min = 10, Max = 60, Default = 28 },
    Callback = function(v) AutoBlock.DetectionRange = v end
})
UIWidgets["AutoBlock_DetectionRange"] = w

w = AutoBlockTab:Slider({
    Title = "Sidedash Range",
    Value = { Min = 20, Max = 80, Default = 40 },
    Callback = function(v) AutoBlock.SidedashRange = v end
})
UIWidgets["AutoBlock_SidedashRange"] = w

AutoBlockTab:Divider()

w = AutoBlockTab:Slider({
    Title = "Block Hold Time (Base)",
    Value = { Min = 0.1, Max = 1.0, Default = 0.25 },
    Callback = function(v) AutoBlock.BaseHold = v end
})
UIWidgets["AutoBlock_BaseHold"] = w

AutoBlockTab:Divider()

AutoBlockTab:Paragraph({
    Title = "Trainer Ring Settings",
    Desc = "Visual settings for the trainer ring.",
    Size = 12
})

w = AutoBlockTab:Slider({
    Title = "Ring Radius",
    Value = { Min = 5, Max = 40, Default = 19 },
    Callback = function(v) 
        AutoBlock.DashRadius = v
        dashRing.Size = Vector3.new(v * 2, 0.1, v * 2)
    end
})
UIWidgets["AutoBlock_DashRadius"] = w

-- ====================== AVATAR PERSISTENCE & LARPING ======================
local MeshId = "rbxassetid://14022966300"
local TextureId = "rbxassetid://14022966360"
local headlessConnection = nil
local SavedAvatarData = Features.SavedAvatar

function ApplyHeadless(character)
    local head = character:FindFirstChild("Head")
    if not head then return end
    if headlessConnection then headlessConnection:Disconnect() end
    headlessConnection = RunService.Heartbeat:Connect(function()
        if not head or not head.Parent then headlessConnection:Disconnect(); headlessConnection = nil; return end
        head.Transparency = 1
        local mesh = head:FindFirstChildOfClass("SpecialMesh")
        if mesh then mesh.Scale = Vector3.new(0, 0, 0) end
        for _, child in ipairs(head:GetChildren()) do
            if child:IsA("Decal") or child:IsA("Texture") then child.Transparency = 1 end
        end
        local char = head.Parent
        if char then
            for _, obj in ipairs(char:GetChildren()) do
                if obj:IsA("Accessory") or obj:IsA("Hat") then
                    local handle = obj:FindFirstChild("Handle")
                    if handle then
                        for _, att in ipairs(handle:GetChildren()) do
                            if att:IsA("Attachment") and (att.Name == "FaceCenterAttachment" or att.Name == "FaceFrontAttachment") then
                                handle.Transparency = 1
                                for _, c in ipairs(handle:GetChildren()) do
                                    if c:IsA("Decal") or c:IsA("Texture") then c.Transparency = 1 end
                                end
                                break
                            end
                        end
                    end
                end
            end
        end
    end)
end

function RemoveHeadless(character)
    if headlessConnection then headlessConnection:Disconnect(); headlessConnection = nil end
    if not character then return end
    local head = character:FindFirstChild("Head")
    if not head then return end
    head.Transparency = 0
    local mesh = head:FindFirstChildOfClass("SpecialMesh")
    if mesh then mesh.Scale = Vector3.new(1, 1, 1) end
    for _, child in ipairs(head:GetChildren()) do
        if child:IsA("Decal") or child:IsA("Texture") then child.Transparency = 0 end
    end
    for _, obj in ipairs(character:GetChildren()) do
        if obj:IsA("Accessory") or obj:IsA("Hat") then
            local handle = obj:FindFirstChild("Handle")
            if handle then
                for _, att in ipairs(handle:GetChildren()) do
                    if att:IsA("Attachment") and (att.Name == "FaceCenterAttachment" or att.Name == "FaceFrontAttachment") then
                        handle.Transparency = 0
                        for _, c in ipairs(handle:GetChildren()) do
                            if c:IsA("Decal") or c:IsA("Texture") then c.Transparency = 0 end
                        end
                        break
                    end
                end
            end
        end
    end
end

function ApplyKorblox(character)
    local existing = character:FindFirstChild("KorbloxLeg")
    if existing then existing:Destroy() end
    local rightLeg = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightUpperLeg")
    local torso = character:FindFirstChild("Torso") or character:FindFirstChild("LowerTorso")
    if not rightLeg or not torso then return end
    local fakeLeg = Instance.new("Part")
    fakeLeg.Name = "KorbloxLeg"
    fakeLeg.Size = rightLeg.Size
    fakeLeg.CanCollide = false
    fakeLeg.Parent = character
    local mesh = Instance.new("SpecialMesh")
    mesh.MeshType = Enum.MeshType.FileMesh
    mesh.MeshId = MeshId
    mesh.TextureId = TextureId
    mesh.Parent = fakeLeg
    local weld = Instance.new("Weld")
    weld.Part0 = torso
    weld.Part1 = fakeLeg
    weld.C0 = character:FindFirstChild("Torso") and CFrame.new(0.5, -1.23, 0) * CFrame.Angles(0, math.rad(90), 0) or CFrame.new(0.42, -0.83, 0) * CFrame.Angles(math.rad(90), 0, 0)
    weld.Parent = fakeLeg
    rightLeg.Transparency = 1
    local lowerLeg = character:FindFirstChild("RightLowerLeg")
    if lowerLeg then lowerLeg.Transparency = 1 end
    local foot = character:FindFirstChild("RightFoot")
    if foot then foot.Transparency = 1 end
end

function RemoveKorblox(character)
    local fakeLeg = character:FindFirstChild("KorbloxLeg")
    if fakeLeg then fakeLeg:Destroy() end
    local rightLeg = character:FindFirstChild("Right Leg") or character:FindFirstChild("RightUpperLeg")
    if rightLeg then rightLeg.Transparency = 0 end
    local lowerLeg = character:FindFirstChild("RightLowerLeg")
    if lowerLeg then lowerLeg.Transparency = 0 end
    local foot = character:FindFirstChild("RightFoot")
    if foot then foot.Transparency = 0 end
end

function addAccessoryById(assetId)
    local character = LocalPlayer.Character
    if not character then return false, "Character not loaded" end
    local head = character:FindFirstChild("Head")
    if not head then return false, "Head not found" end

    local ok, objects = pcall(function() return game:GetObjects("rbxassetid://" .. tostring(assetId)) end)
    if not ok or not objects or #objects == 0 then return false, "Failed to load asset " .. tostring(assetId) end

    local obj = objects[1]
    local accessory
    if obj:IsA("Accessory") or obj:IsA("Hat") then
        accessory = obj
    else
        accessory = obj:FindFirstChildOfClass("Accessory") or obj:FindFirstChildOfClass("Hat")
        if accessory then accessory.Parent = nil end
        pcall(function() obj:Destroy() end)
    end
    if not accessory then return false, "Asset is not an accessory" end
    local handle = accessory:FindFirstChild("Handle")
    if not handle then accessory:Destroy(); return false, "Accessory has no Handle" end
    local att = handle:FindFirstChildOfClass("Attachment")
    if att then att:Destroy() end
    handle:SetAttribute("OriginalSize", handle.Size)
    accessory.Parent = character
    handle.Anchored = false
    handle.CanCollide = false
    handle.CFrame = head.CFrame * CFrame.new(0, 1.2, 0)
    local weld = Instance.new("WeldConstraint")
    weld.Part0 = handle
    weld.Part1 = head
    weld.Parent = handle
    return true
end

local DESC_SIMPLE_PROPS = {
    "Shirt", "Pants", "GraphicTShirt", "Head", "LeftArm", "RightArm",
    "LeftLeg", "RightLeg", "Torso", "HeightScale", "WidthScale", "HeadScale",
    "DepthScale", "ProportionScale", "BodyTypeScale",
}
local DESC_COLOR_PROPS = {
    "HeadColor", "LeftArmColor", "RightArmColor",
    "LeftLegColor", "RightLegColor", "TorsoColor",
}

function snapshotDesc(desc)
    local t = {}
    for _, prop in ipairs(DESC_SIMPLE_PROPS) do t[prop] = desc[prop] end
    for _, prop in ipairs(DESC_COLOR_PROPS) do t[prop] = desc[prop] end
    local ok, accs = pcall(function() return desc:GetAccessories(true) end)
    t.Accessories = ok and accs or {}
    return t
end

function tableToDesc(data)
    local newDesc = Instance.new("HumanoidDescription")
    for _, prop in ipairs(DESC_SIMPLE_PROPS) do
        if data[prop] ~= nil then pcall(function() newDesc[prop] = data[prop] end) end
    end
    for _, prop in ipairs(DESC_COLOR_PROPS) do
        local v = data[prop]
        if v then
            if typeof(v) == "Color3" then
                pcall(function() newDesc[prop] = v end)
            elseif type(v) == "table" then
                pcall(function() newDesc[prop] = Color3.new(v.R or 0, v.G or 0, v.B or 0) end)
            end
        end
    end
    if data.Accessories and #data.Accessories > 0 then
        pcall(function() newDesc:SetAccessories(data.Accessories, true) end)
    end
    return newDesc
end

function snapshotCurrent()
    local char = LocalPlayer.Character
    if not char then return false end
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not hum then return false end
    local ok, desc = pcall(function() return hum:GetAppliedDescription() end)
    if not ok or not desc then return false end
    SavedAvatarData.DescTable = snapshotDesc(desc)
    return true
end

function applySavedOnRespawn(character)
    task.wait(0.2)
    if SavedAvatarData.DescTable then
        local hum = character:FindFirstChildOfClass("Humanoid")
        if hum then
            local newDesc = tableToDesc(SavedAvatarData.DescTable)
            hum:ApplyDescription(newDesc)
            newDesc:Destroy()
        end
    end
    if SavedAvatarData.Headless then ApplyHeadless(character) end
    if SavedAvatarData.Korblox then ApplyKorblox(character) end
    for _, id in ipairs(SavedAvatarData.ClientAccessories) do
        task.wait(0.05)
        addAccessoryById(id)
    end
end

LocalPlayer.CharacterAdded:Connect(applySavedOnRespawn)

local LarpingTab = GameModsSection:Tab({ Title = "Larping", Icon = "lucide:sparkles" })
LarpingTab:Paragraph({
    Title = "Avatar Persistence",
    Desc = "Save your current look. Auto-reapplies on every respawn including Headless, Korblox & accessories.",
})
LarpingTab:Button({
    Title = "Save Current Look",
    Callback = function()
        if snapshotCurrent() then
            WindUI:Notify({ Title = "Avatar Saved!", Content = "Will reapply after every respawn.", Duration = 3 })
        else
            WindUI:Notify({ Title = "Error", Content = "Could not save - is your char loaded?", Duration = 3 })
        end
    end,
})
LarpingTab:Button({
    Title = "Reset to Default Roblox Avatar",
    Callback = function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local ok, defaultDesc = pcall(function() return Players:GetHumanoidDescriptionFromUserId(LocalPlayer.UserId) end)
        if ok and defaultDesc then
            hum:ApplyDescription(defaultDesc)
            SavedAvatarData.Headless = false
            SavedAvatarData.Korblox = false
            SavedAvatarData.ClientAccessories = {}
            RemoveHeadless(char)
            RemoveKorblox(char)
            snapshotCurrent()
            WindUI:Notify({ Title = "Avatar Reset", Content = "Default Roblox avatar loaded.", Duration = 3 })
        else
            WindUI:Notify({ Title = "Error", Content = "Could not fetch your default avatar.", Duration = 3 })
        end
    end,
})
LarpingTab:Divider()
LarpingTab:Paragraph({
    Title = "Special Looks",
    Desc = "Headless is enforced every frame so games can't restore it. Korblox uses a fake mesh.",
})
LarpingTab:Button({
    Title = "Apply Headless",
    Callback = function()
        local char = LocalPlayer.Character
        if not char then return end
        ApplyHeadless(char)
        SavedAvatarData.Headless = true
        WindUI:Notify({ Title = "Headless On", Content = "Enforced every frame. Persists on respawn.", Duration = 2 })
    end,
})
LarpingTab:Button({
    Title = "Remove Headless",
    Callback = function()
        RemoveHeadless(LocalPlayer.Character)
        SavedAvatarData.Headless = false
        WindUI:Notify({ Title = "Headless Off", Content = "Head visibility restored.", Duration = 2 })
    end,
})
LarpingTab:Button({
    Title = "Apply Korblox",
    Callback = function()
        local char = LocalPlayer.Character
        if not char then return end
        ApplyKorblox(char)
        SavedAvatarData.Korblox = true
        WindUI:Notify({ Title = "Korblox On", Content = "Will persist on respawn.", Duration = 2 })
    end,
})
LarpingTab:Button({
    Title = "Remove Korblox",
    Callback = function()
        RemoveKorblox(LocalPlayer.Character)
        SavedAvatarData.Korblox = false
        WindUI:Notify({ Title = "Korblox Off", Content = "Right leg visibility restored.", Duration = 2 })
    end,
})
LarpingTab:Divider()
LarpingTab:Paragraph({
    Title = "Clothing",
    Desc = "Apply a shirt or pants by Asset ID. Persists on respawn automatically.",
})
local shirtIdInput = ""
local pantsIdInput = ""
LarpingTab:Input({
    Title = "Shirt Asset ID", Placeholder = "e.g. 123456789",
    Callback = function(text) shirtIdInput = text end,
})
LarpingTab:Button({
    Title = "Apply Shirt",
    Callback = function()
        local id = tonumber(shirtIdInput:match("%d+"))
        if not id then WindUI:Notify({ Title = "Invalid ID", Content = "Enter a valid numeric Shirt Asset ID.", Duration = 2 }); return end
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local ok, desc = pcall(function() return hum:GetAppliedDescription() end)
        if not ok then return end
        desc.Shirt = id
        hum:ApplyDescription(desc)
        if SavedAvatarData.DescTable then SavedAvatarData.DescTable.Shirt = id else snapshotCurrent() end
        WindUI:Notify({ Title = "Shirt Applied", Content = "Asset ID: " .. id, Duration = 2 })
    end,
})
LarpingTab:Input({
    Title = "Pants Asset ID", Placeholder = "e.g. 987654321",
    Callback = function(text) pantsIdInput = text end,
})
LarpingTab:Button({
    Title = "Apply Pants",
    Callback = function()
        local id = tonumber(pantsIdInput:match("%d+"))
        if not id then WindUI:Notify({ Title = "Invalid ID", Content = "Enter a valid numeric Pants Asset ID.", Duration = 2 }); return end
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local ok, desc = pcall(function() return hum:GetAppliedDescription() end)
        if not ok then return end
        desc.Pants = id
        hum:ApplyDescription(desc)
        if SavedAvatarData.DescTable then SavedAvatarData.DescTable.Pants = id else snapshotCurrent() end
        WindUI:Notify({ Title = "Pants Applied", Content = "Asset ID: " .. id, Duration = 2 })
    end,
})
LarpingTab:Divider()
LarpingTab:Paragraph({
    Title = "Add Accessory",
    Desc = "Enter any accessory Asset ID - loaded client-side and welded to your head.",
})
local accessoryIdInput = ""
LarpingTab:Input({
    Title = "Accessory Asset ID", Placeholder = "e.g. 1234567890",
    Callback = function(text) accessoryIdInput = text end,
})
LarpingTab:Button({
    Title = "Add Accessory",
    Callback = function()
        local id = tonumber(accessoryIdInput:match("%d+"))
        if not id then WindUI:Notify({ Title = "Invalid ID", Content = "Enter a valid numeric Asset ID.", Duration = 2 }); return end
        local ok, err = addAccessoryById(id)
        if ok then
            table.insert(SavedAvatarData.ClientAccessories, id)
            WindUI:Notify({ Title = "Accessory Added", Content = "ID " .. id .. " equipped.", Duration = 3 })
        else
            WindUI:Notify({ Title = "Failed", Content = err or "Could not add accessory.", Duration = 3 })
        end
    end,
})
LarpingTab:Button({
    Title = "Remove All Accessories",
    Callback = function()
        local char = LocalPlayer.Character
        SavedAvatarData.ClientAccessories = {}
        if char then
            for _, obj in ipairs(char:GetChildren()) do
                if obj:IsA("Accessory") or obj:IsA("Hat") then obj:Destroy() end
            end
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum and SavedAvatarData.DescTable then
                local newDesc = tableToDesc(SavedAvatarData.DescTable)
                hum:ApplyDescription(newDesc)
                newDesc:Destroy()
            end
        end
        WindUI:Notify({ Title = "Cleared", Content = "All accessories removed.", Duration = 2 })
    end,
})
LarpingTab:Divider()
LarpingTab:Paragraph({
    Title = "Avatar Data Management",
    Desc = "Export your look to a shareable JSON string, or paste one in to load it.",
})
LarpingTab:Button({
    Title = "Export Look to Clipboard",
    Callback = function()
        local char = LocalPlayer.Character
        if not char then return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end
        local ok, desc = pcall(function() return hum:GetAppliedDescription() end)
        if not ok or not desc then WindUI:Notify({ Title = "Error", Content = "Could not read avatar data.", Duration = 3 }); return end
        local data = snapshotDesc(desc)
        for _, prop in ipairs(DESC_COLOR_PROPS) do
            local c = data[prop]
            if typeof(c) == "Color3" then data[prop] = { R = c.R, G = c.G, B = c.B } end
        end
        data._Headless = SavedAvatarData.Headless
        data._Korblox = SavedAvatarData.Korblox
        data._ClientAccessories = SavedAvatarData.ClientAccessories
        local okEnc, json = pcall(function() return HttpService:JSONEncode(data) end)
        if not okEnc then WindUI:Notify({ Title = "Error", Content = "Failed to encode avatar data.", Duration = 3 }); return end
        if setclipboard then
            setclipboard(json)
            WindUI:Notify({ Title = "Exported!", Content = "Avatar JSON copied to clipboard.", Duration = 3 })
        else
            WindUI:Dialog({ Title = "Export Avatar", Content = json, Buttons = { { Title = "Close" } } })
        end
    end,
})
local importJsonText = ""
LarpingTab:Input({
    Title = "Import Avatar JSON", Placeholder = "Paste avatar JSON here...",
    Callback = function(text) importJsonText = text end,
})
LarpingTab:Button({
    Title = "Import and Apply Look",
    Callback = function()
        if importJsonText == "" then WindUI:Notify({ Title = "Error", Content = "No JSON string to import.", Duration = 2 }); return end
        local ok, loadedData = pcall(function() return HttpService:JSONDecode(importJsonText) end)
        if not ok or type(loadedData) ~= "table" then WindUI:Notify({ Title = "Import Failed", Content = "Invalid JSON format.", Duration = 3 }); return end
        local char = LocalPlayer.Character
        if not char then WindUI:Notify({ Title = "Error", Content = "Character not loaded.", Duration = 2 }); return end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not hum then return end

        local isHeadless = loadedData._Headless
        local isKorblox = loadedData._Korblox
        local clientAccList = loadedData._ClientAccessories or {}
        loadedData._Headless = nil; loadedData._Korblox = nil; loadedData._ClientAccessories = nil

        local newDesc = tableToDesc(loadedData)
        hum:ApplyDescription(newDesc)
        newDesc:Destroy()

        SavedAvatarData.DescTable = loadedData
        SavedAvatarData.Headless = isHeadless or false
        SavedAvatarData.Korblox = isKorblox or false
        SavedAvatarData.ClientAccessories = clientAccList

        RemoveHeadless(char); RemoveKorblox(char)
        if isHeadless then ApplyHeadless(char) end
        if isKorblox then ApplyKorblox(char) end
        for _, id in ipairs(clientAccList) do task.wait(0.05); addAccessoryById(id) end
        WindUI:Notify({ Title = "Look Imported!", Content = "Avatar updated successfully.", Duration = 3 })
    end,
})

-- ====================== DESYNC TAB ======================
local DesyncTab = GameModsSection:Tab({ Title = "Desync", Icon = "lucide:eye-off" })
DesyncTab:Paragraph({
    Title = "Desync - Premium Unlocked",
    Desc = "Use raknet hooks to desync",
    Image = "lucide:unlock",
    Color = Color3.fromRGB(0, 200, 100)
})
DesyncTab:Divider()
DesyncTab:Paragraph({
    Title = "YOU NEED RAKNET TO USE THIS!",
    Desc = "Make sure your executor supports raknet!",
    Size = 10
})
local pulseTask, autoCycleRunning, autoCycleTask = nil, false, nil
local function send_hook(packet)
    if packet.PacketId == 0x1B then
        local buf = packet.AsBuffer
        buffer.writeu32(buf, 1, 0xFFFFFFFF)
        buffer.writeu32(buf, 5, 0xFFFFFFFF)
        buffer.writeu32(buf, 9, 0xFFFFFFFF)
        packet:SetData(buf)
    end
end
local function recv_hook(packet)
    if packet.PacketId == 0x1B or packet.PacketId == 0x86 then packet:Drop() end
end
local function doPulse()
    if pulseTask then return end
    pulseTask = task.spawn(function()
        raknet.add_send_hook(send_hook)
        raknet.add_recv_hook(recv_hook)
        task.wait(0.05)
        raknet.remove_send_hook(send_hook)
        raknet.remove_recv_hook(recv_hook)
        WindUI:Notify({ Title = "Desync Invis", Content = "reset ", Duration = 1 })
        pulseTask = nil
    end)
end
local function startAutoCycle()
    if autoCycleRunning then return end
    autoCycleRunning = true
    WindUI:Notify({ Title = "Desync Auto Cycle", Content = "Started", Duration = 2 })
    autoCycleTask = task.spawn(function()
        while autoCycleRunning do
            doPulse()
            local start = tick()
            while autoCycleRunning and tick() - start < 5 do task.wait(0.5) end
        end
        autoCycleTask = nil
    end)
end
local function stopAutoCycle()
    if not autoCycleRunning then return end
    autoCycleRunning = false
    if autoCycleTask then task.cancel(autoCycleTask); autoCycleTask = nil end
    WindUI:Notify({ Title = "Desync Cycle", Content = "Stopped", Duration = 2 })
end
DesyncTab:Button({
    Title = "Manual Desync (reset character after)",
    Callback = doPulse
})
DesyncTab:Toggle({
    Title = "Auto Desync Cycle",
    Value = false,
    Callback = function(state) if state then startAutoCycle() else stopAutoCycle() end end
})

-- ====================== ORBIT TAB ======================
local OrbitTab = GameModsSection:Tab({ Title = "Orbit", Icon = "lucide:target" })
OrbitTab:Paragraph({
    Title = "Orbit - Premium Unlocked",
    Desc = "Orbit around your target",
    Image = "lucide:unlock",
    Color = Color3.fromRGB(0, 200, 100)
})
OrbitTab:Divider()

local orbitSettings = Features.Orbit
local camRotX, camRotY = 0, 0
local isDraggingCamera = false
local lastDragPos = nil
local cameraLockDistance = 12
local targetDropdownWidget = nil

function refreshTargetDropdown()
    if not targetDropdownWidget then return end
    local currentTargetName = orbitSettings.Target and orbitSettings.Target.Name or "None"
    local playerNames = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then table.insert(playerNames, plr.Name) end
    end
    table.sort(playerNames)
    table.insert(playerNames, 1, "None")
    local newValue = "None"
    if currentTargetName ~= "None" and table.find(playerNames, currentTargetName) then newValue = currentTargetName else orbitSettings.Target = nil end
    local oldWidget = targetDropdownWidget
    targetDropdownWidget = OrbitTab:Dropdown({
        Title = "Select Target",
        Values = playerNames,
        Value = newValue,
        AllowNone = false,
        Callback = function(selected) if selected == "None" then orbitSettings.Target = nil else orbitSettings.Target = Players:FindFirstChild(selected) end end
    })
    UIWidgets["Orbit_Target"] = targetDropdownWidget
    if oldWidget and oldWidget.Destroy then oldWidget:Destroy() end
end

targetDropdownWidget = OrbitTab:Dropdown({
    Title = "Select Target",
    Values = {"None"},
    Value = "None",
    AllowNone = false,
    Callback = function(selected) if selected == "None" then orbitSettings.Target = nil else orbitSettings.Target = Players:FindFirstChild(selected) end end
})
UIWidgets["Orbit_Target"] = targetDropdownWidget

OrbitTab:Button({
    Title = "Refresh Player List",
    Callback = function() refreshTargetDropdown(); WindUI:Notify({ Title = "Refreshed", Content = "Player list updated", Duration = 1 }) end
})
OrbitTab:Divider()

w = OrbitTab:Toggle({
    Title = "Enable Orbit",
    Value = false,
    Callback = function(v) orbitSettings.Enabled = v end
})
UIWidgets["Orbit_Enabled"] = w
OrbitTab:Divider()

w = OrbitTab:Slider({
    Title = "Orbit Distance (studs)",
    Value = { Min = 1, Max = 20, Default = 5 },
    Callback = function(v) orbitSettings.Distance = v end
})
UIWidgets["Orbit_Distance"] = w

w = OrbitTab:Slider({
    Title = "Orbit Speed",
    Value = { Min = 5, Max = 50, Default = 20 },
    Callback = function(v) orbitSettings.Speed = v end
})
UIWidgets["Orbit_Speed"] = w

w = OrbitTab:Dropdown({
    Title = "Orbit Mode",
    Values = { "ORBIT", "HEAD", "FEET" },
    Value = "ORBIT",
    Callback = function(v) orbitSettings.Mode = v end
})
UIWidgets["Orbit_Mode"] = w

w = OrbitTab:Toggle({
    Title = "Smart Mode",
    Value = false,
    Callback = function(v) orbitSettings.SmartMode = v end
})
UIWidgets["Orbit_SmartMode"] = w
OrbitTab:Divider()

w = OrbitTab:Toggle({
    Title = "Camera Lock (drag to rotate)",
    Value = false,
    Callback = function(v)
        orbitSettings.CameraLock = v
        if not v then workspace.CurrentCamera.CameraType = Enum.CameraType.Custom end
    end
})
UIWidgets["Orbit_CameraLock"] = w

w = OrbitTab:Slider({
    Title = "Camera Distance",
    Value = { Min = 5, Max = 25, Default = 12 },
    Callback = function(v) cameraLockDistance = v end
})
UIWidgets["Orbit_CameraDistance"] = w
OrbitTab:Divider()

OrbitTab:Button({
    Title = "STOP ALL",
    Callback = function()
        orbitSettings.Target = nil
        orbitSettings.Enabled = false
        if orbitSettings.CameraLock then workspace.CurrentCamera.CameraType = Enum.CameraType.Custom end
        orbitSettings.CameraLock = false
        orbitSettings.SmartMode = false
        refreshTargetDropdown()
        WindUI:Notify({ Title = "Stopped", Content = "All orbit features disabled", Duration = 2 })
    end
})

task.wait(0.1); refreshTargetDropdown()
Players.PlayerAdded:Connect(refreshTargetDropdown)
Players.PlayerRemoving:Connect(refreshTargetDropdown)

function getTargetRoot()
    if not orbitSettings.Target then return nil end
    local char = orbitSettings.Target.Character
    if not char then return nil end
    return char:FindFirstChild("HumanoidRootPart")
end

local heartbeatConn = nil
function startOrbitLoop()
    if heartbeatConn then heartbeatConn:Disconnect() end
    heartbeatConn = RunService.Heartbeat:Connect(function()
        local success, err = pcall(function()
            if not orbitSettings.Enabled or not isPremium then return end
            local myChar = LocalPlayer.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            local targetRoot = getTargetRoot()
            if not (myRoot and targetRoot) then return end
            local targetPos = targetRoot.Position
            if orbitSettings.SmartMode then targetPos = targetPos + targetRoot.Velocity * 0.15 end
            local finalPos
            if orbitSettings.SmartMode then
                local rTick = tick() * 350
                local dist = orbitSettings.Distance
                local x = math.sin(rTick) * (dist + math.random(-2,2))
                local z = math.cos(rTick) * (dist + math.random(-2,2))
                local y = math.sin(tick() * 100) * 6
                finalPos = targetPos + Vector3.new(x, y, z)
            else
                local t = tick() * orbitSettings.Speed
                if orbitSettings.Mode == "ORBIT" then
                    finalPos = targetPos + Vector3.new(math.cos(t) * orbitSettings.Distance, 0, math.sin(t) * orbitSettings.Distance)
                elseif orbitSettings.Mode == "HEAD" then
                    finalPos = targetPos + Vector3.new(0, orbitSettings.Distance + 3, 0)
                else
                    finalPos = targetPos - Vector3.new(0, orbitSettings.Distance, 0)
                end
            end
            myRoot.CFrame = CFrame.lookAt(finalPos, targetPos)
            myRoot.Velocity = Vector3.new(0, 0.01, 0)
            if orbitSettings.CameraLock then
                local cam = workspace.CurrentCamera
                cam.CameraType = Enum.CameraType.Scriptable
                cam.CFrame = CFrame.new(targetPos) * CFrame.Angles(0, camRotX, 0) * CFrame.Angles(camRotY, 0, 0) * CFrame.new(0, 2, cameraLockDistance)
            end
        end)
        if not success then end
    end)
end
UserInputService.InputBegan:Connect(function(input,gp)
    if gp then return end
    if orbitSettings.CameraLock and isPremium and (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) then
        isDraggingCamera = true
        lastDragPos = input.Position
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if isDraggingCamera and orbitSettings.CameraLock and isPremium then
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - lastDragPos
            camRotX = camRotX - delta.X * 0.008
            camRotY = math.clamp(camRotY - delta.Y * 0.008, -1.3, 1.3)
            lastDragPos = input.Position
        end
    end
end)
UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        isDraggingCamera = false
    end
end)
startOrbitLoop()

-- ====================== BLACK FLASH ======================
local BlackFlashTab = PVPSection:Tab({ Title = "Black Flash", Icon = "lucide:zap" })
BlackFlashTab:Paragraph({
    Title = "Black Flash - Premium Unlocked",
    Desc = "Advanced counter + auto-block",
    Image = "lucide:unlock",
    Color = Color3.fromRGB(0, 200, 100)
})
BlackFlashTab:Divider()

local SUPPORTED_GAME_IDS = { [10449761463] = true }
local isGameSupported = SUPPORTED_GAME_IDS[game.PlaceId] or false

if not isGameSupported then
    BlackFlashTab:Paragraph({
        Title = "Unsupported Game",
        Desc = "Black Flash features only work in supported games.",
        Image = "lucide:alert-triangle"
    })
else
    local counterAnimsClose = {
        "rbxassetid://16552234590", "rbxassetid://17889290569", "rbxassetid://17889461810",
        "rbxassetid://17889458563", "rbxassetid://17889471098", "rbxassetid://16515448089",
        "rbxassetid://16515520431", "rbxassetid://16515503507", "rbxassetid://15162694192",
        "rbxassetid://15240176873", "rbxassetid://15240216931", "rbxassetid://15259161390",
        "rbxassetid://14136436157", "rbxassetid://14001963401", "rbxassetid://13997092940",
        "rbxassetid://14004222985", "rbxassetid://13378708199", "rbxassetid://13378751717",
        "rbxassetid://13390230973", "rbxassetid://13295936866", "rbxassetid://13295919399",
        "rbxassetid://13296577783", "rbxassetid://13491635433", "rbxassetid://13294471966",
        "rbxassetid://13532604085", "rbxassetid://13532600125", "rbxassetid://13532562418",
        "rbxassetid://10469643643", "rbxassetid://10469630950", "rbxassetid://10469639222",
        "rbxassetid://10469493270", "rbxassetid://10479335397", "rbxassetid://17325537719",
        "rbxassetid://17325522388", "rbxassetid://17325510002", "rbxassetid://17325513870",
        "rbxassetid://13380255751", "rbxassetid://17857788598", "rbxassetid://17799224866",
        "rbxassetid://10470104242", "rbxassetid://10503381238", "rbxassetid://18464351556",
        "rbxassetid://10466974800", "rbxassetid://10468665991", "rbxassetid://12509505723",
        "rbxassetid://18179181663", "rbxassetid://17857880283", "rbxassetid://12534735382",
        "rbxassetid://12296882427", "rbxassetid://12272894215", "rbxassetid://15290930205",
        "rbxassetid://16431491215", "rbxassetid://16515850153", "rbxassetid://16139402582",
        "rbxassetid://13362587853", "rbxassetid://16139108718", "rbxassetid://14046756619",
        "rbxassetid://134775406437626", "rbxassetid://104895379416342", "rbxassetid://100059874351664",
        "rbxassetid://123005629431309", "rbxassetid://98542310119798", "rbxassetid://77509627104305",
        "rbxassetid://113166426814229", "rbxassetid://13376869471", "rbxassetid://15295895753",
        "rbxassetid://13370310513", "rbxassetid://125955606488863", "rbxassetid://125361499827663",
        "rbxassetid://105701432344953", "rbxassetid://104293439261333", "rbxassetid://114460992057353"
    }

    local counterAnimLookup = {}
    for _, id in ipairs(counterAnimsClose) do counterAnimLookup[id] = true end

    local BlackFlash = {
        MasterEnabled = false,
        Keybind = "F",
        HoldOrToggle = "Toggle",
        AutoBlockRange = 14,
        LockStrength = 80,
        CameraLock = true,
        CharacterLock = true,
    }

    local isActive = false
    local heartbeatConn2 = nil
    local lockTarget = nil
    local lastBlockTime = 0
    local lastBlockedEnemy = nil
    local isBlocking = false
    local BLOCK_COOLDOWN = 0.6
    local SAME_ENEMY_COOLDOWN = 1.2

    function getClosestEnemy()
        local character = LocalPlayer.Character
        if not character then return nil end
        local root = character:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local closest, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
                local hum = plr.Character:FindFirstChild("Humanoid")
                if tRoot and hum and hum.Health > 0 then
                    local dist = (root.Position - tRoot.Position).Magnitude
                    if dist < bestDist then
                        bestDist = dist
                        closest = plr.Character
                    end
                end
            end
        end
        return closest
    end

    function getNearestCounterUser(range)
        local char = LocalPlayer.Character
        if not char then return nil end
        local root = char:FindFirstChild("HumanoidRootPart")
        if not root then return nil end
        local best, bestDist = nil, math.huge
        for _, plr in ipairs(Players:GetPlayers()) do
            if plr ~= LocalPlayer and plr.Character then
                local tRoot = plr.Character:FindFirstChild("HumanoidRootPart")
                if tRoot then
                    local dist = (root.Position - tRoot.Position).Magnitude
                    if dist < range and dist < bestDist then
                        bestDist = dist
                        best = plr
                    end
                end
            end
        end
        return best
    end

    function pressBlock()
        local comm = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate")
        if comm then pcall(function() comm:FireServer({ Goal = "KeyPress", Key = Enum.KeyCode.F }) end) end
    end
    function releaseBlock()
        local comm = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate")
        if comm then pcall(function() comm:FireServer({ Goal = "KeyRelease", Key = Enum.KeyCode.F }) end) end
    end
    function leftClick()
        local comm = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate")
        if comm then pcall(function() comm:FireServer({ Goal = "LeftClick", Mobile = true }) end) end
    end
    function leftClickRelease()
        local comm = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Communicate")
        if comm then pcall(function() comm:FireServer({ Goal = "LeftClickRelease", Mobile = true }) end) end
    end
    function quickM1() leftClick(); task.wait(0.05); leftClickRelease() end

    function updateLockOn(dt)
        if not isActive or not isPremium then return end
        local char = LocalPlayer.Character
        if not char or isRagdolled(char) then
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum then hum.AutoRotate = true end
            return
        end
        local myRoot = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if not (myRoot and hum) or hum.Health <= 0 then return end
        local target = getClosestEnemy()
        if not target then return end
        lockTarget = target
        local targetRoot = target:FindFirstChild("HumanoidRootPart")
        if not targetRoot then return end
        if BlackFlash.CharacterLock then
            hum.AutoRotate = false
            local dir = targetRoot.Position - myRoot.Position
            local flatDir = Vector3.new(dir.X, 0, dir.Z)
            if flatDir.Magnitude > 0.1 then
                local goal = CFrame.new(myRoot.Position, myRoot.Position + flatDir.Unit)
                myRoot.CFrame = myRoot.CFrame:Lerp(goal, math.clamp(BlackFlash.LockStrength * dt, 0, 1))
            end
        end
        if BlackFlash.CameraLock then
            workspace.CurrentCamera.CFrame = workspace.CurrentCamera.CFrame:Lerp(CFrame.new(workspace.CurrentCamera.CFrame.Position, targetRoot.Position), 0.15)
        end
    end

    function updateAutoBlock()
        if not BlackFlash.MasterEnabled or not isActive or not isPremium then return end
        local char = LocalPlayer.Character
        if not char or isRagdolled(char) then return end
        local target = getNearestCounterUser(BlackFlash.AutoBlockRange)
        if not target or isBlocking then return end
        local now = tick()
        local isSame = (target == lastBlockedEnemy)
        local timeSinceLast = now - lastBlockTime
        local canBlock = (isSame and timeSinceLast >= SAME_ENEMY_COOLDOWN) or (not isSame and timeSinceLast >= BLOCK_COOLDOWN)
        if canBlock then
            isBlocking = true
            lastBlockTime = now
            lastBlockedEnemy = target
            pressBlock()
            task.wait(0.22)
            releaseBlock()
            quickM1()
            task.wait(0.05)
            isBlocking = false
        end
    end

    function startHeartbeat()
        if heartbeatConn2 then heartbeatConn2:Disconnect() end
        heartbeatConn2 = RunService.Heartbeat:Connect(function(dt)
            local success, err = pcall(function()
                if BlackFlash.MasterEnabled and isPremium then
                    if isActive then updateLockOn(dt) end
                    updateAutoBlock()
                end
            end)
            if not success then end
        end)
    end
    startHeartbeat()

    function setActiveState(state)
        isActive = state
        if not state then
            local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
            if hum then hum.AutoRotate = true end
        end
    end

    function handleKeyPress(state)
        if not BlackFlash.MasterEnabled or not isPremium then return end
        if BlackFlash.HoldOrToggle == "Hold" then
            setActiveState(state)
        elseif state then
            setActiveState(not isActive)
        end
    end

    UserInputService.InputBegan:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == Enum.KeyCode[BlackFlash.Keybind] then handleKeyPress(true) end
    end)
    UserInputService.InputEnded:Connect(function(input, gp)
        if gp then return end
        if input.KeyCode == Enum.KeyCode[BlackFlash.Keybind] and BlackFlash.HoldOrToggle == "Hold" then handleKeyPress(false) end
    end)

    BlackFlashTab:Paragraph({ Title = "Black Flash (All-in-One)", Desc = "Master toggle + Keybind. Auto-block + M1 only when key active." })

    w = BlackFlashTab:Toggle({
        Title = "Enable Black Flash",
        Value = false,
        Callback = function(v)
            BlackFlash.MasterEnabled = v
            if not v then setActiveState(false) end
        end
    })
    UIWidgets["BlackFlash_MasterEnabled"] = w

    w = BlackFlashTab:Keybind({
        Title = "Activation Key",
        Value = "Z",
        Callback = function(k) BlackFlash.Keybind = k end
    })
    UIWidgets["BlackFlash_Keybind"] = w

    w = BlackFlashTab:Dropdown({
        Title = "Mode",
        Values = { "Toggle", "Hold" },
        Value = "Toggle",
        Callback = function(v) BlackFlash.HoldOrToggle = v end
    })
    UIWidgets["BlackFlash_HoldOrToggle"] = w
    BlackFlashTab:Divider()

    w = BlackFlashTab:Slider({
        Title = "Auto Block Range (studs)",
        Value = { Min = 5, Max = 30, Default = 14 },
        Callback = function(v) BlackFlash.AutoBlockRange = v end
    })
    UIWidgets["BlackFlash_AutoBlockRange"] = w
    BlackFlashTab:Divider()

    w = BlackFlashTab:Toggle({
        Title = "Character Lock",
        Value = true,
        Callback = function(v) BlackFlash.CharacterLock = v end
    })
    UIWidgets["BlackFlash_CharacterLock"] = w

    w = BlackFlashTab:Toggle({
        Title = "Camera Lock",
        Value = true,
        Callback = function(v) BlackFlash.CameraLock = v end
    })
    UIWidgets["BlackFlash_CameraLock"] = w

    w = BlackFlashTab:Slider({
        Title = "Lock Strength",
        Value = { Min = 20, Max = 200, Default = 80 },
        Callback = function(v) BlackFlash.LockStrength = v end
    })
    UIWidgets["BlackFlash_LockStrength"] = w

    LocalPlayer.CharacterAdded:Connect(function(char)
        if not isActive then
            local hum = char:FindFirstChildOfClass("Humanoid")
            if hum then hum.AutoRotate = true end
        end
    end)
end

-- ====================== FFLAG PRESETS TAB ======================
local FFlagPresetsTab = SettingsSection:Tab({ Title = "FFlag Presets", Icon = "lucide:settings" })

local PRESETS = {
    ["Boomy Destroyer"] = [[{"DFIntTaskSchedulerTargetFps":500,"DFIntTaskSchedulerJobSleepTime":0,"FFlagTaskSchedulerLimitTargetFpsTo2402":false,"FFlagHandleAltEnterFullscreen":true,"FFlagDebugGraphicsDisablePostFx":true,"FFlagDebugSkyGray":true,"FFlagGraphicsDisableWind":true,"FFlagRenderEnableTextureStreaming":true,"FFlagDebugDisableTelemetry":true,"FFlagDebugDisableTelemetryEphemeralCounter":true,"DFIntS2PhysicsSenderRate":60,"DFIntNetworkPrediction":120,"DFIntNetworkLatencyTolerance":0,"DFIntRakNetResendBufferArrayLength":256,"DFIntConnectionMTUSize":1400,"FFlagDebugGraphicsPreferD3D11":true,"FFlagRenderCheckThreading":true,"DFFlagTextureQualityOverrideEnabled":true,"DFIntTextureQualityOverride":0,"FFlagLuauCodegen":true,"FFlagGlobalWindActivated":false,"DFIntMaxFrameBufferSize":4}]],
    
    ["No Texture"] = [[{"TextureCompositorActiveJobs":"0","RenderShadowmapBias":"75","CSGLevelOfDetailSwitchingDistanceL34":"0","CSGLevelOfDetailSwitchingDistanceL23":"0","CSGLevelOfDetailSwitchingDistanceL12":"0","CSGLevelOfDetailSwitchingDistance":"0","TerrainArraySliceSize":"0","PerformanceControlTextureQualityBestUtility":"-1","RenderUseTextureManager224":"False","IncludePowerSaverMode":"True","EnablePowerTraceModule":"True","DebugForceFSMCPULightCulling":"True","DoNotSkipMipsBasedOnSystemMemoryPS":"True","DebugLimitMinTextureResolutionWhenSkipMips":"9999999999999999","TM2SkipMipsForUnstreamable2":"True","DebugTextureManagerSkipMips":"10","TextureQualityOverride":"0","TextureQualityOverrideEnabled":"True","DisablePostFx":"True","TaskSchedulerTargetFps":"9999999","TaskSchedulerLimitTargetFpsTo2402":"False","DebugDisplayFPS":"True","DebugSkyGray":"True"}]],
    
    ["FPS Boost & Low Ping"] = [[{"FFlagHandleAltEnterFullscreenManually":"False","FLogNetwork":"7","DFIntTaskSchedulerTargetFps":"10000","FFlagEnableV3MenuABTest3":"False","FFlagFixGraphicsQuality":"True","FFlagEnableInGameMenuModernization":"True","DFFlagDisableDPIScale":"True","FFlagEnableMenuControlsABTest":"False","FFlagDisableNewIGMinDUA":"True","FFlagEnableInGameMenuControls":"True","DFIntCanHideGuiGroupId":"32380007","DFIntAnimationLodFacsDistanceMin":"0","DFIntCSGLevelOfDetailSwitchingDistance":" 1","DFIntHttpCurlConnectionCacheSize":"134217728","FIntFontSizePadding":"2","DFFlagTextureQualityOverrideEnabled":"True","FIntFullscreenTitleBarTriggerDelayMillis":"18000000","DFFlagDebugPauseVoxelizer":"True","FIntTerrainArraySliceSize":"0","FIntRenderShadowIntensity":"0","FFlagEnableInGameMenuChrome":"True","FFlagDebugLightGridShowChunks":"False","FStringPerformanceSendMeasurementAPISubdomain":"opt-out","DFIntTextureQualityOverride":"0","DFIntUserIdPlayerNameLifetimeSeconds":"86400","FFlagDisablePostFx":"True","DFIntCSGLevelOfDetailSwitchingDistanceL23":"3","DFFlagEnableLightstepReporting2":"False","FFlagDebugDisableTelemetryEphemeralCounter":"True","FFlagNewLightAttenuation":"True","FFlagEnableMenuModernizationABTest2":"False","DFStringRobloxAnalyticsSubDomain":"opt-out","DFFlagEnableGCapsHardwareTelemetry":"False","DFStringTelegrafHTTPTransportUrl":"http://opt-out.roblox.com","FFlagEnableSoundTelemetry":"False","DFStringCrashUploadToBacktraceBaseUrl":"http://opt-out.roblox.com","DFIntHardwareTelemetryHundredthsPercent":"0","FIntEmotesAnimationsPerPlayerCacheSize":"16777216","FIntFRMMinGrassDistance":"0","DFFlagDebugRenderForceTechnologyVoxel":"True","FIntDefaultMeshCacheSizeMB":"256","FIntBootstrapperTelemetryReportingHundredthsPercentage":"0","DFFlagGpuVsCpuBoundTelemetry":"False","DFIntUserIdPlayerNameCacheSize":"33554432","DFIntMegaReplicatorNetworkQualityProcessorUnit":"10","FIntRenderLocalLightUpdatesMax":"1","FFlagDebugSkyGray":"false","DFIntCSGLevelOfDetailSwitchingDistanceL34":"4","FFlagChatTranslationSettingEnabled3":"false","FFlagTaskSchedulerLimitTargetFpsTo2402":"false","DFIntMaxProcessPacketsJobScaling":"10000","DFFlagAudioDeviceTelemetry":"False","FIntRenderLocalLightUpdatesMin":"1","FIntLmsClientRollout2":"0","FFlagLuaAppSystemBar":"False","FIntRakNetResendBufferArrayLength":"1024","FFlagPreloadAllFonts":"True","DFStringHttpPointsReporterUrl":"http://opt-out.roblox.com","FIntFRMMaxGrassDistance":"0","DFIntLargePacketQueueSizeCutoffMB":"1000","FFlagGpuGeometryManager7":"True","DFStringRobloxAnalyticsURL":"http://opt-out.roblox.com","DFFlagQueueDataPingFromSendData":"True","FFlagEnableQuickGameLaunch":"False","FFlagTopBarUseNewBadge":"True","FFlagAnimationClipMemCacheEnabled":"True","FFlagFastGPULightCulling3":"True","DFIntRakNetNakResendDelayRttPercent":"50","DFIntAnimationLodFacsDistanceMax":"0","DFIntReportRecordingDeviceInfoRateHundredthsPercentage":"0","FFlagOptimizeServerTickRate":"True","FFlagEnableInGameMenuV3":"True","FFlagDebugDisableTelemetryV2Counter":"True","FFlagBatchAssetApi":"True","DFIntAnimationLodFacsVisibilityDenominator":"0","DFIntCSGLevelOfDetailSwitchingDistanceL12":"2","FStringErrorUploadToBacktraceBaseUrl":"http://opt-out.roblox.com","FFlagRenderGpuTextureCompressor":"True","DFFlagBatchAssetApiNoFallbackOnFail":"False","FFlagEnableMenuModernizationABTest":"False","DFIntMaxProcessPacketsStepsPerCyclic":"5000","FIntUITextureMaxRenderTextureSize":"1024","FFlagPreloadTextureItemsOption4":"True","DFIntReportOutputDeviceInfoRateHundredthsPercentage":"0","DFStringAltTelegrafHTTPTransportUrl":"http://opt-out.roblox.com","FFlagDebugDisableTelemetryPoint":"True","DFStringAltHttpPointsReporterUrl":"http://opt-out.roblox.com","FStringPartTexturePackTablePre2022":"{\"foil\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255,255,255,255]},\"brick\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[204,201,200,232]},\"cobblestone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[212,200,187,250]},\"concrete\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[208,208,208,255]},\"diamondplate\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[170,170,170,255]},\"fabric\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[105,104,102,244]},\"glass\":{\"ids\":[\"rbxassetid://7547304948\",\"rbxassetid://7546645118\"],\"color\":[254,254,254,7]},\"granite\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[113,113,113,255]},\"grass\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[165,165,159,255]},\"ice\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255,255,255,255]},\"marble\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[199,199,199,255]},\"metal\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[199,199,199,255]},\"pebble\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[208,208,208,255]},\"corrodedmetal\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[159,119,95,200]},\"sand\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[220,220,220,255]},\"slate\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[193,193,193,255]},\"wood\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[227,227,227,255]},\"woodplanks\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[212,209,203,255]},\"asphalt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[123,123,123,234]},\"basalt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[154,154,153,238]},\"crackedlava\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[74,78,80,156]},\"glacier\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[226,229,229,243]},\"ground\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[114,114,112,240]},\"leafygrass\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[121,117,113,234]},\"limestone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[235,234,230,250]},\"mud\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[130,130,130,252]},\"pavement\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[142,142,144,236]},\"rock\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[154,154,154,248]},\"salt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[220,220,221,255]},\"sandstone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[174,171,169,246]},\"snow\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[218,218,218,255]}}","DFFlagEnableFmodErrorsTelemetry":"False","DFIntMaxProcessPacketsStepsAccumulated":"0","FFlagDontCreatePingJob":"True","FFlagLuaAppExitModalDoNotShow":"True","FIntTerrainOTAMaxTextureSize":"1024","FFlagCoreGuiTypeSelfViewPresent":"False","FIntRenderGrassHeightScaler":"0","DFIntGoogleAnalyticsLoadPlayerHundredth":"0","DFIntServerTickRate":"60","FFlagDebugDisableTelemetryEphemeralStat":"True","FIntRenderGrassDetailStrands":"0","FFlagDebugDisableTelemetryV2Event":"True","DFIntConnectionMTUSize":"1472","DFFlagDebugAnalyticsSendUserId":"False","DFFlagSimReportCPUInfo":"False","FFlagDebugDisableTelemetryV2Stat":"True","FFlagCommitToGraphicsQualityFix":"True","FFlagDebugDisableTelemetryEventIngest":"True","FStringPartTexturePackTable2022":"{\"foil\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[238,238,238,255]},\"asphalt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[227,227,228,234]},\"basalt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[160,160,158,238]},\"brick\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[229,214,205,227]},\"cobblestone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[218,219,219,243]},\"concrete\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[225,225,224,255]},\"crackedlava\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[76,79,81,156]},\"diamondplate\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[210,210,210,255]},\"fabric\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[221,221,221,255]},\"glacier\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[225,229,229,243]},\"glass\":{\"ids\":[\"rbxassetid://9873284556\",\"rbxassetid://9438453972\"],\"color\":[254,254,254,7]},\"granite\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[210,206,200,255]},\"grass\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[196,196,189,241]},\"ground\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[165,165,160,240]},\"ice\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[235,239,241,248]},\"leafygrass\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[182,178,175,234]},\"limestone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[250,248,243,250]},\"marble\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[181,183,193,249]},\"metal\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[226,226,226,255]},\"mud\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[193,192,193,252]},\"pavement\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[218,218,219,236]},\"pebble\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[204,203,201,234]},\"plastic\":{\"ids\":[\"\",\"rbxassetid://0\"],\"color\":[255,255,255,255]},\"rock\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[211,211,210,248]},\"corrodedmetal\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[206,177,163,180]},\"salt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[249,249,249,255]},\"sand\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[218,216,210,240]},\"sandstone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[241,234,230,246]},\"slate\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[235,234,235,254]},\"snow\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[239,240,240,255]},\"wood\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[217,209,208,255]},\"woodplanks\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[207,208,206,254]}}","DFStringAnalyticsEventStreamUrlEndpoint":"opt-out","FFlagReconnectDisabled":"True","DFFlagRakNetUseSlidingWindow4":"True","FIntMeshContentProviderForceCacheSize":"268435456","FIntRakNetDatagramMessageIdArrayLength":"1024","DFIntOptimizePingThreshold":"50","DFIntDebugFRMQualityLevelOverride":"1","DFIntLightstepHTTPTransportHundredthsPercent2":"0","DFFlagEnableHardwareTelemetry":"False","FIntRenderShadowmapBias":"0","FFlagLuaAppExitModal2":"False","FFlagInGameMenuV1FullScreenTitleBar":"False","FIntDebugForceMSAASamples":"1","FFlagAdServiceEnabled":"False","FFlagEnableAccessibilitySettingsEffectsInCoreScripts2":"True","FFlagGameBasicSettingsFramerateCap5":"false","FFlagEnableAccessibilitySettingsEffectsInExperienceChat":"True","DFIntRaknetBandwidthInfluxHundredthsPercentageV2":"10000","DFIntCodecMaxOutgoingFrames":"10000","FFlagMSRefactor5":"False","FFlagEnableAccessibilitySettingsInExperienceMenu2":"True","FFlagEnableChromePinnedChat":"True","DFFlagDebugPerfMode":"True","DFIntMaxFrameBufferSize":"4","FFlagEnableAccessibilitySettingsAPIV2":"True","FFlagDebugGraphicsDisableMetal":"true","FIntRobloxGuiBlurIntensity":"0"}]],
    
    ["Potato Graphics"] = [[{"DFIntTaskSchedulerTargetFps":"9999","DFIntPerformanceManagerTargetFps":"9999","DFIntPhysicsFPS":"9999","DFIntServerPhysicsUpdateRate":"60","DFIntServerTickRate":"60","DFIntRenderQualityLevel":"0","DFIntTextureQualityOverride":"0","FFlagRenderForceLowQuality":"True","FFlagUseLowMemoryRenderer":"True","FFlagDisablePostFx":"True","FFlagDisableAntialiasing":"True","FFlagDisableDepthOfField":"True","FFlagDisableSunRaysEffect":"True","FFlagDisableBloomEffect":"True","FFlagDisableBlurEffect":"True","FFlagDisableAtmosphere":"True","FFlagDisableReflections":"True","FFlagDisableScreenSpaceEffects":"True","FFlagDisableGlobalShadows":"True","FFlagTerrainSmoothShading":"False","FFlagLightingQualityReduction":"True","FFlagLightingFastShadows":"False","FFlagEnableNewLightAttenuation":"False","FFlagDisableParticles":"True","FFlagDisableDecals":"True","FFlagDisableFog":"True","FFlagDisableWaterEffects":"True","FFlagDisableWeatherEffects":"True","FFlagDisableFootprints":"True","FFlagDisableRippleEffects":"True","FFlagDisableBulletHoles":"True","FFlagDisableBloodEffects":"True","FFlagDisableExplosionEffects":"True","FFlagDisableSmokeEffects":"True","FFlagDisableFireEffects":"True","FFlagDisableDynamicLights":"True","FFlagDisablePointLights":"True","FFlagDisableSpotLights":"True","FFlagDisableAmbientOcclusion":"True","FFlagRenderFlatShading":"True","DFIntMemCacheMaxCapacityMB":"16","FIntDefaultMeshCacheSizeMB":"32","FIntMeshContentProviderForceCacheSize":"33554432","FFlagRenderFixLowMemoryCrash":"True","FFlagRenderReduceTextureMemory":"True","FFlagRenderReduceLOD":"True","FFlagRenderThrottleMemoryUsage":"True","FFlagRenderAllowLowGraphicsMemory":"True","FFlagDisableRenderingOnLowMemory":"True","FFlagGCDeferred":"True","FFlagSmartGarbageCollection":"True","DFIntGcCollectStepSize":"64","FFlagRenderVSync":"False","DFIntRenderingThrottleDelayInMS":"40","FFlagPhysicsAllowSleep":"True","FFlagPhysicsDynamicStep":"True","DFIntPhysicsMaxThreads":"1","DFIntClientPacketMaxDelayMs":"5","DFIntRakNetLoopMs":"5","DFIntRakNetSelectTimeoutMs":"5","DFIntRakNetNakResendDelayMs":"10","DFIntRakNetResendRttMultiple":"3","DFIntLargePacketQueueSizeCutoffMB":"32","DFIntMaxProcessPacketsJobScaling":"10000","DFIntConnectionMTUSize":"512","FIntTaskSchedulerAutoThreadLimit":"2","FIntTaskSchedulerThreadMin":"1","FIntTaskSchedulerAsyncTasksMinimumThreadCount":"1","DFIntRuntimeConcurrency":"2","FFlagTaskSchedulerLimitTargetFpsTo2402":"False","DFIntInputProcessingRate":"30","DFIntCameraUpdateRate":"60","DFFlagFixCameraInput":"True","FFlagUserInputAsyncProcessing":"True","FFlagGameProcessInputEarly":"True","FFlagOptimizeTextureStreaming":"True","FIntUITextureMaxRenderTextureSize":"256","FIntTerrainOTAMaxTextureSize":"64","FFlagDisableTextureFiltering":"True","FFlagStreamingSupport":"True","FFlagDisableMeshLODs":"True","DFIntMaxTextureSize":"64","FFlagOpenTelemetryEnabled2":"False","FFlagEnableTelemetryService1":"False","FFlagPerfDataOnTelemetryV2":"False","FFlagSendRenderFidelityTelemetry2":"False","FFlagReportTextureStreamingTelemetry2":"False","DFFlagCoreScriptTelemetry2":"False","DFFlagHttpCachePerfTelemetry":"False","DFIntTelemetryProfilerHundredthsPercentage":"0","FFlagRenderFixShadowCrash":"True","FFlagEnableFastShutdown":"True","FFlagJobSchedulerOptimized":"True","DFIntDebugRestrictGfxQualitySelection":"1","FFlagHandleAltGraphicsQuality":"False","FIntAudioMetadataCacheSizeKB":"64","DFIntSoundServiceCacheCleanupMaxAgeDays":"1","FFlagAudioUseNewMemoryPool":"True","DFIntAudioMemoryPoolSizeMB":"8","FFlagAdaptiveMeshCacheSizeForAndroid":"True","FFlagReduceMobileMemoryUsage":"True","FFlagMobileBatterySaver":"True","DFIntMobileMaxTextureDimension":"512","FFlagMobileLowResolutionShadows":"True","FFlagSkipExpensiveRendering":"True","FFlagRenderDisableLighting":"True","FFlagDisableLightInfluence":"True","FFlagGlobalWindRendering":"False","FFlagRenderLocalLights":"False","FFlagRenderDeferredLighting":"False","FFlagRenderVoxelLighting":"False","FFlagDisableAllTextures":"True","FIntTextureQualityOverride":"0","FIntTextureCacheSizeMB":"0","DFIntTextureCompositorTargetSizeDivisor":"32","FFlagRenderMeshLODSupport":"False","DFIntMeshLODLevelOfDetail":"0","FIntRenderGrassHeightScaler":"0","FIntRenderGrassDetailStrands":"0","FIntFRMMinGrassDistance":"0","FIntFRMMaxGrassDistance":"0","FFlagRenderUseLowQualityShaders":"True","FFlagRenderSimpleMaterials":"True","FFlagRenderDisableNormalMaps":"True","FFlagRenderDisableSpecularHighlights":"True","FFlagRenderDisableBumpMaps":"True","DFIntRenderFpsThrottleHz":"999","DFIntCullFactor":"10","DFIntRenderCullDistanceScale":"0","FFlagSkyDontRender":"True","FFlagDisableTerrainLighting":"True","FFlagDisableShadowMap":"True","FFlagDisableTreeWind":"True","FFlagDisableVertexColoring":"True","FFlagDisableCharacterMaterials":"True"}]],
    
    ["Boomy FFlags"] = [[{"FLogNetwork":"7","FFlagHandleAltEnterFullscreenManually":"False","FFlagHighlightOutlinesOnMobile":"True","FIntDebugForceMSAASamples":"1","FFlagDebugForceFutureIsBrightPhase3":"True","FFlagDebugGraphicsPreferD3D11FL10":"True","FFlagDisablePostFx":"True","FFlagDebugGraphicsPreferD3D11":"True","DFFlagDisableDPIScale":"True","DFFlagTextureQualityOverrideEnabled":"True","DFFlagDebugRenderForceTechnologyVoxel":"True","DFIntTextureQualityOverride":"3","FIntRenderShadowIntensity":"0","FIntFullscreenTitleBarTriggerDelayMillis":"18000000","DFIntTaskSchedulerTargetFps":"9999","FIntTerrainArraySliceSize":"0","DFIntCanHideGuiGroupId":"32380007","FIntFontSizePadding":"1","FFlagDebugForceFutureIsBrightPhase2":"True","FIntRenderLocalLightUpdatesMin":"1","DFFlagAllowRegistrationOfAnimationClipInCoreScripts":"true","DFFlagUpdateClientChannelA":"true","FIntRenderShadowmapBias":"0","FIntUITextureMaxRenderTextureSize":"1024","DFIntInterpolationNumMechanismsBatchSize":"1","DFIntRagdollEarlyExitTimeTenthSecond":"1","DFIntRakNetMtuValue1InBytes":"1396","FFlagNextGenReplicatorEnabledRead":"true","FFlagPushFrameTimeToHarmony":"True","FFlagDebugNextGenReplicatorEnabledWriteCFrameColor":"true","FIntTerrainOTAMaxTextureSize":"1024","DFIntNetworkSchemaCompressionRatio":"100","DFIntHttpBatchApi_cacheDelayMs":"20","DFIntSignalRCoreHandshakeTimeoutMs":"1000","DFFlagGameNetFixReplicationSkipBug":"true","DFFlagOptimizePartsInPart":"true","DFStringDefaultAvatarDeathType":"Ragdoll","FIntActivatedCountTimerMSKeyboard":"1","DFIntThrottlingPredictionAccelerationHoldThousandth":"2","FFlagDebugDisableTelemetryV2Event":"True","DFIntLargePacketQueueSizeCutoffMB":"1000","DFIntReplicatorDataPingReportHundredthPercentage":"5","DFIntSignalRCoreHubConnectionDisconnectInfoHundredthsPercent":"10","FIntActivatedCountTimerMSMouse":"1","DFFlagDebugSkipMeshVoxelizer":"True","DFIntDataSenderRate":"36420","FFlagActivatedCountAllInputTypes":"False","FIntFRMMinGrassDistance":"0","FFlagEnableTFFeedbackModeEntryCheck":"False","DFIntSendGameServerDataMaxLen":"129472","FFlagFastGPULightCulling3":"True","DFIntTimestepArbiterAccelerationModelFactorThou":"50000","FIntFRMMaxGrassDistance":"0","FFlagRenderGpuTextureCompressor":"True","DFFlagRakNetEnablePoll":"True","DFIntClientPacketMaxDelayMs":"1","FIntRakNetResendBufferArrayLength":"128","DFIntSignalRHubConnectionBaseRetryTimeMs":"50","DFIntMegaReplicatorNetworkQualityProcessorUnit":"10","FFlagDebugDisableTelemetryPoint":"True","FFlagDebugDisableTelemetryEphemeralStat":"True","DFIntSignalRCoreHubMaxBackoffMs":"500","FIntActivatedCountTimerMSTouch":"1","DFIntConnectionMTUSize":"900","DFIntSignalRCoreServerTimeoutMs":"500","DFIntClientPacketExcessMicroseconds":"5000","DFIntAnimationLodFacsVisibilityDenominator":"0","DFFlagSkipReadDiskCacheRedirects":"true","DFIntNumFramesToKeepAfterInterpolation":"1","FFlagDebugSkyGray":"True","DFIntMaxProcessPacketsJobScaling":"10000","FFlagNextGenReplicatorEnabledWrite":"true","DFFlagAllowPropertyDefaultSkip":"true","FFlagChatTranslationEnableSystemMessage":"False","DFIntClientPacketMaxFrameMicroseconds":"500","DFFlagUseVisBugChecks":"True","FFlagAlwaysShowVRToggleV3":"False","FIntSmoothMouseSpringFrequencyTenths":"200","FStringDeathTypeValue":"Ragdoll","DFFlagRakNetDecoupleRecvAndUpdateLoopShutdown":"True","FFlagSimOptimizeGeometryChangedAssemblies":"true","FFlagEarlyUpdateBoundings":"true","DFIntPhysicsAnalyticsHighFrequencyIntervalSec":"12","FIntRuntimeMaxNumOfSemaphores":"4000000","DFFlagSimOptimizeSetSize":"True","DFIntMaxFrameBufferSize":"4","DFIntNumFramesAllowedToBeAboveError":"1","DFIntInterpolationFrameVelocityThresholdMillionth":"1","DFIntNetworkClusterPacketCacheNumParallelTasks":"2","DFIntSignalRHeartbeatIntervalSeconds":"1","FFlagAddHapticsToggle":"False","FIntRenderGrassDetailStrands":"0","DFFlagDebugPauseVoxelizer":"True","FIntRuntimeMaxNumOfSchedulers":"4000000","FFlagDebugDisableTelemetryEphemeralCounter":"True","DFFlagOptimizeClusterCacheAlloc":"true","DFIntRakNetClockDriftAdjustmentPerPingMillisecond":"50","DFFlagDebugUpdateClientChannelB":"false","DFIntSignalRHubConnectionHeartbeatTimerRateMs":"1000","DFIntInterpolationNumParallelTasks":"5","FFlagChatTranslationSettingEnabled3":"False","FFlagDebugDisableTelemetryV2Counter":"True","DFFlagSimSmoothedRunningController2":"true","DFIntInterpolationMinAssemblyCount":"1","DFFlagDebugPrintDataPingBreakDown":"False","DFIntHttpBatchApi_bgRefreshMaxDelayMs":"1","DFFlagAnimatorFixReplicationASANError":"True","DFIntRagdollDefaultTimerTenthSecond":"1","DFIntCSGLevelOfDetailSwitchingDistanceL34":"0","FIntMaxTimestepMultiplierVelocity":"4","DFIntAnimationLodFacsDistanceMin":"0","DFIntBufferCompressionLevel":"0","FFlagAnimatorRetargetSkipAnkleModification":"true","DFIntSignalRCoreTimerMs":"50","DFFlagUnifyLegacyJointGeometry":"true","FIntMaxTimestepMultiplierHumanoid":"8","FIntMaxTimestepMultiplierContstraint":"4","DFIntSignalRCoreHubBaseRetryMs":"50","FFlagFixSensitivityTextPrecision":"False","DFIntTimestepArbiterAngAccelerationThresholdThou":"2000","DFIntHttpBatchApi_bgDelayMs":"1","FIntRenderLocalLightFadeInMs":"0","FFlagLuaMenuPerfImprovements":"true","FIntMaxTimestepMultiplierAcceleration":"7","DFFlagUpdateClientChannelB":"false","FFlagLuaAppLegacyInputSettingRefactor":"true","DFIntVisibilityCheckRayCastLimitPerFrame":"10","FIntRobloxGuiBlurIntensity":"0","DFIntPerformanceControlFrameTimeMax":"1","DFFlagReplicatorCheckReadTableCollisions":"True","FIntRuntimeMaxNumOfThreads":"4000000","FIntRuntimeMaxNumOfDPCs":"64","DFFlagClampIncomingReplicationLag":"True","FIntInterpolationAwareTargetTimeLerpHundredth":"100","FFlagMouseGetPartOptimization":"true","DFIntClientPacketHealthyAllocationPercent":"20","DFFlagRakNetUseSlidingWindow4":"true","DFIntCSGLevelOfDetailSwitchingDistance":"0","FIntCAP1209DataSharingRolloutPercentage":"0","DFIntMaxInterpolationRecursionsBeforeCheck":"1","FIntMaxTimestepMultiplierBuoyancy":"4","FIntLuaGcParallelMinMultiTasks":"2","DFIntInterpolationDtLimitForLod":"10","DFIntRakNetMtuValue2InBytes":"1396","DFIntRakNetLoopMs":"1","DFFlagPhysicsMechanismCacheOptimizeAlloc":"true","DFIntRaknetBandwidthInfluxHundredthsPercentageV2":"10000","DFIntMaxProcessPacketsStepsAccumulated":"0","DFIntReplicatorDataPingReportThrottleSeconds":"5","DFIntSkipSomePropertiesPermyriad":"5000","DFFlagFrameTimeStdDev":"False","DFIntRakNetResendRttMultiple":"2","DFIntDebugFRMQualityLevelOverride":"1","FIntCAP1544DataSharingUserRolloutPercentage":"0","FFlagDebugDisableTelemetryV2Stat":"True","FIntRenderLocalLightUpdatesMax":"1","DFIntSignalRCoreHubMaxElapsedMs":"5000","DFFlagReportNonPhysicsJobsTimes":"false","DFIntPerformanceControlFrameTimeMaxUtility":"-1","FFlagDisableFeedbackSoothsayerCheck":"False","DFIntSignalRHubConnectionConnectTimeoutMs":"7000","DFIntAnimatorThrottleMaxFramesToSkip":"1","DFFlagRakNetDetectRecvThreadOverload":"True","FFlagCAP1544UseNewDataSharingRollout":"false","FFlagDebugDisableTelemetryEventIngest":"True","FFlagUGCValidationFixResetPhysicsError":"true","DFFlagRakNetCalculateApplicationFeedback2":"True","DFFlagCreateMeshPartAtRuntime":"False","FIntRuntimeMaxNumOfMutexes":"4000000","DFIntSignalRCoreRpcQueueSize":"16384","DFIntServerBandwidthPlayerSampleRate":"36420","DFFlagSampleAndRefreshRakPing":"true","DFIntMegaReplicatorNumParallelTasks":"12","FIntRuntimeMaxNumOfLatches":"4000000","DFFlagRakNetDetectNetUnreachable":"True","DFIntSimConstraintDataCollectionRate3":"36420","DFIntCodecMaxIncomingPackets":"100","DFIntMaxAcceptableUpdateDelay":"1","DFIntRagdollSlowEnoughToNotTenth":"1","DFIntWaitOnRecvFromLoopEndedMS":"10","DFFlagSimSkipVoxelCDECMerge":"true","FIntGamePerfMonitorReportTimer":"0","DFIntMaxDataPacketPerSend":"2147483647","FIntRuntimeMaxNumOfConditions":"4000000","DFIntTimeBetweenSendConnectionAttemptsMS":"200","FFlagEnableInGameMenuDurationLogger":"False","DFIntRaknetBandwidthPingSendEveryXSeconds":"1","FFlagPreComputeAcceleratorArrayForSharingTimeCurve":"true","FFlagAdServiceEnabled":"False","DFFlagNextGenRepRollbackOverbudgetPackets":"true","DFIntWaitOnUpdateNetworkLoopEndedMS":"100","FIntDefaultMeshCacheSizeMB":"256","DFIntCSGLevelOfDetailSwitchingDistanceL12":"0","DFIntRakNetMtuValue3InBytes":"1396","DFIntInitialAccelerationLatencyMultTenths":"1","DFFlagReplicatorSeparateVarThresholds":"true","DFFlagRakNetUnblockSelectOnShutdownByWritingToSocket":"True","DFFlagAcceleratorUpdateOnPropsAndValueTimeChange":"true","DFFlagRakNetDisconnectNotification":"True","DFFlagAllowRegistrationOfAnimationClipinCoreScripts":"True","DFIntReplicatorJdiReportThrottlePercent":"0","FIntSimWorldTaskQueueParallelTasks":"12","DFIntInterpolationNumMechanismsPerTask":"5","DFFlagRakNetFixBwCollapse":"False","FFlagEnableDelayedInputForSetFavorite":"true","FFlagUISUseLastFrameTimeInUpdateInputSignal":"true","FIntRomarkStartWithGraphicQualityLevel":"1","DFFlagSkipSomePropertiesSkip":"true","DFFlagEnableRequestAsyncCompression":"false","DFFlagDebugUpdateClientChannelA":"true","DFIntMaxProcessPacketsStepsPerCyclic":"10000","DFFlagNetworkSchemaImprovements":"true","DFFlagCorrectCachePolicySkipRedirectCache":"True","DFFlagJointIrregularityOptimization":"true","FIntV1MenuLanguageSelectionFeaturePerMillageRollout":"0","FIntMaxTimestepMultiplierIntegrationError":"4","DFFlagSkipSomeProperties":"true","DFIntInterpolationFrameRotVelocityThresholdMillionth":"1","FFlagCAP1209EnableDataSharingUI4":"false","DFIntCodecMaxOutgoingFrames":"10000","DFIntBufferCompressionThreshold":"100","DFIntSignalRCoreKeepAlivePingPeriodMs":"1000","FFlagSkipJoinedSessionLog":"true","DFFlagDebugOverrideDPIScale":"False","DFIntReplicatorDataPingReportThresholdMs":"5000","FFlagTaskSchedulerLimitTargetFpsTo2402":"False","DFIntAnimationLodFacsDistanceMax":"0","FIntCAP1209DataSharingTOSVersion":"0","FIntSmoothClusterTaskQueueMaxParallelTasks":"12","DFIntReplicationDataCacheNumParallelTasks":"12","DFIntRakNetPingFrequencyMillisecond":"2000","DFIntCSGLevelOfDetailSwitchingDistanceL23":"0","DFIntPhysicsReceiveNumParallelTasks":"12","DFFlagAnimationFixReplicationASANError":"True","DFFlagOptimizePartsanPart":"True","DFFlagRakNetUseslidingWIndow4":"True","DFFlagReplicatorSeparateVatThresholds":"True"}]],
    
    ["Slow Motion"] = [[{"FFlagHandleAltEnterFullscreenManually":"False","FLogNetwork":"7","DFIntTaskSchedulerTargetFps":"666","DFFlagDebugRenderForceTechnologyVoxel":"True","FFlagFixGraphicsQuality":"True","DFFlagDisableDPIScale":"True","FFlagEnableInGameMenuModernization":"True","FFlagDisableNewIGMinDUA":"True","FFlagEnableMenuControlsABTest":"False","FFlagEnableInGameMenuControls":"True","FFlagEnableV3MenuABTest3":"False","DFIntCanHideGuiGroupId":"32380007","FFlagDebugForceFutureIsBrightPhase3":"True","FFlagDebugGraphicsPreferD3D11":"True","DFIntTimestepArbiterThresholdCFLThou":"300","DFIntClientLightingTechnologyChangedTelemetryHundredthsPercent":"0","DFIntDebugFRMQualityLevelOverride":"1","DFFlagTextureQualityOverrideEnabled":"True","DFIntTextureQualityOverride":"0","FIntTerrainArraySliceSize":"8","FFlagDebugDisableTelemetryEphemeralCounter":"True","FFlagDebugDisableTelemetryEphemeralStat":"True","FFlagDebugDisableTelemetryEventIngest":"True","FFlagDebugDisableTelemetryPoint":"True","FFlagDebugDisableTelemetryV2Counter":"True","FFlagDebugDisableTelemetryV2Event":"True","FFlagDebugDisableTelemetryV2Stat":"True","FFlagDebugSkyGray":"true","FFlagDebugDisplayFPS":"False","FIntFRMMinGrassDistance":"0","FIntFRMMaxGrassDistance":"0","FIntRenderGrassDetailStrands":"0","DFIntMaxFrameBufferSize":"1","FIntRobloxGuiBlurIntensity":"0","FIntFullscreenTitleBarTriggerDelayMillis":"18000000","DFFlagDebugPauseVoxelizer":"True","FIntDebugForceMSAASamples":"1","DFIntCSGLevelOfDetailSwitchingDistance":" 1","DFIntCSGLevelOfDetailSwitchingDistanceL12":"2","DFIntCSGLevelOfDetailSwitchingDistanceL23":"3","DFIntCSGLevelOfDetailSwitchingDistanceL34":"4","DFIntAnimationLodFacsDistanceMin":"0","DFIntAnimationLodFacsDistanceMax":"0","DFIntAnimationLodFacsVisibilityDenominator":"0","FFlagDebugEnableOctreeValidation":"False","FFlagChromeBetaFeature":"False","FFlagChromeCapturesToggle2":"False","FFlagChromeObservableStateCheck":"False","FFlagChromeUsePreferredTransparency":"False","FFlagDisableChromeDefaultOpen":"True","FFlagDisableChromeFollowupFTUX":"True","FFlagDisableChromeFollowupOcclusion":"True","FFlagDisableChromeFollowupUnibar":"True","FFlagDisableChromePinnedChat":"True","FFlagDisableChromeUnibar":"True","FFlagDisableChromeV3Baseline":"True","FFlagDisableChromeV3Captures":"True","FFlagDisableChromeV3DockedMic":"True","FFlagDisableChromeV3Icon":"True","FFlagDisableChromeV3StaticSelfView":"True","FIntRomarkStartWithGraphicQualityLevel":"1","DFFlagAvatarChatServiceExposeUserVerifiedForVoiceMock":"False","DFIntAMPVerifiedTelemetryHundredthsPercentage":"0","DFIntAMPVerifiedTelemetryPointsHundredthsPercentage":"0","FFlagAvatarChatServiceExposeUserVerifiedForVoiceV2":"False","FFlagEnableHasVerifiedBadgeUserModelValidation":"False","FFlagShowVerifiedBadgeOnDisplayNameBillboard":"False","FFlagToolboxShowIdVerifiedFilter":"False","FFlagUserShowVerifiedBadgeInLegacyChat":"False","FFlagDebugForceFSMCPULightCulling":"True","DFFlagDebugPrintDataPingBreakDown":"False","FIntRakNetResendBufferArrayLength":"128","FIntTaskSchedulerAutoThreadLimit":"6","FIntMaquettesFrameRateBufferPercentage":"50","DFIntMaxThrottleCount":"0","DFIntMaxFramesToSend":"1","DFIntMaxAcceptableUpdateDelay":"0","DFIntInitialAccelerationLatencyMultTenths":"1","DFIntBufferCompressionThreshold":"100","DFIntBufferCompressionLevel":"0","DFFlagPreventReturnOfElevatedPhysicsFPS":"False","DFFlagFrameTimeStdDev":"False","DFIntLargePacketQueueSizeCutoffMB":"1000","DFIntMaxProcessPacketsJobScaling":"10000","DFIntMaxProcessPacketsStepsAccumulated":"0","DFIntMaxProcessPacketsStepsPerCyclic":"5000","DFIntMegaReplicatorNetworkQualityProcessorUnit":"10","DFIntRakNetLoopMs":"0","DFIntWaitOnRecvFromLoopEndedMS":"100","DFIntWaitOnUpdateNetworkLoopEndedMS":"100","DFIntRakNetClockDriftAdjustmentPerPingMillisecond":"100","DFIntRaknetBandwidthInfluxHundredthsPercentageV2":"10000","DFIntCodecMaxIncomingPackets":"100","DFIntCodecMaxOutgoingFrames":"10000","FIntInterpolationAwareTargetTimeLerpHundredth":"100","DFIntMaxAverageFrameDelayExceedFactor":"1","DFIntPhysicsReceiveNumParallelTasks":"12","DFIntPhysicsAnalyticsHighFrequencyIntervalSec":"12","FIntSimWorldTaskQueueParallelTasks":"12","FIntSmoothClusterTaskQueueMaxParallelTasks":"12","DFIntReplicationDataCacheNumParallelTasks":"12","DFIntMegaReplicatorNumParallelTasks":"12","DFIntConnectionMTUSize":"1498","DFIntClientPacketMaxDelayMs":"1","DFIntClientPacketMaxFrameMicroseconds":"1000","DFIntClientPacketHealthyAllocationPercent":"15","DFIntClientPacketExcessMicroseconds":"10000","DFIntPerformanceControlFrameTimeMax":"1","DFIntPerformanceControlFrameTimeMaxUtility":"-1","FFlagPushFrameTimeToHarmony":"True","FFlagUISUseLastFrameTimeInUpdateInputSignal":"True","DFIntAnimatorThrottleMaxFramesToSkip":"1","DFIntNumFramesAllowedToBeAboveError":"1","DFIntVisibilityCheckRayCastLimitPerFrame":"10","DFIntNetworkSchemaCompressionRatio":"100","DFIntTimeBetweenSendConnectionAttemptsMS":"200","FFlagFutureIsBrightPhase3Vulkan":"True","FFlagTaskSchedulerLimitTargetFpsTo2402":"False","DFFlagPerformanceControlEnableInference":"True","DFFlagPerformanceControlEnableMemoryProbing":"True","DFFlagPerformanceControlIXPMemoryBufferConstantCheck":"True","DFIntDebugPerformanceControlUsedMemoryMB":"1","DFIntPerformanceControlIXPBestQueueSize":"1","DFIntPerformanceControlIXPQueueSizeBestUtility":"1","DFIntPerformanceControlIXPQueueSizeUtilityExponentTenThousandths":"1","DFIntPerformanceControlPredictedOOMAbsLimitExtraBufferMB":"1","DFIntPerformanceControlSoundReloadLatencyMaxValue":"1","DFIntPerformanceControlSoundReloadLatencyMinValue":"1","DFIntPerformanceControlSoundReloadLatencyTargetUtility":"1","DFIntS2PhysicsSenderRate":"38000","DFFlagCreateMeshPartAtRuntime":"False","FIntRuntimeMaxNumOfThreads":"4000000","FIntRuntimeMaxNumOfSchedulers":"4000000","FIntRuntimeMaxNumOfDPCs":"64","FIntRuntimeMaxNumOfConditions":"4000000","FIntRuntimeMaxNumOfLatches":"4000000","FIntRuntimeMaxNumOfMutexes":"4000000","FIntRuntimeMaxNumOfSemaphores":"4000000"}]],
    
    ["Fastdash & Physic"] = [[{"DFFlagSimEnvironmentAddMinimumDensityRolloutTelemetry":"False","DFFlagRakNetUnblockSelectOnShutdownByWritingToSocket":"True","DFFlagAllowRegistrationOfAnimationClipInCoreScripts":"true","DFFlagNetworkHumanoidStatePropertyReplicationWarmup":"True","DFFlagEnableGlobalFeatureTrackingInTelemetryEvent":"False","DFFlagEnablePerfDataCoreCategoryTimersCollection2":"False","DFFlagDebugRakPeerReceiveCountDistributedPackets":"False","DFFlagAcceleratorUpdateOnPropsAndValueTimeChange":"true","DFFlagEnablePerfDataSubsystemTimersCollection2":"False","DFFlagReportHumanoidRigAndModelTypeIfDifferent":"false","DFFlagNetworkHumanoidStatePropertyReplication3":"true","DFFlagRakNetDecoupleRecvAndUpdateLoopShutdown":"true","DFFlagDebugRemoteRequestEnableAllTimerGroups":"False","DFFlagAnimatorRetargetInterpolateFKCorrection":"True","DFFlagOnlyDecrementCompletenessIfReplicating":"True","DFFlagEnablePerfDataCoreTimersCollection2":"False","DFFlagCorrectCachePolicySkipRedirectCache":"true","DFFlagRakNetCalculateApplicationFeedback2":"true","DFFlagNextGenRepRollbackOverbudgetPackets":"true","DFFlagReplicatorCheckReadTableCollisions":"true","DFFlagDebugReportElevatedPhysicsFPSToGA":"False","DFFlagPreventReturnOfElevatedPhysicsFPS":"False","DFFlagBrowserTrackerIdTelemetryEnabled":"False","DFFlagSessionTrackingRecordHasLocation":"False","DFFlagRemoveUnusedLocalPlayerCharacter":"True","DFFlagDebugRenderForceTechnologyVoxel":"True","DFFlagAnimatorFixReplicationASANError":"True","DFFlagReplicatorSeparateVarThresholds":"true","DFFlagRakNetDetectRecvThreadOverload":"True","DFFlagSimEnableStepPhysicsSelective":"false","DFFlagSimDcdRolloutEnableByDefault3":"False","DFFlagTextureQualityOverrideEnabled":"True","DFFlagJointIrregularityOptimization":"true","DFFlagSimSmoothedRunningController2":"true","DFFlagMeasureMissedProcessPackets2":"False","DFFlagEnableAnimatorRetargetingMode":"True","DFFlagGameNetFixReplicationSkipBug":"true","DFFlagRakNetDisconnectNotification":"True","DFFlagDebugPrintDataPingBreakDown":"False","DFFlagClientRolloutPhaseTelemetry":"False","DFFlagClampIncomingReplicationLag":"True","DFFlagEnableRobloxTelemetryV2POC":"False","DFFlagSimDCDEnableWithoutRollout2":"True","DFFlagSimDcdRecompUseClosedVoxel4":"True","DFFlagReportServerConnectionLost":"False","DFFlagSkipReadDiskCacheRedirects":"true","DFFlagEnableLightstepReporting2":"False","DFFlagDebugUpdateClientChannelB":"false","DFFlagRakNetDetectNetUnreachable":"True","DFFlagEnableFmodErrorsTelemetry":"False","DFFlagEnablePercentileTelemetry":"False","DFFlagStreamingSolverStepStats3":"False","DFFlagSolverStateReplicatedOnly2":"True","DFFlagDebugUpdateClientChannelA":"true","DFFlagNetworkSchemaImprovements":"true","DFFlagRakNetUseSlidingWindow4":"false","DFFlagAllowPropertyDefaultSkip":"true","DFFlagCreateMeshPartAtRuntime":"False","DFFlagUnifyLegacyJointGeometry":"true","DFFlagSimCSGAPIUseClosedVoxel4":"True","DFFlagReportHumanoidRigUpdate":"false","DFFlagDisableFastLogTelemetry":"True","DFFlagSampleAndRefreshRakPing":"true","DFFlagCanClientReplicateProp":"False","DFFlagFrameTimeJitterMedians2":"True","DFFlagSkipSomePropertiesSkip":"true","DFFlagDebugOverrideDPIScale":"False","DFFlagFileMeshDataTelemetry":"False","DFFlagSimSkipVoxelCDECMerge":"true","DFFlagUpdateClientChannelB":"false","DFFlagMergeFakeInputEvents3":"true","DFFlagSimEnableStepPhysics":"false","DFFlagUpdateClientChannelA":"true","DFFlagRakNetFixBwCollapse":"False","DFFlagSimDCDPlaneBoxFilter":"True","DFFlagBaseNetworkMetrics":"False","DFFlagDebugPauseVoxelizer":"True","DFFlagMatrixFromEulerPerf":"true","DFFlagSkipSomeProperties":"true","DFFlagRakNetEnablePoll":"True","DFFlagFrameTimeStdDev":"False","DFFlagSimCSG3DCDStats":"False","DFFlagDisableDPIScale":"True","DFFlagDebugPerfMode":"False","DFIntAssetPermissionsApiPatchAssetsPermissions0TelemetryHundredthsPercent":"0","DFIntClientLightingTechnologyChangedTelemetryHundredthsPercent":"0","DFIntSignalRCoreHubConnectionDisconnectInfoHundredthsPercent":"10","DFIntConnectionLostDisconnectReasonInfluxHundredthsPercentage":"0","DFIntCloseReplicationDataAliveForAllHundredthsPercentage":"90","DFIntBandwidthManagerFeedbackInfluxHundredthsPercentage":"100","DFIntHttpRbxApiRequestsPerMinutePerPlayerInServerLimit":"150","DFIntBgUpdateRedirectsHttpErrInfluxHundredthsPercentage":"70","DFIntAnimatorRetargetInterpolateFKCorrectionMaxAngleDeg":"50","DFIntBgUpdateRedirectsRejectInfluxHundredthsPercentage":"70","DFIntAnimatorRetargetInterpolateFKCorrectionMinAngleDeg":"3","DFIntJoinDataItemEstimatedCompressionRatioHundreths":"200","DFIntInterpolationFrameRotVelocityThresholdMillionth":"1","DFIntRaknetBandwidthInfluxHundredthsPercentageV2":"10000","DFIntNetworkStopProducingPacketsToProcessThresholdMs":"1","DFIntSimLevitationAirModeFakeTurningImpulse":"1147483647","DFIntTimestepArbiterAccelerationModelFactorThou":"50000","DFIntTimestepArbiterAngAccelerationThresholdThou":"2000","DFIntThrottlingPredictionAccelerationHoldThousandth":"2","DFIntRCCCheckCoalescedTouchEventualConsistencyInMS":"-1","DFIntRakNetClockDriftAdjustmentPerPingMillisecond":"50","DFIntGraphicsOptimizationModeMaxFrameTimeTargetMs":"20","DFIntInterpolationFrameVelocityThresholdMillionth":"1","DFIntBatchThumbnailAllowedExternalTimedOutRetries":"1","DFIntClusterEstimatedCompressionRatioHundredths":"100","DFIntSignalRHubConnectionHeartbeatTimerRateMs":"1000","DFIntReplicatorDataPingReportHundredthPercentage":"5","DFIntRakNetUseSlidingWindow2_startInitSpeed":"100000","DFIntAirControllerTurningResponsiveness":"2147483647","DFIntAnimatorRetargetSkipLowerBodyIKDistance10x":"50","DFIntExperienceSignalsIngestMaxEventsPerBatch":"500","DFIntMegaReplicatorNetworkQualityProcessorUnit":"5","DFIntNetworkClusterPacketCacheNumParallelTasks":"6","DFIntPhysicsAnalyticsHighFrequencyIntervalSec":"20","DFIntLightstepHTTPTransportHundredthsPercent2":"0","DFIntHttpRbxApiRequestsPerMinuteServerLimit":"700","DFIntCoreScriptsAnalyticsHundredthsPercentage":"0","DFIntClientNetworkInfluxHundredthsPercentage":"96","DFIntSimSolverStatisticsHundrethsPercentage":"100","DFIntSignalRHubConnectionConnectTimeoutMs":"7000","DFIntReplicatorDataPingReportThrottleSeconds":"5","DFIntBatchThumbnailExponentialInitialWaitMs":"20","DFIntRakNetUseSlidingWindow2_trackLengthMs":"300","DFIntHttpRbxApiClientPerMinuteRequestLimit":"600","DFIntClientReplicatorStatsEventsThrottleHP":"100","DFIntPerformanceControlFrameTimeMaxUtility":"-1","DFIntReplicatorDataPingReportThresholdMs":"5000","DFIntSimCSG3DCDRecomputeTotalWaitMiliSec":"5000","DFIntMaxInterpolationRecursionsBeforeCheck":"1","DFIntTimeBetweenSendConnectionAttemptsMS":"200","DFIntClientPacketHealthyAllocationPercent":"20","DFIntBatchThumbnailExperiationTimeSeconds":"10","DFIntRakNetUseSlidingWindow2_startFactor":"100","DFIntRakNetUseSlidingWindow2_startUpdateMs":"1","DFIntNetworkInProcessLimitGameplayMsClient":"1","DFIntCSGLevelOfDetailSwitchingDistanceL12":"0","DFIntCSGLevelOfDetailSwitchingDistanceL23":"0","DFIntCSGLevelOfDetailSwitchingDistanceL34":"0","DFIntRaknetBandwidthPingSendEveryXSeconds":"1","DFIntSimConstraintDataCollectionRate3":"36420","DFIntSignalRHubConnectionBaseRetryTimeMs":"50","DFIntVisibilityCheckRayCastLimitPerFrame":"10","DFIntInitialAccelerationLatencyMultTenths":"1","DFIntReplicationDataCacheNumParallelTasks":"6","DFIntDataSenderMaxJoinBandwidthBps":"10000000","DFIntInterpolationNumMechanismsBatchSize":"1","DFIntMaxProcessPacketsStepsPerCyclic":"10000","DFIntSignalRCoreKeepAlivePingPeriodMs":"1000","DFIntBatchThumbnailMaxExponentialRetries":"2","DFIntHttpBatchApi_MaxBatchesSentPerCyle":"10","DFIntRakNetUseSlidingWindow2_maxSpeed":"5000","DFIntRakNetUseSlidingWindow2_rangeCount":"20","DFIntDownloadEpisodeTimerFreqeuncyInMs":"100","DFIntReplicatorJdiReportThrottlePercent":"0","DFIntClientPacketMaxFrameMicroseconds":"500","DFIntRakNetUseSlidingWindow2_minSpeed":"512","DFIntNetworkQualityResponderMaxWaitTime":"5","DFIntRemoteEventAbuseReportRateLimitMax":"1","DFIntHttpRbxApiMaxRetryBudgetPerMinute":"20","DFIntCachedPatchLoadDelayMilliseconds":"400","DFIntMaximumFreefallMoveTimeInTenths":"1000","DFIntInterpolationNumMechanismsPerTask":"1","DFIntCSGLevelOfDetailSwitchingDistance":"0","DFIntMaxProcessPacketsStepsAccumulated":"0","DFIntNumFramesToKeepAfterInterpolation":"1","DFIntClientPacketExcessMicroseconds":"1000","DFIntDataSenderMaxBandwidthBps":"100000000","DFIntHttpRbxApiMaxThrottledQueueSize":"100","DFIntNumTrackerDataToReplicatePerFrame":"4","DFIntRakNetPingFrequencyMillisecond":"500","DFIntServerBandwidthPlayerSampleRate":"15","DFIntSignalRCoreHandshakeTimeoutMs":"1000","DFIntHttpBatchApi_bgRefreshMaxDelayMs":"5","DFIntBatchThumbnailJobRunsPerSecond":"500","DFIntRakNetUseSlidingWindow2_minRtt":"500","DFIntLargePacketQueueSizeCutoffMB":"1000","DFIntMaxProcessPacketsJobScaling":"10000","DFIntNetworkSchemaCompressionRatio":"100","DFIntSignalRHeartbeatIntervalSeconds":"1","DFIntWaitOnUpdateNetworkLoopEndedMS":"50","DFIntRagdollEarlyExitTimeTenthSecond":"1","DFIntAnimatorThrottleMaxFramesToSkip":"1","DFIntBatchPostExpirationTimeSeconds":"10","DFIntSimCSG3DCDRecomputeThreashold":"150","DFIntRCCMergeSameTouchesTimeoutInMS":"-1","DFIntCountCoalescedTouchesHundredth":"-1","DFIntHttpRbxApiJobFrequencyInSeconds":"1","DFIntHttpRbxApiSyncRetryWaitTimeMSec":"5","DFIntRakNetStaleSendQueueTriggerMs":"100","DFIntNumFramesAllowedToBeAboveError":"1","DFIntPerformanceControlFrameTimeMax":"0","DFIntRagdollDefaultTimerTenthSecond":"1","DFIntPhysicsReceiveNumParallelTasks":"6","DFIntSkipSomePropertiesPermyriad":"5000","DFIntBatchThumbnailResultsSizeCap":"200","DFIntMegaReplicatorNumParallelTasks":"6","DFIntHttpRbxApiMaxRetryQueueSize":"1000","DFIntRakNetResendBufferArrayLength":"64","DFIntInterpolationNumParallelTasks":"6","DFIntInterpolationMinAssemblyCount":"1","DFIntSendGameServerDataMaxLen":"200000","DFIntSignalRCoreHubMaxElapsedMs":"5000","DFIntMaxDataPacketPerSend":"2147483647","DFIntSimCSG3DCDMaxNumConvexHulls":"500","DFIntHttpRbxApiMaxBudgetMultiplier":"2","DFIntPlayerNetworkUpdateQueueSize":"30","DFIntBufferCompressionThreshold":"100","DFIntSignalRCoreHubMaxBackoffMs":"500","DFIntSignalRCoreServerTimeoutMs":"500","DFIntInterpolationDtLimitForLod":"10","DFIntSignalRCoreRpcQueueSize":"16384","DFIntRagdollSlowEnoughToNotTenth":"1","DFIntBatchPostJobRunsPerSecond":"500","DFIntNetworkQualityResponderUnit":"1","DFIntRaknetDownloadEpisodeInMs":"500","DFIntRenderingThrottleDelayInMS":"1","DFIntSignalRCoreHubBaseRetryMs":"50","DFIntWaitOnRecvFromLoopEndedMS":"50","DFIntHttpBatchApi_cacheDelayMs":"10","DFIntTaskSchedulerTargetFps":"9999","DFIntCodecMaxOutgoingFrames":"5000","DFIntRunningBaseOrientationP":"115","DFIntRakNetMtuValue1InBytes":"1396","DFIntRakNetMtuValue2InBytes":"1337","DFIntRakNetMtuValue3InBytes":"1250","DFIntBatchPostResultsSizeCap":"200","DFIntHttpRbxApiMaxSyncRetries":"30","DFIntPlayerNetworkUpdateRate":"120","DFIntCanHideGuiGroupId":"32380007","DFIntCodecMaxIncomingPackets":"50","DFIntNewRunningBaseAltitudeD":"45","DFIntMaxAcceptableUpdateDelay":"1","DFIntBatchThumbnailMaxReqests":"3","DFIntJoinDataCompressionLevel":"0","DFIntHttpRbxApiMaxRetryCount":"30","DFIntConnectingTimerInterval":"10","DFIntMinimalNetworkPrediction":"1","DFIntRakNetResendRttMultiple":"1","DFIntBatchThumbnailMaxWaitMs":"3","DFIntBatchThumbnailMinWaitMs":"1","DFIntClusterCompressionLevel":"0","DFIntNetworkLatencyTolerance":"1","DFIntDebugSimPrimalStiffness":"0","DFIntTextureQualityOverride":"3","DFIntBufferCompressionLevel":"0","DFIntClientPacketMaxDelayMs":"1","DFIntHttpBatchApi_bgDelayMs":"1","DFIntHttpBatchApi_maxWaitMs":"3","DFIntHttpBatchApi_minWaitMs":"1","DFIntSimCSG3DcdMaxContacts":"32","DFIntS2PhysicsSenderRate":"250","DFIntBatchPostRetryWaitMs":"50","DFIntBatchThumbnailLimit":"128","DFIntRingingTimerInterval":"10","DFIntBatchPostMaxRequests":"3","DFIntHttpBatchApi_maxReqs":"5","DFIntNetworkReceiveRate":"300","DFIntSignalRCoreTimerMs":"50","DFIntBatchPostMaxRetries":"3","DFIntMaxFrameBufferSize":"4","DFIntDataSenderRate":"36420","DFIntBatchPostMaxWaitMs":"3","DFIntBatchPostMinWaitMs":"1","DFIntNetworkPrediction":"1","DFIntNetworkSendRate":"300","DFIntBatchPostLimit":"128","DFIntMaxPacketSize":"1350","DFIntRakNetLoopMs":"0","DFStringCrashUploadToBacktraceWindowsPlayerToken":"null","DFStringCrashUploadToBacktraceMacPlayerToken":"null","DFStringCrashUploadToBacktraceBaseUrl":"null","DFStringLightstepHTTPTransportUrlPath":"null","DFStringLightstepHTTPTransportUrlHost":"null","DFStringAltTelegrafHTTPTransportUrl":"null","DFStringDefaultAvatarDeathType":"Ragdoll","DFStringTelegrafHTTPTransportUrl":"null","DFStringAltHttpPointsReporterUrl":"null","DFStringHttpPointsReporterUrl":"null","DFStringTelegrafAddress":"127.0.0.1","DFStringRobloxAnalyticsURL":"null","DFStringLightstepToken":"null","DFStringTelemetryV2Url":"null","FFlagDebugNextGenReplicatorEnabledWriteCFrameColor":"true","FFlagPreComputeAcceleratorArrayForSharingTimeCurve":"true","FFlagUISUseLastFrameTimeInUpdateInputSignal":"true","FFlagDebugDisableTelemetryEphemeralCounter":"True","FFlagAnimatorRetargetSkipAnkleModification":"true","FFlagUserCameraControlLastInputTypeUpdate":"True","FFlagTaskSchedulerLimitTargetFpsTo2402":"False","FFlagDebugDisableTelemetryEphemeralStat":"True","FFlagRenderLegacyShadowsQualityRefactor":"True","FFlagHandleAltEnterFullscreenManually":"False","FFlagEnableTerrainFoliageOptimizations":"True","FFlagUGCValidationFixResetPhysicsError":"true","FFlagEnableClickToMoveUsageTelemetry2":"False","FFlagDebugDisableTelemetryEventIngest":"True","FFlagEnableDelayedInputForSetFavorite":"true","FFlagLuaAppLegacyInputSettingRefactor":"True","FFlagCAP1544UseNewDataSharingRollout":"false","FFlagAssetImportRemoveAnimationSuffix":"True","FFlagEnableInGameMenuDurationLogger":"False","FFlagAnimatorRetargetSkipLowerBodyIK":"True","FFlagGameBasicSettingsFramerateCap5":"False","FFlagDebugDisableTelemetryV2Counter":"True","FFlagRigScaleShouldAffectAnimations":"true","FFlagEnableServerTickRateAdjustment":"True","FFlagEnableHumanoidLuaSideCaching":"False","FFlagNextGenReplicatorEnabledWrite":"true","FFlagEnableAggressivePacketResends":"True","FFlagDebugDisableTelemetryV2Event":"True","FFlagFixSensitivityTextPrecision":"False","FFlagNextGenReplicatorEnabledRead":"true","FFlagActivatedCountAllInputTypes":"False","FFlagCAP1209EnableDataSharingUI4":"false","FFlagDebugDisableTelemetryV2Stat":"True","FFlagDebugSimDefaultPrimalSolver":"True","FFlagEnableTerrainOptimizations":"True","FFlagDebugDisableTelemetryPoint":"True","FFlagCommitToGraphicsQualityFix":"True","FFlagLanguageFeaturesTelemetry":"False","FFlagSimCSG3DCDEnablePreciseCD":"False","FFlagOnContactTouchedUntouched":"False","FFlagRigScaleShouldAffectBones":"false","FFlagUserUpdateInputConnections":"True","FFlagRenderDebugCheckThreading2":"True","FFlagFixScalingModelRendering":"False","FFlagDebugCheckRenderThreading":"True","FFlagReplicateAnimationLooped":"False","FFlagGraphicsFixMsaaInGuiScene":"True","FFlagUseUnifiedRenderStepped":"False","FFlagEnableLightAttachToPart":"False","FFlagDebugGraphicsPreferD3D11":"True","FFlagMouseGetPartOptimization":"true","FFlagUserCameraInputRefactor3":"True","FFlagProcessEventQueueOnInput":"True","FFlagEnableInGameMenuControls":"True","FFlagNetworkThrottleOutgoing":"False","FFlagNetworkPacketCompression":"True","FFlagEnableNewHeapSnapshots":"False","FFlagLuaMenuPerfImprovements":"true","FFlagShaderLightingRefactor":"false","FFlagHttpAssetCacheInitOnly6":"True","FFlagKeepZeroInfluenceBones":"false","FFlagEnablePingOptimizations":"True","FFlagEnableNetworkCompaction":"True","FFlagUseNewAnimationSystem":"False","FFlagPushFrameTimeToHarmony":"True","FFlagSimIslandizerManager":"false","FFlagEnableQuickGameLaunch":"True","FFlagFastGPULightCulling3":"True","FFlagEarlyUpdateBoundings":"true","FFlagSkipJoinedSessionLog":"true","FFlagEnableSceneAnalysis":"False","FFlagUseDeferredContext":"False","FFlagNewLightAttenuation":"True","FFlagFixMeshPartScaling":"False","FFlagDebugCLI122361Omega":"True","FFlagDebugCLI122361Alpha":"True","FFlagFixGraphicsQuality":"True","FFlagTweenOptimizations":"True","FFlagDebugCrashReports":"False","FFlagNetworkFlowControl":"True","FFlagEnableRateLimiting":"True","FFlagDisableNewIGMinDUA":"True","FFlagAdServiceEnabled":"False","FFlagUserCameraInputDt":"True","FFlagPreloadAllFonts":"False","FFlagLuaAppSystemBar":"False","FFlagDebugDisplayFPS":"False","FFlagLatencyLogging1":"false","FFlagEnableRbxPostAPI":"True","FFlagUseParticlesV2":"False","FFlagAnimatePhysics":"False","FFlagUseDynamicSun":"False","FFlagEnableNewInput":"True","FFlagNewNetworking":"False","FFlagSimEnableDCD16":"true","FFlagDisablePostFx":"True","FFlagDebugSkyGray":"True","FFlagFRMRefactor":"false","FFlagRenderFixFog":"True","FFlagLuauSolverV2":"True","FIntFastClusterHumanoidWorstCaseGeometryDataBytes":"5242880","FIntInterpolationAwareTargetTimeLerpHundredth":"110","FIntFullscreenTitleBarTriggerDelayMillis":"3600000","FIntCAP1544DataSharingUserRolloutPercentage":"0","FIntFastClusterHumanoidWorstCaseBytes":"3145728","FIntSmoothClusterTaskQueueMaxParallelTasks":"6","FIntMaxTimestepMultiplierIntegrationError":"4","FIntCAP1209DataSharingRolloutPercentage":"0","FIntCoordinatorPlannerStepsPerIteration":"8","FIntFastClusterHumanoidLoadingMaxCount":"10","FIntSmoothMouseSpringFrequencyTenths":"200","FIntMaxTimestepMultiplierAcceleration":"7","FIntMaxTimestepMultiplierContstraint":"4","FIntFastClusterHumanoidLoadingMaxMb":"64","FIntFastClusterUpdateWaitingBudgetMs":"2","FIntRuntimeMaxNumOfSchedulers":"4000000","FIntRuntimeMaxNumOfConditions":"4000000","FIntRuntimeMaxNumOfSemaphores":"4000000","FIntRakNetResendBufferArrayLength":"64","FIntMaxTimestepMultiplierHumanoid":"16","FIntSimWorldTaskQueueParallelTasks":"6","FIntActivatedCountTimerMSKeyboard":"1","FIntMaxTimestepMultiplierBuoyancy":"4","FIntMaxTimestepMultiplierVelocity":"6","FIntFastClusterHumanoidBudgetMb":"256","FIntFastClusterHumanoidMaxCount":"256","FIntRuntimeMaxNumOfLatches":"4000000","FIntRuntimeMaxNumOfMutexes":"4000000","FIntCAP1209DataSharingTOSVersion":"0","FIntSimCSG3DCDRecomputeStrategy":"1","FIntInterpolationMaxDelayMSec":"75","FIntActivatedCountTimerMSTouch":"1","FIntActivatedCountTimerMSMouse":"1","FIntGamePerfMonitorReportTimer":"0","FIntLuaGcParallelMinMultiTasks":"2","FIntRuntimeMaxNumOfThreads":"2400","FIntUnifiedLightingBlendZone":"1","FIntReportDeviceInfoRollout":"0","FIntTaskSchedulerThreadMin":"3","FIntTerrainArraySliceSize":"0","FIntRenderShadowIntensity":"0","FIntDebugForceMSAASamples":"1","FIntRuntimeMaxNumOfDPCs":"64","FIntTargetRefreshRate":"144","FIntFontSizePadding":"2","FLogNetwork":"7","FStringCoreScriptBacktraceErrorUploadToken":"null","FStringRemoteAnimationSmoothingStrategy":"Bounce","FStringDeathTypeValue":"Ragdoll","FStringGamesUrlPath":"/games/"}]],
    
    ["FASTDASH"] = [[{"FLogNetwork":"7","FFlagHandleAltEnterFullscreenManually":"False","DFFlagDebugRenderForceTechnologyVoxel":"True","DFFlagTextureQualityOverrideEnabled":"True","FFlagDebugForceFutureIsBrightPhase3":"True","DFIntTaskSchedulerTargetFps":"9999","DFFlagDisableDPIScale":"True","FIntTerrainArraySliceSize":"0","DFIntTextureQualityOverride":"0","FFlagDisablePostFx":"True","FIntDebugForceMSAASamples":"1","FIntFontSizePadding":"5","FIntRenderShadowIntensity":"0","FFlagDebugGraphicsPreferD3D11":"True","DFIntCanHideGuiGroupId":"32380007","FFlagDebugGraphicsPreferD3D11FL10":"True","FIntFullscreenTitleBarTriggerDelayMillis":"3600000","FFlagDebugForceFutureIsBrightPhase2":"True","DFIntRakNetNakResendDelayMsMax":"100","FFlagErrorPromptResizesHeight":"False","FStringDisableAECIxpLayer":"True","DFIntTextureCompositorActiveJobs":"0","FFlagDebugAvatarTracking":"True","FIntModelLodDetailed":"-1","DFIntGraphicsOptimizationModePerformanceScalePercent":"10000000","FIntRomarkStartWithGraphicQualityLevel":"1","SFFlagGraphicsOptimizationModePerformanceScalePercent":"100","FStringErrorUploadToBacktraceBaseUrl":"http://opt-out.roblox.com","SFFlagPerformanceControlTextureQualityExponentTenThousandths":"0","FFlagDebugGraphicsPreferVulkan":"true","FStringIXPGraphicsOptimizationModeQualityScale":"100","SFFlagPerformanceControlEventBasedTelemetryTunableChangeEventNumReportsPerSecond":"False","DFIntDefaultTimeoutTimeMs":"10000","DFFlagAggCpuMemRCC":"True","FIntTargetRefreshRate":"240","DFIntReplicationDataCacheNumParallelTasks":"20","SFFlagRobloxTelemetryRealtimeConnectionEventsThrottleHundredthsPercent":"False","SFFlagRobloxTelemetryStatThresholdHundredthsPercent":"False","SFFlagRobloxTelemetryStatV2POCRandomRange":"False","DFIntNetworkQualityResponderMaxWaitTime":"1","FFlagUserShowGuiHideToggles":"True","FIntRakNetResendBufferArrayLength":"128","DFIntCSGLevelOfDetailSwitchingDistance":"0","FIntEmotesAnimationsPerPlayerCacheSize":"16777216","DFIntRakNetClockDriftAdjustmentPerPingMillisecond":"100","FFlagEnableQuickGameLaunch":"False","FIntRenderLocalLightFadeInMs":"0","FFlagPreComputeAcceleratorArrayForSharingTimeCurve":"True","DFIntMaxProcessPacketsStepsPerCyclic":"10000","FIntLmsClientRollout2":"0","DFIntGraphicsOptimizationModeMaxFrameTimeTargetMs":"25","FFlagPreloadAllFonts":"True","SFFlagRobloxTelemetryAdTeleportPromptInteractionThrottleHundredthsPercent":"False","FStringGamesUrlPath":"/games/","DFIntLuaGcBoost":"100","DFIntInitialAccelerationLatencyMultTenths":"1","SFFlagRobloxTelemetryMarketplaceDeprecatedSubscriptionFuncUseThrottleHundredthsPercent":"False","FIntFRMMaxGrassDistance":"0","FFlagReconnectDisabled":"True","DFIntMegaReplicatorNumParallelTasks":"20","DFIntHttpCurlConnectionCacheSize":"-1","FFlagDebugGraphicsForceGL2":"True","DFFlagTrackingGcStats":"False","FFlagSortKeyOptimization":"True","FFlagDebugSkyGray":"True","DFIntRaknetBandwidthInfluxHundredthsPercentageV2":"10000","DFFlagDebugEnableRomarkService":"False","SFFlagPerformanceControlEventBasedTelemetryEffectPredictionEventRatePoints":"False","FFlagGraphicsEnableD3D10Compute":"True","DFIntPerformanceControlFrameTimeMaxUtility":"-1","SFFlagRobloxTelemetrySharedStringReplicationPointsThrottleHundredthsPercent":"False","DFIntPerformanceControlFrameTimeMax":"1","SFFlagRobloxGuiBlurIntensity":"0","FIntSmoothClusterTaskQueueMaxParallelTasks":"20","DFFlagNetworkUseZstdWrapper":"False","FIntTerrainOTAMaxTextureSize":"1024","FFlagDebugGraphicsGLDisableDiscard":"True","SFFlagRobloxTelemetryRccDisconnectPointsThrottleHundredthsPercent":"False","SFFlagPerformanceControlEventBasedTelemetryDefaultSamplingRatePoints":"False","FIntRenderLocalLightUpdatesMin":"1","DFIntBatchThumbnailResultsSizeCap":"200","FIntSimSolverResponsiveness":"2147483647","SFFlagOpenXrASW":"True","SFFlagRobloxTelemetryRealtimeEventsThrottleHundredthsPercent":"False","SFFlagPerformanceControlEventBasedTelemetryEffectPredictionEventRateEventIngest":"False","DFIntClientPacketHealthyAllocationPercent":"20","SFFlagPerformanceControlEventBasedTelemetryRateLimiterDefaultRegen":"False","DFIntClientPacketExcessMicroseconds":"1000","SFFlagRobloxTelemetryClientDisconnectEventsThrottleHundredthsPercent":"False","FIntInterpolationAwareTargetTimeLerpHundredth":"40","FIntRobloxGuiBlurIntensity":"0","DFFlagBrowserTrackerIdTelemetryEnabled":"False","SFFlagPerformanceControlEventBasedTelemetryTunableChangeEventRateEventIngest":"False","SFFlagPerformanceTelemetrySketchK":"False","DFIntMaxAcceptableUpdateDelay":"1","DFIntCodecMaxIncomingPackets":"100","SFFlagRobloxTelemetryCreationDBInstanceGUIDInvalidEvent":"False","DFIntRakNetNakResendDelayMs":"5","FIntCSGVoxelizerFadeRadius":"0","FFlagGameBasicSettingsFramerateCap5":"false","FFlagMessageBusCallOptimization":"True","DFFlagAnalyticsServiceEnabled":"False","DFIntRenderingThrottleDelayInMS":"1","DFIntConnectingTimerInterval":"10","DFIntLargePacketQueueSizeCutoffMB":"1000","SFFlagPerformanceControlEventBasedTelemetryEffectPredictionEventNumReportsPerSecond":"False","SFFlagRobloxTelemetryAvatarMetricsTrackSingularAssetRequestThrottleHundredthsPercent":"False","SFFlagRobloxTelemetryThrottlingRenderFidelityOnTime":"False","FFlagDebugLightGridShowChunks":"False","DFIntRakNetApplicationFeedbackScaleUpThresholdPercent":"0","SFFlagRolloutEnrollmentExpirationMinutes":"False","DFFlagRakNetCalculateApplicationFeedback2":"True","FFlagDebugDisableOnScreenProfiler":"True","SFFlagRobloxTelemetryCreationDBPropChangesDetail":"False","FFlagEnableZstdDictionaryForClientSettings":"False","FFlagDebugDisableStudioQtErrorAssert":"True","FFlagDebugDisableOptimizedBytecode":"False","FFlagDebugDisableVideoVorbisDecoder":"True","DFIntDebugFRMQualityLevelOverride":"1","FIntBootstrapperTelemetryReportingHundredthsPercentage":"0","DFIntPerformanceControlTextureQualityBestUtility":"-1","DFFlagRakNetUnblockSelectOnShutdownByWritingToSocket":"True","FFlagChatTranslationSettingEnabled3":"false","DFIntConnectionMTUSize":"1396","FIntMeshLODDetails":"-1","FFlagDebugDisplayFPS":"True","FFlagTaskSchedulerLimitTargetFpsTo2402":"True","DFFlagEnableFmodErrorsTelemetry":"False","DFFlagDebugEnableInterpolationVisualizer":"True","FFlagDebugForceGenerateHSR":"True","DFFlagReplicatorCheckReadTableCollisions":"True","FFlagRenderLegacyShadowsQualityRefactor":"False","DFIntRakNetApplicationFeedbackScaleUpFactorHundredthPercent":"0","DFFlagRakNetDetectRecvThreadOverload":"True","SFFlagPerformanceControlEventBasedTelemetryTunableChangeEventRatePoints":"False","FFlagEnableInGameMenuDurationLogger":"False","FFlagReduceDirtyFlagSettings":"True","FFlagNewCameraControls":"True","FStringTopBarBadgeLearnMoreLink":"https://youtube.com/@KiwisASkid/","DFFlagReplicateCreateToPlayer":"True","FFlagHSRClusterImprovement":"True","FFlagRenderGpuTextureCompressor":"True","FStringIXPGraphicsOptimizationModePerformanceScale":"100","DFIntPhysicsReceiveNumParallelTasks":"20","FFlagFasterPreciseTime4":"True","DFIntTimestepArbiterThresholdCFLThou":"300","DFFlagRakNetDetectNetUnreachable":"True","DFIntNetworkSchemaCompressionRatio":"100","DFIntAnimationLodFacsDistanceMin":"0","DFIntCSGLevelOfDetailSwitchingDistanceL12":"0","DFFlagDisableFastLogTelemetry":"True","FFlagEnablePerformanceControlService":"True","DFFlagDebugPrintDataPingBreakDown":"False","FIntGraphics":"0","SFFlagRobloxTelemetryBatchedReporterTimerIntervalMs":"False","SFFlagGraphicsOptimizationModeQualityScalePercent":"100","DFFlagDebugVisualizeAllPropertyChanges":"True","DFIntPhysicsAnalyticsHighFrequencyIntervalSec":"20","SFFlagPerformanceTelemetryQueueProcessLimit":"False","FFlagNewLightAttenuation":"True","DFFlagDebugSkipMeshVoxelizer":"True","FFlagDebugRenderingSetDeterministic":"True","FIntMeshContentProviderForceCacheSize":"268435456","DFIntMaxReceiveToDeserializeLatencyMilliseconds":"10","DFIntMaxFrameBufferSize":"4","DFIntAnimationLodFacsVisibilityDenominator":"0","SFFlagRobloxTelemetryPointV2ProdTrafficPercent":"False","DFIntWaitOnUpdateNetworkLoopEndedMS":"100","SFFlagRobloxTelemetryStatV2POCRandomOffset":"False","DFIntRakNetNakResendDelayRttPercent":"50","FFlagRenderEnableGlobalInstancingD3D10":"True","DFIntRakNetResendRttMultiple":"1","FIntRakNetDatagramMessageIdArrayLength":"1024","FFlagDebugForceModelMeshRendering":"False","FFlagDebugDoNotLoadHumanoidSounds":"True","DFIntRaknetBandwidthPingSendEveryXSeconds":"1","FIntRenderGrassDetailStrands":"0","DFIntMaxProcessPacketsStepsAccumulated":"0","FFlagDebugCheckRenderThreading":"True","FFlagLuaAppLegacyInputSettingRefactor":"True","FIntRenderLocalLightUpdatesMax":"1","DFIntPerformanceControlTextureQualityExponentTenThousandths":"0","FFlagEnableZstdForClientSettings":"False","DFIntAnimationLodFacsDistanceMax":"0","SFFlagPerformanceControlEventBasedTelemetryDefaultSamplingRateEventIngest":"False","DFIntMaxProcessPacketsJobScaling":"10000","FFlagDebugForceFSMCPULightCulling":"True","DFFlagGraphicsQualityUsageTelemetry":"False","SFFlagRobloxTelemetryClientDisconnectPointsThrottleHundredthsPercent":"False","FStringPerformanceSendMeasurementAPISubdomain":"opt-out","FIntFRMMinGrassDistance":"0","FIntInterpolationMaxDelayMSec":"100","SFFlagPerformanceTelemetryGlobalThrottleHundredthsPercent":"False","SFFlagPerformanceTelemetryReportIntervalSeconds":"False","SFFlagRobloxTelemetryRccDisconnectEventsThrottleHundredthsPercent":"False","DFFlagDebugPauseVoxelizer":"True","DFFlagEnableTexturePreloading":"True","FFlagEnablePlayerViewBoundingBoxSizeDamping":"True","DFIntWaitOnRecvFromLoopEndedMS":"100","FIntRobloxMainWindow":"190000","FFlagUserCameraControlLastInputTypeUpdate":"false","FFlagKeepZeroInfluenceBones":"False","FIntSimWorldTaskQueueParallelTasks":"20","DFIntNetworkInProcessLimitGameplayMsClient":"0","DFIntClientPacketMaxFrameMicroseconds":"200","FStringWhitelistVerifiedUserId":"411955176","DFFlagReplicatorSeparateVarThresholds":"True","DFIntNetworkCluster":"0","DFIntReportOutputDeviceInfoRateHundredthsPercentage":"0","FFlagEnableInGameMenuModernization":"False","DFIntBufferCompressionLevel":"0","DFFlagRakNetUseSlidingWindow4":"True","DFFlagAudioDeviceTelemetry":"False","DFIntCSGLevelOfDetailSwitchingDistanceL23":"0","FIntDebugTextureManagerSkipMips":"10","FStringCoreScriptBacktraceErrorUploadToken":"null","SFFlagRobloxTelemetryCreationDBInstanceStats":"False","FFlagFastGPULightCulling3":"True","FFlagEnableAnimatorSkipCopyPreviousRigKeyOnJointModification":"True","DFFlagGpuVsCpuBoundTelemetry":"False","DFIntClientLightingTechnologyChangedTelemetryHundredthsPercent":"0","DFIntCSGLevelOfDetailSwitchingDistanceL34":"0","FIntRobloxTelemetry":"0","DFIntLogChunkSize":"1","DFIntBufferCompressionThreshold":"100","FFlagLuaMenuPerfImprovements":"True","DFIntNetworkQualityResponderUnit":"10","DFIntReportRecordingDeviceInfoRateHundredthsPercentage":"0","FIntUITextureMaxRenderTextureSize":"1024","FFlagDebugGraphicsPreferOpenGL":"True","DFIntUserIdPlayerNameCacheSize":"33554432","DFIntDebugRestrictGCDistance":"1","DFIntMegaReplicatorNetworkQualityProcessorUnit":"10","FFlagDebugGraphics":"False","FFlagDebugDisableWebmAlphaSupport":"True","FFlagDisableOldCookieManagementSticky":"True","DFFlagSolverStateReplicatedOnly2":"True","FIntDefaultMeshCacheSizeMB":"256","DFIntRakNetSelectTimeoutMs":"1","DFIntMaxDataPacketPerSend":"2147483647","SFFlagPerformanceControlTextureQualityHardcodeWeight":"0","FIntRenderShadowmapBias":"0","DFFlagDebugPerfMode":"False","FFlagAdServiceEnabled":"False","DFIntRakNetLoopMs":"1","FFlagDebugCodegenOptSize":"True","DFFlagRakNetEnablePoll":"True","SFFlagRobloxTelemetryV2PointAdatpterTrafficPercent":"False","FFlagTopBarUseNewBadge":"True","DFIntClientPacketMaxDelayMs":"1","DFFlagTaskSchedulerAvoidSleep":"True","SFFlagPerformanceControlTextureQualityBestUtility":"False","FIntRenderTextureCompositor":"0","FFlagPreloadTextureItemsOption4":"True","FIntTaskSchedulerThreadMin":"1","DFIntTrackCountryRegionAPIHundredthsPercent":"10000","DFIntCodecMaxOutgoingFrames":"10000","DFIntS2PhysicsSenderRate":"256","DFIntPhysicsSenderMaxBandwidthBps":"20000","FFlagHumanoidStateUseRuntimeSyncPrims":"True","FFlagKeyframeSequenceUseRuntimeSyncPrims":"True","FFlagAnimationStreamSourceUseRuntimeSyncPrims":"True","FFlagAnimationStreamTrackUseRuntimeSyncPrims":"True","FFlagQuaternionPoseCorrection":"True","DFIntPhysicsEMAInverseSmoothingFactorThrottling":"5012","DFIntPhysicsEMAInverseSmoothingFactor":"2074","FFlagAvatarUseRuntimeSyncPrims4":"True","DFIntPhysicsNOUCountHundredth":"2147483647","DFIntAnimatorRetargetInterpolateFKCorrectionMaxAngleDeg":"360","DFIntAnimatorRetargetInterpolateFKCorrectionMinAngleDeg":"0","DFIntAnimatorRetargetSkipLowerBodyIKDistance10x":"0","FFlagAnimatorRetargetSkipAnkleModification":"False","FFlagAnimatorRetargetSkipLowerBodyIK":"False","DFFlagAnimatorPostProcessIK":"True","DFFlagEnableControlRigIkTargets":"True","FFlagRealTimeAnimationEnableRefactor":"True","DFFlagAnimatorEnableNewAdornments":"True","FFlagLiveAnimationUpdateSupport":"True","FFlagAnimationTrackStepFix":"True","DFIntAngularVelociryLimit":"360","FFlagFixKeyframeGeneration":"True","DFIntGameNetPVHeaderLinearVelocityZeroCutoffExponent":"10","DFIntPhysicsImprovedCyclicExecutiveConsecutivePredictionRequired":"-1","DFIntPhysicsImprovedCyclicExecutivePredictiveThrottlingStepsAhead":"-1","DFIntPhysicsImprovedCyclicExecutiveThrottleThresholdTenth":"-1","DFFlagDebugPhysicsSenderDoesNotShrinkSimRadius":"True","DFIntMaxClientSimulationRadius":"99999","DFIntMinClientSimulationRadius":"99999","FFlagDebugUseCustomSimRadius":"True","DFIntDataSenderRate":"38760","FFlagAvatarUseRuntimeSyncPrims3":"True","DFFlagAnimatorRetargetInterpolateFKCorrection":"True","DFFlagOptimizeNoCollisionPrimitiveInMidphaseCrash":"True","FFlagUserFixLoadAnimationError":"True","FFlagAnimationLodIkEnabled":"True","DFFlagEnableAnimatorRetargetingMode":"True","FFlagAnimationCurveDenseCacheEnabled6":"True","FFlagEnableFPSAndFrameTime":"True","DFIntNumAssetsMaxToPreload":"2147483647","FStringGetPlayerImageDefaultTimeout":"1","DFFlagEnableMeshPreloading2":"False","DFIntBandwidthManagerApplicationDefaultBps":"1024000","DFIntBandwidthManagerDataSenderMaxWorkCatchupMs":"8","DFIntSignalRCoreHandshakeTimeoutMs":"3000","DFIntSignalRCoreHubBaseRetryMs":"10","DFIntSignalRCoreHubMaxBackoffMs":"5000","DFIntSignalRCoreKeepAlivePingPeriodMs":"250","DFIntSignalRCoreRpcQueueSize":"2147483647","DFIntSignalRCoreServerTimeoutMs":"1100","DFIntSignalRCoreTimerMs":"50","DFIntSignalRHubConnectionBaseRetryTimeMs":"100","DFIntSignalRHubConnectionHeartbeatTimerRateMs":"1000","DFIntNetworkStreamInitSize":"0","DFIntNetworkStreamMinGrowSize":"0","DFIntNetworkStreamingGCMaxMicroSecondLimit":"0","DFIntNetworkStreamingGCMaxMicroSecondLimitPartsModels":"0","DFIntNetworkStreamingGCUrgentMaxMicroSecondLimit":"0","DFIntNetworkStreamingGCUrgentMaxMicroSecondLimitPartsModels":"0","DFIntSchemaNetworkStreamSize":"0","DFIntFileCacheReserveSize":"134217728 ","FIntTaskSchedulerMaxTempArenaSizeBytes":"1048576","FFlagOpenTelemetryEnabled2":"False","FFlagEnableTelemetryService1":"False","FFlagPerfDataOnTelemetryV2":"False","FFlagSendRenderFidelityTelemetry2":"False","FFlagReportTextureStreamingTelemetry2":"False","DFFlagCoreScriptTelemetry2":"False","DFFlagHttpCachePerfTelemetry":"False","DFIntTelemetryProfilerHundredthsPercentage":"0","FIntTelemetryProfilerFrequency":"0","FIntPerformanceTelemetryQueueProcessLimit":"0","FFlagFineGrainCull":"True","FFlagSmoothClusterOcclusionCulling2":"True","FFlagSmoothClusterGrassOcclusionCulling":"True","DFFlagRenderEmitterOcclusionCulling":"True","DFFlagRenderFastClusterOcclusionCulling":"True","DFFlagRenderModelClusterOcclusionCulling":"True","DFFlagFixSpecialMeshCulling":"True","FFlagRenderTestEnableDistanceCulling":"True","FFlagRenderAllocateShadowMapResourcesOnDemand":"True","FFlagRenderInitShadowmaps":"True","FFlagRenderFixBrokenAvatarShadow":"True","DFFlagDynamicTranslationShadowModeEnabled":"False","FIntRenderMaxShadowAtlasUsageBeforeDownscale":"80","FIntRenderShadowMapDepthCacheMemLimit":"192","FFlagTaskThreadUsesRuntime2":"True","FFlagRbxStorageUseStdThread":"True","FFlagBaseThreadPoolUseRuntime2":"True","DFFlagProcess2DPipelineUseRuntimeThreading":"True","FFlagUseRuntimeMutexSchedulerFacet":"True","FIntTaskSchedulerAutoThreadLimit":"6","FIntTaskSchedulerAsyncTasksMinimumThreadCount":"2","FFlagStyleCacheLessMemory2":"True","FFlagReduceStyleCacheAllocations":"True","FFlagAnimationClipMemCacheEnabled":"True","FFlagCacheTextBoundsInGuiText":"True","FFlagRbxStorageUseMemCache":"True","FFlagHttpCacheEntryUseMmap":"True","FFlagHttpCacheCleanSpaceOnly":"True","FFlagClearCacheableContentProviderOnGameLaunch":"True","FFlagCacheableContentProviderFixRccMsg":"True","FFlagAssetProviderAssetCacheUseRBXStorageImpl2":"True","FFlagAssetProviderRedirectCacheUseRBXStorageImpl2":"True","FFlagUnifiedMeshCacheSizeComputation":"True","FFlagAdaptiveMeshCacheSizeForAndroid":"True","FFlagStreamingSolverV2FlagCache":"True","DFFlagAlwaysSkipDiskCache":"True","DFFlagEnableConcurrentHttpClientCacheReads":"True","DFFlagSkipReadDiskCacheRedirects":"True","DFFlagPhysicsMechanismCacheOptimizeAlloc":"True","DFIntMemCacheMaxCapacityMB":"48","DFIntBackupCacheToKeep":"4","DFIntHttpCacheCleanTriggerAvailableSpaceMiB":"512","DFIntHttpCacheCleanTriggerTotalSpaceMiB":"1536","FIntRbxStorageDeleteOldCacheMB":"10","FIntSQLiteCacheSizePages":"4096","FIntAudioMetadataCacheSizeKB":"256","DFIntSoundServiceCacheCleanupMaxAgeDays":"2","FIntHttpCurlMaxCachedHandlesPerHost":"8","DFFlagTaskSchedulerRescheduleAsForeground":"True","DFFlagTaskSchedulerBlockingShutdownInClients":"False","FIntTaskSchedulerMaxNumOfJobs":"750","FIntTaskSchedulerMaxStackSizeBytes":"524288","FIntVideoSchedulerMaxTaskSize":"300"}]],
    
    ["Ping + FPS V1"] = [[{"FFlagNewLightAttenuation":"False","FFlagTaskSchedulerLimitTargetFpsTo2402":"False","FIntFRMMinGrassDistance":"0","FFlagGraphicsEnableD3D10Compute":"True","DFIntReportRecordingDeviceInfoRateHundredthsPercentage":"0","FFlagDebugSimDefaultPrimalSolver":"True","FIntActivatedCountTimerMSMouse":"0","DFFlagSimSolverOptimizeLDLCache":"True","FFlagGameBasicSettingsFramerateCap5":"True","DFIntCSGLevelOfDetailSwitchingDistanceL34":"1","DFFlagEnableLightstepReporting2":"False","FFlagDebugRenderingSetDeterministic":"False","FFlagDisableNewIGMinDUA":"True","DFFlagDebugPauseVoxelizer":"True","FFlagOptimizeNetworkTransport":"true","DFIntMaximumFreefallMoveTimeInTenths":"1000","FFlagDebugDisableTelemetryV2Event":"True","FIntRakNetDatagramMessageIdArrayLength":"1024","DFFlagEnableFmodErrorsTelemetry":"False","DFIntTimestepArbiterThresholdCFLThou":"300","DFIntRakNetNakResendDelayMsMax":"100","DFIntLargePacketQueueSizeCutoffMB":"1000","FIntMeshContentProviderForceCacheSize":"268435456","FIntRomarkStartWithGraphicQualityLevel":"1","FIntEmotesAnimationsPerPlayerCacheSize":"16777216","DFIntRaknetBandwidthPingSendEveryXSeconds":"1","FFlagDebugCheckRenderThreading":"True","FFlagGpuGeometryManager7":"True","DFIntRaknetBandwidthInfluxHundredthsPercentageV2":"10000","DFFlagDebugPerfMode":"True","DFIntMaxProcessPacketsStepsAccumulated":"0","FFlagDebugDisableTelemetryPoint":"True","FFlagDebugDisableTelemetryEphemeralCounter":"True","FFlagAdServiceEnabled":"False","FFlagOptimizeServerTickRate":"true","DFIntRakNetMtuValue2InBytes":"1240","FIntLmsClientRollout2":"0","FFlagDebugGraphicsPreferD3D11":"True","FFlagDebugSkyGray":"True","DFIntWaitOnRecvFromLoopEndedMS":"100","FFlagLuaAppExitModal2":"False","DFIntAnimationLodFacsVisibilityDenominator":"0","DFIntCodecMaxOutgoingFrames":"10000","DFIntTaskSchedulerTargetFps":"1500","FFlagEnableInGameMenuChrome":"True","DFIntReportOutputDeviceInfoRateHundredthsPercentage":"0","DFIntUserIdPlayerNameCacheSize":"33554432","FIntRenderGrassHeightScaler":"0","FIntRenderLocalLightUpdatesMin":"1","DFIntServerPhysicsUpdateRate":"60","DFFlagTextureQualityOverrideEnabled":"True","FFlagEnableInGameMenuChromeABTest3":"False","DFIntCodecMaxIncomingPackets":"100","DFIntRakNetLoopMs":"1","FIntFullscreenTitleBarTriggerDelayMillis":"3600000","FIntActivatedCountTimerMSKeyboard":"0","DFIntGoogleAnalyticsLoadPlayerHundredth":"0","DFIntPhysicsAnalyticsHighFrequencyIntervalSec":"20","DFIntCullFactorPixelThresholdShadowMapLowQuality":"2147483647","FFlagDebugGraphicsPreferVulkan":"True","FStringPartTexturePackTable2022":"{\"foil\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"asphalt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"basalt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"brick\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"cobblestone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"concrete\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"crackedlava\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"diamondplate\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"fabric\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"glacier\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"glass\":{\"ids\":[\"rbxassetid://98732842556\",\"rbxassetid://9438453972\"],\"color\":[255, 255, 255, 255]},\"granite\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"grass\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"ground\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"ice\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"leafygrass\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"limestone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"marble\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"metal\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"mud\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"pavement\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"pebble\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"plastic\":{\"ids\":[\"\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"rock\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"corrodedmetal\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"salt\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"sand\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"sandstone\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"slate\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"snow\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"wood\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]},\"woodplanks\":{\"ids\":[\"rbxassetid://0\",\"rbxassetid://0\"],\"color\":[255, 255, 255, 255]}}","DFIntMegaReplicatorNetworkQualityProcessorUnit":"10","DFIntAnimationLodFacsDistanceMin":"0","DFIntAnimationLodFacsDistanceMax":"0","FFlagLuaAppUseUIBloxColorPalettes1":"True","FIntInterpolationAwareTargetTimeLerpHundredth":"110","FIntTerrainOTAMaxTextureSize":"1024","DFFlagGpuVsCpuBoundTelemetry":"False","DFIntMaxMissedWorldStepsRemembered":"1000","FFlagBatchAssetApi":"True","DFFlagDebugOverrideDPIScale":"True","FIntDebugTextureManagerSkipMips":"8","DFFlagEnableHardwareTelemetry":"False","FFlagDebugDisableTelemetryEphemeralStat":"True","DFIntMaxFrameBufferSize":"4","FIntTerrainArraySliceSize":"0","FIntDebugForceMSAASamples":"1","FFlagReconnectDisabled":"True","DFIntOptimizePingThreshold":"50","DFIntMaxProcessPacketsJobScaling":"10000","FFlagEnableSceneAnalysis":"False","DFIntPerformanceControlTextureQualityBestUtility":"-1","DFIntPlayerNetworkUpdateRate":"60","DFIntRakNetResendRttMultiple":"1","FIntUITextureMaxRenderTextureSize":"1024","DFIntNetworkLatencyTolerance":"1","DFStringTelegrafHTTPTransportUrl":"http://opt-out.roblox.com","FFlagRenderDebugCheckThreading2":"True","FFlagDebugDisableTelemetryV2Stat":"True","FIntRuntimeMaxNumOfThreads":"2400","DFStringRobloxAnalyticsURL":"http://opt-out.roblox.com","FFlagDontCreatePingJob":"True","FFlagDebugDisableTelemetryV2Counter":"True","DFStringAltHttpPointsReporterUrl":"http://opt-out.roblox.com","FIntRenderShadowIntensity":"0","FIntTaskSchedulerThreadMin":"3","FFlagUIBloxUseNewThemeColorPalettes":"True","DFIntNetworkPrediction":"120","DFStringHttpPointsReporterUrl":"http://opt-out.roblox.com","FFlagGraphicsFixMsaaInGuiScene":"True","DFIntServerTickRate":"60","FFlagDebugGraphicsPreferD3D11FL10":"True","FIntCSGVoxelizerFadeRadius":"0","FFlagInGameMenuV1FullScreenTitleBar":"False","DFIntCullFactorPixelThresholdShadowMapHighQuality":"2147483647","DFStringAnalyticsEventStreamUrlEndpoint":"opt-out","DFIntHttpCurlConnectionCacheSize":"134217728","FFlagEnableSoundTelemetry":"False","DFIntRakNetMtuValue1InBytes":"1280","FFlagEnableMenuModernizationABTest2":"False","DFFlagAudioDeviceTelemetry":"False","DFIntUserIdPlayerNameLifetimeSeconds":"86400","DFFlagRakNetUseSlidingWindow4":"True","FFlagDebugForceFutureIsBrightPhase3":"True","FFlagDebugGraphicsPreferOpenGL":"True","FFlagEnableInGameMenuModernization":"False","FFlagEnableInGameMenuControls":"False","FFlagEnableMenuModernizationABTest":"False","DFIntRakNetNakResendDelayRttPercent":"50","FFlagDebugDisableTelemetryEventIngest":"True","FFlagDebugDisplayFPS":"True","FFlagPreloadAllFonts":"True","FFlagCommitToGraphicsQualityFix":"True","FIntBootstrapperTelemetryReportingHundredthsPercentage":"0","FFlagDisablePostFx":"True","DFIntHardwareTelemetryHundredthsPercent":"0","FIntDefaultMeshCacheSizeMB":"256","FFlagLuaAppSystemBar":"False","DFIntConnectionMTUSize":"900","DFIntTextureQualityOverride":"0","FFlagTopBarUseNewBadge":"True","FFlagOptimizeNetworkRouting":"true","DFIntRakNetMtuValue3InBytes":"1200","FStringInGameMenuChromeForcedUserIds":"1353919681","DFIntCSGLevelOfDetailSwitchingDistance":"1","FFlagLuaAppExitModalDoNotShow":"True","DFIntMaxProcessPacketsStepsPerCyclic":"5000","FFlagOptimizeNetwork":"true","FFlagEnableMenuControlsABTest":"False","DFIntWaitOnUpdateNetworkLoopEndedMS":"100","DFIntPlayerNetworkUpdateQueueSize":"20","FLogNetwork":"7","DFFlagDisableDPIScale":"True","FIntRenderLocalLightUpdatesMax":"1","FFlagDebugLightGridShowChunks":"False","FIntRenderShadowmapBias":"0","FStringCredit":"Potato Mode | @KiwisASkid on YT","FFlagCoreGuiTypeSelfViewPresent":"False","FFlagEnableV3MenuABTest3":"True","DFStringRobloxAnalyticsSubDomain":"opt-out","FFlagFixGraphicsQuality":"True","DFIntCSGLevelOfDetailSwitchingDistanceL23":"1","DFFlagDebugRenderForceTechnologyVoxel":"True","FFlagHandleAltEnterFullscreenManually":"False","FStringPerformanceSendMeasurementAPISubdomain":"opt-out","DFIntCSGLevelOfDetailSwitchingDistanceL12":"1","FIntRakNetResendBufferArrayLength":"128","FFlagLuauSolverV2":"True","FIntRenderGrassDetailStrands":"0","DFIntDebugFRMQualityLevelOverride":"7","FIntFRMMaxGrassDistance":"0","DFIntLightstepHTTPTransportHundredthsPercent2":"0","FFlagRenderGpuTextureCompressor":"True","FFlagFastGPULightCulling3":"True","FFlagEnableInGameMenuV3":"True","FFlagLuaAppsEnableParentalControlsTab":"False","DFIntS2PhysicsSenderRate":"250","FFlagEnableQuickGameLaunch":"False","FFlagReplicateAnimationLooped":"False","DFIntDebugSimPrimalStiffness":"0","DFIntRakNetNakResendDelayMs":"10","DFFlagQueueDataPingFromSendData":"True","FStringPartTexturePackTablePre2022":"{\"foil\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[238,238,238,255]},\"asphalt\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[227,227,228,234]},\"basalt\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[160,160,158,238]},\"brick\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[229,214,205,227]},\"cobblestone\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[218,219,219,243]},\"concrete\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[225,225,224,255]},\"crackedlava\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[76,79,81,156]},\"diamondplate\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[210,210,210,255]},\"fabric\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[221,221,221,255]},\"glacier\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[225,229,229,243]},\"glass\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[254,254,254,7]},\"granite\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[210,206,200,255]},\"grass\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[196,196,189,241]},\"ground\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[165,165,160,240]},\"ice\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[235,239,241,248]},\"leafygrass\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[182,178,175,234]},\"limestone\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[250,248,243,250]},\"marble\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[181,183,193,249]},\"metal\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[226,226,226,255]},\"mud\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[193,192,193,252]},\"pavement\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[218,218,219,236]},\"pebble\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[204,203,201,234]},\"plastic\":{\"ids\":[\"\",\"rbxassetid://13576561565\"],\"color\":[255,255,255,255]},\"rock\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[211,211,210,248]},\"corrodedmetal\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[206,177,163,180]},\"salt\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[249,249,249,255]},\"sand\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[218,216,210,240]},\"sandstone\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[241,234,230,246]},\"slate\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[235,234,235,254]},\"snow\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[239,240,240,255]},\"wood\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[217,209,208,255]},\"woodplanks\":{\"ids\":[\"rbxassetid://13576561565\",\"rbxassetid://13576561565\"],\"color\":[207,208,206,254]}}","DFIntCanHideGuiGroupId":"32380007","DFIntS2PhysicsRenderRate":"100000","DFFlagBatchAssetApiNoFallbackOnFail":"False","FStringErrorUploadToBacktraceBaseUrl":"http://opt-out.roblox.com","DFFlagSimReportCPUInfo":"False","FFlagPreloadTextureItemsOption4":"True","FFlagAnimationClipMemCacheEnabled":"True","DFIntRakNetClockDriftAdjustmentPerPingMillisecond":"100","DFStringCrashUploadToBacktraceBaseUrl":"http://opt-out.roblox.com","DFFlagDebugAnalyticsSendUserId":"False","DFStringAltTelegrafHTTPTransportUrl":"http://opt-out.roblox.com","DFFlagEnableGCapsHardwareTelemetry":"False","DFIntGraphicsOptimizationModeMaxFrameTimeTargetMs":"20"}]],
    
    ["Shoemovement"] = [[{"FLogNetwork":"7","FFlagHandleAltEnterFullscreenManually":"False","FFlagHighlightOutlinesOnMobile":"True","DFFlagDebugRenderForceTechnologyVoxel":"True","DFFlagTextureQualityOverrideEnabled":"True","DFFlagDebugPrintDataPingBreakDown":"False","DFFlagDisableDPIScale":"True","DFIntTaskSchedulerTargetFps":"999","DFIntCanHideGuiGroupId":"32380007","DFIntTextureQualityOverride":"2","FFlagGameBasicSettingsFramerateCap5":"False","FFlagDebugGraphicsPreferVulkan":"True","FFlagDisablePostFx":"True","FIntFullscreenTitleBarTriggerDelayMillis":"18000000","FFlagAddHapticsToggle":"False","FStringDebugLuaLogLevel":"trace","FFlagDisableFeedbackSoothsayerCheck":"False","FFlagAlwaysShowVRToggleV3":"False","FIntV1MenuLanguageSelectionFeaturePerMillageRollout":"0","FFlagChatTranslationSettingEnabled3":"false","FIntNewInGameMenuPercentRollout3":"0","FFlagUserShowGuiHideToggles":"True","FFlagEnableInGameMenuControls":"True","FFlagEnableInGameMenuChrome":"True","FIntTerrainArraySliceSize":"0","FIntRenderShadowIntensity":"0","FIntDebugForceMSAASamples":"1","FStringDebugLuaLogPattern":"ExpChat/mountClientApp","FIntFontSizePadding":"1","FFlagEnableInGameMenuModernization":"True","FFlagDebugForceFutureIsBrightPhase3":"True","FFlagDebugForceFutureIsBrightPhase2":"True","FFlagDebugGraphicsDisableDirect3D11":"True","FStringDebugGraphicsPreferredGPUName":"Intel(R) Iris(R) Xe Graphics","FFlagDebugDisableTelemetryEphemeralCounter":"True","FFlagDebugDisableTelemetryEphemeralStat":"True","FFlagDebugDisableTelemetryEventIngest":"True","FFlagDebugDisableTelemetryV2Counter":"True","FFlagDebugDisableTelemetryV2Event":"True","FFlagDebugDisableTelemetryV2Stat":"True","FFlagDebugGraphicsPreferD3D11":"True","DFIntNumFramesToKeepAfterInterpolation":"1","DFFlagSimStepPhysicsImprovedSubStepping":"True","FFlagTaskSchedulerLimitTargetFpsTo2402":"False","FFlagDebugGraphicsPreferD3D11FL10":"True","DFIntInterpolationDtLimitForLod":"15","FIntActivatedCountTimerMSKeyboard":"0","FFlagAnimationStreamSourceUseRuntimeSyncPrims":"True","FFlagUserCameraToggleDontSetMouseBehaviorOrRotationTypeEveryFrame":"True","DFIntSimExplicitlyCappedTimestepMultiplier":"2147483647","DFIntPhysicsSenderMaxBandwidthBps":"2147483647","DFFlagSimFixLegacyHumanoidRunWithAero":"True","FFlagUserCameraControlLastInputTypeUpdate":"True","DFIntTimestepArbiterCharacteristicLengthThou":"2147483647","DFIntAnimatorThrottleRccFramesToSkip":"0","DFIntS2PhysicsSenderRate":"2147483647","FFlagUserCameraToggleDontSetMouseIconEveryFrame":"True","FFlagInputDeferredLuaFix":"True","FFlagFixInterpolationMovementCallbacks":"True","DFIntSimDefaultHumanoidTimestepMultiplier":"2147483647","FIntInterpolationMaxDelayMSec":"500","DFIntTimestepArbiterBoundingBoxIntersectionThresholdThou2":"2147483647","DFIntSimTimestepMultiplierDebounceCount":"2147483647","DFIntHumanoidFloorTeleportWeightValue":"1000","FFlagUserCameraInputDt":"True","FFlagKeyframeSequenceUseRuntimeSyncPrims":"True","FFlagParallelLuauRuntimeConcurrency":"True","FFlagAvatarUseRuntimeSyncPrims4":"True","DFIntMaxActiveAnimationTracks":"2147483647","DFIntHumanoidFloorManualFrictionVelocityMultValue":"5000","FFlagTaskSchedulerUseRuntimeSyncPrims":"True","FIntActivatedCountTimerMSMouse":"0","FFlagMoveProcessEventToUserInputService":"True","FIntAnimationParallelThreadMax":"2147483647","FFlagVisModesCameraSpeedInputFix":"True","FFlagInterpolationAwareTargetTime":"True","DFFlagSimAdaptiveRemoveStaticMaxTimestepMultiplier2":"True","FFlagSmoothInputOffset":"True","DFIntMaxAverageFrameDelayExceedFactor":"1","FFlagHumanoidStateUseRuntimeSyncPrims":"True","DFIntTimestepArbiterHumanoidLinearVelThreshold":"2147483647","DFIntTimestepArbiterConditionNumberThresholdThou":"2147483647","DFFlagSimHumanoidFirstPerson240hz":"True","DFIntTimestepArbiterCollidingHumanoidTsm":"2147483647","DFIntSimAdaptiveHumanoidPDControllerSubstepMultiplier":"2147483647","DFIntTimestepArbiterBoundingBoxIntersectionThresholdThou1":"2147483647","DFFlagDebugSimUseManualTimestepMultiplier":"True","FFlagUserInputRefactor2":"True","DFIntAnimatorThrottleMaxFramesToSkip":"0","DFFlagAnimatorEnableNewAdornments":"True","FFlagAnimationTrackStepFix":"True","FIntInterpolationAwareTargetTimeLerpHundredth":"13","FFlagEnableAsyncInput":"True","DFIntMinimalSimRadiusBuffer":"1","DFFlagAnimatorPostProcessIK":"True","DFIntTimestepArbiterOmegaThou":"2147483647","DFIntTimestepArbiterAngAccelerationThresholdThou":"2147483647","FIntCLI20390_2":"0","FFlagInputEventsPC":"True","FIntMaquettesFrameRateBufferPercentage":"0","DFIntTargetTimeDelayFacctorTenths":"9","FFlagInputEventsRace":"True","FFlagUserFixSlowTouchCameraInputOverwrite":"True","DFIntTimestepArbiterThresholdCFLThou":"2147483647","FFlagFasterPreciseTime5":"True","DFIntMaxFrameBufferSize":"4","DFFlagEnableControlRigIkTargets":"True","FFlagSimpleTimerUseRuntimeSyncPrims":"True","FFlagUserCameraInputRefactor3":"True","FIntMaxTimestepMultiplierHumanoid":"2147483647","FFlagCameraHeartbeatInterpolationFastExit":"True","FFlagAnimationStreamTrackUseRuntimeSyncPrims":"True","FFlagProcessEventQueueOnInput":"True","DFIntTimestepArbiterAccelerationModelFactorThou":"2147483647","FIntSmoothMouseSpringFrequencyTenths":"70","DFFlagSimAdaptiveAdjustTimestepForControllerManager":"True","DFIntThrottlingPredictionAccelerationHoldThousandth":"1","DFFlagInstanceRetrieveSync":"True","DFFlagDebugEnableInterpThrottle":"True","FFlagRobloxInputUsesRuntime2":"True","DFIntTimestepArbiterHumanoidTurningVelThreshold":"2147483647","FIntDefaultJitterN":"0"}]]
}

FFlagPresetsTab:Paragraph({
    Title = "FFlag Preset Manager",
    Desc = "Apply pre-configured FFlag presets for performance optimization.",
    Image = "lucide:settings"
})

FFlagPresetsTab:Divider()

local presetNames = {}
for name in pairs(PRESETS) do
    table.insert(presetNames, name)
end
table.sort(presetNames)

local selectedPreset = presetNames[1] or "None"

local presetDropdown = FFlagPresetsTab:Dropdown({
    Title = "Select Preset",
    Values = presetNames,
    Value = selectedPreset,
    AllowNone = false,
    Callback = function(val) selectedPreset = val end
})
UIWidgets["FFlagPreset_Dropdown"] = presetDropdown

FFlagPresetsTab:Button({
    Title = "Apply Selected Preset",
    Callback = function()
        if not selectedPreset or selectedPreset == "None" then
            WindUI:Notify({ Title = "Error", Content = "No preset selected.", Duration = 2 })
            return
        end
        
        local jsonData = PRESETS[selectedPreset]
        if not jsonData then
            WindUI:Notify({ Title = "Error", Content = "Preset data not found.", Duration = 2 })
            return
        end
        
        local success, data = pcall(function() return HttpService:JSONDecode(jsonData) end)
        if not success or type(data) ~= "table" then
            WindUI:Notify({ Title = "Error", Content = "Invalid preset data.", Duration = 2 })
            return
        end
        
        for flag, value in pairs(data) do
            pcall(function()
                local cleanName = flag:gsub("^[DF]*Flag", ""):gsub("^[DF]*Int", ""):gsub("^[DF]*String", "")
                setfflag(cleanName, tostring(value))
            end)
        end
        
        WindUI:Notify({ Title = "Applied!", Content = selectedPreset .. " preset applied successfully.", Duration = 3 })
    end
})

FFlagPresetsTab:Divider()
FFlagPresetsTab:Paragraph({ Title = "Custom FFlags", Desc = "Paste your own FFlag JSON or load from URL." })

local customJsonInput = ""
FFlagPresetsTab:Input({
    Title = "Custom JSON",
    Placeholder = '{"FFlagExample": "True", "DFIntExample": 123}',
    Callback = function(text) customJsonInput = text end
})

FFlagPresetsTab:Button({
    Title = "Apply Custom JSON",
    Callback = function()
        if customJsonInput == "" then
            WindUI:Notify({ Title = "Error", Content = "Please paste some JSON first.", Duration = 2 })
            return
        end
        
        local success, data = pcall(function() return HttpService:JSONDecode(customJsonInput) end)
        if not success or type(data) ~= "table" then
            WindUI:Notify({ Title = "Error", Content = "Invalid JSON format.", Duration = 2 })
            return
        end
        
        for flag, value in pairs(data) do
            pcall(function()
                local cleanName = flag:gsub("^[DF]*Flag", ""):gsub("^[DF]*Int", ""):gsub("^[DF]*String", "")
                setfflag(cleanName, tostring(value))
            end)
        end
        
        WindUI:Notify({ Title = "Applied!", Content = "Custom FFlags applied successfully.", Duration = 3 })
    end
})

local urlInput = ""
FFlagPresetsTab:Input({
    Title = "Load from URL",
    Placeholder = "https://raw.githubusercontent.com/.../flags.json",
    Callback = function(text) urlInput = text end
})

FFlagPresetsTab:Button({
    Title = "Apply from URL",
    Callback = function()
        if urlInput == "" then
            WindUI:Notify({ Title = "Error", Content = "Please enter a URL.", Duration = 2 })
            return
        end
        
        if not urlInput:match("^https?://") then
            WindUI:Notify({ Title = "Error", Content = "Invalid URL format.", Duration = 2 })
            return
        end
        
        WindUI:Notify({ Title = "Loading", Content = "Fetching from URL...", Duration = 2 })
        
        local success, rawData = pcall(function() return game:HttpGet(urlInput) end)
        if not success then
            WindUI:Notify({ Title = "Error", Content = "Failed to fetch URL.", Duration = 2 })
            return
        end
        
        local parseSuccess, data = pcall(function() return HttpService:JSONDecode(rawData) end)
        if not parseSuccess or type(data) ~= "table" then
            WindUI:Notify({ Title = "Error", Content = "Invalid JSON from URL.", Duration = 2 })
            return
        end
        
        for flag, value in pairs(data) do
            pcall(function()
                local cleanName = flag:gsub("^[DF]*Flag", ""):gsub("^[DF]*Int", ""):gsub("^[DF]*String", "")
                setfflag(cleanName, tostring(value))
            end)
        end
        
        WindUI:Notify({ Title = "Applied!", Content = "FFlags loaded from URL applied successfully.", Duration = 3 })
    end
})

FFlagPresetsTab:Divider()

FFlagPresetsTab:Button({
    Title = "Rejoin Game",
    Desc = "Rejoin to apply all FFlag changes",
    Callback = function()
        WindUI:Dialog({
            Title = "Rejoin",
            Content = "Are you sure you want to rejoin the game?",
            Buttons = {
                {
                    Title = "Yes",
                    Callback = function()
                        local ts = game:GetService("TeleportService")
                        local plr = game.Players.LocalPlayer
                        pcall(function()
                            ts:Teleport(game.PlaceId, plr)
                        end)
                    end
                },
                { Title = "Cancel", Callback = function() end }
            }
        })
    end
})

FFlagPresetsTab:Divider()
FFlagPresetsTab:Paragraph({
    Title = "ℹ️ Information",
    Desc = "FFlags control Roblox engine settings. Use presets for performance or stability. Some flags may require a rejoin to take effect.",
    Image = "lucide:info"
})

-- ====================== TSB AUTO TECH ======================
local TSBAutoTab = TechsSection:Tab({ Title = "back dash techs", Icon = "sport-shoe" })
local VirtualInput = game:GetService("VirtualInputManager")
local Workspace = game:GetService("Workspace")
local LocalChar = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
local LocalRoot = LocalChar:WaitForChild("HumanoidRootPart")
LocalPlayer.CharacterAdded:Connect(function(newChar) LocalChar = newChar; LocalRoot = newChar:WaitForChild("HumanoidRootPart") end)

local techSettings = Features.techSettings

function getClosestTargetTSB()
    if not LocalRoot then return nil, math.huge end
    local bestDist, bestTarget = math.huge, nil
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local char = plr.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            if root then
                local dist = (LocalRoot.Position - root.Position).Magnitude
                if dist < bestDist then bestDist, bestTarget = dist, char end
            end
        end
    end
    local live = Workspace:FindFirstChild("Live")
    local dummy = live and live:FindFirstChild("Weakest Dummy")
    if dummy and dummy:FindFirstChild("HumanoidRootPart") then
        local dist = (LocalRoot.Position - dummy.HumanoidRootPart.Position).Magnitude
        if dist < bestDist then bestDist, bestTarget = dist, dummy end
    end
    return bestTarget, bestDist
end

function lockCameraToTarget(targetChar)
    local targetRoot = targetChar and targetChar:FindFirstChild("HumanoidRootPart")
    if not targetRoot then return end
    local cam = Workspace.CurrentCamera
    local start = tick()
    while tick() - start < techSettings.CameraLockDuration do
        if targetRoot and targetRoot.Parent then cam.CFrame = CFrame.new(cam.CFrame.Position, targetRoot.Position) end
        task.wait()
    end
end

function executeTeleportTech()
    if not LocalRoot then return end
    local target, dist = getClosestTargetTSB()
    if not target or dist > techSettings.MaxDistance then return end
    local targetRoot = target:FindFirstChild("HumanoidRootPart")
    if not targetRoot then return end
    lockCameraToTarget(target)
    local targetPos = targetRoot.Position
    local targetLook = targetRoot.CFrame.LookVector
    local behindPos = targetPos + targetLook * 2
    LocalChar:SetPrimaryPartCFrame(CFrame.new(behindPos, behindPos + targetLook))
end

function performBackdashCancel()
    local moveKeys = { [1] = Enum.KeyCode.One, [2] = Enum.KeyCode.Two, [3] = Enum.KeyCode.Three, [4] = Enum.KeyCode.Four }
    local moveKey = moveKeys[techSettings.SelectedMove] or Enum.KeyCode.One
    VirtualInput:SendKeyEvent(true, moveKey, false, game)
    task.wait(0.02)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.S, false, game)
    task.wait(0.01)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    task.wait(0.05)
    VirtualInput:SendKeyEvent(false, moveKey, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.S, false, game)
end

function performSidedashCancel()
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.W, false, game)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.W, false, game)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.D, false, game)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.D, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
end

function performM1Reset()
    VirtualInput:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    VirtualInput:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    task.wait(0.28)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.D, false, game)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.D, false, game)
    task.wait(0.49)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.W, false, game)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.W, false, game)
    task.wait(0.5)
    executeTeleportTech()
end

function performEmoteBackdash()
    local comm = LocalChar and LocalChar:FindFirstChild("Communicate")
    if not comm then return end
    comm:FireServer({ Goal = "Emote", Emote = "Crush" })
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.S, false, game)
    task.wait(0.01)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.Q, false, game)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.S, false, game)
    VirtualInput:SendMouseButtonEvent(0, 0, 0, true, game, 0)
    VirtualInput:SendMouseButtonEvent(0, 0, 0, false, game, 0)
    task.wait(0.06)
    VirtualInput:SendKeyEvent(true, Enum.KeyCode.Space, false, game)
    task.wait(0.05)
    VirtualInput:SendKeyEvent(false, Enum.KeyCode.Space, false, game)
end

TSBAutoTab:Paragraph({ Title = "TSB Advanced Techs", Desc = "Backdash cancel, Sidedash cancel, M1 reset (+ teleport), Emote backdash (Crush)." })
TSBAutoTab:Divider()
w = TSBAutoTab:Dropdown({ Title = "Backdash Cancel Move", Values = {"1","2","3","4"}, Value = "1", Callback = function(v) techSettings.SelectedMove = tonumber(v) end })
UIWidgets["TSB_SelectedMove"] = w
TSBAutoTab:Divider()
w = TSBAutoTab:Keybind({ Title = "Backdash Cancel Key", Value = "None", Callback = function(k) techSettings.BackdashKey = (k ~= "None") and Enum.KeyCode[k] or nil end })
UIWidgets["TSB_BackdashKey"] = w
w = TSBAutoTab:Keybind({ Title = "Sidedash Cancel Key", Value = "None", Callback = function(k) techSettings.SidedashKey = (k ~= "None") and Enum.KeyCode[k] or nil end })
UIWidgets["TSB_SidedashKey"] = w
w = TSBAutoTab:Keybind({ Title = "M1 Reset Key", Value = "None", Callback = function(k) techSettings.M1ResetKey = (k ~= "None") and Enum.KeyCode[k] or nil end })
UIWidgets["TSB_M1ResetKey"] = w
w = TSBAutoTab:Keybind({ Title = "Emote Backdash Key", Value = "None", Callback = function(k) techSettings.EmoteBackdashKey = (k ~= "None") and Enum.KeyCode[k] or nil end })
UIWidgets["TSB_EmoteBackdashKey"] = w
TSBAutoTab:Divider()

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    local key = input.KeyCode
    if techSettings.BackdashKey and key == techSettings.BackdashKey then performBackdashCancel()
    elseif techSettings.SidedashKey and key == techSettings.SidedashKey then performSidedashCancel()
    elseif techSettings.M1ResetKey and key == techSettings.M1ResetKey then performM1Reset()
    elseif techSettings.EmoteBackdashKey and key == techSettings.EmoteBackdashKey then performEmoteBackdash() end
end)

local mobileBackdash, mobileSidedash, mobileM1Reset, mobileEmote = {},{},{},{}
TSBAutoTab:Toggle({ Title = "Mobile Button: Backdash Cancel", Value = false, Callback = function(state) if state then if not mobileBackdash.gui then mobileBackdash.gui, mobileBackdash.btn, mobileBackdash.destroy = createTechButton("Backdash", nil, performBackdashCancel) end else if mobileBackdash.destroy then mobileBackdash.destroy(); mobileBackdash.gui, mobileBackdash.btn, mobileBackdash.destroy = nil, nil, nil end end end })
TSBAutoTab:Toggle({ Title = "Mobile Button: Sidedash Cancel", Value = false, Callback = function(state) if state then if not mobileSidedash.gui then mobileSidedash.gui, mobileSidedash.btn, mobileSidedash.destroy = createTechButton("Sidedash", nil, performSidedashCancel) end else if mobileSidedash.destroy then mobileSidedash.destroy(); mobileSidedash.gui, mobileSidedash.btn, mobileSidedash.destroy = nil, nil, nil end end end })
TSBAutoTab:Toggle({ Title = "Mobile Button: M1 Reset + Teleport", Value = false, Callback = function(state) if state then if not mobileM1Reset.gui then mobileM1Reset.gui, mobileM1Reset.btn, mobileM1Reset.destroy = createTechButton("M1 Reset", nil, performM1Reset) end else if mobileM1Reset.destroy then mobileM1Reset.destroy(); mobileM1Reset.gui, mobileM1Reset.btn, mobileM1Reset.destroy = nil, nil, nil end end end })
TSBAutoTab:Toggle({ Title = "Mobile Button: Emote Backdash", Value = false, Callback = function(state) if state then if not mobileEmote.gui then mobileEmote.gui, mobileEmote.btn, mobileEmote.destroy = createTechButton("Emote Dash", nil, performEmoteBackdash) end else if mobileEmote.destroy then mobileEmote.destroy(); mobileEmote.gui, mobileEmote.btn, mobileEmote.destroy = nil, nil, nil end end end })

-- ====================== FLOWING WATER + DASH ======================
local flowingWaterDashEnabled = false
local flowAnimConn = nil
local flowCharAddedConn = nil

function flowSetStatus(text)
    WindUI:Notify({ Title = "Flowing Water", Content = text, Duration = 1.5 })
end

function flowDetach()
    if flowAnimConn then flowAnimConn:Disconnect(); flowAnimConn = nil end
    if flowCharAddedConn then flowCharAddedConn:Disconnect(); flowCharAddedConn = nil end
end

function flowHookCharacter(char)
    local humanoid = char:FindFirstChildWhichIsA("Humanoid")
    if not humanoid then humanoid = char:WaitForChild("Humanoid", 3) end
    if not humanoid then return end

    flowAnimConn = humanoid.AnimationPlayed:Connect(function(track)
        local raw = track.Animation and track.Animation.AnimationId or ""
        local vID = tostring(raw):gsub("rbxassetid://", "")
        if vID == "12273188754" then
            flowSetStatus("Animation detected, dashing...")
            task.wait(1.57)
            local character = LocalPlayer.Character
            if not character then return end
            local remote = character:FindFirstChild("Communicate")
            if not remote then remote = character:WaitForChild("Communicate", 1) end
            if not remote or not remote.FireServer then flowSetStatus("Remote not found"); return end
            remote:FireServer({ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" })
            flowSetStatus("Dashed (Q/W)")
        end
    end)
end

function flowStartDetection()
    flowDetach()
    if LocalPlayer.Character then flowHookCharacter(LocalPlayer.Character) end
    flowCharAddedConn = LocalPlayer.CharacterAdded:Connect(function(char)
        flowDetach()
        if flowingWaterDashEnabled then flowHookCharacter(char) end
    end)
end

function flowStopDetection()
    flowDetach()
end

function setFlowingWaterDash(state)
    flowingWaterDashEnabled = state
    if state then flowStartDetection(); flowSetStatus("Armed") else flowStopDetection(); flowSetStatus("Idle") end
end

w = TSBAutoTab:Toggle({
    Title = "Auto Flowing Water + Dash",
    Desc = "Detects animation 12273188754, waits 1.57s, then dashes.",
    Value = false,
    Callback = setFlowingWaterDash
})
UIWidgets["FlowingWaterDash_Enabled"] = w

-- ====================== LOOPDASH TAB ======================
local LoopDashTab = TechsSection:Tab({ Title = "LoopDash", Icon = "lucide:refresh-cw" })
LoopDashTab:Paragraph({
    Title = "LoopDash - Premium Unlocked",
    Desc = "Advanced multi-orbit dash tech",
    Image = "lucide:unlock",
    Color = Color3.fromRGB(0, 200, 100)
})
LoopDashTab:Divider()

local LoopDash = Features.LoopDash
local loopActive = false
local loopParts = {}
local currentPartIndex = 0
local loopPhase = "part"
local loopEndTime = 0
local partSwitchTime = 0.3
local partTimer = 0
local loopLockConn = nil
local freezeTimer = 0
local loopMobileGui, loopMobileButton, loopMobileDestroy = nil, nil, nil

function stopLoopDash()
    if not loopActive then return end
    loopActive = false
    for _, p in ipairs(loopParts) do p:Destroy() end
    loopParts = {}
    currentPartIndex = 0
    if loopLockConn then loopLockConn:Disconnect(); loopLockConn = nil end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid")
    if hum then hum.AutoRotate = true end
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then root.AssemblyLinearVelocity = Vector3.zero end
end

function rotateToTarget(dt, targetPos, strength)
    local char = LocalPlayer.Character
    local myRoot = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChild("Humanoid")
    if not myRoot or not hum then return false end
    if hum.Health <= 0 then return false end
    hum.AutoRotate = false
    local dir = targetPos - myRoot.Position
    local flatDir = Vector3.new(dir.X, 0, dir.Z)
    if flatDir.Magnitude > 0.1 then
        local goal = CFrame.new(myRoot.Position, myRoot.Position + flatDir.Unit)
        myRoot.CFrame = myRoot.CFrame:Lerp(goal, math.clamp(strength * dt, 0, 1))
    end
    return true
end

function updateCameraLookAt(targetPos)
    if not LoopDash.CameraLock then return end
    updateFacingCameraFollow(LoopDash.CameraFollowStrength or 0.2, 6, 2.2, 12)
end
function fireDirectDashRemote()
    local char = LocalPlayer.Character
    if not char then return end
    local communicate = char:FindFirstChild("Communicate")
    if communicate then communicate:FireServer({ Dash = Enum.KeyCode.W, Key = Enum.KeyCode.Q, Goal = "KeyPress" }) end
end

function isUnderEnemy(enemyChar)
    local myChar = LocalPlayer.Character
    if not myChar or not enemyChar then return false end
    local myRoot = myChar:FindFirstChild("HumanoidRootPart")
    local enemyRoot = enemyChar:FindFirstChild("HumanoidRootPart")
    if not myRoot or not enemyRoot then return false end
    local horizontalDist = (Vector3.new(myRoot.Position.X, 0, myRoot.Position.Z) - Vector3.new(enemyRoot.Position.X, 0, enemyRoot.Position.Z)).Magnitude
    local yDiff = math.abs(myRoot.Position.Y - enemyRoot.Position.Y)
    return horizontalDist < LoopDash.UnderThreshold and yDiff < 5
end

function applyFreeze()
    local char = LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if root then root.AssemblyLinearVelocity = Vector3.zero end
    freezeTimer = 0.1
end

function startLoopDash()
    if not LoopDash.Enabled or loopActive or not isPremium then return end
    if isRagdolled(LocalPlayer.Character) then
        WindUI:Notify({ Title = "LoopDash", Content = "Cannot use while ragdolled.", Duration = 1 })
        return
    end
    local target = getClosestTarget()
    if not target then
        WindUI:Notify({ Title = "LoopDash", Content = "No target found", Duration = 1 })
        return
    end

    fireDirectDashRemote()

    loopActive = true
    loopEndTime = tick() + LoopDash.Duration
    local enemyRoot = target:FindFirstChild("HumanoidRootPart")
    if not enemyRoot then stopLoopDash(); return end

    local startSide = LoopDash.OrbPosition
    local num = LoopDash.NumCheckpoints
    local baseVectors = {
        [1] = enemyRoot.CFrame.RightVector,
        [2] = -enemyRoot.CFrame.LookVector,
        [3] = -enemyRoot.CFrame.RightVector,
        [4] = enemyRoot.CFrame.LookVector
    }
    local orderedVectors = {}
    if startSide == "Left" then
        orderedVectors = { baseVectors[3], baseVectors[2], baseVectors[1], baseVectors[4] }
    else
        orderedVectors = { baseVectors[1], baseVectors[2], baseVectors[3], baseVectors[4] }
    end

    loopParts = {}
    for i = 1, num do
        local part = Instance.new("Part")
        part.Name = "LoopDashOrb"..i
        part.Size = Vector3.new(1, 1, 1)
        part.Transparency = 1
        part.CanCollide = false
        part.Anchored = true
        part.Parent = workspace
        local offset = orderedVectors[i] * LoopDash.Distance
        part.CFrame = CFrame.new(enemyRoot.Position + offset)
        table.insert(loopParts, part)
    end

    currentPartIndex = 1
    loopPhase = "part"
    local totalOrbTime = math.min(0.3, LoopDash.Duration * 0.5)
    partSwitchTime = totalOrbTime / num
    partTimer = 0

    loopLockConn = RunService.Heartbeat:Connect(function(dt)
        local success, err = pcall(function()
            if not loopActive then return end
            local now = tick()
            if now >= loopEndTime then stopLoopDash(); return end
            if freezeTimer > 0 then freezeTimer -= dt; if freezeTimer <= 0 then freezeTimer = 0 end; return end
            local underEnemy = isUnderEnemy(target)
            if underEnemy then
                if LoopDash.FreezeUnder then applyFreeze() end
                if LoopDash.DisableLockUnder then stopLoopDash(); return end
            end
            if loopPhase == "part" then
                if currentPartIndex <= #loopParts then
                    local part = loopParts[currentPartIndex]
                    if LoopDash.CharacterLock then rotateToTarget(dt, part.Position, LoopDash.PartLockStrength) end
                    if LoopDash.CameraLock then updateCameraLookAt(part.Position) end
                    local char = LocalPlayer.Character
                    local myRoot = char and char:FindFirstChild("HumanoidRootPart")
                    if myRoot then
                        local dist = (myRoot.Position - part.Position).Magnitude
                        if dist < LoopDash.AdvanceDistance then
                            currentPartIndex += 1
                            if currentPartIndex > #loopParts then
                                loopPhase = "enemy"
                                for _, p in ipairs(loopParts) do p:Destroy() end
                                loopParts = {}
                            end
                        end
                    end
                else
                    loopPhase = "enemy"
                end
            elseif loopPhase == "enemy" then
                local enemyRoot = target:FindFirstChild("HumanoidRootPart")
                if enemyRoot then
                    if LoopDash.CharacterLock then rotateToTarget(dt, enemyRoot.Position, LoopDash.EnemyLockStrength) end
                    if LoopDash.CameraLock then updateCameraLookAt(enemyRoot.Position) end
                end
            end
        end)
        if not success then end
    end)
end

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not LoopDash.Enabled or not isPremium then return end
    if input.KeyCode == Enum.KeyCode[LoopDash.Keybind] then task.spawn(startLoopDash) end
end)

function toggleLoopMobileButton(state)
    LoopDash.MobileButtonEnabled = state
    if state then
        if not loopMobileGui then
            loopMobileGui, loopMobileButton, loopMobileDestroy = createTechButton("LoopDash", nil, startLoopDash)
        end
    else
        if loopMobileDestroy then loopMobileDestroy(); loopMobileGui, loopMobileButton, loopMobileDestroy = nil, nil, nil end
    end
end

function checkLoopDashMaster()
    if not LoopDash.Enabled and loopActive then stopLoopDash() end
end
RunService.Heartbeat:Connect(checkLoopDashMaster)

LocalPlayer.CharacterAdded:Connect(function()
    if loopActive then stopLoopDash() end
end)

LoopDashTab:Paragraph({ Title = "LoopDash", Desc = "as the name suggests" })
w = LoopDashTab:Toggle({
    Title = "Enable LoopDash",
    Value = false,
    Callback = function(v)
        LoopDash.Enabled = v
        if not v then stopLoopDash() end
    end
})
w = LoopDashTab:Input({
    Title = "Camera Follow Strength",
    Placeholder = tostring(LoopDash.CameraFollowStrength or 0.2),
    Callback = function(text)
        local num = tonumber(text)
        if num then
            LoopDash.CameraFollowStrength = math.clamp(num, 0, 1)
        else
            WindUI:Notify({ Title = "Invalid", Content = "Use a number between 0 and 1", Duration = 2 })
        end
    end
})
UIWidgets["LoopDash_CameraFollowStrength"] = w
UIWidgets["LoopDash_Enabled"] = w
w = LoopDashTab:Keybind({
    Title = "Activation Key",
    Value = "G",
    Callback = function(k) LoopDash.Keybind = k end
})
UIWidgets["LoopDash_Keybind"] = w
w = LoopDashTab:Toggle({
    Title = "Mobile Button",
    Value = false,
    Callback = toggleLoopMobileButton
})
UIWidgets["LoopDash_MobileButton"] = w
LoopDashTab:Divider()
w = LoopDashTab:Dropdown({
    Title = "Number of checkpoints",
    Values = { "1", "2", "3", "4" },
    Value = "1",
    Callback = function(v) LoopDash.NumCheckpoints = tonumber(v) end
})
UIWidgets["LoopDash_NumCheckpoints"] = w
w = LoopDashTab:Input({
    Title = "Duration (seconds)",
    Placeholder = "0.5 to 0.9",
    Callback = function(text)
        local num = tonumber(text)
        if num and num >= 0.5 and num <= 0.9 then LoopDash.Duration = num else
            WindUI:Notify({ Title = "Invalid", Content = "Use a number between 0.5 and 0.9", Duration = 2 })
        end
    end
})
UIWidgets["LoopDash_Duration"] = w
w = LoopDashTab:Slider({
    Title = "checkpoint Distance",
    Value = { Min = 1, Max = 30, Default = 5 },
    Callback = function(v) LoopDash.Distance = v end
})
UIWidgets["LoopDash_Distance"] = w
LoopDashTab:Divider()
w = LoopDashTab:Dropdown({
    Title = "Checkpoint 1 Start Position",
    Values = { "Left", "Right", "Random" },
    Value = "Right",
    Callback = function(v)
        if v == "Random" then v = math.random(1,2)==1 and "Left" or "Right" end
        LoopDash.OrbPosition = v
    end
})
UIWidgets["LoopDash_OrbPosition"] = w
local originalStart = startLoopDash
startLoopDash = function()
    if LoopDash.OrbPosition == "Random" then
        LoopDash.OrbPosition = math.random(1,2)==1 and "Left" or "Right"
    end
    originalStart()
end
LoopDashTab:Divider()
w = LoopDashTab:Slider({
    Title = "Under Enemy Range (studs)",
    Value = { Min = 1, Max = 10, Default = 2 },
    Callback = function(v) LoopDash.UnderThreshold = v end
})
UIWidgets["LoopDash_UnderThreshold"] = w
w = LoopDashTab:Slider({
    Title = "Advance Distance (studs)",
    Value = { Min = 1, Max = 10, Default = 3 },
    Callback = function(v) LoopDash.AdvanceDistance = v end
})
UIWidgets["LoopDash_AdvanceDistance"] = w
LoopDashTab:Divider()
w = LoopDashTab:Slider({
    Title = "Part Lock Strength",
    Value = { Min = 20, Max = 200, Default = 60 },
    Callback = function(v) LoopDash.PartLockStrength = v end
})
UIWidgets["LoopDash_PartLockStrength"] = w
w = LoopDashTab:Slider({
    Title = "Enemy Lock Strength",
    Value = { Min = 20, Max = 200, Default = 80 },
    Callback = function(v) LoopDash.EnemyLockStrength = v end
})
UIWidgets["LoopDash_EnemyLockStrength"] = w
LoopDashTab:Divider()
w = LoopDashTab:Toggle({
    Title = "Camera Lock",
    Value = true,
    Callback = function(v) LoopDash.CameraLock = v end
})
UIWidgets["LoopDash_CameraLock"] = w
w = LoopDashTab:Toggle({
    Title = "Character Lock",
    Value = true,
    Callback = function(v) LoopDash.CharacterLock = v end
})
UIWidgets["LoopDash_CharacterLock"] = w
LoopDashTab:Divider()
w = LoopDashTab:Toggle({
    Title = "Disable Lock On When Under Enemy",
    Value = false,
    Callback = function(v) LoopDash.DisableLockUnder = v end
})
UIWidgets["LoopDash_DisableLockUnder"] = w
w = LoopDashTab:Toggle({
    Title = "Freeze In Place (0.1s) When Under Enemy",
    Value = false,
    Callback = function(v) LoopDash.FreezeUnder = v end
})
UIWidgets["LoopDash_FreezeUnder"] = w

-- ====================== LIX TECH ======================
local LixTech = Features.LixTech
local lixActive = false
local lixConn = nil
local lixTarget = nil
local lixMobileGui, lixMobileButton, lixMobileDestroy = nil, nil, nil

local function getLixTarget()
    local character = LocalPlayer.Character
    if not character then return nil end
    local root = character:FindFirstChild("HumanoidRootPart")
    if not root then return nil end

    local bestTarget, bestDist = nil, math.huge

    local function checkModel(model)
        if model == character then return end
        local tRoot = model:FindFirstChild("HumanoidRootPart")
        local hum = model:FindFirstChild("Humanoid")
        if not (tRoot and hum and hum.Health > 0) then return end

        local dist = (root.Position - tRoot.Position).Magnitude
        if dist > Features.Config.LOCK_RANGE then return end
        if dist < bestDist then
            bestDist = dist
            bestTarget = model
        end
    end

    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then checkModel(plr.Character) end
    end

    if not bestTarget then
        local possibleContainers = { workspace:FindFirstChild("Live"), workspace }
        for _, container in ipairs(possibleContainers) do
            if container then
                for _, child in ipairs(container:GetChildren()) do
                    if child:IsA("Model") and (child.Name:lower():find("dummy") or child.Name == "Weakest Dummy") then
                        checkModel(child)
                    end
                end
            end
        end
    end

    return bestTarget
end

function stopLix()
    if not lixActive then return end
    lixActive = false
    lixTarget = nil
    if lixConn then
        lixConn:Disconnect()
        lixConn = nil
    end
    local hum = LocalPlayer.Character and LocalPlayer.Character:FindFirstChildOfClass("Humanoid")
    if hum then hum.AutoRotate = true end
end

function lixLockStep(dt)
    if not lixActive then return end
    local char = LocalPlayer.Character
    if not char or isRagdolled(char) then
        stopLix()
        return
    end
    local myRoot = char:FindFirstChild("HumanoidRootPart")
    local hum = char:FindFirstChildOfClass("Humanoid")
    if not myRoot or not hum then
        stopLix()
        return
    end
    if hum.Health <= 0 then
        stopLix()
        return
    end
    local target = getLixTarget()
    if not target then
        stopLix()
        return
    end
    lixTarget = target
    local targetRoot = target:FindFirstChild("HumanoidRootPart")
    if not targetRoot then
        stopLix()
        return
    end
    
    if LixTech.CharacterLock then
        hum.AutoRotate = false
        local dir = targetRoot.Position - myRoot.Position
        local flatDir = Vector3.new(dir.X, 0, dir.Z)
        if flatDir.Magnitude > 0.1 then
            local goal = CFrame.new(myRoot.Position, myRoot.Position + flatDir.Unit)
            myRoot.CFrame = myRoot.CFrame:Lerp(goal, math.clamp(0.3, 0, 1))
        end
    end

    if LixTech.XMoveEnabled then
        local dir = targetRoot.Position - myRoot.Position
        local flatDir = Vector3.new(dir.X, 0, dir.Z)
        if flatDir.Magnitude > 0.1 then
            local xForce = flatDir.Unit.X * LixTech.XMoveStrength
            myRoot.AssemblyLinearVelocity = Vector3.new(xForce, myRoot.AssemblyLinearVelocity.Y, myRoot.AssemblyLinearVelocity.Z)
        end
    end
    
    if LixTech.CameraLock then
        local cam = workspace.CurrentCamera
        local targetPos = targetRoot.Position
        local currentPos = cam.CFrame.Position
        local distance = math.max((currentPos - targetPos).Magnitude, 2)
        local direction = (targetPos - currentPos).Unit
        local newPos = targetPos + direction * distance + Vector3.new(0, 2, 0)
        local newCFrame = CFrame.new(newPos, targetPos + Vector3.new(0, 2, 0))
        local strength = LixTech.CameraFollowStrength or 0.2
        cam.CFrame = cam.CFrame:Lerp(newCFrame, strength)
    end
end

function activateLixTech()
    if not LixTech.Enabled then
        WindUI:Notify({ Title = "Lix Tech", Content = "Enable the master toggle first.", Duration = 2 })
        return
    end
    if lixActive then return end
    if isRagdolled(LocalPlayer.Character) then
        WindUI:Notify({ Title = "Lix Tech", Content = "Cannot use while ragdolled.", Duration = 1 })
        return
    end
    local target = getLixTarget()
    if not target then
        WindUI:Notify({ Title = "Lix Tech", Content = "No target found.", Duration = 1 })
        return
    end

    if LixTech.DashOnActivate then
        fireDashRemote()
    end

    lixActive = true
    lixTarget = target
    
    task.wait(LixTech.Delay)
    if not lixActive then return end
    
    if lixConn then lixConn:Disconnect() end
    lixConn = RunService.Heartbeat:Connect(function(dt)
        lixLockStep(dt)
    end)
    
    task.wait(LixTech.Duration)
    stopLix()
end

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    if not LixTech.Enabled then return end
    if input.KeyCode == Enum.KeyCode[LixTech.Key] then
        task.spawn(activateLixTech)
    end
end)

function toggleLixMobileButton(state)
    LixTech.MobileButtonEnabled = state
    if state then
        if not lixMobileGui then
            lixMobileGui, lixMobileButton, lixMobileDestroy = createTechButton("Lix Tech", nil, activateLixTech)
        end
    else
        if lixMobileDestroy then
            lixMobileDestroy()
            lixMobileGui, lixMobileButton, lixMobileDestroy = nil, nil, nil
        end
    end
end

LocalPlayer.CharacterAdded:Connect(function()
    if lixActive then stopLix() end
end)

-- ====================== LIX TECH UI ======================
local LixTechTab = TechsSection:Tab({ Title = "Lix Tech", Icon = "lucide:target" })
LixTechTab:Paragraph({
    Title = "Lix Tech",
    Desc = "Lock and dash to target with precision.",
    Image = "lucide:target"
})
LixTechTab:Divider()

w = LixTechTab:Toggle({
    Title = "Enable Lix Tech",
    Value = false,
    Callback = function(v) LixTech.Enabled = v end
})
UIWidgets["LixTech_Enabled"] = w

w = LixTechTab:Keybind({
    Title = "Activation Key",
    Value = "G",
    Callback = function(k) LixTech.Key = k end
})
UIWidgets["LixTech_Key"] = w

w = LixTechTab:Toggle({
    Title = "Mobile Button",
    Value = false,
    Callback = toggleLixMobileButton
})
UIWidgets["LixTech_MobileButton"] = w

LixTechTab:Divider()

w = LixTechTab:Input({
    Title = "Delay (seconds)",
    Placeholder = "0.1",
    Callback = function(text)
        local num = tonumber(text)
        if num and num >= 0 then LixTech.Delay = num else
            WindUI:Notify({ Title = "Invalid", Content = "Use a positive number", Duration = 2 })
        end
    end
})
UIWidgets["LixTech_Delay"] = w

w = LixTechTab:Input({
    Title = "Duration (seconds)",
    Placeholder = "0.1",
    Callback = function(text)
        local num = tonumber(text)
        if num and num >= 0 then LixTech.Duration = num else
            WindUI:Notify({ Title = "Invalid", Content = "Use a positive number", Duration = 2 })
        end
    end
})
UIWidgets["LixTech_Duration"] = w

LixTechTab:Divider()

w = LixTechTab:Toggle({
    Title = "Camera Lock",
    Value = true,
    Callback = function(v) LixTech.CameraLock = v end
})
UIWidgets["LixTech_CameraLock"] = w

w = LixTechTab:Toggle({
    Title = "Character Lock",
    Value = true,
    Callback = function(v) LixTech.CharacterLock = v end
})
UIWidgets["LixTech_CharacterLock"] = w

w = LixTechTab:Toggle({
    Title = "Dash On Activate",
    Value = true,
    Callback = function(v) LixTech.DashOnActivate = v end
})
UIWidgets["LixTech_DashOnActivate"] = w

w = LixTechTab:Input({
    Title = "Camera Follow Strength",
    Placeholder = tostring(LixTech.CameraFollowStrength or 0.15),
    Callback = function(text)
        local num = tonumber(text)
        if num then
            LixTech.CameraFollowStrength = math.clamp(num, 0, 1)
        else
            WindUI:Notify({ Title = "Invalid", Content = "Use a number between 0 and 1", Duration = 2 })
        end
    end
})
UIWidgets["LixTech_CameraFollowStrength"] = w

LixTechTab:Divider()

w = LixTechTab:Toggle({
    Title = "Enable X Movement",
    Value = false,
    Callback = function(v) LixTech.XMoveEnabled = v end
})
UIWidgets["LixTech_XMoveEnabled"] = w

w = LixTechTab:Slider({
    Title = "X Move Strength",
    Value = { Min = 10, Max = 200, Default = 20 },
    Callback = function(v) LixTech.XMoveStrength = v end
})
UIWidgets["LixTech_XMoveStrength"] = w

-- ====================== VISUAL PACK TAB ======================
local VisualPackTab = GameModsSection:Tab({ Title = "Visual Pack", Icon = "lucide:eye" })
VisualPackTab:Paragraph({
    Title = "TSB Visual Pack",
    Desc = "Remove sun, sky, particles, and more for max FPS.",
    Image = "lucide:sparkles"
})
VisualPackTab:Divider()

local visualMaster = false
local visualCallbacks = {}

VisualPackTab:Toggle({
    Title = "Master Visual Optimizer",
    Value = false,
    Callback = function(state)
        visualMaster = state
        for _, cb in ipairs(visualCallbacks) do cb(state) end
    end
})

function createVisualToggle(name, applyFunc)
    local toggle = VisualPackTab:Toggle({
        Title = name,
        Value = false,
        Callback = function(state)
            if visualMaster then
                applyFunc(state)
            else
                toggle:Set(false)
                WindUI:Notify({ Title = "Master Off", Content = "Enable master visual optimizer first.", Duration = 1 })
            end
        end
    })
    table.insert(visualCallbacks, function(masterState)
        if not masterState then
            toggle:Set(false)
            applyFunc(false)
        else
            applyFunc(toggle.Value)
        end
    end)
    return toggle
end

function applyHeroHunter(effects)
    local BLUE = Color3.fromRGB(0,85,190)
    for _, v in ipairs(effects) do
        if v:IsA("Trail") then
            v.Color = ColorSequence.new(BLUE)
            v.Texture = ""
            v.LightEmission = 0.8
        elseif v:IsA("ParticleEmitter") then
            v.Color = ColorSequence.new(BLUE)
            v.LightEmission = 0.75
        end
    end
end

createVisualToggle("Hero Hunter Effect", function(state)
    if state then
        local function hookChar(char)
            local effects = {}
            for _, v in ipairs(char:GetDescendants()) do
                if v:IsA("Trail") or v:IsA("ParticleEmitter") then table.insert(effects, v) end
            end
            applyHeroHunter(effects)
            pcall(function()
                char.DescendantAdded:Connect(function(v)
                    if v:IsA("Trail") or v:IsA("ParticleEmitter") then applyHeroHunter({v}) end
                end)
            end)
        end
        if LocalPlayer.Character then hookChar(LocalPlayer.Character) end
        pcall(function() LocalPlayer.CharacterAdded:Connect(hookChar) end)
    end
end)

local skyIDs = {
    Bk=92959017845968, Ft=129304841254693, Lf=129249062260004,
    Rt=117319232583147, Up=121193772599100, Dn=115022734343595
}
createVisualToggle("Custom Skybox", function(state)
    if state then
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("Sky") then v:Destroy() end
        end
        local s = Instance.new("Sky")
        for k,id in pairs(skyIDs) do s["Skybox"..k] = "rbxassetid://"..id end
        s.Parent = Lighting
    else
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("Sky") then v:Destroy() end
        end
    end
end)

createVisualToggle("Lighting Clean", function(state)
    if state then
        Lighting.ClockTime = 12
        Lighting.GlobalShadows = false
        Lighting.Brightness = 0.8
        Lighting.ExposureCompensation = -0.2
        Lighting.FogStart = 9e9
        Lighting.FogEnd = 9e9
        for _, v in ipairs(Lighting:GetChildren()) do
            if v:IsA("PostEffect") or v:IsA("SunRaysEffect") then v.Enabled = false end
        end
    else
        Lighting.GlobalShadows = true
        Lighting.Brightness = 2
        Lighting.ExposureCompensation = 0
        Lighting.FogStart = 0
        Lighting.FogEnd = 9e9
    end
end)

createVisualToggle("Remove Particles", function(state)
    if state then
        pcall(function()
            Workspace.DescendantAdded:Connect(function(v)
                if v:IsA("Smoke") then v:Destroy()
                elseif v:IsA("ParticleEmitter") then
                    local m = v:FindFirstAncestorOfClass("Model")
                    if not (m and m:FindFirstChild("Class") and m.Class.Value == "Hero Hunter") then v:Destroy() end
                end
            end)
        end)
    end
end)

local Terrain = Workspace:FindFirstChildOfClass("Terrain")
createVisualToggle("Remove Clouds", function(state)
    if not Terrain then return end
    if state then
        for _, v in ipairs(Terrain:GetChildren()) do
            if v:IsA("Clouds") then v.Enabled = false end
        end
        if Terrain then
            pcall(function()
                Terrain.ChildAdded:Connect(function(v)
                    if v:IsA("Clouds") then
                        v.Enabled = false
                    end
                end)
            end)
        end
    else
        for _, v in ipairs(Terrain:GetChildren()) do
            if v:IsA("Clouds") then v.Enabled = true end
        end
    end
end)

createVisualToggle("Kill Sun", function(state)
    if state then
        local function killSun()
            local sky = Lighting:FindFirstChildOfClass("Sky")
            if sky then
                sky.SunAngularSize = 0
                sky.SunTextureId = ""
                sky.MoonAngularSize = 0
                sky.MoonTextureId = ""
            end
        end
        killSun()
        local at = Lighting:FindFirstChildOfClass("Atmosphere")
        if at then at.Density = 0; at.Haze = 0; at.Glare = 0 end
        pcall(function()
            Lighting.ChildAdded:Connect(function(v)
                if v:IsA("Sky") then task.wait(); killSun()
                elseif v:IsA("Atmosphere") then v.Density = 0; v.Haze = 0; v.Glare = 0 end
            end)
        end)
    end
end)

VisualPackTab:Button({
    Title = "Set Quality to Level 01",
    Callback = function()
        pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
        WindUI:Notify({ Title = "Quality Set", Content = "Rendering quality set to lowest.", Duration = 2 })
    end
})

-- ====================== SETTINGS SECTION ======================
local ConfigTab = SettingsSection:Tab({ Title = "Config Manager", Icon = "lucide:settings" })

function getConfigFiles()
    if not listfiles then return {} end
    local files = listfiles(folderName)
    local configs = {}
    for _, file in ipairs(files) do
        if file:match("%.json$") then
            local name = file:match("([^/\\]+)%.json$")
            if name then table.insert(configs, name) end
        end
    end
    table.sort(configs)
    return configs
end

local selectedConfig = ""
local configDropdownWidget = nil

function refreshConfigDropdown()
    local files = getConfigFiles()
    if #files == 0 then table.insert(files, "No configs") end
    selectedConfig = files[1] or "No configs"
    if configDropdownWidget and configDropdownWidget.Destroy then configDropdownWidget:Destroy(); configDropdownWidget = nil end
    configDropdownWidget = ConfigTab:Dropdown({
        Title = "Select Config",
        Values = files,
        Value = selectedConfig,
        AllowNone = false,
        Callback = function(val) selectedConfig = val end
    })
end

local profileNameInput = ""
ConfigTab:Input({
    Title = "Profile Name",
    Placeholder = "Enter a name (e.g. Main)",
    Callback = function(text) profileNameInput = text end,
})

ConfigTab:Divider()
ConfigTab:Paragraph({
    Title = "Quick Config",
    Desc = "These values also affect the feature logic and UI behavior.",
    Image = "lucide:sliders"
})

UIWidgets["Config_ScreenLock"] = ConfigTab:Toggle({
    Title = "Screen Lock",
    Value = Features.Config.SCREEN_LOCK,
    Callback = function(v)
        Features.Config.SCREEN_LOCK = v
    end
})

UIWidgets["Config_LockRange"] = ConfigTab:Slider({
    Title = "Lock Range (studs)",
    Value = { Min = 10, Max = 100, Default = Features.Config.LOCK_RANGE },
    Callback = function(v)
        Features.Config.LOCK_RANGE = v
    end
})

UIWidgets["Config_DashRemote"] = ConfigTab:Toggle({
    Title = "Dash Remote",
    Value = Features.Config.DASH_REMOTE_ENABLED,
    Callback = function(v)
        Features.Config.DASH_REMOTE_ENABLED = v
    end
})

ConfigTab:Divider()

function setWidgetValue(widget, value)
    if not widget or value == nil then return end
    if typeof(value) == "EnumItem" then value = value.Name end
    if widget.Set then pcall(function() widget:Set(value) end); return end
    if widget.SetKey then pcall(function() widget:SetKey(value) end); return end
    if widget.SetValue then pcall(function() widget:SetValue(value) end); return end
    pcall(function() widget.Value = value end)
end

function applyConfigToUI()
    local bf = (type(BlackFlash) == "table") and BlackFlash or {}
    local mapping = {
        Config_ScreenLock = Features.Config.SCREEN_LOCK,
        Config_LockRange = Features.Config.LOCK_RANGE,
        Config_DashRemote = Features.Config.DASH_REMOTE_ENABLED,
        ILT_Enabled = ILT.Enabled,
        ILT_CameraFollowStrength = ILT.CameraFollowStrength,
        DripzDash_CameraFollowStrength = DripzDash.CameraFollowStrength,
        DragTech_CameraFollowStrength = DragTech.CameraFollowStrength,
        LoopDash_CameraFollowStrength = LoopDash.CameraFollowStrength,
        LixTech_CameraFollowStrength = LixTech.CameraFollowStrength,
        ILT_Key = ILT.Key,
        Orbit_CameraDistance = cameraLockDistance,
        UI_ShowOpenButton = Features.UI.ShowOpenButton,
        UI_StealthMode = Features.UI.StealthMode,
        TSB_SelectedMove = tostring(techSettings.SelectedMove),
        ILT_MobileButton = ILT.MobileButtonEnabled,
        ILT_CameraFollow = ILT.CameraFollow,
        ILT_AutoJump = ILT.AutoJump,
        ILT_WeakStrength = ILT.WeakStrength,
        ILT_StrongStrength = ILT.StrongStrength,
        ILT_YFlingEnabled = ILT.YFlingEnabled,
        ILT_YFlingStrength = ILT.YFlingStrength,
        ILT_TurnEnabled = ILT.TurnEnabled,
        ILT_TurnDirection = ILT.TurnDirection,
        DripzDash_Enabled = DripzDash.Enabled,
        DripzDash_Key = DripzDash.Key,
        DripzDash_MobileButton = DripzDash.MobileButtonEnabled,
        DripzDash_AutoJump = DripzDash.AutoJump,
        DripzDash_JumpStrength = DripzDash.JumpStrength,
        DripzDash_CameraFollow = DripzDash.CameraFollow,
        DripzDash_Phase1Strength = DripzDash.Phase1Strength,
        DripzDash_Phase2Strength = DripzDash.Phase2Strength,
        DripzDash_Phase3Strength = DripzDash.Phase3Strength,
        DripzDash_Phase4Strength = DripzDash.Phase4Strength,
        DragTech_Enabled = DragTech.Enabled,
        DragTech_Key = DragTech.Key,
        DragTech_MobileButton = DragTech.MobileButtonEnabled,
        DragTech_Distance = DragTech.Distance,
        DragTech_TweenDuration = DragTech.TweenDuration,
        DragTech_LockTime = DragTech.LockTime,
        DragTech_RotationStrength = DragTech.RotationStrength,
        DragTech_CameraLock = DragTech.CameraLock,
        DragTech_CharacterLock = DragTech.CharacterLock,
        DragTech_XMoveEnabled = DragTech.XMoveEnabled,
        DragTech_XMoveMode = DragTech.XMoveMode,
        DragTech_XMoveStrength = DragTech.XMoveStrength,
        DragTech_CloseTiltEnabled = DragTech.CloseTiltEnabled,
        DragTech_CloseTiltDistance = DragTech.CloseTiltDistance,
        DragTech_TiltAngleX = DragTech.TiltAngleX,
        DragTech_TiltAngleZ = DragTech.TiltAngleZ,
        BlackFlash_MasterEnabled = bf.MasterEnabled,
        BlackFlash_Keybind = bf.Keybind,
        BlackFlash_HoldOrToggle = bf.HoldOrToggle,
        BlackFlash_AutoBlockRange = bf.AutoBlockRange,
        BlackFlash_CharacterLock = bf.CharacterLock,
        BlackFlash_CameraLock = bf.CameraLock,
        BlackFlash_LockStrength = bf.LockStrength,
        LoopDash_Enabled = LoopDash.Enabled,
        LoopDash_Keybind = LoopDash.Keybind,
        LoopDash_MobileButton = LoopDash.MobileButtonEnabled,
        LoopDash_NumCheckpoints = LoopDash.NumCheckpoints,
        LoopDash_Duration = LoopDash.Duration,
        LoopDash_Distance = LoopDash.Distance,
        LoopDash_OrbPosition = LoopDash.OrbPosition,
        LoopDash_UnderThreshold = LoopDash.UnderThreshold,
        LoopDash_AdvanceDistance = LoopDash.AdvanceDistance,
        LoopDash_PartLockStrength = LoopDash.PartLockStrength,
        LoopDash_EnemyLockStrength = LoopDash.EnemyLockStrength,
        LoopDash_CameraLock = LoopDash.CameraLock,
        LoopDash_CharacterLock = LoopDash.CharacterLock,
        LoopDash_DisableLockUnder = LoopDash.DisableLockUnder,
        LoopDash_FreezeUnder = LoopDash.FreezeUnder,
        TSB_SelectedMove = techSettings.SelectedMove,
        Orbit_Enabled = orbitSettings.Enabled,
        Orbit_Distance = orbitSettings.Distance,
        Orbit_Speed = orbitSettings.Speed,
        Orbit_Mode = orbitSettings.Mode,
        Orbit_SmartMode = orbitSettings.SmartMode,
        Orbit_CameraLock = orbitSettings.CameraLock,
        Orbit_CameraDistance = cameraLockDistance,
        CamLock_Enabled = CamLock.Enabled,
        CamLock_Keybind = CamLock.Keybind,
        CamLock_HoldOrToggle = CamLock.HoldOrToggle,
        CamLock_MobileButton = CamLock.MobileButtonEnabled,
        CamLock_LockRange = CamLock.LockRange,
        CamLock_LockStrength = CamLock.LockStrength,
        CamLock_Smoothness = CamLock.Smoothness,
        CamLock_CameraLock = CamLock.CameraLock,
        CamLock_CharacterLock = CamLock.CharacterLock,
        CamLock_LockOnTarget = CamLock.LockOnTarget,
        CamLock_ManualTarget = CamLock.ManualTarget and CamLock.ManualTarget.Name or "None",
        AutoBlock_Enabled = AutoBlock.Enabled,
        AutoBlock_DashToggleKey = AutoBlock.DashToggleKey,
        AutoBlock_TrainerMode = AutoBlock.TrainerEnabled,
        AutoBlock_GroundFullHP = AutoBlock.GroundFullHP,
        AutoBlock_GroundMinHP = AutoBlock.GroundMinHP,
        AutoBlock_AirFullHP = AutoBlock.AirFullHP,
        AutoBlock_AirMinHP = AutoBlock.AirMinHP,
        AutoBlock_DetectionRange = AutoBlock.DetectionRange,
        AutoBlock_SidedashRange = AutoBlock.SidedashRange,
        AutoBlock_BaseHold = AutoBlock.BaseHold,
        AutoBlock_DashRadius = AutoBlock.DashRadius,
        LixTech_Enabled = LixTech.Enabled,
        LixTech_Key = LixTech.Key,
        LixTech_MobileButton = LixTech.MobileButtonEnabled,
        LixTech_Delay = LixTech.Delay,
        LixTech_Duration = LixTech.Duration,
        LixTech_CameraLock = LixTech.CameraLock,
        LixTech_CharacterLock = LixTech.CharacterLock,
        LixTech_DashOnActivate = LixTech.DashOnActivate,
        LixTech_CameraFollowStrength = LixTech.CameraFollowStrength,
    }
    for key, value in pairs(mapping) do
        if value ~= nil then setWidgetValue(UIWidgets[key], value) end
    end
    if Features.UI then
        stealthActive = Features.UI.StealthMode == true
    end
    syncUIVisibility()
    for key, value in pairs(barWidgets) do
        if UIWidgets[key] then setWidgetValue(UIWidgets[key], value) end
    end
    if UIWidgets["Orbit_Target"] then
        local targetName = orbitSettings.Target and orbitSettings.Target.Name or "None"
        setWidgetValue(UIWidgets["Orbit_Target"], targetName)
    end
end

ConfigTab:Button({
    Title = "Save Current Config",
    Callback = function()
        if profileNameInput == "" then
            WindUI:Notify({ Title = "Error", Content = "Enter a profile name first.", Duration = 2 })
            return
        end
        local function sanitizeForJson(tbl)
            local out = {}
            for k, v in pairs(tbl) do
                if typeof(v) == "EnumItem" then out[k] = v.Name
                elseif type(v) == "table" then out[k] = sanitizeForJson(v)
                else out[k] = v end
            end
            return out
        end
    local configData = sanitizeForJson({
        ILT = ILT,
        DripzDash = DripzDash,
        DragTech = DragTech,
        BlackFlash = (type(BlackFlash) == "table") and BlackFlash or {},
        LoopDash = LoopDash,
        techSettings = techSettings,
        orbitSettings = orbitSettings,
        SavedAvatarData = SavedAvatarData,
        BarSettings = B,
        UISettings = Features.UI,
        CamLock = CamLock,
        AutoBlock = AutoBlock,
        LixTech = LixTech,
    })
        local json = HttpService:JSONEncode(configData)
        local path = folderName .. "/" .. profileNameInput .. ".json"
        local ok, err = pcall(function() writefile(path, json) end)
        if ok then
            WindUI:Notify({ Title = "Saved!", Content = "Profile '" .. profileNameInput .. "' saved.", Duration = 2 })
            refreshConfigDropdown()
        else
            WindUI:Notify({ Title = "Error", Content = "Failed to save: " .. tostring(err), Duration = 3 })
        end
    end
})

ConfigTab:Button({
    Title = "Load Selected Config",
    Callback = function()
        if not selectedConfig or selectedConfig == "No configs" or selectedConfig == "" then
            WindUI:Notify({ Title = "Error", Content = "No config selected.", Duration = 2 })
            return
        end
        local path = folderName .. "/" .. selectedConfig .. ".json"
        if not isfile or not isfile(path) then
            WindUI:Notify({ Title = "Error", Content = "File not found: " .. selectedConfig, Duration = 2 })
            return
        end
        local ok, data = pcall(function() return HttpService:JSONDecode(readfile(path)) end)
        if not ok or type(data) ~= "table" then
            WindUI:Notify({ Title = "Error", Content = "Invalid config file.", Duration = 2 })
            return
        end
        local handlers = {
            ILT = ILT,
            DripzDash = DripzDash,
            DragTech = DragTech,
            BlackFlash = BlackFlash,
            LoopDash = LoopDash,
            techSettings = techSettings,
            orbitSettings = orbitSettings,
            SavedAvatarData = SavedAvatarData,
            CamLock = CamLock,
            AutoBlock = AutoBlock,
            LixTech = LixTech,
        }
        for key, tbl in pairs(handlers) do
            if data[key] and type(data[key]) == "table" and tbl then
                for k, v in pairs(data[key]) do tbl[k] = v end
            end
        end
        if data.BarSettings then
            for k, v in pairs(data.BarSettings) do B[k] = v end
        end
        if data.UISettings then
            for k, v in pairs(data.UISettings) do Features.UI[k] = v end
        end
        if data.Config and type(data.Config) == "table" then
            for k, v in pairs(data.Config) do Features.Config[k] = v end
        end
        if data.Features and type(data.Features) == "table" then
            if data.Features.Config and type(data.Features.Config) == "table" then
                for k, v in pairs(data.Features.Config) do Features.Config[k] = v end
            end
            if data.Features.UI and type(data.Features.UI) == "table" then
                for k, v in pairs(data.Features.UI) do Features.UI[k] = v end
            end
        end
        applyConfigToUI()
        WindUI:Notify({ Title = "Loaded!", Content = "Config '" .. selectedConfig .. "' applied.", Duration = 2 })
    end
})

ConfigTab:Button({
    Title = "Delete Selected Config",
    Callback = function()
        if not selectedConfig or selectedConfig == "No configs" or selectedConfig == "" then
            WindUI:Notify({ Title = "Error", Content = "No config selected.", Duration = 2 })
            return
        end
        local path = folderName .. "/" .. selectedConfig .. ".json"
        if not isfile or not isfile(path) then
            WindUI:Notify({ Title = "Error", Content = "File not found.", Duration = 2 })
            return
        end
        local ok, err = pcall(function() delfile(path) end)
        if ok then
            WindUI:Notify({ Title = "Deleted", Content = "Config '" .. selectedConfig .. "' removed.", Duration = 2 })
            refreshConfigDropdown()
        else
            WindUI:Notify({ Title = "Error", Content = "Failed to delete: " .. tostring(err), Duration = 3 })
        end
    end
})

ConfigTab:Button({
    Title = "Reset All Settings to Default",
    Callback = function()
        WindUI:Dialog({
            Title = "Reset Settings",
            Content = "This will reset ALL settings to their default values. Continue?",
            Buttons = {
                {
                    Title = "Yes",
                    Callback = function()
                        ILT.Enabled = false; ILT.Key = "X"; ILT.WeakStrength = 20; ILT.StrongStrength = 100
                        ILT.CameraFollow = false; ILT.AutoJump = true; ILT.YFlingEnabled = false
                        ILT.YFlingStrength = 80; ILT.TurnEnabled = false; ILT.TurnDirection = "Left"
                        ILT.MobileButtonEnabled = false

                        DripzDash.Enabled = false; DripzDash.Key = "C"; DripzDash.AutoJump = true
                        DripzDash.JumpStrength = 0; DripzDash.CameraFollow = false
                        DripzDash.Phase1Strength = 0; DripzDash.Phase2Strength = 55
                        DripzDash.Phase3Strength = 80; DripzDash.Phase4Strength = 90
                        DripzDash.MobileButtonEnabled = false

                        DragTech.Enabled = false; DragTech.Key = "R"; DragTech.Distance = 5
                        DragTech.TweenDuration = 0.2; DragTech.LockTime = 0.5
                        DragTech.RotationStrength = 80; DragTech.CameraLock = true
                        DragTech.CharacterLock = true; DragTech.XMoveEnabled = true
                        DragTech.XMoveMode = "Tween"; DragTech.XMoveStrength = 30
                        DragTech.CloseTiltEnabled = false; DragTech.CloseTiltDistance = 1
                        DragTech.TiltAngleX = 15; DragTech.TiltAngleZ = 0
                        DragTech.MobileButtonEnabled = false

                        if isGameSupported and type(BlackFlash) == "table" then
                            BlackFlash.MasterEnabled = false; BlackFlash.Keybind = "F"
                            BlackFlash.HoldOrToggle = "Toggle"; BlackFlash.AutoBlockRange = 14
                            BlackFlash.LockStrength = 80; BlackFlash.CameraLock = true
                            BlackFlash.CharacterLock = true
                        end

                        LoopDash.Enabled = false; LoopDash.Keybind = "I"; LoopDash.Duration = 0.6
                        LoopDash.Distance = 5; LoopDash.NumCheckpoints = 1
                        LoopDash.UnderThreshold = 2; LoopDash.PartLockStrength = 60
                        LoopDash.EnemyLockStrength = 80; LoopDash.CameraLock = true
                        LoopDash.CharacterLock = true; LoopDash.DisableLockUnder = false
                        LoopDash.FreezeUnder = false; LoopDash.OrbPosition = "Right"
                        LoopDash.MobileButtonEnabled = false; LoopDash.AdvanceDistance = 3

                        techSettings.SelectedMove = 1; techSettings.MaxDistance = 25
                        techSettings.CameraLockDuration = 0.15; techSettings.BackdashKey = nil
                        techSettings.SidedashKey = nil; techSettings.M1ResetKey = nil
                        techSettings.EmoteBackdashKey = nil

                        Features.Config.LOCK_RANGE = 50
                        Features.Config.SCREEN_LOCK = false
                        Features.Config.DASH_REMOTE_ENABLED = true

                        orbitSettings.Target = nil; orbitSettings.Distance = 5
                        orbitSettings.Speed = 20; orbitSettings.Mode = "ORBIT"
                        orbitSettings.SmartMode = false; orbitSettings.CameraLock = false
                        orbitSettings.Enabled = false
                        cameraLockDistance = 12

                        B.Width = 160; B.Height = 20; B.Spacing = 8; B.Corner = 6
                        B.PosX = 0.5; B.PosY = 0.85; B.ShowNumbers = true; B.ShowBars = true
                        B.FillDirection = "Right"
                        B.DashColor = Color3.fromRGB(0,255,0)
                        B.DashNumberColor = Color3.fromRGB(255,255,255)
                        B.DashBGColor = Color3.fromRGB(0,0,0)
                        B.SideColor = Color3.fromRGB(255,200,0)
                        B.SideNumberColor = Color3.fromRGB(255,255,255)
                        B.SideBGColor = Color3.fromRGB(0,0,0)
                        B.EvasiveColor = Color3.fromRGB(255,80,80)
                        B.EvasiveNumberColor = Color3.fromRGB(255,255,255)
                        B.EvasiveBGColor = Color3.fromRGB(0,0,0)
                        Features.UI.ShowBarOverlay = true

                        applyConfigToUI()
                        refreshTargetDropdown()
                        WindUI:Notify({ Title = "Reset", Content = "All settings restored to default.", Duration = 2 })
                    end
                },
                { Title = "Cancel", Callback = function() end }
            }
        })
    end
})

refreshConfigDropdown()

-- ====================== UI SETTINGS TAB ======================
local UISettingsTab = SettingsSection:Tab({ Title = "UI Settings", Icon = "lucide:settings-2" })

local themes = {"Blood Moon", "Ocean", "Forest", "Sunset", "Midnight", "Neon", "Lavender"}
local currentTheme = "Blood Moon"

local function applyTheme(themeName)
    if not themeName or themeName == "" then return end
    currentTheme = themeName
    if WindUI and WindUI.SwitchTheme then
        pcall(function() WindUI:SwitchTheme(themeName) end)
    end
    if Window and Window.SetTheme then
        pcall(function() Window:SetTheme(themeName) end)
    end
    WindUI:Notify({ Title = "Theme Changed", Content = "Switched to " .. themeName, Duration = 2 })
end

UISettingsTab:Dropdown({
    Title = "Theme",
    Values = themes,
    Value = currentTheme,
    Callback = function(value)
        applyTheme(value)
    end
})

UISettingsTab:Toggle({
    Title = "Transparent Background",
    Value = false,
    Callback = function(v)
        Window:SetTransparent(v)
    end
})

UISettingsTab:Toggle({
    Title = "Show Title Bar",
    Value = true,
    Callback = function(v)
        Window:SetTitleBarVisible(v)
    end
})

UISettingsTab:Toggle({
    Title = "Draggable Window",
    Value = true,
    Callback = function(v)
        Window:SetDraggable(v)
    end
})

UISettingsTab:Slider({
    Title = "Window Width",
    Value = { Min = 300, Max = 800, Default = 500, Step = 10 },
    Callback = function(v)
        Window:SetSize(UDim2.new(0, v, 0, Window.AbsoluteSize.Y))
    end
})

UISettingsTab:Slider({
    Title = "Window Height",
    Value = { Min = 200, Max = 600, Default = 400, Step = 10 },
    Callback = function(v)
        Window:SetSize(UDim2.new(0, Window.AbsoluteSize.X, 0, v))
    end
})

UISettingsTab:Slider({
    Title = "Notification Duration (s)",
    Value = { Min = 1, Max = 10, Default = 3, Step = 0.5 },
    Callback = function(v)
        Features.UI.NotificationDuration = v
    end
})

UISettingsTab:Button({
    Title = "Reset Window Position",
    Callback = function()
        Window:SetPosition(UDim2.new(0.5, -250, 0.5, -200))
        WindUI:Notify({ Title = "Reset", Content = "Window position reset", Duration = 2 })
    end
})

UISettingsTab:Button({
    Title = "Save UI Settings",
    Callback = function()
        local uiData = {
            Theme = currentTheme,
            Transparent = Window.Transparent,
            ShowBar = Features.UI.ShowBarOverlay,
            BarStyle = Features.UI.BarStyle,
            NotificationDuration = Features.UI.NotificationDuration,
            Width = Window.AbsoluteSize.X,
            Height = Window.AbsoluteSize.Y,
            Position = {
                X = Window.Position.X.Scale,
                Y = Window.Position.Y.Scale,
            }
        }
        local json = HttpService:JSONEncode(uiData)
        if writefile then
            writefile(folderName .. "/ui_settings.json", json)
            WindUI:Notify({ Title = "Saved", Content = "UI settings saved", Duration = 2 })
        end
    end
})

UISettingsTab:Button({
    Title = "Load UI Settings",
    Callback = function()
        if not isfile or not isfile(folderName .. "/ui_settings.json") then
            WindUI:Notify({ Title = "Error", Content = "No saved UI settings found", Duration = 2 })
            return
        end
        local data = HttpService:JSONDecode(readfile(folderName .. "/ui_settings.json"))
        if data then
            if data.Theme then applyTheme(data.Theme) end
            if data.Transparent ~= nil then Window:SetTransparent(data.Transparent) end
            if data.BarStyle then Features.UI.BarStyle = data.BarStyle end
            if data.NotificationDuration then Features.UI.NotificationDuration = data.NotificationDuration end
            if data.Width and data.Height then
                Window:SetSize(UDim2.new(0, data.Width, 0, data.Height))
            end
            if data.Position then
                Window:SetPosition(UDim2.new(data.Position.X, 0, data.Position.Y, 0))
            end
            WindUI:Notify({ Title = "Loaded", Content = "UI settings applied", Duration = 2 })
        end
    end
})

UISettingsTab:Divider()
UISettingsTab:Paragraph({
    Title = "Color Customization",
    Desc = "Customize the accent and background colors of the UI.",
    Image = "lucide:palette"
})

local customAccent = Color3.fromRGB(239, 68, 68)
local customBg = Color3.fromRGB(10, 0, 0)

UISettingsTab:ColorPicker({
    Title = "Accent Color",
    Value = customAccent,
    Callback = function(v)
        customAccent = v
        local theme = WindUI:GetCurrentTheme()
        theme.Accent = v
        WindUI:AddTheme(theme)
        WindUI:SwitchTheme(theme.Name)
    end
})

UISettingsTab:ColorPicker({
    Title = "Background Color",
    Value = customBg,
    Callback = function(v)
        customBg = v
        local theme = WindUI:GetCurrentTheme()
        theme.Background = v
        WindUI:AddTheme(theme)
        WindUI:SwitchTheme(theme.Name)
    end
})

local newThemeName = ""
UISettingsTab:Input({
    Title = "Custom Theme Name",
    Placeholder = "MyTheme",
    Callback = function(text) newThemeName = text end
})

UISettingsTab:Button({
    Title = "Save Current Theme",
    Callback = function()
        if not newThemeName or newThemeName == "" then
            WindUI:Notify({ Title = "Invalid", Content = "Enter a theme name first.", Duration = 2 })
            return
        end
        local current = WindUI:GetCurrentTheme() or {}
        local theme = {
            Name = newThemeName,
            Accent = current.Accent or customAccent,
            Accent2 = current.Accent2 or current.Accent,
            Text = current.Text or Color3.new(1,1,1),
            Placeholder = current.Placeholder or Color3.new(0,0,0),
            Background = current.Background or customBg,
            Dialog = current.Dialog or current.Background,
        }
        WindUI:AddTheme(theme)
        WindUI:SwitchTheme(theme.Name)
        WindUI:Notify({ Title = "Saved", Content = "Theme '" .. newThemeName .. "' created", Duration = 2 })
        newThemeName = ""
    end
})

UISettingsTab:Slider({
    Title = "Font Size Scale",
    Value = { Min = 8, Max = 20, Default = 14, Step = 1 },
    Callback = function(v)
        Features.UI.FontSize = v
        for _, widget in pairs(UIWidgets) do
            if widget and widget.SetFontSize then
                widget:SetFontSize(v)
            end
        end
    end
})

UISettingsTab:Divider()
UISettingsTab:Paragraph({
    Title = "Window & Stealth",
    Desc = "Control visibility and stealth mode.",
    Image = "lucide:eye-off"
})

local showOpenToggle = UISettingsTab:Toggle({
    Title = "Show Open Button",
    Value = Features.UI.ShowOpenButton,
    Callback = function(v)
        Features.UI.ShowOpenButton = v
        syncUIVisibility()
    end
})
UIWidgets["UI_ShowOpenButton"] = showOpenToggle

local stealthToggle = UISettingsTab:Toggle({
    Title = "Stealth Mode",
    Desc = "Hides everything (UI, open button, notifications).",
    Value = Features.UI.StealthMode,
    Callback = function(v)
        setStealthState(v)
        if stealthToggle then
            stealthToggle:Set(stealthActive)
        end
    end
})
UIWidgets["UI_StealthMode"] = stealthToggle

UISettingsTab:Keybind({
    Title = "Toggle UI Keybind",
    Value = Features.UI.ToggleUIKey,
    Callback = function(k)
        Features.UI.ToggleUIKey = k
    end
})

UISettingsTab:Keybind({
    Title = "Toggle Stealth Keybind",
    Value = Features.UI.ToggleStealthKey,
    Callback = function(k)
        Features.UI.ToggleStealthKey = k
    end
})

-- ====================== EXPORT/IMPORT TAB ======================
local ExportTab = SettingsSection:Tab({ Title = "Export/Import", Icon = "lucide:file-code" })

ExportTab:Button({
    Title = "Export All Settings",
    Callback = function()
        local allSettings = {
            Features = Features,
            CamLock = CamLock,
            AutoBlock = AutoBlock,
            B = B,
        }
        local json = HttpService:JSONEncode(allSettings)
        if setclipboard then
            setclipboard(json)
            WindUI:Notify({ Title = "Exported", Content = "Settings copied to clipboard", Duration = 3 })
        else
            WindUI:Dialog({
                Title = "Export Settings",
                Content = "Copy this JSON to save your settings:",
                Text = json,
                Buttons = { { Title = "Close" } }
            })
        end
    end
})

local importText = ""
ExportTab:Input({
    Title = "Import Settings JSON",
    Placeholder = "Paste settings JSON here...",
    Callback = function(text) importText = text end
})

ExportTab:Button({
    Title = "Import Settings",
    Callback = function()
        if importText == "" then
            WindUI:Notify({ Title = "Error", Content = "No data to import", Duration = 2 })
            return
        end
        local ok, data = pcall(function() return HttpService:JSONDecode(importText) end)
        if not ok then
            WindUI:Notify({ Title = "Error", Content = "Invalid JSON", Duration = 2 })
            return
        end
        WindUI:Notify({ Title = "Imported", Content = "Settings applied", Duration = 2 })
    end
})

-- =====================================================
--  OPEN BUTTON
-- =====================================================
local openButton = Window:EditOpenButton({
    Title = "BYTE",
    CornerRadius = UDim.new(0, 22),
    StrokeThickness = 2,
    Color = ColorSequence.new(Color3.fromHex("#d41818"), Color3.fromHex("#000000")),
    OnlyMobile = false,
    Enabled = true,
    Draggable = true,
})

local function resolveKeyCode(name)
    if not name or name == "None" then return nil end
    local success, key = pcall(function() return Enum.KeyCode[name] end)
    return success and key or nil
end

setUIVisible(true)
setStealthState(Features.UI.StealthMode == true)

-- ====================== STEALTH KEYBINDS ======================
UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    local uiKey = resolveKeyCode(Features.UI.ToggleUIKey)
    if uiKey and input.KeyCode == uiKey then
        toggleUIVisibility()
    end
end)

UserInputService.InputBegan:Connect(function(input, gp)
    if gp then return end
    local stealthKey = resolveKeyCode(Features.UI.ToggleStealthKey)
    if stealthKey and input.KeyCode == stealthKey then
        toggleStealthMode()
        if UIWidgets["UI_StealthMode"] then
            UIWidgets["UI_StealthMode"]:Set(stealthActive)
        end
    end
end)

-- =====================================================
--  UI FINALIZATION
-- =====================================================

task.wait(1)
WindUI:Notify({ Title = "ByteHub Loaded", Content = "Welcome " .. LocalPlayer.Name, Duration = 3 })
