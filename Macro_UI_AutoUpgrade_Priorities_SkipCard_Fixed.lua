--[[
    Macro UI - Auto Upgrade
    Drill to Earth's Core (74507545904779)
    Standalone build: retains the MiyuGUI Obsidian UI and Auto Upgrade only.
    All unrelated hub features and their code have been removed.
]]

if game.PlaceId ~= 74507545904779 then
    warn("[Macro UI Auto Upgrade] This script is intended for Drill to Earth's Core.")
end

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    LocalPlayer = Players.LocalPlayer
end

local function getgenvSafe()
    if typeof(getgenv) == "function" then
        return getgenv()
    end
    return _G
end

local Env = getgenvSafe()
if Env.MacroUI_AutoUpgrade_Unload then
    pcall(Env.MacroUI_AutoUpgrade_Unload)
end

local CONFIG = {
    Speed = 0.5,
    Enabled = false,
    Priorities = {},
    SkipCard = false,
}

local UpgradeNames = {
    DrillPower = "Drill Power",
    FuelStorage = "Fuel Storage",
    DriveSpeed = "Drive Speed",
    DrillDefense = "Drill Defense",
    DeadlyDrill = "Deadly Drill",
    TeamHealth = "Team Health",
    SackStorage = "Sack Storage",
    PowerDrive = "Power Drive",
    PowerSlam = "Power Slam",
    EngineOverdrive = "Engine Overdrive",
    MegaDrill = "Mega Drill",
    TeamGunDamage = "Firepower",
    TeamMeleeDamage = "Sharpness",
    TeamPickaxeDamage = "Pickaxe Damage",
    TeamExplosiveDamage = "Blast Power",
    PowerBurst = "Power Burst",
    MountedGunner = "Mounted Gunner",
    RPMOverclock = "RPM Overclock",
    LifeSteal = "Life Steal",
    MoneyDrill = "Money Drill",
    UltraDrill = "Ultra Drill",
    HealthRegen = "Health Regen",
}

local function displayName(internalName)
    return UpgradeNames[internalName] or tostring(internalName or "Upgrade")
end

-- One priority slot for every upgrade defined below.
local PriorityOptions = {}
local PriorityCount = 0
do
    for _, name in pairs(UpgradeNames) do
        PriorityOptions[#PriorityOptions + 1] = name
    end
    table.sort(PriorityOptions, function(a, b) return a:lower() < b:lower() end)
    PriorityCount = #PriorityOptions
end

local function getKnit()
    local packages = ReplicatedStorage:WaitForChild("Packages", 30)
    if not packages then return nil end

    local module = packages:FindFirstChild("Knit")
    if not module then
        local index = packages:FindFirstChild("_Index")
        if index then
            for _, child in ipairs(index:GetChildren()) do
                if child.Name:lower():find("knit") then
                    module = child:FindFirstChild("knit") or child:FindFirstChild("Knit")
                    if module then break end
                end
            end
        end
    end
    if not module then return nil end

    local ok, knit = pcall(require, module)
    return ok and knit or nil
end

local function getUpgradeOptionsFromUI()
    local playerGui = LocalPlayer and LocalPlayer:FindFirstChildOfClass("PlayerGui")
    local gui = playerGui and playerGui:FindFirstChild("DrillUpgrade")
    if not gui or not gui.Enabled then return nil end
    local frame = gui:FindFirstChild("Frame")
    local cards = frame and frame:FindFirstChild("Cards")
    if not cards then return nil end

    local options = {}
    for _, card in ipairs(cards:GetChildren()) do
        if card:IsA("Frame") then
            local name = card:GetAttribute("UpgradeName")
            if name and name ~= "" then
                local slot = tonumber(card.Name) or (#options + 1)
                options[slot] = {
                    UpgradeName = name,
                    Cost = card:GetAttribute("Cost"),
                    Tier = card:GetAttribute("Tier"),
                    Type = card:GetAttribute("RobuxCard") and "Robux" or "Coins",
                    RobuxCard = card:GetAttribute("RobuxCard") == true,
                }
            end
        end
    end
    return next(options) and options or nil
end

local function hasUpgradeOptions(options)
    if type(options) ~= "table" then return false end
    for _, option in pairs(options) do
        if type(option) == "table" and option.UpgradeName and option.UpgradeName ~= "" then
            return true
        end
    end
    return false
end

local function getAffordableUpgrade(options, coins)
    local candidates = {}
    for slot, option in pairs(options or {}) do
        if type(option) == "table" and option.UpgradeName and option.UpgradeName ~= ""
            and option.Type ~= "Robux" and option.RobuxCard ~= true then
            local cost = tonumber(option.Cost)
            if coins == nil or cost == nil or cost <= coins then
                candidates[#candidates + 1] = {
                    Option = option,
                    Cost = cost or 0,
                    Slot = tonumber(slot) or math.huge,
                    PriorityRank = math.huge,
                }
            end
        end
    end
    local rankByUpgrade = {}
    for rank = 1, PriorityCount do
        local selectedName = CONFIG.Priorities[rank]
        if selectedName and selectedName ~= "" and not rankByUpgrade[selectedName] then
            rankByUpgrade[selectedName] = rank
        end
    end
    for _, candidate in ipairs(candidates) do
        candidate.PriorityRank = rankByUpgrade[displayName(candidate.Option.UpgradeName)] or math.huge
    end
    table.sort(candidates, function(a, b)
        if a.PriorityRank ~= b.PriorityRank then return a.PriorityRank < b.PriorityRank end
        if a.Cost == b.Cost then return a.Slot < b.Slot end
        return a.Cost < b.Cost
    end)
    return candidates[1] and candidates[1].Option or nil
end

local Knit
local DrillService
local CurrencyService
local Library
local UpgradeConnection
local PollConnection
local Busy = false
local OptionsVersion = 0
local LastPoll = 0
local ScheduleToken = 0
local PurchaseToken = 0
local Unloaded = false

-- Preserve the original Skip Card Animation behavior from MiyuGUI v1.1.38.
local SkipCardState = {
    Connection = nil,
    OriginalAttributesOwned = (
        LocalPlayer:GetAttribute("SkipCardAnimations") == true
        or LocalPlayer:GetAttribute("Setting_CardAnimations") == true
    ),
}

local function setSkipCardAnimations(enabled)
    CONFIG.SkipCard = enabled == true
    local player = LocalPlayer

    if player then
        if CONFIG.SkipCard then
            player:SetAttribute("SkipCardAnimations", true)
            player:SetAttribute("Setting_CardAnimations", true)

            if not SkipCardState.Connection then
                SkipCardState.Connection = player:GetAttributeChangedSignal("SkipCardAnimations"):Connect(function()
                    if CONFIG.SkipCard and player:GetAttribute("SkipCardAnimations") ~= true then
                        player:SetAttribute("SkipCardAnimations", true)
                        player:SetAttribute("Setting_CardAnimations", true)
                    end
                end)
            end
        else
            if SkipCardState.Connection then
                SkipCardState.Connection:Disconnect()
                SkipCardState.Connection = nil
            end

            if not SkipCardState.OriginalAttributesOwned then
                player:SetAttribute("SkipCardAnimations", false)
                player:SetAttribute("Setting_CardAnimations", false)
            end
        end
    end

    -- Refresh the game's Card Animations setting when the controller is available.
    pcall(function()
        local settingsController = Knit and Knit.GetController("SettingsController")
        if settingsController then
            settingsController:DrawSetting("CardAnimations")
        end
    end)
end

local function notify(message)
    if Library and Library.Notify then
        pcall(function() Library:Notify(message, 3) end)
    else
        print("[Macro UI Auto Upgrade] " .. tostring(message))
    end
end

local function log(message)
    print("[Macro UI Auto Upgrade] " .. tostring(message))
end

local tryPurchase

local function fetchOptions()
    if not CONFIG.Enabled or not DrillService or Busy then return end
    local ok, promise = pcall(function()
        return DrillService:FetchOptions()
    end)
    if not ok or not promise or not promise.andThen then
        log("FetchOptions was unavailable; waiting for the next poll.")
        return
    end
    promise:andThen(function(options, version)
        if typeof(version) == "number" then
            OptionsVersion = math.max(OptionsVersion, version)
        end
        if not CONFIG.Enabled or not hasUpgradeOptions(options) then return end
        ScheduleToken += 1
        local token = ScheduleToken
        task.delay(CONFIG.Speed, function()
            if token ~= ScheduleToken or not CONFIG.Enabled then return end
            local current = getUpgradeOptionsFromUI()
            if hasUpgradeOptions(current) then
                tryPurchase(current)
            else
                tryPurchase(options)
            end
        end)
    end):catch(function(err)
        log("FetchOptions failed: " .. tostring(err))
    end)
end

tryPurchase = function(options)
    if not CONFIG.Enabled or Busy or not DrillService or not hasUpgradeOptions(options) then return end
    local selected = getAffordableUpgrade(options, nil)
    if not selected then return end

    local function purchaseWithCurrency(coins)
        if not CONFIG.Enabled or Busy then return end
        local pick = getAffordableUpgrade(options, coins)
        if not pick then return end
        local version = tonumber(OptionsVersion) or 0
        if version <= 0 then
            fetchOptions()
            return
        end
        Busy = true
        PurchaseToken += 1
        local token = PurchaseToken
        local finished = false
        local function finish(success, detail)
            if finished or token ~= PurchaseToken then return end
            finished = true
            Busy = false
            if success then
                notify("Bought: " .. displayName(detail or pick.UpgradeName))
                task.delay(0.15, fetchOptions)
            elseif detail then
                log("Purchase retry: " .. tostring(detail))
            end
        end
        local ok, result = pcall(function()
            return DrillService:UpgradeDrill(pick.UpgradeName, version)
        end)
        if not ok then
            finish(false, result)
        elseif type(result) == "table" and result.andThen then
            local chained, chain = pcall(function()
                return result:andThen(function(value)
                    finish(value == true, value == true and pick.UpgradeName or ("Server returned " .. tostring(value)))
                end)
            end)
            if not chained then finish(false, chain)
            elseif chain and chain.catch then chain:catch(function(err) finish(false, err) end) end
        else
            finish(result == true, result == true and pick.UpgradeName or ("Server returned " .. tostring(result)))
        end
        task.delay(7, function()
            if Busy and token == PurchaseToken then
                PurchaseToken += 1
                Busy = false
                log("Purchase timed out; polling resumed.")
            end
        end)
    end

    if CurrencyService then
        local ok, promise = pcall(function() return CurrencyService:GetCurrency() end)
        if ok and promise and promise.andThen then
            local chained, chain = pcall(function()
                return promise:andThen(function(coins) purchaseWithCurrency(tonumber(coins)) end)
            end)
            if chained and chain and chain.catch then
                chain:catch(function(err)
                    log("Currency lookup failed: " .. tostring(err))
                    purchaseWithCurrency(nil)
                end)
            elseif not chained then
                purchaseWithCurrency(nil)
            end
        else
            purchaseWithCurrency(nil)
        end
    else
        purchaseWithCurrency(nil)
    end
end

local function setEnabled(enabled)
    CONFIG.Enabled = enabled == true
    if not CONFIG.Enabled then
        ScheduleToken += 1
        if UpgradeConnection then UpgradeConnection:Disconnect(); UpgradeConnection = nil end
        if PollConnection then PollConnection:Disconnect(); PollConnection = nil end
        Busy = false
        return
    end
    if not DrillService then
        notify("Waiting for game services…")
        return
    end
    if DrillService.Options then
        UpgradeConnection = DrillService.Options:Connect(function(options, _, version)
            if typeof(version) == "number" then OptionsVersion = math.max(OptionsVersion, version) end
            if CONFIG.Enabled and hasUpgradeOptions(options) then
                tryPurchase(options)
            end
        end)
    end
    LastPoll = 0
    PollConnection = RunService.Heartbeat:Connect(function()
        if not CONFIG.Enabled then return end
        local now = os.clock()
        if Busy then return end
        local interval = math.clamp(tonumber(CONFIG.Speed) or 0.5, 0.001, 1)
        if now - LastPoll < interval then return end
        LastPoll = now
        local options = getUpgradeOptionsFromUI()
        if hasUpgradeOptions(options) then
            tryPurchase(options)
        else
            fetchOptions()
        end
    end)
    fetchOptions()
end

local function loadObsidian()
    local base = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
    local function load(path)
        local source = game:HttpGet(base .. path)
        local chunk = loadstring(source)
        assert(chunk, "Could not compile Obsidian " .. path)
        return chunk()
    end
    local lib = load("Library.lua")
    local theme = load("addons/ThemeManager.lua")
    local save = load("addons/SaveManager.lua")
    theme:SetLibrary(lib)
    save:SetLibrary(lib)
    theme:SetDefaultTheme({
        FontColor = "c0caf5",
        MainColor = "1a1b26",
        AccentColor = "7aa2f7",
        BackgroundColor = "16161e",
        OutlineColor = "414868",
        BackgroundImage = "",
        FontFace = "Gotham",
    })
    theme:SetFolder("macro_ui_auto_upgrade")
    save:SetFolder("macro_ui_auto_upgrade")
    save:IgnoreThemeSettings()
    return lib, theme, save
end

local okUI, uiError = pcall(function()
    local ThemeManager, SaveManager
    Library, ThemeManager, SaveManager = loadObsidian()
    local camera = workspace.CurrentCamera
    local viewport = camera and camera.ViewportSize or Vector2.new(1280, 720)
    local Window = Library:CreateWindow({
        Title = "Macro UI",
        Footer = "Macro UI · Drill to Earth's Core",
        Center = true,
        AutoShow = true,
        Resizable = true,
        MobileButtonsSide = "Left",
        ShowCustomCursor = false,
        NotifySide = "Right",
        Icon = "sparkles",
        DisableSearch = true,
        Size = UDim2.fromOffset(math.min(620, math.max(300, viewport.X - 40)), math.min(460, math.max(220, viewport.Y - 60))),
        CornerRadius = 8,
    })

    local tab = Window:AddTab("Auto Upgrade", "sparkles")

    -- Section 1: Auto Upgrade controls.
    local autoBox = tab:AddLeftGroupbox("Auto Upgrade", "sparkles")
    autoBox:AddToggle("SkipCardAnimation", {
        Text = "Skip Card",
        Default = false,
        Callback = function(value)
            setSkipCardAnimations(value)
        end,
    })
    autoBox:AddToggle("AutoUpgradeEnabled", {
        Text = "Enable Auto Upgrade",
        Default = false,
        Callback = function(value) setEnabled(value) end,
    })
    autoBox:AddSlider("AutoUpgradeSpeed", {
        Text = "Auto Upgrade Speed (seconds)",
        Default = 0.5,
        Min = 0.001,
        Max = 1,
        Rounding = 3,
        Suffix = "s",
        Callback = function(value)
            CONFIG.Speed = math.clamp(tonumber(value) or 0.5, 0.001, 1)
        end,
    })
    autoBox:AddLabel("Robux upgrade cards are ignored.")

    -- Section 2: ordered priority whitelist; each menu is single-select.
    local priorityBox = tab:AddLeftGroupbox("Priority Whitelist", "list-ordered")
    for priorityIndex = 1, PriorityCount do
        local index = priorityIndex
        priorityBox:AddDropdown("UpgradePriority" .. index, {
            Text = "Priority " .. index,
            Values = PriorityOptions,
            Default = nil,
            Multi = false,
            AllowNull = true,
            Callback = function(value)
                if type(value) == "table" then value = value[1] end
                if value == nil or value == "" then
                    CONFIG.Priorities[index] = nil
                elseif type(value) == "string" and table.find(PriorityOptions, value) then
                    CONFIG.Priorities[index] = value
                end
                ScheduleToken += 1
                LastPoll = 0
            end,
        })
    end
    priorityBox:AddLabel("Priority 1 is checked first, then Priority 2, and so on. Unselected priorities are ignored.")

    Library:OnUnload(function()
        Unloaded = true
        setSkipCardAnimations(false)
        CONFIG.Enabled = false
        ScheduleToken += 1
        if UpgradeConnection then UpgradeConnection:Disconnect(); UpgradeConnection = nil end
        if PollConnection then PollConnection:Disconnect(); PollConnection = nil end
    end)
end)

if not okUI then
    warn("[Macro UI Auto Upgrade] UI failed: " .. tostring(uiError))
    return
end

local function waitForServices()
    local playerScripts = LocalPlayer:WaitForChild("PlayerScripts", 45)
    if playerScripts then playerScripts:WaitForChild("Controllers", 30) end
    Knit = getKnit()
    if not Knit then
        notify("Knit was not found. Auto Upgrade is idle.")
        return
    end
    local started, startError = pcall(function()
        Knit.OnStart():await()
    end)
    if not started then
        log("Knit startup warning: " .. tostring(startError))
    end
    local okDrill, drill = pcall(function() return Knit.GetService("DrillService") end)
    local okCurrency, currency = pcall(function() return Knit.GetService("CurrencyService") end)
    DrillService = okDrill and drill or nil
    CurrencyService = okCurrency and currency or nil
    if DrillService then
        notify("Auto Upgrade services ready.")
        if CONFIG.Enabled then setEnabled(true) end
    else
        notify("DrillService was not found. Auto Upgrade is idle.")
    end
end

task.spawn(waitForServices)

Env.MacroUI_AutoUpgrade_Unload = function()
    setSkipCardAnimations(false)
    CONFIG.Enabled = false
    ScheduleToken += 1
    if UpgradeConnection then UpgradeConnection:Disconnect(); UpgradeConnection = nil end
    if PollConnection then PollConnection:Disconnect(); PollConnection = nil end
    if Library and not Library.Unloaded and Library.Unload then
        pcall(function() Library:Unload() end)
    end
end
