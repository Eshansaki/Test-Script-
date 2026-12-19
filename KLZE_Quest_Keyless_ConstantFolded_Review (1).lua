-- @section:Version
_G.SteamyScriptVersion = "v1.1.0"

-- Sushi Quest / KLZE Quest (keyless build)
-- Removed: startup key gate, saved-key validation, external key checks,
-- expiry/revocation watchdog, key-status footer, and Reset Saved Key control.
-- Existing automation logic and UI features are retained.
--
-- Cleaned from the constant-folded review build: control-flow flattening removed,
-- generated identifiers renamed, folded constants simplified, navigation anchors added.

-- @section:Bootstrap
if not game:IsLoaded() then
    game.Loaded:Wait()
end
task.wait(0.5)
local _GENV = typeof(getgenv) == "function" and getgenv() or _G
if type(_G.UnloadHub) == "function" then
    pcall(_G.UnloadHub)
end
local sessionToken = {}
_GENV.__KLZE_QUEST_SESSION = sessionToken
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local CollectionService = game:GetService("CollectionService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer = Players.LocalPlayer
local ObsidianBaseUrl = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"

-- @section:State
local State = {
    unloaded = false,
    activeMode = "None",
    autoStopOnComplete = true,
    autoDungeonLoop = false,
    inDungeonSession = false,
    lobbyMode = "Unranked",
    lobbyPartySize = 1,
    autoLobbyParty = false,
    lobbyPartyBusy = false,
    flyScan = true,
    flyHeight = 70,
    flyStepStuds = 120,
    completedDungeons = _GENV.KLZE_CLEARED_GATES or setmetatable({}, { __mode = "k" }),
    huntDungeonJails = false,
    visitedDungeonJails = setmetatable({}, { __mode = "k" }),
    activeJailDetour = nil,
    ignoredScrap = setmetatable({}, { __mode = "k" }),
    currentDungeonGate = nil,
    lastDungeonAction = 0,
    bossPriority = true,
    skipStoneBoss = true,
    skipHighHpMobs = true,
    maxMobHp = 600,
    pirateCutlassInterval = 0.1,
    mobSearchLaps = 2,
    mobLapCount = 0,
    mobAutoReturnLobby = false,
    skipCooldownUntil = 0,
    underAttack = true,
    underDepth = 14,
    underTargetPos = nil,
    wasUnderground = false,
    safeHover = false,
    hoverHeight = 14,
    auraRange = 55,
    gunRange = 140,
    attackInterval = 0.35,
    gunInterval = 0.2,
    headshotOnly = true,
    autoReload = true,
    isReloading = false,
    samuraiRange = 65,
    samuraiFlyHunt = true,
    samuraiSkipStone = true,
    samuraiSkipMoleMan = true,
    disableCorpseCollision = true,
    lastCorpseSweep = 0,
    lastSamuraiFly = 0,
    bountyRange = 65,
    bountyFlyHunt = true,
    lastBountyFly = 0,
    lastBountyFlyLog = 0,
    blacksmithRange = 65,
    blacksmithFlyHunt = true,
    blacksmithSkipMoleMan = true,
    lastBlacksmithFly = 0,
    lastBlacksmithFlyLog = 0,
    autoUpgradeAnvil = false,
    autoPlaceAnvil = false,
    autoReturnLobbyOnAnvilMax = false,
    anvilCogs = 0,
    pirateRange = 85,
    pirateShootInterval = 0.12,
    pirateFlyHunt = true,
    pirateSkipMoleMan = true,
    autoBuyPistolAmmo = false,
    autoPrepShotgun = true,
    gunPrepTargetCoins = 680,
    gunPrepAmmoBoxes = 4,
    bossHoverHeight = 20,
    lastShotgunBuyTry = 0,
    pirateGoldPickedCount = 0,
    goldSellPos = nil,
    goldSearchLaps = 2,
    goldLapCount = 0,
    goldAutoReturnLobby = false,
    goldHoldPos = nil,
    prospectorOreTypes = {
        Coal = true,
        Copper = true,
        Gold = true,
        Diamond = true,
        Ruby = true,
        Emerald = true,
        HeartGem = true,
    },
    prospectorSkipDeathWorm = true,
    prospectorAutoQuestFilter = true,
    prospectorFlyHunt = true,
    prospectorUnderDepth = 9,
    prospectorLaps = 2,
    prospectorLapCount = 0,
    prospectorAutoReturnLobby = false,
    prospectorJoinMines = true,
    visitedMinesUntil = setmetatable({}, { __mode = "k" }),
    skippedOres = setmetatable({}, { __mode = "k" }),
    autoSkipCutscene = true,
    ignoredGold = setmetatable({}, { __mode = "k" }),
    lastShredFly = 0,
    lastShredFlyLog = 0,
    ignoredMobs = setmetatable({}, { __mode = "k" }),
    targetLockMob = nil,
    targetLockTime = 0,
    targetLockHp = 0,
    connections = {},
    classData = nil,
    lastStatus = "Idle",
    debugLog = true,
    logBuffer = {},
    seenMobLogs = setmetatable({}, { __mode = "k" }),
    lastAttackLog = 0,
}
-- Helper functions for the hub UI; kept on a table to stay under the Luau 200 local register limit.
local Fn = {}

-- @section:Logging
local debugLogFile = "klze_quest_log.txt"

-- @fn:LogEvent
local function LogEvent(category, message)
    if not State.debugLog then
        return
    end
    local logLine = string.format("[%s][%s] %s", os.date("%H:%M:%S"), tostring(category), tostring(message))
    table.insert(State.logBuffer, logLine)
    if #State.logBuffer > 250 then
        table.remove(State.logBuffer, 1)
    end
    if typeof(appendfile) == "function" then
        pcall(appendfile, debugLogFile, logLine .. "\n")
    elseif typeof(writefile) == "function" then
        pcall(writefile, debugLogFile, table.concat(State.logBuffer, "\n") .. "\n")
    end
end

-- @fn:ClearDebugLog
local function ClearDebugLog()
    table.clear(State.logBuffer)
    table.clear(State.seenMobLogs)
    if typeof(writefile) == "function" then
        pcall(writefile, debugLogFile, "")
    end
end

-- @fn:LogMobDetails
local function LogMobDetails(mob)
    if not State.debugLog or not mob or State.seenMobLogs[mob] then
        return
    end
    State.seenMobLogs[mob] = true
    local humanoid = mob:FindFirstChildOfClass("Humanoid")
    local attributeParts = {}
    for attributeName, attributeValue in pairs(mob:GetAttributes()) do
        table.insert(attributeParts, tostring(attributeName) .. "=" .. tostring(attributeValue))
    end
    LogEvent("MOB", string.format(
        "%s | Parent=%s | HP=%.0f/%.0f | Attrs=[%s]",
        mob.Name,
        mob.Parent and mob.Parent.Name or "?",
        humanoid and humanoid.Health or 0,
        humanoid and humanoid.MaxHealth or 0,
        table.concat(attributeParts, ", ")
    ))
end

-- @section:Session & Services
local KnitServices = {}
_GENV.KLZE_CLEARED_GATES = State.completedDungeons
local Knit = nil
local Library = nil
local ThemeManager = nil
local SaveManager = nil
local LOBBY_PLACE_ID = 101906032112547

-- @fn:IsLobby
local function IsLobby()
    return game.PlaceId == LOBBY_PLACE_ID
end

-- @fn:IsSessionActive
local function IsSessionActive()
    return not State.unloaded and _GENV.__KLZE_QUEST_SESSION == sessionToken
end

-- @fn:CancelTrackedTask
local function CancelTrackedTask(taskKey)
    local trackedTask = State.connections[taskKey]
    if trackedTask then
        if typeof(trackedTask) == "thread" then
            pcall(task.cancel, trackedTask)
        else
            pcall(function()
                trackedTask:Disconnect()
            end)
        end
        State.connections[taskKey] = nil
    end
end

-- @fn:GetKnit
local function GetKnit()
    if Knit then
        return Knit
    end
    local packagesFolder = ReplicatedStorage:WaitForChild("Packages", 20)
    if not packagesFolder then
        return nil
    end
    local knitModule = packagesFolder:WaitForChild("Knit", 20)
    if not knitModule then
        return nil
    end
    local requireSucceeded, knitModuleResult = pcall(require, knitModule)
    if requireSucceeded and knitModuleResult then
        Knit = knitModuleResult
    end
    return Knit
end

-- @fn:LoadGameServices
local function LoadGameServices()
    local knit = GetKnit()
    if not knit then
        return false
    end
    pcall(function()
        knit.OnStart():await()
    end)
    for _, serviceName in ipairs({
        "ClassService",
        "QuestService",
        "PlayerDataService",
        "ToolService",
        "InteractionService",
        "TeleportManagerService",
        "AnvilService",
        "StationService",
        "DragService",
        "CarryInventoryService",
        "ShopService",
    }) do
        pcall(function()
            KnitServices[serviceName] = knit.GetService(serviceName)
        end)
    end
    return KnitServices.ClassService ~= nil and KnitServices.ToolService ~= nil
end

-- @section:Character & Tools
-- @fn:GetCharacter
local function GetCharacter()
    return LocalPlayer and LocalPlayer.Character
end

-- @fn:GetRootPart
local function GetRootPart()
    local character = GetCharacter()
    return character and character:FindFirstChild("HumanoidRootPart")
end

-- @fn:GetHumanoid
local function GetHumanoid()
    local character = GetCharacter()
    return character and character:FindFirstChildOfClass("Humanoid")
end

-- @fn:GetEquippedTool
local function GetEquippedTool()
    local character = GetCharacter()
    if not character then
        return nil
    end
    for _, child in ipairs(character:GetChildren()) do
        if child:IsA("Tool") then
            return child
        end
    end
    return nil
end

-- @fn:GetInstancePosition
local function GetInstancePosition(instance)
    if not instance then
        return nil
    end
    if instance:IsA("BasePart") then
        return instance.Position
    end
    if instance:IsA("Model") then
        local primaryPart = instance.PrimaryPart or instance:FindFirstChildWhichIsA("BasePart", true)
        return primaryPart and primaryPart.Position or nil
    end
    local basePart = instance:FindFirstChildWhichIsA("BasePart", true)
    return basePart and basePart.Position or nil
end

-- @fn:TeleportTo
local function TeleportTo(destination)
    local rootPart = GetRootPart()
    if not rootPart or not destination then
        return false
    end
    local targetCFrame = typeof(destination) == "CFrame" and destination or CFrame.new(destination)
    pcall(function()
        local humanoid = GetHumanoid()
        if humanoid and (humanoid.Sit or humanoid.SeatPart) then
            humanoid.Sit = false
            humanoid:ChangeState(Enum.HumanoidStateType.Jumping)
        end
        rootPart.AssemblyLinearVelocity = Vector3.zero
        rootPart.AssemblyAngularVelocity = Vector3.zero
        rootPart.CFrame = targetCFrame
    end)
    return true
end

-- @fn:IsGunTool
local function IsGunTool(tool)
    if not tool or not tool:IsA("Tool") then
        return false
    end
    local toolClass = string.lower(tostring(tool:GetAttribute("Class") or ""))
    local toolName = string.lower(tool.Name)
    return tool:GetAttribute("Ammo") ~= nil
        or toolClass == "gun"
        or toolName:find("rifle", 1, true) ~= nil
        or toolName:find("shotgun", 1, true) ~= nil
        or toolName:find("revolver", 1, true) ~= nil
        or toolName:find("flintlock", 1, true) ~= nil
        or toolName:find("musket", 1, true) ~= nil
        or toolName:find("pistol", 1, true) ~= nil
        or toolName:find("launcher", 1, true) ~= nil
        or toolName:find("rpg", 1, true) ~= nil
end

-- @fn:IsMeleeTool
local function IsMeleeTool(tool)
    if not tool or not tool:IsA("Tool") then
        return false
    end
    if IsGunTool(tool) then
        return false
    end
    local toolClass = string.lower(tostring(tool:GetAttribute("Class") or ""))
    local actionType = string.lower(tostring(tool:GetAttribute("ActionType") or ""))
    local toolName = string.lower(tool.Name)
    if toolClass == "pickaxe" or toolName:find("pickaxe", 1, true) ~= nil then
        return false
    end
    return toolClass == "sword"
        or toolClass == "melee"
        or actionType == "swing"
        or toolName:find("sword", 1, true) ~= nil
        or toolName:find("cutlass", 1, true) ~= nil
        or toolName:find("hammer", 1, true) ~= nil
        or toolName:find("executioner", 1, true) ~= nil
        or toolName:find("blade", 1, true) ~= nil
        or toolName:find("axe", 1, true) ~= nil
        or toolName:find("katana", 1, true) ~= nil
        or toolName:find("scythe", 1, true) ~= nil
end

-- @fn:IsPickaxeTool
local function IsPickaxeTool(tool)
    if not tool or not tool:IsA("Tool") then
        return false
    end
    local toolClass = string.lower(tostring(tool:GetAttribute("Class") or ""))
    local toolName = string.lower(tool.Name)
    return toolClass == "pickaxe" or toolName:find("pickaxe", 1, true) ~= nil
end

-- @section:Mob Filters
-- @fn:IsStoneMob
local function IsStoneMob(mob)
    if not mob or not mob.Parent then
        return false
    end
    if mob:GetAttribute("DeflectPart") == true or mob:GetAttribute("Mutation_Stone") == true then
        return true
    end
    local mutationName = string.lower(tostring(mob:GetAttribute("Mutations")
        or mob:GetAttribute("Mutation")
        or mob:GetAttribute("MutationModelName")
        or ""))
    return mutationName:find("stone", 1, true) ~= nil
        or mutationName:find("iron", 1, true) ~= nil
        or mutationName:find("armor", 1, true) ~= nil
end

-- @fn:IsMoleMan
local function IsMoleMan(mob)
    if not mob or not mob.Parent then
        return false
    end
    local identityText = string.lower(tostring(mob.Name or "")
        .. " "
        .. tostring(mob:GetAttribute("RealName") or "")
        .. " "
        .. tostring(mob:GetAttribute("AwardType") or "")
        .. " "
        .. tostring(mob:GetAttribute("NpcSoundType") or ""))
    if identityText:find("mole", 1, true) then
        return true
    end
    local humanoid = mob:FindFirstChildOfClass("Humanoid")
    if humanoid and humanoid.MaxHealth >= 2500 and mob:GetAttribute("DungeonWaveNpc") ~= true then
        return true
    end
    return false
end

-- @fn:IsMobOverHpLimit
local function IsMobOverHpLimit(mob)
    if not State.skipHighHpMobs or not mob or not mob.Parent then
        return false
    end
    local humanoid = mob:FindFirstChildOfClass("Humanoid")
    local maxHpLimit = tonumber(State.maxMobHp) or 1000
    if humanoid and humanoid.MaxHealth > maxHpLimit then
        return true
    end
    return false
end

-- @fn:DisableCorpseCollision
local function DisableCorpseCollision()
    if not State.disableCorpseCollision then
        return
    end
    local now = tick()
    if now - State.lastCorpseSweep < 1.5 then
        return
    end
    State.lastCorpseSweep = now
    -- @fn:disableCollisionIn
    local function disableCollisionIn(model)
        for _, part in ipairs(model:GetDescendants()) do
            if part:IsA("BasePart") and part.CanCollide then
                part.CanCollide = false
            end
        end
    end
    local npcFolder = Workspace:FindFirstChild("Npc") or Workspace:FindFirstChild("NPC")
    if npcFolder then
        for _, npcModel in ipairs(npcFolder:GetChildren()) do
            local humanoid = npcModel:FindFirstChildOfClass("Humanoid")
            if humanoid and humanoid.Health <= 0 then
                disableCollisionIn(npcModel)
            end
        end
    end
    local itemsFolder = Workspace:FindFirstChild("Items")
    if itemsFolder then
        for _, item in ipairs(itemsFolder:GetChildren()) do
            if item:GetAttribute("Corpse") ~= nil
                or item:GetAttribute("IsCorpse") == true
                or item:FindFirstChildOfClass("Humanoid") then
                disableCollisionIn(item)
            end
        end
    end
end

-- @section:Tool Actions
-- @fn:GetToolDamage
local function GetToolDamage(tool)
    local damage = tonumber(tool:GetAttribute("Damage")) or tonumber(tool:GetAttribute("BaseDamage")) or 0
    if (tool.Name == "Sword_Executioner" or tool.Name == "Sword_Samurai" or tool.Name == "Sword_BountyHunter")
        and damage == 0 then
        damage = 50
    elseif tool.Name == "Sword_Wooden" and damage == 0 then
        damage = 5
    end
    return damage
end

-- @fn:FindBestTool
local function FindBestTool(toolFilter)
    local bestTool, bestDamage = nil, -1
    local containers = {}
    local character = GetCharacter()
    local backpack = LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack")
    if character then
        table.insert(containers, character)
    end
    if backpack then
        table.insert(containers, backpack)
    end
    for _, container in ipairs(containers) do
        for _, tool in ipairs(container:GetChildren()) do
            if tool:IsA("Tool") and toolFilter(tool) then
                local damage = GetToolDamage(tool)
                if damage > bestDamage then
                    bestDamage = damage
                    bestTool = tool
                end
            end
        end
    end
    return bestTool
end

-- @fn:EquipTool
local function EquipTool(tool)
    if not KnitServices.ToolService or not tool then
        return false
    end
    local equippedTool = GetEquippedTool()
    if equippedTool == tool then
        return true
    end
    if equippedTool then
        pcall(function()
            KnitServices.ToolService:UnequipTool()
        end)
        task.wait(0.05)
    end
    local equipSucceeded = pcall(function()
        KnitServices.ToolService:EquipTool(tool)
    end)
    return equipSucceeded
end

-- @fn:ExtendToolRange
local function ExtendToolRange(tool, minimumRange)
    if not tool then
        return
    end
    local baseRange = tool:GetAttribute("HubBaseRange") or tool:GetAttribute("Range") or 10
    if not tool:GetAttribute("HubBaseRange") then
        tool:SetAttribute("HubBaseRange", baseRange)
    end
    tool:SetAttribute("Range", math.max(baseRange, tonumber(minimumRange) or baseRange))
end

-- @fn:GetUndergroundPosition
local function GetUndergroundPosition(model, depth)
    if not model then
        return nil
    end
    local pivot = model:GetPivot()
    local hasBoundingBox, boundingCFrame, boundingSize = pcall(function()
        return model:GetBoundingBox()
    end)
    local bottomY = pivot.Position.Y - 2
    local positionX, positionZ = pivot.Position.X, pivot.Position.Z
    if hasBoundingBox and typeof(boundingCFrame) == "CFrame" and typeof(boundingSize) == "Vector3" then
        bottomY = boundingCFrame.Position.Y - boundingSize.Y * 0.5
        positionX, positionZ = boundingCFrame.Position.X, boundingCFrame.Position.Z
    end
    return Vector3.new(positionX, bottomY - (depth or State.underDepth or 8), positionZ)
end

-- @fn:SetCharacterNoClip
local function SetCharacterNoClip(noClip)
    local character = GetCharacter()
    if not character then
        return
    end
    for _, part in ipairs(character:GetDescendants()) do
        if part:IsA("BasePart") then
            part.CanCollide = not noClip
        end
    end
end

-- @fn:GetToolAmmo
local function GetToolAmmo(tool)
    if not tool then
        return nil
    end
    local ammoAttribute = tool:GetAttribute("Ammo")
    if typeof(ammoAttribute) == "number" then
        return ammoAttribute
    end
    local ammoValue = tool:FindFirstChild("Ammo")
    if ammoValue and ammoValue:IsA("ValueBase") and typeof(ammoValue.Value) == "number" then
        return ammoValue.Value
    end
    return nil
end

-- @fn:ReloadTool
local function ReloadTool(tool)
    if State.isReloading or not tool then
        return false
    end
    State.isReloading = true
    task.spawn(function()
        pcall(function()
            if KnitServices.ToolService and KnitServices.ToolService.Update then
                KnitServices.ToolService.Update:Fire({ "Reload", tool })
                KnitServices.ToolService.Update:Fire({ "Reload" })
            end
        end)
        pcall(function()
            local knit = GetKnit()
            local toolController = knit and knit.GetController("ToolController")
            if toolController and toolController.ActiveTool then
                if type(toolController.ActiveTool.Reload) == "function" then
                    toolController.ActiveTool:Reload()
                elseif type(toolController.ActiveTool.reload) == "function" then
                    toolController.ActiveTool:reload()
                end
            end
        end)
        task.spawn(function()
            pcall(function()
                VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.R, false, game)
                task.wait(0.03)
                VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.R, false, game)
            end)
        end)
        local deadline = os.clock() + 0.45
        while os.clock() < deadline and IsSessionActive() do
            local ammo = GetToolAmmo(tool)
            if ammo ~= nil and ammo > 0 then
                break
            end
            task.wait(0.03)
        end
        State.isReloading = false
    end)
    return true
end

-- @section:Class Progress
local EXECUTIONER_LEVEL_REQUIREMENTS = {
    [2] = { BossMeleeKills = 25, BossGunKills = 25 },
    [3] = { BossMeleeKills = 50, BossGunKills = 50 },
}
local SAMURAI_LEVEL_REQUIREMENTS = { [2] = { MeleeCrits = 25, MeleeKills = 2500 }, [3] = { MeleeCrits = 50, MeleeKills = 5000 } }
local BOUNTY_HUNTER_LEVEL_REQUIREMENTS = {
    [2] = { BanditMinerKills = 50, CrazyMinerKills = 50 },
    [3] = { BanditMinerKills = 100, CrazyMinerKills = 100 },
}
local BLACKSMITH_LEVEL_REQUIREMENTS = {
    [2] = { BlacksmithHammerKills = 1500, BuyAnvilUpgrade = 250 },
    [3] = { BuyAnvilUpgrade = 500, ForgeScrap = 2000 },
}
local PIRATE_LEVEL_REQUIREMENTS = {
    [2] = { FlintlockKills = 1500, SellGoldItems = 500 },
    [3] = { CutlassKills = 3000, SellGoldItems = 1000 },
}
local PROSPECTOR_LEVEL_REQUIREMENTS = { [2] = { MineGems = 250, MineOres = 1000 }, [3] = { MineGems = 500, MineOres = 2000 } }

-- @fn:RefreshClassData
local function RefreshClassData()
    if not KnitServices.ClassService then
        return nil
    end
    local fetchSucceeded, classData = pcall(function()
        local _, fetchedClassData = KnitServices.ClassService:GetClasses():await()
        return fetchedClassData
    end)
    if fetchSucceeded and type(classData) == "table" then
        if not classData.Catalog and State.classData and State.classData.Catalog then
            classData.Catalog = State.classData.Catalog
        end
        State.classData = classData
    end
    return State.classData
end

-- @fn:GetClassProgress
local function GetClassProgress(className)
    local classData = State.classData
    if not classData then
        return { selected = "Unknown", className = className or "Unknown", level = 0, objs = {}, reqs = {} }
    end
    local resolvedClassName = className or tostring(classData.SelectedClass or "None")
    local classProgress = classData.ClassProgress and classData.ClassProgress[resolvedClassName] or {}
    local level = tonumber(classProgress.Level) or 1
    local objectives = classProgress.Objectives or {}
    local catalogEntry = classData.Catalog and classData.Catalog[resolvedClassName] or {}
    local nextLevel = level + 1
    local requirements = catalogEntry.Requirements
        and (catalogEntry.Requirements[nextLevel] or catalogEntry.Requirements[tostring(nextLevel)]) or resolvedClassName == "Executioner" and EXECUTIONER_LEVEL_REQUIREMENTS[nextLevel] or resolvedClassName == "Samurai" and SAMURAI_LEVEL_REQUIREMENTS[nextLevel] or resolvedClassName == "Bounty Hunter" and BOUNTY_HUNTER_LEVEL_REQUIREMENTS[nextLevel] or resolvedClassName == "Blacksmith" and BLACKSMITH_LEVEL_REQUIREMENTS[nextLevel] or resolvedClassName == "Pirate" and PIRATE_LEVEL_REQUIREMENTS[nextLevel] or resolvedClassName == "Prospector" and PROSPECTOR_LEVEL_REQUIREMENTS[nextLevel] or {}
    return {
        selected = tostring(classData.SelectedClass or "None"),
        className = resolvedClassName,
        level = level,
        objs = objectives,
        reqs = requirements,
    }
end

-- @fn:GetExecutionerProgress
local function GetExecutionerProgress()
    local classProgress = GetClassProgress("Executioner")
    local meleeKillsRequired = tonumber(classProgress.reqs.BossMeleeKills) or 0
    local gunKillsRequired = tonumber(classProgress.reqs.BossGunKills) or 0
    return {
        selected = classProgress.selected,
        level = classProgress.level,
        melee = {
            cur = tonumber(classProgress.objs.BossMeleeKills) or 0,
            req = meleeKillsRequired,
            active = meleeKillsRequired > 0,
        },
        gun = {
            cur = tonumber(classProgress.objs.BossGunKills) or 0,
            req = gunKillsRequired,
            active = gunKillsRequired > 0,
        },
        rawReqs = classProgress.reqs,
        rawObjs = classProgress.objs,
    }
end

-- @fn:GetSamuraiProgress
local function GetSamuraiProgress()
    local classProgress = GetClassProgress("Samurai")
    local critsRequired = tonumber(classProgress.reqs.MeleeCrits) or 0
    local killsRequired = tonumber(classProgress.reqs.MeleeKills) or 0
    return {
        selected = classProgress.selected,
        level = classProgress.level,
        crits = {
            cur = tonumber(classProgress.objs.MeleeCrits) or 0,
            req = critsRequired,
            active = critsRequired > 0,
        },
        kills = {
            cur = tonumber(classProgress.objs.MeleeKills) or 0,
            req = killsRequired,
            active = killsRequired > 0,
        },
    }
end

-- @fn:GetBountyHunterProgress
local function GetBountyHunterProgress()
    local classProgress = GetClassProgress("Bounty Hunter")
    local banditKillsRequired = tonumber(classProgress.reqs.BanditMinerKills) or 0
    local crazyKillsRequired = tonumber(classProgress.reqs.CrazyMinerKills) or 0
    return {
        selected = classProgress.selected,
        level = classProgress.level,
        bandit = {
            cur = tonumber(classProgress.objs.BanditMinerKills) or 0,
            req = banditKillsRequired,
            active = banditKillsRequired > 0,
        },
        crazy = {
            cur = tonumber(classProgress.objs.CrazyMinerKills) or 0,
            req = crazyKillsRequired,
            active = crazyKillsRequired > 0,
        },
    }
end

-- @fn:GetBlacksmithProgress
local function GetBlacksmithProgress()
    local classProgress = GetClassProgress("Blacksmith")
    local hammerKillsRequired = tonumber(classProgress.reqs.BlacksmithHammerKills) or 0
    local anvilUpgradesRequired = tonumber(classProgress.reqs.BuyAnvilUpgrade) or 0
    local forgeScrapRequired = tonumber(classProgress.reqs.ForgeScrap) or 0
    return {
        selected = classProgress.selected,
        level = classProgress.level,
        hammer = {
            cur = tonumber(classProgress.objs.BlacksmithHammerKills) or 0,
            req = hammerKillsRequired,
            active = hammerKillsRequired > 0,
        },
        anvil = {
            cur = tonumber(classProgress.objs.BuyAnvilUpgrade) or 0,
            req = anvilUpgradesRequired,
            active = anvilUpgradesRequired > 0,
        },
        forge = {
            cur = tonumber(classProgress.objs.ForgeScrap) or 0,
            req = forgeScrapRequired,
            active = forgeScrapRequired > 0,
        },
    }
end

-- @fn:GetPirateProgress
local function GetPirateProgress()
    local classProgress = GetClassProgress("Pirate")
    local flintlockKillsRequired = tonumber(classProgress.reqs.FlintlockKills) or 0
    local cutlassKillsRequired = tonumber(classProgress.reqs.CutlassKills) or 0
    local goldSalesRequired = tonumber(classProgress.reqs.SellGoldItems) or 0
    return {
        selected = classProgress.selected,
        level = classProgress.level,
        flintlock = {
            cur = tonumber(classProgress.objs.FlintlockKills) or 0,
            req = flintlockKillsRequired,
            active = flintlockKillsRequired > 0,
        },
        cutlass = {
            cur = tonumber(classProgress.objs.CutlassKills) or 0,
            req = cutlassKillsRequired,
            active = cutlassKillsRequired > 0,
        },
        gold = {
            cur = tonumber(classProgress.objs.SellGoldItems) or 0,
            req = goldSalesRequired,
            active = goldSalesRequired > 0,
        },
    }
end

-- @fn:GetProspectorProgress
local function GetProspectorProgress()
    local classProgress = GetClassProgress("Prospector")
    local gemsRequired = tonumber(classProgress.reqs.MineGems) or 0
    local oresRequired = tonumber(classProgress.reqs.MineOres) or 0
    return {
        selected = classProgress.selected,
        level = classProgress.level,
        gems = {
            cur = tonumber(classProgress.objs.MineGems) or 0,
            req = gemsRequired,
            active = gemsRequired > 0,
        },
        ores = {
            cur = tonumber(classProgress.objs.MineOres) or 0,
            req = oresRequired,
            active = oresRequired > 0,
        },
    }
end

-- @section:Dungeon Gates & Prompts
-- @fn:IsDungeonGate
local function IsDungeonGate(instance)
    if not instance or not instance:IsA("Model") or instance.Parent ~= Workspace then
        return false
    end
    return tostring(instance.Name or ""):find("DungeonGate_", 1, true) ~= nil
end

-- @fn:IsDungeonGateCleared
local function IsDungeonGateCleared(gate)
    if not gate then
        return false
    end
    local maxWave = tonumber(gate:GetAttribute("MaxWave")) or 0
    local currentWave = tonumber(gate:GetAttribute("CurrentWave")) or 0
    local enemyCount = tonumber(gate:GetAttribute("Enemy"))
    if maxWave > 0 and currentWave >= maxWave and enemyCount ~= nil and enemyCount <= 0 then
        return true
    end
    return false
end

-- @fn:FindNearestDungeonGate
local function FindNearestDungeonGate(onlyUncleared)
    local rootPart = GetRootPart()
    local playerPosition = rootPart and rootPart.Position
    if not playerPosition then
        return nil, math.huge
    end
    local nearestGate, nearestDistance = nil, math.huge
    for _, child in ipairs(Workspace:GetChildren()) do
        if IsDungeonGate(child)
            and (not onlyUncleared or not State.completedDungeons[child] and not IsDungeonGateCleared(child)) then
            local anchor = child:FindFirstChild("QueueSpot", true)
                or child:FindFirstChild("Path1")
                or child:FindFirstChild("Gate")
                or child
            local gatePosition = GetInstancePosition(anchor) or GetInstancePosition(child)
            if gatePosition then
                local distance = (gatePosition - playerPosition).Magnitude
                if distance < nearestDistance then
                    nearestDistance = distance
                    nearestGate = child
                end
            end
        end
    end
    return nearestGate, nearestDistance
end

-- @fn:FindDungeonExitPrompt
local function FindDungeonExitPrompt()
    local rootPart = GetRootPart()
    local playerPosition = rootPart and rootPart.Position
    if not playerPosition then
        return nil
    end
    local nearestPrompt, nearestDistance = nil, math.huge
    for _, descendant in ipairs(Workspace:GetDescendants()) do
        if descendant:IsA("ProximityPrompt") and descendant.Enabled then
            local actionText = string.lower(tostring(descendant.ActionText or ""))
            local objectText = string.lower(tostring(descendant.ObjectText or ""))
            local isExitPrompt = objectText == "dungeon" and actionText:find("exit", 1, true) ~= nil or actionText == "sair"
            if isExitPrompt then
                local promptPosition = GetInstancePosition(descendant.Parent)
                local distance = promptPosition and (promptPosition - playerPosition).Magnitude or math.huge
                if distance <= 500 and distance < nearestDistance then
                    nearestDistance = distance
                    nearestPrompt = descendant
                end
            end
        end
    end
    return nearestPrompt
end

-- @fn:IsInDungeon
local function IsInDungeon()
    if tick() < (State.skipCooldownUntil or 0) then
        return false
    end
    if State.inDungeonSession then
        return true
    end
    if LocalPlayer:GetAttribute("InDungeon") == true then
        return true
    end
    if FindDungeonExitPrompt() ~= nil then
        return true
    end
    return false
end

-- @fn:FindGateEnterPrompt
local function FindGateEnterPrompt(gate)
    if not gate then
        return nil
    end
    local gatePart = gate:FindFirstChild("Gate")
    local searchRoot = gatePart or gate
    for _, prompt in ipairs(searchRoot:GetDescendants()) do
        if prompt:IsA("ProximityPrompt") and prompt.Enabled then
            local actionText = string.lower(tostring(prompt.ActionText or ""))
            if actionText:find("enter", 1, true) or actionText == "" then
                return prompt
            end
        end
    end
    return nil
end

-- @fn:TriggerProximityPrompt
local function TriggerProximityPrompt(prompt)
    if not prompt then
        return false
    end
    if typeof(fireproximityprompt) == "function" then
        pcall(fireproximityprompt, prompt)
        return true
    end
    pcall(function()
        prompt:InputHoldBegin()
        task.wait((prompt.HoldDuration or 0) + 0.1)
        prompt:InputHoldEnd()
    end)
    return true
end

-- @section:Mob Targeting
-- @fn:IsValidMobTarget
local function IsValidMobTarget(mob)
    if not mob or not mob.Parent then
        return false
    end
    local ignoredUntil = State.ignoredMobs[mob]
    if typeof(ignoredUntil) == "number" and tick() < ignoredUntil then
        return false
    end
    if Players:GetPlayerFromCharacter(mob) then
        return false
    end
    if mob:GetAttribute("NpcFaction") == "FriendlyCompanion" then
        return false
    end
    if mob:GetAttribute("MimicChestDamageable") == false then
        return false
    end
    local humanoid = mob:FindFirstChildOfClass("Humanoid")
    if not humanoid or humanoid.Health <= 0 then
        return false
    end
    if mob:GetAttribute("RuntimeChestModel") == true and humanoid.MaxHealth > 100000000 then
        return false
    end
    return true
end

-- @fn:IsBossMob
local function IsBossMob(mob)
    if not mob then
        return false
    end
    if mob:GetAttribute("IsBoss") == true or mob:GetAttribute("Boss") == true then
        return true
    end
    local identityText = string.lower(tostring(mob.Name or "")
        .. " "
        .. tostring(mob:GetAttribute("RealName") or "")
        .. " "
        .. tostring(mob:GetAttribute("AwardType") or ""))
    if State.currentDungeonGate then
        local bossWaveName = string.lower(tostring(State.currentDungeonGate:GetAttribute("BossWaveName") or ""))
        if bossWaveName ~= "" and identityText:find(bossWaveName, 1, true) then
            return true
        end
    end
    if identityText:find("boss", 1, true)
        or identityText:find("goblin_brute", 1, true)
        or identityText:find("mole man", 1, true)
        or identityText:find("moleman", 1, true)
        or identityText:find("lord", 1, true)
        or identityText:find("widow", 1, true)
        or identityText:find("king", 1, true)
        or identityText:find("queen", 1, true)
        or identityText:find("golem", 1, true)
        or identityText:find("warden", 1, true)
        or identityText:find("giant", 1, true)
        or identityText:find("titan", 1, true)
        or identityText:find("chief", 1, true)
        or identityText:find("dragon", 1, true)
        or identityText:find("guardian", 1, true)
        or identityText:find("champion", 1, true)
        or identityText:find("general", 1, true)
        or identityText:find("commander", 1, true)
        or identityText:find("colossus", 1, true)
        or identityText:find("behemoth", 1, true)
        or identityText:find("reaper", 1, true) then
        return true
    end
    local humanoid = mob:FindFirstChildOfClass("Humanoid")
    if mob:GetAttribute("DungeonWaveNpc") == true and mob:GetAttribute("GoblinScepterConvertible") == false then
        return true
    end
    if mob:GetAttribute("DungeonWaveNpc") == true and humanoid and humanoid.MaxHealth >= 1200 then
        return true
    end
    local ancestor = mob.Parent
    while ancestor and ancestor ~= Workspace do
        if string.lower(ancestor.Name or ""):find("wave", 1, true) then
            return true
        end
        ancestor = ancestor.Parent
    end
    return false
end

-- @fn:IsDungeonLoopActive
local function IsDungeonLoopActive()
    if State.activeMode == "Samurai" then
        return false
    end
    return State.autoDungeonLoop == true
end

-- @fn:IsDungeonMob
local function IsDungeonMob(mob, mobPosition)
    if mob:GetAttribute("DungeonWaveNpc") == true or mob:GetAttribute("SessionDungeonId") ~= nil then
        return true
    end
    if not mobPosition then
        return false
    end
    local routeStart = Workspace:GetAttribute("Start_Position")
    local routeEnd = Workspace:GetAttribute("End_Position")
    if typeof(routeStart) == "Vector3" and typeof(routeEnd) == "Vector3" then
        local routeVector = Vector3.new(routeEnd.X - routeStart.X, 0, routeEnd.Z - routeStart.Z)
        if routeVector.Magnitude > 0.1 then
            local routeDirection = routeVector.Unit
            local offsetFromStart = Vector3.new(mobPosition.X - routeStart.X, 0, mobPosition.Z - routeStart.Z)
            local lateralDistance = (offsetFromStart - routeDirection * offsetFromStart:Dot(routeDirection)).Magnitude
            if lateralDistance > 160 then
                return true
            end
        end
    end
    return false
end

-- @fn:GetNearbyMobs
local function GetNearbyMobs(maxDistance)
    local rootPart = GetRootPart()
    if not rootPart then
        return {}
    end
    local playerPosition = rootPart.Position
    local searchRadius = maxDistance or math.huge
    local mobs, seenMobs = {}, {}
    -- @fn:tryAddMob
    local function tryAddMob(mob)
        if not mob or seenMobs[mob] or not IsValidMobTarget(mob) then
            return
        end
        if IsDungeonLoopActive() and State.inDungeonSession and mob:GetAttribute("DungeonWaveNpc") ~= true then
            return
        end
        local mobPosition = GetInstancePosition(mob)
        if not State.huntDungeonJails and not (IsDungeonLoopActive() and State.inDungeonSession) then
            if IsDungeonMob(mob, mobPosition) then
                return
            end
        end
        if mobPosition
            and (searchRadius == math.huge or (mobPosition - playerPosition).Magnitude <= searchRadius) then
            seenMobs[mob] = true
            table.insert(mobs, mob)
        end
    end
    local npcFolder = Workspace:FindFirstChild("Npc") or Workspace:FindFirstChild("NPC")
    if npcFolder then
        for _, npcModel in ipairs(npcFolder:GetChildren()) do
            if npcModel:IsA("Model") then
                tryAddMob(npcModel)
            end
        end
    end
    for _, taggedModel in ipairs(CollectionService:GetTagged("NpcManager")) do
        if taggedModel:IsA("Model") then
            tryAddMob(taggedModel)
        end
    end
    if #mobs == 0 and tick() - (State.lastDeepMobScan or 0) >= 1.5 then
        State.lastDeepMobScan = tick()
        for _, humanoid in ipairs(Workspace:GetDescendants()) do
            if humanoid:IsA("Humanoid") and humanoid.Parent and humanoid.Parent:IsA("Model") then
                if humanoid.Parent:GetAttribute("NpcFaction") == "Enemy" then
                    tryAddMob(humanoid.Parent)
                end
            end
        end
    end
    table.sort(mobs, function(mobA, mobB)
        if State.bossPriority then
            local isBossA, isBossB = IsBossMob(mobA), IsBossMob(mobB)
            if isBossA ~= isBossB then
                return isBossA
            end
        end
        local positionA, positionB = GetInstancePosition(mobA), GetInstancePosition(mobB)
        if not positionA then
            return false
        end
        if not positionB then
            return true
        end
        return (positionA - playerPosition).Magnitude < (positionB - playerPosition).Magnitude
    end)
    return mobs
end

-- @section:Melee Combat
-- @fn:SwingActiveTool
local function SwingActiveTool()
    local knit = GetKnit()
    if not knit then
        return false
    end
    local gotController, toolController = pcall(function()
        return knit.GetController("ToolController")
    end)
    if not gotController or not toolController or not toolController.ActiveTool then
        return false
    end
    local activeTool = toolController.ActiveTool
    if type(activeTool.Swing) ~= "function" then
        return false
    end
    local didSwing = false
    pcall(function()
        if typeof(activeTool) == "table" then
            if activeTool.Debounce ~= nil then
                activeTool.Debounce = false
            end
            if activeTool.debounce ~= nil then
                activeTool.debounce = false
            end
            if activeTool.CanSwing ~= nil then
                activeTool.CanSwing = true
            end
            if activeTool.canSwing ~= nil then
                activeTool.canSwing = true
            end
        end
        activeTool:Swing()
        didSwing = true
    end)
    return didSwing
end

-- @fn:SwingToolAtTargets
local function SwingToolAtTargets(tool, targets, range)
    ExtendToolRange(tool, range)
    pcall(function()
        if tool and type(tool.Activate) == "function" then
            tool:Activate()
        end
    end)
    SwingActiveTool()
    return pcall(function()
        KnitServices.ToolService.Update:Fire({ "Swing", targets })
    end)
end

-- @fn:TrySkipStuckMob
local function TrySkipStuckMob(mob, timeoutSeconds)
    if not mob then
        return false
    end
    local humanoid = mob:FindFirstChildOfClass("Humanoid")
    local health = humanoid and humanoid.Health or 0
    local now = tick()
    if mob ~= State.targetLockMob or health < State.targetLockHp - 0.5 then
        State.targetLockMob = mob
        State.targetLockTime = now
        State.targetLockHp = health
        return false
    end
    if now - State.targetLockTime >= (timeoutSeconds or 5) then
        State.ignoredMobs[mob] = now + 30
        State.targetLockMob = nil
        LogEvent("SKIP", "No HP drop for 5s, skipping mob: " .. tostring(mob.Name))
        return true
    end
    return false
end

-- @fn:SwingPickaxeAtArmoredMobs
local function SwingPickaxeAtArmoredMobs(mobList, primaryMob)
    if IsBossMob(primaryMob) or not IsStoneMob(primaryMob) then
        return false
    end
    local pickaxeTool = FindBestTool(IsPickaxeTool)
    if not pickaxeTool then
        return false
    end
    if not EquipTool(pickaxeTool) then
        return false
    end
    local armoredMobs = {}
    for _, mob in ipairs(mobList) do
        if not IsBossMob(mob) and IsStoneMob(mob) then
            table.insert(armoredMobs, mob)
        end
    end
    if #armoredMobs == 0 then
        return false
    end
    local swingOk, swingError = SwingToolAtTargets(pickaxeTool, armoredMobs, State.auraRange)
    if not swingOk then
        LogEvent("ERR", "Pickaxe swing failed: " .. tostring(swingError))
    elseif tick() - State.lastAttackLog >= 3 then
        State.lastAttackLog = tick()
        LogEvent(
            "PICKAXE",
            string.format("Swing x%d (%s) -> %s", #armoredMobs, pickaxeTool.Name, primaryMob.Name)
        )
    end
    State.lastStatus = "Pickaxe -> " .. tostring(primaryMob.Name)
    return true
end

-- @section:Quest Attacks
-- @fn:RunMeleeQuestAttack
local function RunMeleeQuestAttack()
    local nearbyMobs = GetNearbyMobs(State.auraRange)
    if #nearbyMobs == 0 then
        State.underTargetPos = nil
        State.lastStatus = "Melee Quest: Scanning for Boss/Mobs..."
        return
    end
    local targetMob = nearbyMobs[1]
    if TrySkipStuckMob(targetMob, 5) then
        State.underTargetPos = nil
        return
    end
    for _, mob in ipairs(nearbyMobs) do
        LogMobDetails(mob)
    end
    -- @fn:applyAttackPosition
    local function applyAttackPosition()
        if State.underAttack then
            local undergroundPos = GetUndergroundPosition(targetMob, State.underDepth)
            if undergroundPos then
                State.underTargetPos = undergroundPos
                TeleportTo(CFrame.new(undergroundPos))
            end
        elseif State.safeHover then
            State.underTargetPos = nil
            local mobPos = GetInstancePosition(targetMob)
            if mobPos then
                TeleportTo(CFrame.new(mobPos + Vector3.new(0, State.hoverHeight, 0)))
            end
        else
            State.underTargetPos = nil
        end
    end
    local pickaxeTool = IsStoneMob(targetMob) and FindBestTool(IsPickaxeTool)
    if pickaxeTool then
        applyAttackPosition()
        if SwingPickaxeAtArmoredMobs(nearbyMobs, targetMob) then
            return
        end
    end
    local meleeTool = FindBestTool(IsMeleeTool)
    if not meleeTool then
        State.underTargetPos = nil
        State.lastStatus = "No Melee/Sword found!"
        return
    end
    if not EquipTool(meleeTool) then
        State.underTargetPos = nil
        return
    end
    applyAttackPosition()
    local swingOk, swingError = SwingToolAtTargets(meleeTool, nearbyMobs, State.auraRange)
    if not swingOk then
        LogEvent("ERR", "Swing failed: " .. tostring(swingError))
    elseif tick() - State.lastAttackLog >= 3 then
        State.lastAttackLog = tick()
        LogEvent("MELEE", string.format("Swing x%d (%s) -> %s", #nearbyMobs, meleeTool.Name, targetMob.Name))
    end
    State.lastStatus = "Melee Swing -> " .. tostring(targetMob.Name)
end

State.GunPrep = {}

-- @fn:RunGunQuestAttack
local function RunGunQuestAttack()
    if type(State.GunPrep.checkMidFightAmmo) == "function" then
        if State.GunPrep.checkMidFightAmmo() then
            return
        end
    end
    local nearbyMobs = GetNearbyMobs(State.gunRange)
    if #nearbyMobs == 0 then
        State.underTargetPos = nil
        State.bossRoomLockXZ = nil
        State.goldHoldPos = nil
        State.shredPauseGlide = false
        State.routeGlidePaused = false
        State.lastStatus = "Gun Quest: Scanning for Boss/Mobs..."
        return
    end
    State.routeGlidePaused = true
    local targetMob = nearbyMobs[1]
    for _, mob in ipairs(nearbyMobs) do
        LogMobDetails(mob)
    end
    local aimPart = targetMob:FindFirstChild("Head")
        or targetMob.PrimaryPart
        or targetMob:FindFirstChildWhichIsA("BasePart", true)
    local rootPart = GetRootPart()
    if not aimPart or not rootPart then
        return
    end
    local isBoss = IsBossMob(targetMob)
    if not isBoss then
        if IsStoneMob(targetMob) and FindBestTool(IsPickaxeTool) then
            if State.underAttack then
                local undergroundPos = GetUndergroundPosition(targetMob, State.underDepth)
                if undergroundPos then
                    State.underTargetPos = undergroundPos
                    TeleportTo(CFrame.new(undergroundPos))
                end
            else
                State.underTargetPos = nil
            end
            if SwingPickaxeAtArmoredMobs(nearbyMobs, targetMob) then
                State.lastStatus = "Gun Quest (Pickaxe Iron) -> " .. tostring(targetMob.Name)
                return
            end
        end
        local meleeTool = FindBestTool(IsMeleeTool)
        if meleeTool then
            if State.underAttack then
                local undergroundPos = GetUndergroundPosition(targetMob, State.underDepth)
                if undergroundPos then
                    State.underTargetPos = undergroundPos
                    TeleportTo(CFrame.new(undergroundPos))
                end
            else
                State.underTargetPos = nil
            end
            if SwingPickaxeAtArmoredMobs(nearbyMobs, targetMob) then
                return
            end
            if EquipTool(meleeTool) then
                local nonBossMobs = {}
                for _, mob in ipairs(nearbyMobs) do
                    if not IsBossMob(mob) then
                        table.insert(nonBossMobs, mob)
                    end
                end
                if #nonBossMobs > 0 then
                    SwingToolAtTargets(meleeTool, nonBossMobs, State.auraRange)
                    State.lastStatus = "Gun Quest (Melee Mob) -> " .. tostring(targetMob.Name)
                    return
                end
            end
        end
    end
    local gunTool = type(State.GunPrep.findShotgun) == "function" and State.GunPrep.findShotgun() or FindBestTool(IsGunTool)
    if not gunTool then
        State.lastStatus = "No Gun! Run 'Auto Fly Loot & Sell' first."
        return
    end
    if not EquipTool(gunTool) then
        return
    end
    if State.autoReload then
        local ammoCount = GetToolAmmo(gunTool)
        if ammoCount ~= nil and ammoCount <= 0 then
            ReloadTool(gunTool)
            State.lastStatus = "Reloading " .. gunTool.Name .. "..."
            return
        end
    end
    if isBoss then
        local bossHoverHeight = tonumber(State.bossHoverHeight) or 20
        local floorY = State.dungeonFloorY or aimPart.Position.Y - 4
        local arenaCenter = State.bossArenaCenter
        if arenaCenter
            and Vector3.new(arenaCenter.X - aimPart.Position.X, 0, arenaCenter.Z - aimPart.Position.Z).Magnitude > 110 then
            arenaCenter = nil
        end
        if not arenaCenter then
            if not State.bossRoomLockXZ then
                State.bossRoomLockXZ = Vector3.new(aimPart.Position.X, floorY, aimPart.Position.Z)
            end
            arenaCenter = State.bossRoomLockXZ
        end
        local hoverBase = Vector3.new(arenaCenter.X, floorY + 2, arenaCenter.Z)
        local hoverHeight = bossHoverHeight
        local raycastParams = RaycastParams.new()
        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
        local character = GetCharacter()
        raycastParams.FilterDescendantsInstances = character and { character } or {}
        local ceilingHit = Workspace:Raycast(hoverBase, Vector3.new(0, bossHoverHeight + 4, 0), raycastParams)
        if ceilingHit then
            hoverHeight = math.max(10, ceilingHit.Position.Y - floorY - 3.5)
        end
        local hoverPos = Vector3.new(hoverBase.X, floorY + hoverHeight, hoverBase.Z)
        State.underTargetPos = hoverPos
        TeleportTo(CFrame.new(hoverPos))
    elseif State.underAttack then
        local undergroundPos = GetUndergroundPosition(targetMob, State.underDepth)
        if undergroundPos then
            State.underTargetPos = undergroundPos
            TeleportTo(CFrame.new(undergroundPos))
        end
    elseif State.safeHover then
        State.underTargetPos = nil
        TeleportTo(CFrame.new(aimPart.Position + Vector3.new(0, State.hoverHeight + 6, 0)))
    else
        State.underTargetPos = nil
    end
    if SwingPickaxeAtArmoredMobs(nearbyMobs, targetMob) then
        return
    end
    local shotOrigin = rootPart.Position + Vector3.new(0, 1.5, 0)
    local shotTarget = aimPart.Position
    local isShotgun = string.lower(gunTool.Name):find("shotgun", 1, true) ~= nil
    local pelletCount = isShotgun and math.clamp(tonumber(gunTool:GetAttribute("Pellets") or 8) or 8, 4, 16) or 1
    local shots = {}
    for _ = 1, pelletCount do
        table.insert(shots, { Start = shotOrigin, EndPos = shotTarget, HeadShot = State.headshotOnly })
    end
    local shootOk, shootError = pcall(function()
        KnitServices.ToolService.Update:Fire({ "Shoot", shots })
    end)
    if not shootOk then
        LogEvent("ERR", "Shoot failed: " .. tostring(shootError))
    elseif tick() - State.lastAttackLog >= 3 then
        State.lastAttackLog = tick()
        LogEvent("GUN", string.format("Shoot x%d (%s) -> %s", #shots, gunTool.Name, targetMob.Name))
    end
    State.lastStatus = "Gun Shoot -> " .. tostring(targetMob.Name)
end

-- @section:Navigation & Route Glide
-- @fn:GetDungeonDirection
local function GetDungeonDirection()
    local startPos = Workspace:GetAttribute("Start_Position")
    local endPos = Workspace:GetAttribute("End_Position")
    if typeof(startPos) == "Vector3" and typeof(endPos) == "Vector3" then
        local flatDelta = Vector3.new(endPos.X - startPos.X, 0, endPos.Z - startPos.Z)
        if flatDelta.Magnitude > 0.1 then
            return flatDelta.Unit
        end
    end
    return Vector3.new(0, 0, 1)
end

-- @fn:SetPlatformStand
local function SetPlatformStand(isEnabled)
    local humanoid = GetHumanoid()
    if humanoid then
        pcall(function()
            humanoid.PlatformStand = isEnabled == true
        end)
    end
end

-- @fn:RequestStreamAround
local function RequestStreamAround(position)
    if typeof(LocalPlayer.RequestStreamAroundAsync) == "function" then
        task.spawn(function()
            pcall(function()
                LocalPlayer:RequestStreamAroundAsync(position, 1)
            end)
        end)
    end
end

-- @fn:IsMobHuntMode
local function IsMobHuntMode(modeName)
    return modeName == "Samurai"
        or modeName == "Bounty"
        or modeName == "BountyHunter"
        or modeName == "Blacksmith"
        or modeName == "PirateFlintlock"
        or modeName == "PirateCutlass"
end

-- @fn:FindNearestDungeonJail
local function FindNearestDungeonJail(fromPos, maxGateDistance)
    local nearestJail, nearestJailPos, nearestStructure = nil, nil, nil
    local nearestDistance = math.huge
    local gateRadius = maxGateDistance or 900
    for _, gateModel in ipairs(Workspace:GetChildren()) do
        if gateModel:IsA("Model") and tostring(gateModel.Name or ""):find("DungeonGate_", 1, true) ~= nil then
            local gatePos = GetInstancePosition(gateModel)
            local gateDistance = gatePos and Vector3.new(gatePos.X - fromPos.X, 0, gatePos.Z - fromPos.Z).Magnitude or math.huge
            if gateDistance <= gateRadius then
                for _, dungeonRoom in ipairs(gateModel:GetChildren()) do
                    if tostring(dungeonRoom.Name or ""):match("^Dungeon_") then
                        local structure = dungeonRoom:FindFirstChild("Structure")
                        if structure then
                            for _, jailModel in ipairs(structure:GetChildren()) do
                                if jailModel:IsA("Model")
                                    and not State.visitedDungeonJails[jailModel]
                                    and tostring(jailModel.Name or ""):match("^DungeonJail_") then
                                    local jailPos = GetInstancePosition(jailModel)
                                    if jailPos then
                                        local jailTargetPos = Vector3.new(jailPos.X, jailPos.Y + 10, jailPos.Z)
                                        local jailDistance = (jailTargetPos - fromPos).Magnitude
                                        if jailDistance < nearestDistance then
                                            nearestDistance = jailDistance
                                            nearestJail = jailModel
                                            nearestJailPos = jailTargetPos
                                            nearestStructure = structure
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return nearestJail, nearestJailPos, nearestStructure
end

-- @fn:MarkNearbyJailsVisited
local function MarkNearbyJailsVisited(structure, center, radius)
    if not structure then
        return
    end
    for _, jailModel in ipairs(structure:GetChildren()) do
        if jailModel:IsA("Model") and tostring(jailModel.Name or ""):match("^DungeonJail_") then
            local jailPos = GetInstancePosition(jailModel)
            if jailPos and (Vector3.new(jailPos.X, jailPos.Y + 10, jailPos.Z) - center).Magnitude <= radius then
                State.visitedDungeonJails[jailModel] = true
            end
        end
    end
end

-- @fn:StartRouteGlide
local function StartRouteGlide(modeName, glideSpeed)
    if State.connections.routeGlide and State.routeGlideMode == modeName then
        return
    end
    CancelTrackedTask("routeGlide")
    State.routeGlideMode = modeName
    State.activeJailDetour = nil
    State.goldHoldPos = nil
    if modeName == "PirateGold" then
        State.goldLapCount = 0
    elseif modeName == "Prospector" then
        State.prospectorLapCount = 0
    elseif IsMobHuntMode(modeName) then
        State.mobLapCount = 0
    end
    local lanePos = nil
    local holdUntil = 0
    local lastStreamRequest = 0
    local lastStatusUpdate = 0
    local lastJailScan = 0
    State.connections.routeGlide = RunService.RenderStepped:Connect(function(deltaTime)
        if not IsSessionActive() or State.activeMode ~= modeName then
            CancelTrackedTask("routeGlide")
            State.routeGlidePaused = false
            State.routeGlidePos = nil
            State.routeGlideMode = nil
            State.activeJailDetour = nil
            State.goldHoldPos = nil
            return
        end
        if State.goldHoldPos then
            local rootPart = GetRootPart()
            if rootPart then
                SetCharacterNoClip(true)
                SetPlatformStand(true)
                rootPart.Anchored = false
                rootPart.AssemblyLinearVelocity = Vector3.zero
                rootPart.AssemblyAngularVelocity = Vector3.zero
                rootPart.CFrame = CFrame.new(State.goldHoldPos)
            end
            return
        end
        if State.routeGlidePaused
            or State.shredPauseGlide
            or State.underTargetPos ~= nil
            or State.inDungeonSession then
            return
        end
        local rootPart = GetRootPart()
        if not rootPart then
            return
        end
        local glideOk, glideError = pcall(function()
            deltaTime = math.min(math.max(deltaTime or 0, 0), 0.05)
            local speed = glideSpeed or 1500
            local laneDirection = GetDungeonDirection()
            local now = os.clock()
            local currentPos = State.routeGlidePos or Vector3.new(rootPart.Position.X, State.flyHeight, rootPart.Position.Z)
            if not lanePos then
                lanePos = Vector3.new(currentPos.X, State.flyHeight, currentPos.Z)
            end
            if now < holdUntil then
                SetCharacterNoClip(true)
                SetPlatformStand(true)
                rootPart.Anchored = false
                rootPart.AssemblyLinearVelocity = Vector3.zero
                rootPart.AssemblyAngularVelocity = Vector3.zero
                rootPart.CFrame = CFrame.new(currentPos, currentPos + laneDirection)
                return
            end
            local isHuntingJails = State.huntDungeonJails == true and IsMobHuntMode(modeName) and not State.seekingAmmo
            if isHuntingJails and not State.activeJailDetour and now - lastJailScan >= 0.35 then
                lastJailScan = now
                local jailRoom, jailPos, jailStructure = FindNearestDungeonJail(lanePos, 900)
                if jailRoom and jailPos then
                    State.activeJailDetour = { room = jailRoom, pos = jailPos, structure = jailStructure }
                end
            elseif not isHuntingJails then
                State.activeJailDetour = nil
            end
            local nextPos, lookDirection
            local jailDetour = State.activeJailDetour
            if jailDetour
                and jailDetour.room
                and jailDetour.room.Parent
                and not State.visitedDungeonJails[jailDetour.room] then
                local toJail = jailDetour.pos - currentPos
                local jailDistance = toJail.Magnitude
                local stepDistance = speed * deltaTime
                if jailDistance <= math.max(stepDistance, 12) then
                    nextPos = jailDetour.pos
                    State.visitedDungeonJails[jailDetour.room] = true
                    MarkNearbyJailsVisited(jailDetour.structure, jailDetour.pos, 85)
                    State.activeJailDetour = nil
                    holdUntil = now + 0.15
                else
                    nextPos = currentPos + toJail / jailDistance * stepDistance
                end
                lookDirection = jailDistance > 0.1 and toJail / jailDistance or laneDirection
            else
                State.activeJailDetour = nil
                local toLane = lanePos - currentPos
                local laneDistance = toLane.Magnitude
                if laneDistance > 35 then
                    local laneStep = speed * deltaTime
                    nextPos = laneDistance <= laneStep and lanePos or currentPos + toLane / laneDistance * laneStep
                    lookDirection = toLane / laneDistance
                else
                    nextPos = Vector3.new(lanePos.X, State.flyHeight, lanePos.Z) + laneDirection * speed * deltaTime
                    local startPos = Workspace:GetAttribute("Start_Position")
                    local endPos = Workspace:GetAttribute("End_Position")
                    if typeof(startPos) == "Vector3" and typeof(endPos) == "Vector3" then
                        local overshoot = Vector3.new(nextPos.X - endPos.X, 0, nextPos.Z - endPos.Z)
                        if overshoot:Dot(laneDirection) > 0 then
                            nextPos = Vector3.new(startPos.X, State.flyHeight, startPos.Z)
                            table.clear(State.visitedDungeonJails)
                            if modeName == "PirateGold" then
                                State.goldLapCount = (State.goldLapCount or 0) + 1
                                LogEvent(
                                    "PIRATE_GOLD",
                                    "Completed search lap #" .. tostring(State.goldLapCount)
                                )
                            elseif modeName == "Prospector" then
                                State.prospectorLapCount = (State.prospectorLapCount or 0) + 1
                                LogEvent(
                                    "PROSPECTOR",
                                    "Completed ore search lap #" .. tostring(State.prospectorLapCount)
                                )
                            elseif IsMobHuntMode(modeName) then
                                State.mobLapCount = (State.mobLapCount or 0) + 1
                                LogEvent("MOB_FLY", string.format(
                                    "%s completed search lap #%d",
                                    tostring(modeName),
                                    State.mobLapCount
                                ))
                            end
                        end
                    end
                    lanePos = nextPos
                    lookDirection = laneDirection
                end
            end
            State.routeGlidePos = nextPos
            SetCharacterNoClip(true)
            SetPlatformStand(true)
            rootPart.Anchored = false
            rootPart.AssemblyLinearVelocity = Vector3.zero
            rootPart.AssemblyAngularVelocity = Vector3.zero
            rootPart.CFrame = CFrame.new(nextPos, nextPos + lookDirection)
            if now - lastStreamRequest >= 0.2 then
                lastStreamRequest = now
                RequestStreamAround(nextPos)
            end
            if now - lastStatusUpdate >= 0.5 then
                lastStatusUpdate = now
                if State.activeJailDetour then
                    State.lastStatus = string.format("%s -> DungeonJail (Z=%.0f)...", tostring(modeName), nextPos.Z)
                else
                    State.lastStatus = string.format("%s gliding (Z=%.0f)...", tostring(modeName), nextPos.Z)
                end
            end
        end)
        if not glideOk and os.clock() - lastStatusUpdate >= 2 then
            lastStatusUpdate = os.clock()
            LogEvent("GLIDE_ERR", tostring(glideError))
        end
    end)
end

-- @section:Dungeon Loop
-- @fn:ReleaseFromUnderground
local function ReleaseFromUnderground()
    local rootPart = GetRootPart()
    if rootPart then
        rootPart.Anchored = false
        rootPart.AssemblyLinearVelocity = Vector3.zero
        if State.wasUnderground then
            local safeHeightY = State.dungeonFloorY and State.dungeonFloorY + 3
                or rootPart.Position.Y + (State.underDepth or 5) + 4
            if rootPart.Position.Y < safeHeightY - 1 then
                rootPart.CFrame = CFrame.new(rootPart.Position.X, safeHeightY, rootPart.Position.Z)
            end
        end
    end
    State.wasUnderground = false
    SetCharacterNoClip(false)
    SetPlatformStand(false)
end

-- @fn:FindBossArena
local function FindBossArena()
    local rootPart = GetRootPart()
    local playerPos = rootPart and rootPart.Position
    if not playerPos then
        return nil
    end
    local gateCandidates = {}
    if State.currentDungeonGate and State.currentDungeonGate.Parent then
        table.insert(gateCandidates, State.currentDungeonGate)
    end
    for _, child in ipairs(Workspace:GetChildren()) do
        local childName = tostring(child.Name or "")
        if (IsDungeonGate(child) or childName:match("^Dungeon_")) and child ~= State.currentDungeonGate then
            local childPos = GetInstancePosition(child)
            if not childPos or (childPos - playerPos).Magnitude <= 2500 then
                table.insert(gateCandidates, child)
            end
        end
    end
    local arenaPos, arenaGatePos, arenaBarrierPos, bossRoomMarkerPos = nil, nil, nil, nil
    local arenaGatePath, arenaBarrierPath, arenaPath = nil, nil, nil
    for _, candidate in ipairs(gateCandidates) do
        for _, descendant in ipairs(candidate:GetDescendants()) do
            local descendantName = string.lower(descendant.Name or "")
            if descendantName == "arenagate" then
                if not arenaGatePos then
                    arenaGatePos = GetInstancePosition(descendant)
                    arenaGatePath = descendant:GetFullName()
                end
            elseif descendantName == "arenabarrier" then
                if not arenaBarrierPos then
                    arenaBarrierPos = GetInstancePosition(descendant)
                    arenaBarrierPath = descendant:GetFullName()
                end
            elseif descendantName == "arena" then
                if not arenaPos then
                    if descendant:IsA("Model") then
                        local hasBoundingBox, boundingBox = pcall(function()
                            return descendant:GetBoundingBox()
                        end)
                        arenaPos = hasBoundingBox and boundingBox and boundingBox.Position
                            or GetInstancePosition(descendant)
                    else
                        arenaPos = GetInstancePosition(descendant)
                    end
                    State.bossArenaCenter = arenaPos
                    arenaPath = arenaPath or descendant:GetFullName()
                end
            elseif not bossRoomMarkerPos and (descendantName == "cheststep"
                or descendantName == "wave"
                or descendantName:match("^wave%d+$")
                or descendantName:find("bossroom", 1, true)
                or descendantName:find("bossarena", 1, true)
                or descendant:GetAttribute("BossLocked") == true
                or descendant:GetAttribute("IsBossLocked") == true) then
                bossRoomMarkerPos = GetInstancePosition(descendant)
                if not arenaPath then
                    arenaPath = descendant:GetFullName()
                end
            end
        end
        if arenaPos and arenaGatePos then
            break
        end
    end
    local gatePos = arenaGatePos or arenaBarrierPos
    arenaPath = arenaGatePath or arenaPath or arenaBarrierPath
    arenaPos = arenaPos or bossRoomMarkerPos
    if not arenaPos and not gatePos then
        return nil
    end
    return { arenaPos = arenaPos or gatePos, gatePos = gatePos, path = arenaPath }
end

-- @fn:RunDungeonStep
local function RunDungeonStep()
    if not IsDungeonLoopActive() then
        return false
    end
    local now = tick()
    local rootPart = GetRootPart()
    if not rootPart then
        return false
    end
    if IsInDungeon() then
        local waveMobs = {}
        -- NOTE: restored from the earlier build, where a bad text pass dropped the parentheses of `GetNearbyMobs(450)`.
        for _, mob in ipairs(GetNearbyMobs(450)) do
            if mob:GetAttribute("DungeonWaveNpc") == true then
                table.insert(waveMobs, mob)
            end
        end
        if #waveMobs > 0 then
            State.waveStarted = true
            local waveTarget = waveMobs[1]
            if State.skipStoneBoss and IsBossMob(waveTarget) and IsStoneMob(waveTarget) then
                State.underTargetPos = nil
                ReleaseFromUnderground()
                if State.currentDungeonGate then
                    State.completedDungeons[State.currentDungeonGate] = true
                end
                LogEvent("DUNGEON", "Stone Boss detected (" .. waveTarget.Name .. ") -> Skipping dungeon!")
                State.lastStatus = "Skipped Stone Boss, moving on..."
                local flyDirection = GetDungeonDirection()
                local skipDestination = Vector3.new(rootPart.Position.X, State.flyHeight, rootPart.Position.Z) + flyDirection * 180
                State.inDungeonSession = false
                State.waveStarted = false
                State.enteredBossRoom = false
                State._dumpedGateTree = nil
                State.currentDungeonGate = nil
                State.skipCooldownUntil = now + 3
                TeleportTo(CFrame.new(skipDestination))
                return false
            end
            if State.activeMode == "Gun" and IsBossMob(waveTarget) then
                local bossHoverHeight = tonumber(State.bossHoverHeight) or 20
                local bossPart = waveTarget:FindFirstChild("Head")
                    or waveTarget.PrimaryPart
                    or waveTarget:FindFirstChildWhichIsA("BasePart", true)
                local floorY = State.dungeonFloorY or bossPart and bossPart.Position.Y - 4 or rootPart.Position.Y
                local arenaCenter = State.bossArenaCenter
                if arenaCenter
                    and bossPart
                    and Vector3.new(arenaCenter.X - bossPart.Position.X, 0, arenaCenter.Z - bossPart.Position.Z).Magnitude > 110 then
                    arenaCenter = nil
                end
                if not arenaCenter and bossPart then
                    if not State.bossRoomLockXZ then
                        State.bossRoomLockXZ = Vector3.new(bossPart.Position.X, floorY, bossPart.Position.Z)
                    end
                    arenaCenter = State.bossRoomLockXZ
                end
                local hoverBase = arenaCenter and Vector3.new(arenaCenter.X, floorY + 2, arenaCenter.Z) or nil
                if hoverBase then
                    local hoverHeight = bossHoverHeight
                    local raycastParams = RaycastParams.new()
                    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
                    local character = GetCharacter()
                    raycastParams.FilterDescendantsInstances = character and { character } or {}
                    local ceilingHit = Workspace:Raycast(hoverBase, Vector3.new(0, bossHoverHeight + 4, 0), raycastParams)
                    if ceilingHit then
                        hoverHeight = math.max(10, ceilingHit.Position.Y - floorY - 3.5)
                    end
                    State.underTargetPos = Vector3.new(hoverBase.X, floorY + hoverHeight, hoverBase.Z)
                end
            elseif State.underAttack then
                local undergroundPos = GetUndergroundPosition(waveTarget, State.underDepth)
                if undergroundPos then
                    State.underTargetPos = undergroundPos
                end
            else
                SetPlatformStand(false)
                local targetPos = GetInstancePosition(waveTarget)
                local targetDistance = targetPos and (targetPos - rootPart.Position).Magnitude or 0
                local attackRange = State.activeMode == "Gun" and State.gunRange or State.auraRange
                if targetPos and targetDistance > attackRange * 0.8 and now - State.lastDungeonAction >= 0.4 then
                    State.lastDungeonAction = now
                    TeleportTo(CFrame.new(targetPos + Vector3.new(0, 3, 0)))
                end
            end
            return true
        end
        State.underTargetPos = nil
        SetPlatformStand(false)
        if now - State.lastDungeonAction < 1 then
            return true
        end
        local exitPrompt = FindDungeonExitPrompt()
        if exitPrompt then
            State.lastDungeonAction = now
            local exitPos = GetInstancePosition(exitPrompt.Parent)
            if exitPos then
                TeleportTo(CFrame.new(exitPos + Vector3.new(0, 3, 0)))
                task.wait(0.2)
            end
            TriggerProximityPrompt(exitPrompt)
            if State.currentDungeonGate then
                State.completedDungeons[State.currentDungeonGate] = true
            end
            State.inDungeonSession = false
            State.dungeonFloorY = nil
            State.bossArenaCenter = nil
            State.bossRoomLockXZ = nil
            State.waveStarted = false
            State.enteredBossRoom = false
            State._dumpedGateTree = nil
            LogEvent("DUNGEON", "Fired Exit prompt: " .. tostring(exitPrompt:GetFullName()))
            State.currentDungeonGate = nil
            State.lastStatus = "Exited dungeon, scanning next..."
            State.underTargetPos = nil
            task.wait(1)
            return false
        end
        if State.waveStarted or State.enteredBossRoom then
            State.lastStatus = "Waiting for next wave / Boss..."
            return true
        end
        State.lastDungeonAction = now
        local bossArena = FindBossArena()
        if bossArena then
            State.enteredBossRoom = true
            State.bossArenaCenter = bossArena.arenaPos
            local humanoid = GetHumanoid()
            local arenaFloorY = State.dungeonFloorY or rootPart.Position.Y
            if bossArena.gatePos
                and bossArena.arenaPos
                and (bossArena.gatePos - bossArena.arenaPos).Magnitude > 1 then
                local doorDirection = Vector3.new(
                    bossArena.gatePos.X - bossArena.arenaPos.X,
                    0,
                    bossArena.gatePos.Z - bossArena.arenaPos.Z
                ).Unit
                local doorEntryPos = Vector3.new(bossArena.gatePos.X, arenaFloorY, bossArena.gatePos.Z) + doorDirection * 8
                local arenaFloorPos = Vector3.new(bossArena.arenaPos.X, arenaFloorY, bossArena.arenaPos.Z)
                TeleportTo(CFrame.new(doorEntryPos, arenaFloorPos))
                task.wait(0.15)
                if humanoid then
                    humanoid:MoveTo(arenaFloorPos)
                end
                LogEvent("DUNGEON", "Warped to Boss Door & walking in: " .. tostring(bossArena.path))
                State.lastStatus = "Entering Boss Room door..."
                task.wait(1)
            else
                local arenaWarpPos = Vector3.new(bossArena.arenaPos.X, arenaFloorY, bossArena.arenaPos.Z)
                TeleportTo(CFrame.new(arenaWarpPos))
                task.wait(0.15)
                if humanoid then
                    humanoid:MoveTo(arenaWarpPos)
                end
                LogEvent("DUNGEON", "Warped to Boss Room: " .. tostring(bossArena.path))
                State.lastStatus = "Warped to Boss Room!"
                task.wait(0.8)
            end
        else
            if now - (State.lastMazeLog or 0) >= 3 then
                State.lastMazeLog = now
                LogEvent("MAZE", string.format(
                    "InDungeon=%s | Gate=%s | No BossRoom/Exit found yet",
                    tostring(LocalPlayer:GetAttribute("InDungeon")),
                    tostring(State.currentDungeonGate and State.currentDungeonGate.Name or "nil")
                ))
                if State.currentDungeonGate and not State._dumpedGateTree then
                    State._dumpedGateTree = true
                    local treeEntries = {}
                    for _, descendant in ipairs(State.currentDungeonGate:GetDescendants()) do
                        local descendantName = string.lower(descendant.Name)
                        if descendant:IsA("Folder")
                            or descendant:IsA("Model")
                            or descendant:IsA("ProximityPrompt") then
                            if descendantName:find("dungeon")
                                or descendantName:find("wave")
                                or descendantName:find("boss")
                                or descendantName:find("door")
                                or descendantName:find("room")
                                or descendantName:find("chest")
                                or descendantName:find("arena")
                                or descendantName:find("gate") then
                                table.insert(treeEntries, descendant.ClassName .. ":" .. descendant.Name)
                            end
                        end
                        if #treeEntries >= 35 then
                            break
                        end
                    end
                    LogEvent("MAZE_TREE", table.concat(treeEntries, ", "))
                end
            end
            local searchHumanoid = GetHumanoid()
            if searchHumanoid then
                searchHumanoid:MoveTo(rootPart.Position + rootPart.CFrame.LookVector * 45)
                State.lastStatus = "Searching Boss Room in maze..."
            end
        end
        return true
    end
    if now - State.lastDungeonAction < 0.65 then
        return false
    end
    State.underTargetPos = nil
    local nextGate = FindNearestDungeonGate(true)
    if not nextGate then
        if State.flyScan then
            State.lastDungeonAction = now
            local scanDirection = GetDungeonDirection()
            local scanPos = Vector3.new(rootPart.Position.X, State.flyHeight, rootPart.Position.Z) + scanDirection * State.flyStepStuds
            SetPlatformStand(true)
            TeleportTo(CFrame.new(scanPos, scanPos + scanDirection))
            RequestStreamAround(scanPos)
            LogEvent("FLY", string.format("Scanning ahead (Z=%.0f)...", scanPos.Z))
            State.lastStatus = string.format("Flying scan (Z=%.0f)...", scanPos.Z)
        else
            State.lastStatus = "Waiting for next DungeonGate_*..."
        end
        return false
    end
    SetPlatformStand(false)
    State.lastDungeonAction = now
    if State.currentDungeonGate ~= nextGate then
        State.currentDungeonGate = nextGate
        State.gateEnterTries = 0
    end
    State.gateEnterTries = (State.gateEnterTries or 0) + 1
    if State.gateEnterTries > 6 then
        if IsDungeonGateCleared(nextGate) then
            State.completedDungeons[nextGate] = true
        end
        LogEvent("DUNGEON", "Gate enter max tries, moving on: " .. nextGate.Name)
        State.currentDungeonGate = nil
        State.gateEnterTries = 0
        return false
    end
    local queueTarget = nextGate:FindFirstChild("QueueSpot", true)
        or nextGate:FindFirstChild("Path1")
        or nextGate:FindFirstChild("Gate")
        or nextGate
    local gatePos = GetInstancePosition(queueTarget) or GetInstancePosition(nextGate)
    if not gatePos and nextGate:IsA("Model") then
        local gotPivot, pivotPos = pcall(function()
            return nextGate:GetPivot().Position
        end)
        if gotPivot and pivotPos and pivotPos.Magnitude > 5 then
            gatePos = pivotPos
        end
    end
    if gatePos then
        TeleportTo(CFrame.new(gatePos + Vector3.new(0, 4, 0)))
        RequestStreamAround(gatePos)
        local enterPrompt = nil
        for _ = 1, 5 do
            enterPrompt = FindGateEnterPrompt(nextGate)
            if enterPrompt then
                break
            end
            RequestStreamAround(gatePos)
            task.wait(0.3)
        end
        if enterPrompt then
            local positionBeforeEnter = rootPart.Position
            TriggerProximityPrompt(enterPrompt)
            LogEvent("DUNGEON", "Entered gate: " .. nextGate.Name .. " (try " .. State.gateEnterTries .. ")")
            State.lastStatus = "Entered " .. nextGate.Name
            task.wait(1)
            local newRootPart = GetRootPart()
            if newRootPart and ((newRootPart.Position - positionBeforeEnter).Magnitude > 15
                or LocalPlayer:GetAttribute("InDungeon") == true) then
                State.inDungeonSession = true
                State.dungeonFloorY = newRootPart.Position.Y
                State.waveStarted = false
                State.enteredBossRoom = false
                State.completedDungeons[nextGate] = true
                State.gateEnterTries = 0
                LogEvent("DUNGEON", "Confirmed inside dungeon: " .. nextGate.Name)
            end
        elseif State.gateEnterTries >= 3 then
            State.completedDungeons[nextGate] = true
            LogEvent("DUNGEON", "Skipped gate (no enabled Enter prompt): " .. nextGate.Name)
            State.lastStatus = "Skipped " .. nextGate.Name .. " (no prompt)"
        end
    else
        LogEvent("DUNGEON", "Gate not streamed yet: " .. nextGate.Name)
        task.wait(0.5)
    end
    return false
end

-- @section:Mode Control
-- @fn:StopActiveMode
local function StopActiveMode(statusText)
    State.activeMode = "None"
    State.underTargetPos = nil
    State.goldHoldPos = nil
    State.shredPauseGlide = false
    CancelTrackedTask("underLock")
    ReleaseFromUnderground()
    State.lastStatus = statusText or "Stopped"
end

-- @section:Samurai
-- @fn:RunSamuraiAttack
local function RunSamuraiAttack()
    DisableCorpseCollision()
    local samuraiProgress = GetSamuraiProgress()
    local huntRange = State.samuraiFlyHunt and math.huge or State.samuraiRange
    local mobsInRange = GetNearbyMobs(huntRange)
    local targetableMobs = {}
    for _, mob in ipairs(mobsInRange) do
        local shouldSkipStone = State.samuraiSkipStone and samuraiProgress.level < 2 and IsStoneMob(mob)
        local shouldSkipMoleMan = State.samuraiSkipMoleMan and IsMoleMan(mob)
        if not shouldSkipStone and not shouldSkipMoleMan then
            table.insert(targetableMobs, mob)
        end
    end
    if #targetableMobs == 0 then
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        if State.samuraiFlyHunt then
            State.routeGlidePaused = false
            StartRouteGlide("Samurai", 1500)
        else
            State.routeGlidePaused = true
            State.lastStatus = "Samurai: Waiting for enemies..."
        end
        return
    end
    State.routeGlidePaused = true
    SetPlatformStand(false)
    local targetMob = targetableMobs[1]
    if TrySkipStuckMob(targetMob, 5) then
        State.underTargetPos = nil
        return
    end
    for _, mob in ipairs(targetableMobs) do
        LogMobDetails(mob)
    end
    if State.underAttack then
        local undergroundPos = GetUndergroundPosition(targetMob, State.underDepth)
        if undergroundPos then
            State.underTargetPos = undergroundPos
            TeleportTo(CFrame.new(undergroundPos))
        end
    else
        State.underTargetPos = nil
        local mobPos = GetInstancePosition(targetMob)
        local rootPart = GetRootPart()
        if mobPos and rootPart and (mobPos - rootPart.Position).Magnitude > State.samuraiRange * 0.8 then
            TeleportTo(CFrame.new(mobPos + Vector3.new(0, 3, 0)))
        end
    end
    local swingTargets = {}
    local currentRootPart = GetRootPart()
    local playerPos = currentRootPart and currentRootPart.Position
    for _, mob in ipairs(targetableMobs) do
        local mobPos = GetInstancePosition(mob)
        if playerPos and mobPos and (mobPos - playerPos).Magnitude <= State.samuraiRange then
            table.insert(swingTargets, mob)
        end
    end
    if #swingTargets == 0 then
        swingTargets = { targetMob }
    end
    local meleeTool = FindBestTool(IsMeleeTool)
    if not meleeTool then
        State.lastStatus = "Samurai: No Katana/Sword found!"
        return
    end
    if not EquipTool(meleeTool) then
        return
    end
    local swingOk, swingError = SwingToolAtTargets(meleeTool, swingTargets, State.samuraiRange)
    if not swingOk then
        LogEvent("ERR", "Samurai swing failed: " .. tostring(swingError))
    elseif tick() - State.lastAttackLog >= 3 then
        State.lastAttackLog = tick()
        LogEvent(
            "SAMURAI",
            string.format("Swing x%d (%s) -> %s", #swingTargets, meleeTool.Name, targetMob.Name)
        )
    end
    State.lastStatus = "Samurai Swing -> " .. tostring(targetMob.Name)
end

-- @section:Bounty Hunter
-- @fn:ClassifyBountyMob
local function ClassifyBountyMob(mob, bountyProgress)
    if not mob or not mob.Parent then
        return false, false
    end
    local mobLabel = string.lower(tostring(mob.Name or "")
        .. " "
        .. tostring(mob:GetAttribute("RealName") or "")
        .. " "
        .. tostring(mob:GetAttribute("AwardType") or "")
        .. " "
        .. tostring(mob:GetAttribute("SessionAmbientNpcType") or "")
        .. " "
        .. tostring(mob:GetAttribute("MutationModelName") or ""))
    local isMiner = mobLabel:find("miner", 1, true) ~= nil
    local isBandit = mobLabel:find("bandit", 1, true) ~= nil
    local isCrazyMiner = mobLabel:find("crazy", 1, true) ~= nil
    if isBandit
        and bountyProgress
        and bountyProgress.bandit.active
        and bountyProgress.bandit.cur >= bountyProgress.bandit.req then
        isBandit = false
    end
    if isCrazyMiner
        and bountyProgress
        and bountyProgress.crazy.active
        and bountyProgress.crazy.cur >= bountyProgress.crazy.req then
        isCrazyMiner = false
    end
    return isBandit or isCrazyMiner, isMiner
end

-- @fn:RunBountyHunterAttack
local function RunBountyHunterAttack()
    DisableCorpseCollision()
    local bountyProgress = GetBountyHunterProgress()
    local huntRange = State.bountyFlyHunt and math.huge or State.bountyRange
    local mobsInRange = GetNearbyMobs(huntRange)
    local bountyTargets = {}
    for _, mob in ipairs(mobsInRange) do
        local isBountyTarget, isMiner = ClassifyBountyMob(mob, bountyProgress)
        if isMiner then
            LogMobDetails(mob)
        end
        if isBountyTarget and not IsStoneMob(mob) then
            table.insert(bountyTargets, mob)
        end
    end
    if #bountyTargets == 0 then
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        if State.bountyFlyHunt then
            State.routeGlidePaused = false
            State.lastStatus = "Bounty Hunter: Flying along tunnel..."
            StartRouteGlide("BountyHunter", 850)
        else
            State.routeGlidePaused = true
            State.lastStatus = "Bounty Hunter: Waiting for Bandit/Crazy Miner..."
        end
        return
    end
    State.routeGlidePaused = true
    SetPlatformStand(false)
    local targetMob = bountyTargets[1]
    if TrySkipStuckMob(targetMob, 5) then
        State.underTargetPos = nil
        return
    end
    for _, mob in ipairs(bountyTargets) do
        LogMobDetails(mob)
    end
    if State.underAttack then
        local undergroundPos = GetUndergroundPosition(targetMob, State.underDepth)
        if undergroundPos then
            State.underTargetPos = undergroundPos
            TeleportTo(CFrame.new(undergroundPos))
        end
    else
        State.underTargetPos = nil
        local mobPos = GetInstancePosition(targetMob)
        local rootPart = GetRootPart()
        if mobPos and rootPart and (mobPos - rootPart.Position).Magnitude > State.bountyRange * 0.8 then
            TeleportTo(CFrame.new(mobPos + Vector3.new(0, 3, 0)))
        end
    end
    local swingTargets = {}
    local currentRootPart = GetRootPart()
    local playerPos = currentRootPart and currentRootPart.Position
    for _, mob in ipairs(bountyTargets) do
        local mobPos = GetInstancePosition(mob)
        if playerPos and mobPos and (mobPos - playerPos).Magnitude <= State.bountyRange then
            table.insert(swingTargets, mob)
        end
    end
    if #swingTargets == 0 then
        swingTargets = { targetMob }
    end
    local meleeTool = FindBestTool(IsMeleeTool)
    if not meleeTool then
        State.lastStatus = "Bounty Hunter: No Sword/Cleaver found!"
        return
    end
    if not EquipTool(meleeTool) then
        return
    end
    local swingOk, swingError = SwingToolAtTargets(meleeTool, swingTargets, State.bountyRange)
    if not swingOk then
        LogEvent("ERR", "Bounty swing failed: " .. tostring(swingError))
    elseif tick() - State.lastAttackLog >= 3 then
        State.lastAttackLog = tick()
        LogEvent(
            "BOUNTY",
            string.format("Swing x%d (%s) -> %s", #swingTargets, meleeTool.Name, targetMob.Name)
        )
    end
    State.lastStatus = "Bounty Swing -> " .. tostring(targetMob.Name)
end

-- @section:Blacksmith & Anvil
-- @fn:IsBlacksmithHammerTool
local function IsBlacksmithHammerTool(tool)
    if not tool or not tool:IsA("Tool") then
        return false
    end
    local toolName = string.lower(tool.Name)
    return toolName == "pickaxe_blacksmith"
        or toolName:find("blacksmith", 1, true) ~= nil and toolName:find("pickaxe", 1, true) ~= nil
        or toolName:find("hammer", 1, true) ~= nil
end

-- @fn:RunBlacksmithStep
local function RunBlacksmithStep()
    DisableCorpseCollision()
    local searchRange = State.blacksmithFlyHunt and math.huge or State.blacksmithRange
    local nearbyMobs = GetNearbyMobs(searchRange)
    local targetMobs = {}
    for _, mob in ipairs(nearbyMobs) do
        if not (State.blacksmithSkipMoleMan and IsMoleMan(mob)) then
            table.insert(targetMobs, mob)
        end
    end
    if #targetMobs == 0 then
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        if State.blacksmithFlyHunt then
            State.routeGlidePaused = false
            StartRouteGlide("Blacksmith", 1500)
        else
            State.routeGlidePaused = true
            State.lastStatus = "Blacksmith: Waiting for enemies..."
        end
        return
    end
    State.routeGlidePaused = true
    SetPlatformStand(false)
    local primaryMob = targetMobs[1]
    if TrySkipStuckMob(primaryMob, 5) then
        State.underTargetPos = nil
        return
    end
    for _, mob in ipairs(targetMobs) do
        LogMobDetails(mob)
    end
    if State.underAttack then
        local undergroundPosition = GetUndergroundPosition(primaryMob, State.underDepth)
        if undergroundPosition then
            State.underTargetPos = undergroundPosition
            TeleportTo(CFrame.new(undergroundPosition))
        end
    else
        State.underTargetPos = nil
        local mobPosition = GetInstancePosition(primaryMob)
        local rootPart = GetRootPart()
        if mobPosition and rootPart and (mobPosition - rootPart.Position).Magnitude > State.blacksmithRange * 0.8 then
            TeleportTo(CFrame.new(mobPosition + Vector3.new(0, 3, 0)))
        end
    end
    local mobsInReach = {}
    local rootPart = GetRootPart()
    local rootPosition = rootPart and rootPart.Position
    for _, mob in ipairs(targetMobs) do
        local mobPosition = GetInstancePosition(mob)
        if rootPosition and mobPosition and (mobPosition - rootPosition).Magnitude <= State.blacksmithRange then
            table.insert(mobsInReach, mob)
        end
    end
    if #mobsInReach == 0 then
        mobsInReach = { primaryMob }
    end
    local hammerTool = FindBestTool(IsBlacksmithHammerTool)
    if not hammerTool then
        State.lastStatus = "Blacksmith: No Blacksmith Hammer found!"
        return
    end
    if not EquipTool(hammerTool) then
        return
    end
    local swingOk, swingError = SwingToolAtTargets(hammerTool, mobsInReach, State.blacksmithRange)
    if not swingOk then
        LogEvent("ERR", "Blacksmith swing failed: " .. tostring(swingError))
    elseif tick() - State.lastAttackLog >= 3 then
        State.lastAttackLog = tick()
        LogEvent(
            "BLACKSMITH",
            string.format("Swing x%d (%s) -> %s", #mobsInReach, hammerTool.Name, primaryMob.Name)
        )
    end
    State.lastStatus = "Blacksmith Hammer -> " .. tostring(primaryMob.Name)
end

-- @fn:FindPlacedAnvil
local function FindPlacedAnvil()
    -- @fn:isAnvilCandidateValid
    local function isAnvilCandidateValid(instance)
        if not instance or not instance.Parent then
            return false
        end
        local current = instance
        while current and current ~= Workspace do
            if tostring(current.Name or ""):find("^CutScene") then
                return false
            end
            current = current.Parent
        end
        return true
    end
    local drillModel = Workspace:FindFirstChild("Drill")
    local craftedPlaceables = drillModel and drillModel:FindFirstChild("CraftedPlaceables")
    local drillAnvil = craftedPlaceables and craftedPlaceables:FindFirstChild("Anvil")
    if isAnvilCandidateValid(drillAnvil) then
        return drillAnvil
    end
    for _, taggedAnvil in ipairs(CollectionService:GetTagged("Anvil")) do
        if isAnvilCandidateValid(taggedAnvil) then
            return taggedAnvil
        end
    end
    for _, descendant in ipairs(Workspace:GetDescendants()) do
        if descendant.Name == "Anvil" and isAnvilCandidateValid(descendant) then
            return descendant
        end
    end
    return nil
end

-- @fn:FindAnvilTool
local function FindAnvilTool()
    local character = GetCharacter()
    local backpack = LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack")
    for _, container in ipairs({ character, backpack }) do
        if container then
            for _, child in ipairs(container:GetChildren()) do
                if child:IsA("Tool")
                    and (child.Name == "Anvil" or string.lower(child.Name):find("anvil", 1, true)) then
                    return child
                end
            end
        end
    end
    return nil
end

-- @fn:PlaceAnvilOnDrill
local function PlaceAnvilOnDrill()
    local anvilTool = FindAnvilTool()
    if not anvilTool then
        return false
    end
    local drillModel = Workspace:FindFirstChild("Drill")
    local drillPosition = drillModel and GetInstancePosition(drillModel) or Workspace:GetAttribute("Start_Position")
    if typeof(drillPosition) ~= "Vector3" then
        return false
    end
    local hasController, placementController = pcall(function()
        local knit = require(ReplicatedStorage:WaitForChild("Packages"):WaitForChild("Knit"))
        return knit.GetController("PlaceablePlacementController")
    end)
    if not hasController or not placementController then
        return false
    end
    local wasGlidePaused = State.shredPauseGlide
    State.shredPauseGlide = true
    SetPlatformStand(false)
    if not EquipTool(anvilTool) then
        if State.activeMode == "ShredScrap" and not wasGlidePaused then
            State.shredPauseGlide = false
        end
        return false
    end
    local placementOffsets = {
        Vector3.new(0, 8, 0),
        Vector3.new(6, 8, 0),
        Vector3.new(-6, 8, 0),
        Vector3.new(0, 8, 6),
        Vector3.new(0, 8, -6),
        Vector3.new(8, 8, 8),
        Vector3.new(-8, 8, -8),
    }
    local isPlaced = false
    for _, offset in ipairs(placementOffsets) do
        if not IsSessionActive() then
            break
        end
        TeleportTo(CFrame.new(drillPosition + offset))
        task.wait(0.2)
        pcall(function()
            placementController:UpdatePreview()
        end)
        if placementController.ValidRegion and placementController.PlacementOffset then
            pcall(function()
                placementController:TryPlace()
            end)
            task.wait(0.45)
            if FindPlacedAnvil() then
                isPlaced = true
                LogEvent("ANVIL", "Auto-placed Anvil on Drill!")
                State.lastStatus = "Placed Anvil on Drill!"
                break
            end
        end
    end
    if State.activeMode == "ShredScrap" and not wasGlidePaused then
        State.shredPauseGlide = false
    end
    return isPlaced
end

-- @fn:RunAnvilUpgradeStep
local function RunAnvilUpgradeStep()
    if not KnitServices.AnvilService then
        return
    end
    local isShredScrapMode = State.activeMode == "ShredScrap"
    if isShredScrapMode and tick() - (State.lastAnvilWarp or 0) < 10 then
        local rootPart = GetRootPart()
        local placedAnvil = FindPlacedAnvil()
        local anvilPosition = placedAnvil and GetInstancePosition(placedAnvil)
        if not rootPart or not anvilPosition or (rootPart.Position - anvilPosition).Magnitude > 15 then
            return
        end
    end
    local wasGlidePaused = State.shredPauseGlide
    local anvil = FindPlacedAnvil()
    if not anvil and State.autoPlaceAnvil then
        PlaceAnvilOnDrill()
        anvil = FindPlacedAnvil()
    end
    if not anvil then
        local drillModel = Workspace:FindFirstChild("Drill")
        local drillPosition = drillModel and GetInstancePosition(drillModel) or Workspace:GetAttribute("Start_Position")
        if typeof(drillPosition) == "Vector3" then
            State.shredPauseGlide = true
            State.lastAnvilWarp = tick()
            SetPlatformStand(false)
            TeleportTo(CFrame.new(drillPosition + Vector3.new(0, 8, 0)))
            RequestStreamAround(drillPosition)
            task.wait(0.35)
            anvil = FindPlacedAnvil()
        end
        if not anvil then
            if isShredScrapMode and not wasGlidePaused then
                State.shredPauseGlide = false
            end
            if tick() - (State.lastAnvilLog or 0) >= 5 then
                State.lastAnvilLog = tick()
                LogEvent("ANVIL_WAIT", "Anvil not found (place Anvil on Drill)")
            end
            State.lastStatus = "Anvil not found (place Anvil on Drill)"
            return
        end
    end
    local anvilPosition = GetInstancePosition(anvil)
    local rootPart = GetRootPart()
    if anvilPosition and rootPart and (rootPart.Position - anvilPosition).Magnitude > 15 then
        State.shredPauseGlide = true
        State.lastAnvilWarp = tick()
        SetPlatformStand(false)
        TeleportTo(CFrame.new(anvilPosition + Vector3.new(0, 4, 0)))
        RequestStreamAround(anvilPosition)
        task.wait(0.3)
    end
    for _ = 1, 10 do
        if not IsSessionActive() or not State.autoUpgradeAnvil then
            break
        end
        local stateOk, stationState = pcall(function()
            local awaitOk, awaitResult = KnitServices.AnvilService:GetStationState(anvil):await()
            return awaitOk and awaitResult or nil
        end)
        if not stateOk or type(stationState) ~= "table" then
            if tick() - (State.lastAnvilLog or 0) >= 5 then
                State.lastAnvilLog = tick()
                LogEvent("ANVIL_WAIT", "GetStationState returned nil")
            end
            break
        end
        State.anvilCogs = tonumber(stationState.Cogs) or 0
        if type(stationState.Items) ~= "table" then
            break
        end
        local cheapestItem = nil
        local cheapestAffordablePrice = math.huge
        local cheapestPrice = math.huge
        local applicableItemCount = 0
        for _, item in ipairs(stationState.Items) do
            local quote = item.Quote
            if item.Applicable == true and type(quote) == "table" then
                applicableItemCount = applicableItemCount + 1
                if not quote.AtLimit then
                    local price = tonumber(quote.Price) or math.huge
                    if price < cheapestPrice then
                        cheapestPrice = price
                    end
                    if State.anvilCogs >= price and price < cheapestAffordablePrice then
                        cheapestAffordablePrice = price
                        cheapestItem = item
                    end
                end
            end
        end
        if not cheapestItem then
            if applicableItemCount > 0
                and cheapestPrice == math.huge
                and State.autoReturnLobbyOnAnvilMax
                and game.PlaceId ~= 101906032112547 then
                LogEvent("ANVIL_MAX_LOBBY", "All Anvil items maxed! Finishing map & returning to Lobby...")
                State.lastStatus = "Anvil Maxed! Returning to Lobby..."
                State.autoUpgradeAnvil = false
                if State.activeMode == "ShredScrap" then
                    State.activeMode = "None"
                end
                State.shredPauseGlide = true
                CancelTrackedTask("routeGlide")
                SetPlatformStand(false)
                local endPosition = Workspace:GetAttribute("End_Position")
                if typeof(endPosition) == "Vector3" then
                    TeleportTo(CFrame.new(endPosition + Vector3.new(0, 12, 0)))
                    RequestStreamAround(endPosition)
                    task.wait(1.5)
                end
                if KnitServices.TeleportManagerService and KnitServices.TeleportManagerService.TeleportToLobby then
                    pcall(function()
                        KnitServices.TeleportManagerService:TeleportToLobby(true):await()
                    end)
                end
                return
            end
            if tick() - (State.lastAnvilLog or 0) >= 5 then
                State.lastAnvilLog = tick()
                LogEvent("ANVIL_WAIT", string.format(
                    "Cogs=%d, Need=%s",
                    State.anvilCogs,
                    cheapestPrice < math.huge and tostring(cheapestPrice) or "Maxed"
                ))
            end
            break
        end
        local quote = cheapestItem.Quote
        local upgradeOk, upgradeResult, upgradeError = pcall(function()
            local awaitOk, upgradeResult, upgradeError = KnitServices.AnvilService:UpgradeSelection(anvil, cheapestItem.Id, quote.Level, quote.Price):await()
            return awaitOk and upgradeResult, upgradeError
        end)
        if upgradeOk and upgradeResult ~= false then
            LogEvent("ANVIL", string.format(
                "Upgraded %s Lv%d -> Lv%d (-%d Cogs)",
                tostring(cheapestItem.DisplayName or cheapestItem.Name),
                tonumber(quote.Level) or 0,
                (tonumber(quote.Level) or 0) + 1,
                tonumber(quote.Price) or 0
            ))
            State.lastStatus = "Upgraded " .. tostring(cheapestItem.DisplayName or cheapestItem.Name)
            task.wait(0.15)
        else
            LogEvent("ANVIL_ERR", string.format(
                "UpgradeSelection failed: ok=%s res=%s err=%s",
                tostring(upgradeOk),
                tostring(upgradeResult),
                tostring(upgradeError)
            ))
            break
        end
    end
    if isShredScrapMode and not wasGlidePaused then
        State.shredPauseGlide = false
    end
end

-- @fn:StartAnvilUpgradeLoop
local function StartAnvilUpgradeLoop()
    CancelTrackedTask("anvilLoop")
    if not State.autoUpgradeAnvil then
        return
    end
    State.connections.anvilLoop = task.spawn(function()
        LogEvent("ANVIL", "Auto Anvil Upgrade started")
        while IsSessionActive() and State.autoUpgradeAnvil do
            if IsLobby() then
                State.lastStatus = "In Lobby (Anvil disabled until in-game)"
                task.wait(1)
            else
                local blacksmithQuest = GetBlacksmithProgress()
                if State.autoStopOnComplete
                    and blacksmithQuest.anvil.active
                    and blacksmithQuest.anvil.cur >= blacksmithQuest.anvil.req then
                    State.autoUpgradeAnvil = false
                    LogEvent("ANVIL", "Anvil Upgrade Quest Complete!")
                    if Library then
                        Library:Notify("Anvil Upgrade Quest Complete!", 5)
                    end
                    break
                end
                pcall(RunAnvilUpgradeStep)
                task.wait(0.6)
            end
        end
    end)
end

-- @section:Scrap Shredder
-- @fn:FindScrapShredder
local function FindScrapShredder()
    -- @fn:isShredderCandidateValid
    local function isShredderCandidateValid(instance)
        if not instance or not instance.Parent then
            return false
        end
        local current = instance
        while current and current ~= Workspace do
            local currentName = tostring(current.Name or "")
            if currentName:find("^CutScene")
                or currentName == "SellSpot"
                or currentName == "SellPart"
                or currentName == "Sell_Table"
                or currentName == "TradeSell"
                or currentName == "BountySell" then
                return false
            end
            current = current.Parent
        end
        return true
    end
    -- @fn:getBasePart
    local function getBasePart(instance)
        if not instance then
            return nil
        end
        return instance:IsA("BasePart") and instance or instance:FindFirstChildWhichIsA("BasePart", true)
    end
    local chunksFolder = Workspace:FindFirstChild("Chunks")
    local fortressesFolder = chunksFolder and chunksFolder:FindFirstChild("Fortresses")
    local startFolder = fortressesFolder and fortressesFolder:FindFirstChild("Start")
    local fortressModel = startFolder and startFolder:FindFirstChild("Fortress")
    local craftingShack = fortressModel and fortressModel:FindFirstChild("CraftingShack")
    local rotators = craftingShack and craftingShack:FindFirstChild("Rotators")
    if rotators then
        local shredderModel = rotators:FindFirstChild("ScrapShredder") or rotators:FindFirstChild("ScrapCollect")
        local shredderPart = getBasePart(shredderModel)
        if shredderPart then
            State.shredderPos = shredderPart.Position
            return shredderPart
        end
    end
    for _, collector in ipairs(CollectionService:GetTagged("ScrapCollector")) do
        if isShredderCandidateValid(collector) then
            local collectorPart = getBasePart(collector)
            if collectorPart then
                State.shredderPos = collectorPart.Position
                return collectorPart
            end
        end
    end
    for _, descendant in ipairs(Workspace:GetDescendants()) do
        if (descendant.Name == "ScrapShredder" or descendant.Name == "ScrapCollect")
            and isShredderCandidateValid(descendant) then
            local descendantPart = getBasePart(descendant)
            if descendantPart then
                State.shredderPos = descendantPart.Position
                return descendantPart
            end
        end
    end
    return nil
end

-- @fn:RunWithTimeout
local function RunWithTimeout(callback, timeoutSeconds)
    local isFinished = false
    local firstResult, secondResult, thirdResult = nil, nil, nil
    local workerThread = task.spawn(function()
        local callOk, callFirst, callSecond, callThird = pcall(callback)
        if callOk then
            firstResult, secondResult, thirdResult = callFirst, callSecond, callThird
        end
        isFinished = true
    end)
    local deadline = os.clock() + (timeoutSeconds or 3)
    while not isFinished and os.clock() < deadline do
        task.wait(0.03)
    end
    if not isFinished then
        pcall(task.cancel, workerThread)
        return false, nil, nil
    end
    return true, firstResult, secondResult, thirdResult
end

-- @fn:GetCarryInventoryUsage
local function GetCarryInventoryUsage()
    if not KnitServices.CarryInventoryService or not KnitServices.CarryInventoryService.GetInventory then
        return nil, nil
    end
    local completed, firstResult, secondResult = RunWithTimeout(function()
        return KnitServices.CarryInventoryService:GetInventory():await()
    end, 3)
    if not completed then
        return nil, nil
    end
    local inventory = nil
    if typeof(firstResult) == "table" then
        inventory = firstResult
    elseif firstResult == true and typeof(secondResult) == "table" then
        inventory = secondResult
    end
    if inventory then
        return tonumber(inventory.Usage) or 0, tonumber(inventory.Capacity) or 15
    end
    return nil, nil
end

-- @fn:IsScrapItem
local function IsScrapItem(item)
    if not item or not item.Parent then
        return false
    end
    if State.ignoredScrap and State.ignoredScrap[item] then
        return false
    end
    local tagCheckOk, isShopItem = pcall(function()
        return CollectionService:HasTag(item, "ShopItem")
    end)
    if tagCheckOk and isShopItem then
        return false
    end
    if item:GetAttribute("Corpse") ~= nil
        or item:GetAttribute("IsCorpse") == true
        or item:FindFirstChildOfClass("Humanoid") then
        return false
    end
    for _, attributeName in ipairs({ "DisplayCategory", "Category", "Class", "ItemType", "Type" }) do
        local attributeValue = item:GetAttribute(attributeName)
        if attributeValue ~= nil and string.lower(tostring(attributeValue)):find("scrap", 1, true) then
            return true
        end
    end
    local itemName = string.lower(tostring(item.Name or ""))
    local displayName = string.lower(tostring(item:GetAttribute("DisplayName") or ""))
    if itemName:find("scrap", 1, true) or displayName:find("scrap", 1, true) then
        return true
    end
    return false
end

-- @fn:StartShredScrapRouteGlide
local function StartShredScrapRouteGlide()
    StartRouteGlide("ShredScrap", 1500)
end

-- @fn:RunShredScrapStep
local function RunShredScrapStep()
    local rootPart = GetRootPart()
    if not rootPart then
        if tick() - (State.lastShredFlyLog or 0) >= 3 then
            State.lastShredFlyLog = tick()
            LogEvent("SHRED_WAIT", "Waiting for character root...")
        end
        return
    end
    StartShredScrapRouteGlide()
    local itemsFolder = Workspace:FindFirstChild("Items")
    -- @fn:getScrapCandidatesByDistance
    local function getScrapCandidatesByDistance(origin)
        local candidates = {}
        if itemsFolder then
            for _, item in ipairs(itemsFolder:GetChildren()) do
                if IsScrapItem(item) then
                    local itemPosition = GetInstancePosition(item)
                    if itemPosition then
                        table.insert(
                            candidates,
                            { item = item, pos = itemPosition, dist = (itemPosition - origin).Magnitude }
                        )
                    end
                end
            end
        end
        table.sort(candidates, function(left, right)
            return left.dist < right.dist
        end)
        return candidates
    end
    local scrapCandidates = getScrapCandidatesByDistance(rootPart.Position)
    local shredderPart = FindScrapShredder()
    local shredderPosition = shredderPart and shredderPart.Position or State.shredderPos
    local carryUsage, carryCapacity = GetCarryInventoryUsage()
    local capacity = carryCapacity or 15
    local isInventoryFull = carryUsage and carryUsage >= capacity or (State.shredPickedCount or 0) >= capacity
    if isInventoryFull then
        local savedGlidePosition = State.routeGlidePos
        State.shredPauseGlide = true
        State.underTargetPos = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        if not shredderPosition then
            local startPosition = Workspace:GetAttribute("Start_Position")
            if typeof(startPosition) == "Vector3" then
                State.goldHoldPos = startPosition + Vector3.new(0, 15, 0)
                TeleportTo(CFrame.new(State.goldHoldPos))
                RequestStreamAround(startPosition)
                task.wait(0.45)
                shredderPart = FindScrapShredder()
                shredderPosition = shredderPart and shredderPart.Position or State.shredderPos
            end
        end
        if shredderPosition then
            State.goldHoldPos = shredderPosition + Vector3.new(0, 4, 0)
            TeleportTo(CFrame.new(State.goldHoldPos))
            RequestStreamAround(shredderPosition)
            task.wait(0.35)
            local dropSucceeded = false
            if KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.DropInventory then
                local dropOk, dropResult = pcall(function()
                    return KnitServices.CarryInventoryService:DropInventory():await()
                end)
                dropSucceeded = dropOk and dropResult ~= false
            end
            task.wait(0.2)
            State.shredPickedCount = 0
            State.ignoredScrap = setmetatable({}, { __mode = "k" })
            State.lastStatus = "Dumped Scrap to Shredder!"
            LogEvent("SHRED", string.format(
                "DropInventory -> %s (usage=%s/%s)",
                tostring(dropSucceeded),
                tostring(carryUsage),
                tostring(capacity)
            ))
        else
            LogEvent(
                "SHRED_ERR",
                string.format(
                    "ScrapShredder not found (usage=%s/%s)",
                    tostring(carryUsage),
                    tostring(capacity)
                )
            )
        end
        if savedGlidePosition then
            State.routeGlidePos = savedGlidePosition
        end
        State.goldHoldPos = nil
        State.shredPauseGlide = false
        return
    end
    if #scrapCandidates == 0 then
        State.goldHoldPos = nil
        State.shredPauseGlide = false
        return
    end
    State.shredPauseGlide = true
    for _, candidate in ipairs(scrapCandidates) do
        if not IsSessionActive() or State.activeMode ~= "ShredScrap" then
            break
        end
        local currentUsage, currentCapacity = GetCarryInventoryUsage()
        local capacityLimit = currentCapacity or capacity
        if currentUsage and currentUsage >= capacityLimit or (State.shredPickedCount or 0) >= capacityLimit then
            break
        end
        if candidate.item and candidate.item.Parent == itemsFolder then
            State.goldHoldPos = candidate.pos + Vector3.new(0, 2, 0)
            rootPart = GetRootPart()
            if rootPart then
                rootPart.Anchored = false
                rootPart.AssemblyLinearVelocity = Vector3.zero
                rootPart.CFrame = CFrame.new(State.goldHoldPos)
            end
            task.wait(0.15)
            local isPickedUp = false
            for attempt = 1, 2 do
                if candidate.item.Parent ~= itemsFolder then
                    isPickedUp = true
                    break
                end
                if KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup then
                    local pickupCompleted, pickupResult = RunWithTimeout(function()
                        return KnitServices.CarryInventoryService:Pickup(candidate.item):await()
                    end, 2.5)
                    isPickedUp = pickupCompleted and pickupResult ~= false
                end
                if not isPickedUp then
                    pcall(function()
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                        task.wait(0.04)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                    end)
                end
                task.wait(0.1)
                if candidate.item.Parent ~= itemsFolder then
                    isPickedUp = true
                    break
                end
                if attempt == 1 then
                    task.wait(0.08)
                end
            end
            if candidate.item and candidate.item.Parent == itemsFolder then
                if State.ignoredScrap then
                    State.ignoredScrap[candidate.item] = true
                end
                LogEvent("SHRED_SKIP", string.format(
                    "Uncollectible %s (Cat=%s)",
                    tostring(candidate.item.Name),
                    tostring(candidate.item:GetAttribute("Category") or candidate.item:GetAttribute("DisplayCategory"))
                ))
            else
                State.shredPickedCount = (State.shredPickedCount or 0) + 1
                State.lastStatus = string.format(
                    "Picked Scrap: %s (%s/%s)",
                    tostring(candidate.item.Name),
                    tostring((currentUsage or 0) + 1),
                    tostring(capacityLimit)
                )
                if tick() - State.lastAttackLog >= 3 then
                    State.lastAttackLog = tick()
                    LogEvent("SHRED_PICK", string.format(
                        "CarryPickup -> %s (ok=%s)",
                        tostring(candidate.item.Name),
                        tostring(isPickedUp)
                    ))
                end
            end
        end
    end
    State.goldHoldPos = nil
    State.shredPauseGlide = false
end

-- @section:Pirate
-- @fn:IsFlintlockTool
local function IsFlintlockTool(tool)
    if not tool or not tool:IsA("Tool") then
        return false
    end
    local toolName = string.lower(tool.Name or "")
    return toolName == "flintlock" or toolName:find("flintlock", 1, true) ~= nil
end

-- @fn:IsPirateCutlassTool
local function IsPirateCutlassTool(tool)
    if not tool or not tool:IsA("Tool") then
        return false
    end
    local toolName = string.lower(tool.Name or "")
    local displayName = string.lower(tostring(tool:GetAttribute("DisplayName") or ""))
    return toolName == "sword_pirate" or toolName:find("cutlass", 1, true) ~= nil or displayName == "cutlass"
end

-- @fn:RunPirateCutlassStep
local function RunPirateCutlassStep()
    DisableCorpseCollision()
    local searchRange = State.pirateCutlassFlyHunt ~= false and math.huge or State.pirateCutlassRange or 65
    local nearbyMobs = GetNearbyMobs(searchRange)
    local targetMobs = {}
    for _, mob in ipairs(nearbyMobs) do
        if not IsStoneMob(mob)
            and not (State.pirateCutlassSkipMoleMan ~= false and IsMoleMan(mob))
            and not IsMobOverHpLimit(mob) then
            table.insert(targetMobs, mob)
        end
    end
    if #targetMobs == 0 then
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        local maxSearchLaps = tonumber(State.mobSearchLaps) or 0
        if State.pirateCutlassFlyHunt ~= false
            and maxSearchLaps > 0
            and (State.mobLapCount or 0) >= maxSearchLaps then
            if State.mobAutoReturnLobby then
                StopActiveMode("No Mobs Left -> Returning Lobby...")
                pcall(function()
                    if KnitServices.TeleportManagerService
                        and KnitServices.TeleportManagerService.TeleportToLobby then
                        KnitServices.TeleportManagerService:TeleportToLobby(true):await()
                    end
                end)
                return
            end
        end
        if State.pirateCutlassFlyHunt ~= false then
            State.routeGlidePaused = false
            StartRouteGlide("PirateCutlass", 1500)
        else
            State.routeGlidePaused = true
            State.lastStatus = "Pirate Cutlass: Waiting for enemies..."
        end
        return
    end
    State.routeGlidePaused = true
    SetPlatformStand(false)
    local primaryMob = targetMobs[1]
    if TrySkipStuckMob(primaryMob, 5) then
        State.underTargetPos = nil
        return
    end
    for _, mob in ipairs(targetMobs) do
        LogMobDetails(mob)
    end
    if State.underAttack then
        local undergroundPosition = GetUndergroundPosition(primaryMob, State.underDepth)
        if undergroundPosition then
            State.underTargetPos = undergroundPosition
            TeleportTo(CFrame.new(undergroundPosition))
        end
    else
        State.underTargetPos = nil
        local mobPosition = GetInstancePosition(primaryMob)
        local rootPart = GetRootPart()
        local swingRange = State.pirateCutlassRange or 65
        if mobPosition and rootPart and (mobPosition - rootPart.Position).Magnitude > swingRange * 0.8 then
            TeleportTo(CFrame.new(mobPosition + Vector3.new(0, 3, 0)))
        end
    end
    local mobsInReach = {}
    local rootPart = GetRootPart()
    local rootPosition = rootPart and rootPart.Position
    local cutlassRange = State.pirateCutlassRange or 65
    for _, mob in ipairs(targetMobs) do
        local mobPosition = GetInstancePosition(mob)
        if rootPosition and mobPosition and (mobPosition - rootPosition).Magnitude <= cutlassRange then
            table.insert(mobsInReach, mob)
        end
    end
    if #mobsInReach == 0 then
        mobsInReach = { primaryMob }
    end
    local cutlassTool = FindBestTool(IsPirateCutlassTool)
    if not cutlassTool then
        State.lastStatus = "Pirate: No Cutlass found!"
        return
    end
    if not EquipTool(cutlassTool) then
        return
    end
    local swingOk, swingError = SwingToolAtTargets(cutlassTool, mobsInReach, cutlassRange)
    if not swingOk then
        LogEvent("ERR", "Cutlass swing failed: " .. tostring(swingError))
    elseif tick() - State.lastAttackLog >= 3 then
        State.lastAttackLog = tick()
        LogEvent(
            "PIRATE_CUTLASS",
            string.format("Swing x%d (%s) -> %s", #mobsInReach, cutlassTool.Name, primaryMob.Name)
        )
    end
    State.lastStatus = "Cutlass Swing -> " .. tostring(primaryMob.Name)
end

-- @fn:GetPistolAmmoCount
local function GetPistolAmmoCount(gunTool)
    local totalAmmo = tonumber(LocalPlayer and LocalPlayer:GetAttribute("Pistol_Ammo")) or 0
    if gunTool then
        local loadedAmmo = tonumber(gunTool:GetAttribute("Ammo"))
        local reserveAmmo = tonumber(gunTool:GetAttribute("ReserveAmmo"))
        if loadedAmmo ~= nil then
            totalAmmo = totalAmmo + loadedAmmo
        end
        if reserveAmmo ~= nil then
            totalAmmo = totalAmmo + reserveAmmo
        end
    end
    local backpack = LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack")
    local character = GetCharacter()
    for _, container in ipairs({ character, backpack }) do
        if container then
            for _, child in ipairs(container:GetChildren()) do
                local childName = string.lower(child.Name or "")
                if childName:find("pistol", 1, true) and childName:find("ammo", 1, true) then
                    local ammoAmount = tonumber(child:GetAttribute("Ammo") or child:GetAttribute("Amount") or child:GetAttribute("Count"))
                        or 1
                    totalAmmo = totalAmmo + ammoAmount
                end
            end
        end
    end
    return totalAmmo
end

-- @fn:FindNearestPistolAmmoShopItem
local function FindNearestPistolAmmoShopItem(origin)
    local nearestItem, nearestDistance = nil, math.huge
    for _, shopItem in ipairs(CollectionService:GetTagged("ShopItem")) do
        if shopItem and shopItem.Parent and not tostring(shopItem:GetFullName()):find("CutScene", 1, true) then
            local itemName = string.lower(shopItem.Name or "")
            local displayName = string.lower(tostring(shopItem:GetAttribute("DisplayName") or ""))
            if itemName:find("pistol", 1, true) and itemName:find("ammo", 1, true)
                or displayName == "pistol ammo" then
                local itemPosition = GetInstancePosition(shopItem)
                if itemPosition then
                    local distance = (itemPosition - origin).Magnitude
                    if distance < nearestDistance then
                        nearestDistance = distance
                        nearestItem = shopItem
                    end
                end
            end
        end
    end
    return nearestItem
end

-- @fn:BuyPistolAmmo
local function BuyPistolAmmo(isForced)
    if not KnitServices.ShopService or not KnitServices.DragService then
        return false
    end
    local rootPart = GetRootPart()
    local rootPosition = rootPart and rootPart.Position or Vector3.zero
    local ammoShopItem = FindNearestPistolAmmoShopItem(rootPosition)
    if not ammoShopItem then
        if isForced then
            local startPosition = Workspace:GetAttribute("Start_Position")
            if typeof(startPosition) == "Vector3" then
                State.routeGlidePaused = true
                SetPlatformStand(false)
                TeleportTo(CFrame.new(startPosition + Vector3.new(0, 28, 0)))
                RequestStreamAround(startPosition)
                task.wait(0.45)
                rootPart = GetRootPart()
                ammoShopItem = FindNearestPistolAmmoShopItem(rootPart and rootPart.Position or startPosition)
            end
        end
    end
    if not ammoShopItem then
        State.seekingAmmo = true
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        State.routeGlidePaused = false
        StartRouteGlide("PirateFlintlock", 1500)
        if tick() - (State.lastAmmoFlyLog or 0) >= 3 then
            State.lastAmmoFlyLog = tick()
            LogEvent(
                "PIRATE_AMMO",
                string.format("Flying for Pistol_Ammo shop (Z=%.0f)", rootPart and rootPart.Position.Z or 0)
            )
        end
        State.lastStatus = "Flying to find Pistol Ammo shop..."
        return true
    end
    if not isForced and tick() - (State.lastAmmoBuyTry or 0) < 4 then
        return false
    end
    State.lastAmmoBuyTry = tick()
    -- @fn:findNearestBuyPart
    local function findNearestBuyPart(origin, maxDistance)
        local nearestBuyPart, nearestDistance = nil, math.huge
        for _, buyPart in ipairs(CollectionService:GetTagged("BuyPart")) do
            if buyPart and buyPart.Parent and not tostring(buyPart:GetFullName()):find("CutScene", 1, true) then
                local buyPartPosition = GetInstancePosition(buyPart)
                if buyPartPosition and origin then
                    local distance = (buyPartPosition - origin).Magnitude
                    if distance <= (maxDistance or math.huge) and distance < nearestDistance then
                        nearestDistance = distance
                        nearestBuyPart = buyPart
                    end
                end
            end
        end
        return nearestBuyPart, nearestDistance
    end
    local shopItemPosition = GetInstancePosition(ammoShopItem)
    local buyPart = findNearestBuyPart(shopItemPosition, 120)
    if not buyPart and shopItemPosition then
        State.routeGlidePaused = true
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        TeleportTo(CFrame.new(shopItemPosition + Vector3.new(0, 8, 0)))
        RequestStreamAround(shopItemPosition)
        task.wait(0.45)
        buyPart = findNearestBuyPart(shopItemPosition, 120)
    end
    if not buyPart then
        LogEvent("PIRATE_AMMO", "BuyPart not found near Pistol_Ammo -> continuing fly")
        State.routeGlidePaused = false
        StartRouteGlide("PirateFlintlock", 1500)
        State.lastStatus = "Flying to find Pistol Ammo shop..."
        return true
    end
    local shopModel = buyPart.Parent
    local purchaseTable = shopModel and (shopModel:FindFirstChild("Purchase_Table", true) or buyPart)
    local purchasePosition = GetInstancePosition(purchaseTable) or GetInstancePosition(buyPart)
    if not purchasePosition then
        State.routeGlidePaused = false
        return false
    end
    local savedGlidePosition = State.routeGlidePos
    State.routeGlidePaused = true
    State.underTargetPos = nil
    State.underLookAt = nil
    if State.wasUnderground then
        ReleaseFromUnderground()
    end
    SetPlatformStand(false)
    TeleportTo(CFrame.new(purchasePosition + Vector3.new(0, 4, 0)))
    RequestStreamAround(purchasePosition)
    task.wait(0.25)
    local boughtCount = 0
    for _ = 1, 10 do
        if not IsSessionActive() then
            break
        end
        local draggedItem = ammoShopItem
        if not draggedItem or not draggedItem.Parent or not CollectionService:HasTag(draggedItem, "ShopItem") then
            draggedItem = FindNearestPistolAmmoShopItem(purchasePosition)
            if not draggedItem then
                break
            end
            local refreshedItemPosition = GetInstancePosition(draggedItem)
            if not refreshedItemPosition or (refreshedItemPosition - purchasePosition).Magnitude > 60 then
                break
            end
        end
        LogEvent("PIRATE_AMMO", "Dragging Pistol_Ammo to Purchase_Table...")
        local dragOk, dragResult = RunWithTimeout(function()
            return KnitServices.DragService:Request(draggedItem):await()
        end, 2)
        LogEvent(
            "PIRATE_AMMO",
            string.format("DragService:Request -> ok=%s res=%s", tostring(dragOk), tostring(dragResult))
        )
        task.wait(0.1)
        for _ = 1, 3 do
            pcall(function()
                local targetCFrame = CFrame.new(purchasePosition + Vector3.new(0, 2.2, 0))
                if draggedItem:IsA("Model") then
                    draggedItem:PivotTo(targetCFrame)
                    for _, descendant in ipairs(draggedItem:GetDescendants()) do
                        if descendant:IsA("BasePart") then
                            descendant.AssemblyLinearVelocity = Vector3.zero
                        end
                    end
                elseif draggedItem:IsA("BasePart") then
                    draggedItem.AssemblyLinearVelocity = Vector3.zero
                    draggedItem.CFrame = targetCFrame
                end
            end)
            task.wait(0.08)
        end
        pcall(function()
            KnitServices.DragService:Cancel(false)
        end)
        local cost = 0
        for _ = 1, 10 do
            cost = tonumber(buyPart:GetAttribute("Cost")) or 0
            if cost > 0 then
                break
            end
            task.wait(0.1)
        end
        local buyCompleted, buyResult, buyError = RunWithTimeout(function()
            local callOk, callResult, callError = KnitServices.ShopService:Buy(buyPart):await()
            return callOk and callResult, callError
        end, 3)
        if not (buyCompleted and buyResult ~= false) then
            local proximityPrompt = buyPart:FindFirstChildWhichIsA("ProximityPrompt", true) or shopModel
                and shopModel:FindFirstChild("Register")
                and shopModel.Register:FindFirstChildWhichIsA("ProximityPrompt", true)
            if proximityPrompt and typeof(fireproximityprompt) == "function" then
                pcall(fireproximityprompt, proximityPrompt)
            end
        end
        task.wait(0.45)
        local itemsFolder = Workspace:FindFirstChild("Items")
        local ammoItem = draggedItem
            and draggedItem.Parent
            and not CollectionService:HasTag(draggedItem, "ShopItem")
            and draggedItem or nil
        if not ammoItem and itemsFolder then
            for _, child in ipairs(itemsFolder:GetChildren()) do
                local childName = string.lower(child.Name or "")
                if childName:find("pistol", 1, true)
                    and childName:find("ammo", 1, true)
                    and not CollectionService:HasTag(child, "ShopItem") then
                    local childPosition = GetInstancePosition(child)
                    if childPosition and (childPosition - purchasePosition).Magnitude <= 30 then
                        ammoItem = child
                        break
                    end
                end
            end
        end
        if ammoItem then
            local ammoItemPosition = GetInstancePosition(ammoItem)
            if ammoItemPosition then
                TeleportTo(CFrame.new(ammoItemPosition + Vector3.new(0, 2, 0)))
                task.wait(0.1)
            end
            if KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup then
                RunWithTimeout(function()
                    return KnitServices.CarryInventoryService:Pickup(ammoItem):await()
                end, 2)
            end
            task.wait(0.1)
            if ammoItem.Parent == itemsFolder then
                pcall(function()
                    VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                    task.wait(0.05)
                    VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                end)
                task.wait(0.15)
            end
            boughtCount = boughtCount + 1
        end
        LogEvent("PIRATE_AMMO", string.format(
            "Buy Pistol_Ammo #%d (Cost=%d) -> ok=%s res=%s err=%s",
            boughtCount,
            cost,
            tostring(buyCompleted),
            tostring(buyResult),
            tostring(buyError)
        ))
        if cost <= 0 and not ammoItem then
            break
        end
        ammoShopItem = nil
    end
    State.seekingAmmo = false
    State.lastStatus = boughtCount > 0 and string.format("Bought %d Pistol Ammo!", boughtCount) or "Ammo Shop Done"
    if savedGlidePosition then
        State.routeGlidePos = savedGlidePosition
    end
    State.routeGlidePaused = false
    return boughtCount > 0
end

-- @fn:FindFlintlockFirePosition
local function FindFlintlockFirePosition(targetPosition, targetMob)
    local raycastParams = RaycastParams.new()
    raycastParams.FilterType = Enum.RaycastFilterType.Exclude
    raycastParams.RespectCanCollide = true
    local ignoreList = {}
    local character = GetCharacter()
    if character then
        table.insert(ignoreList, character)
    end
    if targetMob then
        table.insert(ignoreList, targetMob)
    end
    local npcFolder = Workspace:FindFirstChild("Npc")
    if npcFolder then
        table.insert(ignoreList, npcFolder)
    end
    local itemsFolder = Workspace:FindFirstChild("Items")
    if itemsFolder then
        table.insert(ignoreList, itemsFolder)
    end
    raycastParams.FilterDescendantsInstances = ignoreList
    local isDungeonMob = targetMob
        and (targetMob:GetAttribute("SessionDungeonId") ~= nil or targetMob:GetAttribute("DungeonWaveNpc") == true)
    local ceilingHit = Workspace:Raycast(targetPosition, Vector3.new(0, 55, 0), raycastParams)
    local flyHeight = State.flyHeight or 70
    local candidatePositions = {}
    if isDungeonMob or ceilingHit then
        local ceilingY = ceilingHit and ceilingHit.Position.Y - 3 or targetPosition.Y + 8
        local centerY = math.max(targetPosition.Y + 3, math.min(targetPosition.Y + 6, ceilingY))
        local ringY = math.max(targetPosition.Y + 3, math.min(targetPosition.Y + 5, ceilingY))
        table.insert(candidatePositions, Vector3.new(targetPosition.X, centerY, targetPosition.Z))
        for _, ringRadius in ipairs({ 8, 14 }) do
            for angleIndex = 0, 7 do
                local angle = angleIndex * (math.pi / 4)
                table.insert(candidatePositions, Vector3.new(
                    targetPosition.X + math.cos(angle) * ringRadius,
                    ringY,
                    targetPosition.Z + math.sin(angle) * ringRadius
                ))
            end
        end
    else
        candidatePositions = {
            Vector3.new(targetPosition.X, flyHeight, targetPosition.Z),
            Vector3.new(targetPosition.X + 12, flyHeight, targetPosition.Z),
            Vector3.new(targetPosition.X - 12, flyHeight, targetPosition.Z),
            Vector3.new(targetPosition.X, flyHeight, targetPosition.Z + 12),
            Vector3.new(targetPosition.X, flyHeight, targetPosition.Z - 12),
            Vector3.new(targetPosition.X, math.max(flyHeight - 20, targetPosition.Y + 25), targetPosition.Z),
            Vector3.new(targetPosition.X, math.max(flyHeight - 32, targetPosition.Y + 18), targetPosition.Z),
            Vector3.new(targetPosition.X, targetPosition.Y + 14, targetPosition.Z),
        }
        for _, ringRadius in ipairs({ 14, 22 }) do
            local ringY = targetPosition.Y + 16
            for angleIndex = 0, 7 do
                local angle = angleIndex * (math.pi / 4)
                table.insert(candidatePositions, Vector3.new(
                    targetPosition.X + math.cos(angle) * ringRadius,
                    ringY,
                    targetPosition.Z + math.sin(angle) * ringRadius
                ))
            end
        end
    end
    for _, candidate in ipairs(candidatePositions) do
        local rayOrigin = candidate + Vector3.new(0, 1.5, 0)
        local toTarget = targetPosition - rayOrigin
        local forwardHit = Workspace:Raycast(rayOrigin, toTarget, raycastParams)
        local reverseHit = Workspace:Raycast(targetPosition, -toTarget, raycastParams)
        if not forwardHit and not reverseHit then
            return candidate
        end
    end
    return nil
end

-- @fn:RunPirateFlintlockStep
local function RunPirateFlintlockStep()
    if not KnitServices.ToolService then
        return
    end
    if State.isReloading then
        return
    end
    local flintlock = FindBestTool(IsFlintlockTool)
    if not flintlock then
        if tick() - (State.lastPirateFlyLog or 0) >= 3 then
            State.lastPirateFlyLog = tick()
            LogEvent("PIRATE_AMMO", "No Flintlock tool found in Backpack/Character")
        end
        State.lastStatus = "Pirate: No Flintlock found!"
        return
    end
    if State.autoBuyPistolAmmo then
        local pistolAmmoTotal = GetPistolAmmoCount(flintlock)
        if State.seekingAmmo or pistolAmmoTotal <= 5 then
            if BuyPistolAmmo(false) then
                return
            end
        end
    else
        State.seekingAmmo = false
    end
    if not EquipTool(flintlock) then
        return
    end
    if State.autoReload then
        local loadedAmmo = GetToolAmmo(flintlock)
        if loadedAmmo ~= nil and loadedAmmo <= 0 then
            ReloadTool(flintlock)
            State.lastStatus = "Reloading Flintlock..."
            return
        end
    end
    local searchRange = State.pirateFlyHunt and math.huge or State.pirateRange
    local rawMobs = GetNearbyMobs(searchRange)
    local targetMobs = {}
    for _, mob in ipairs(rawMobs) do
        if not IsStoneMob(mob) and not (State.pirateSkipMoleMan and IsMoleMan(mob)) and not IsMobOverHpLimit(mob) then
            table.insert(targetMobs, mob)
        end
    end
    if #targetMobs == 0 then
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        if State.pirateFlyHunt then
            State.routeGlidePaused = false
            StartRouteGlide("PirateFlintlock", 900)
            if tick() - (State.lastPirateFlyLog or 0) >= 3 then
                State.lastPirateFlyLog = tick()
                local glideRootPart = GetRootPart()
                LogEvent("PIRATE_FLY", string.format(
                    "Gliding Z=%.0f | raw=%d | AutoBuy=%s | Ammo=%d",
                    glideRootPart and glideRootPart.Position.Z or 0,
                    #rawMobs,
                    tostring(State.autoBuyPistolAmmo),
                    GetPistolAmmoCount(flintlock)
                ))
            end
        else
            State.routeGlidePaused = true
            State.lastStatus = "Pirate Flintlock: Waiting for enemies..."
        end
        return
    end
    State.routeGlidePaused = true
    local rootPart = GetRootPart()
    if not rootPart then
        return
    end
    local targetMob, targetPart, firePosition = nil, nil, nil
    for _, mob in ipairs(targetMobs) do
        LogMobDetails(mob)
        if not targetMob then
            if not TrySkipStuckMob(mob, 2.5) then
                local aimPart = mob:FindFirstChild("Head") or mob.PrimaryPart or mob:FindFirstChildWhichIsA("BasePart", true)
                if aimPart then
                    local candidateFirePosition = FindFlintlockFirePosition(aimPart.Position, mob)
                    if candidateFirePosition then
                        targetMob, targetPart, firePosition = mob, aimPart, candidateFirePosition
                    else
                        State.ignoredMobs[mob] = tick() + 8
                        LogEvent("PIRATE_SKIP", "Blocked by wall, skipping -> " .. tostring(mob.Name))
                    end
                end
            end
        end
    end
    if not targetMob or not targetPart or not firePosition then
        State.underTargetPos = nil
        return
    end
    State.underLookAt = targetPart.Position
    State.underTargetPos = firePosition
    rootPart.Anchored = false
    rootPart.AssemblyLinearVelocity = Vector3.zero
    rootPart.CFrame = CFrame.new(firePosition, targetPart.Position)
    local muzzlePosition = rootPart.Position + Vector3.new(0, 1.5, 0)
    local aimPosition = targetPart.Position
    local shotDistance = (aimPosition - muzzlePosition).Magnitude
    local shootOk, shootError = pcall(function()
        KnitServices.ToolService.Update:Fire({ "Shoot", targetPart, State.headshotOnly, muzzlePosition, aimPosition, shotDistance })
    end)
    if not shootOk then
        LogEvent("ERR", "Flintlock shoot failed: " .. tostring(shootError))
    else
        if State.autoReload then
            local remainingAmmo = GetToolAmmo(flintlock)
            if remainingAmmo ~= nil and remainingAmmo <= 1 then
                ReloadTool(flintlock)
            end
        end
        if tick() - State.lastAttackLog >= 3 then
            State.lastAttackLog = tick()
            LogEvent("PIRATE_GUN", string.format("Shoot (%s) -> %s", flintlock.Name, targetMob.Name))
        end
    end
    State.lastStatus = "Flintlock -> " .. tostring(targetMob.Name)
end

-- @fn:FindTradingPostStation
local function FindTradingPostStation()
    local rootPart = GetRootPart()
    local playerPosition = rootPart and rootPart.Position or Vector3.zero
    local closestPart, closestPrompt, closestDistance = nil, nil, math.huge
    for _, prompt in ipairs(Workspace:GetDescendants()) do
        if prompt:IsA("ProximityPrompt")
            and prompt.Name == "Station"
            and not tostring(prompt:GetFullName()):find("CutScene", 1, true) then
            local moduleName = tostring(prompt:GetAttribute("Module") or "")
            local fullName = tostring(prompt:GetFullName())
            local isTutorialPrompt = fullName:find("TradingCampTutorial", 1, true) ~= nil
            if not isTutorialPrompt
                and (moduleName == "TradingPost" or moduleName == "BountyPost" or fullName:find("TradingPost", 1, true)) then
                local stationPart = prompt:FindFirstAncestorWhichIsA("BasePart")
                if stationPart then
                    local distance = (stationPart.Position - playerPosition).Magnitude
                    if distance < closestDistance then
                        closestDistance = distance
                        closestPart = stationPart
                        closestPrompt = prompt
                    end
                end
            end
        end
    end
    if closestPart and closestPrompt then
        State.goldSellPos = closestPart.Position
        State.goldSellSource = closestPrompt
    end
    return closestPart, closestPrompt
end

-- @fn:IsGoldItem
local function IsGoldItem(item)
    if not item or not item.Parent then
        return false
    end
    if State.ignoredGold and State.ignoredGold[item] then
        return false
    end
    local tagCheckOk, isShopItem = pcall(function()
        return CollectionService:HasTag(item, "ShopItem")
    end)
    if tagCheckOk and isShopItem then
        return false
    end
    local itemName = string.lower(tostring(item.Name or ""))
    local displayName = string.lower(tostring(item:GetAttribute("DisplayName") or ""))
    local category = string.lower(tostring(item:GetAttribute("Category")
        or item:GetAttribute("DisplayCategory")
        or item:GetAttribute("ItemType")
        or ""))
    if category:find("sword", 1, true)
        or category:find("pickaxe", 1, true)
        or category:find("armor", 1, true)
        or category:find("gun", 1, true)
        or category:find("ammo", 1, true)
        or category:find("weapon", 1, true)
        or itemName:find("sword", 1, true)
        or itemName:find("pickaxe", 1, true)
        or itemName:find("helmet", 1, true)
        or itemName:find("chest", 1, true)
        or itemName:find("legs", 1, true)
        or itemName:find("flintlock", 1, true) then
        return false
    end
    if item:GetAttribute("Mutation_Gold") == true or item:GetAttribute("Mutation_Golden") == true then
        return true
    end
    for _, attributeName in ipairs({
        "Mutations",
        "OreType",
        "SessionOreType",
        "DisplayName",
        "DisplayCategory",
        "Category",
        "Class",
    }) do
        local attributeValue = item:GetAttribute(attributeName)
        if attributeValue ~= nil and string.lower(tostring(attributeValue)):find("gold", 1, true) then
            return true
        end
    end
    if itemName:find("gold", 1, true) or displayName:find("gold", 1, true) then
        return true
    end
    return false
end

-- @fn:SellInventoryAtTradingPost
local function SellInventoryAtTradingPost(bagCapacity, bagUsage)
    local savedGlidePos = State.routeGlidePos
    State.shredPauseGlide = true
    State.underTargetPos = nil
    if State.wasUnderground then
        ReleaseFromUnderground()
    end
    local stationPart, stationPrompt = FindTradingPostStation()
    local stationPosition = stationPart and stationPart.Position or State.goldSellPos
    if not stationPrompt or not stationPrompt.Parent then
        stationPrompt = State.goldSellSource and State.goldSellSource.Parent and State.goldSellSource or nil
    end
    if not stationPosition or not stationPrompt or not stationPrompt.Parent then
        local fallbackPosition = stationPosition or Workspace:GetAttribute("Start_Position")
        if typeof(fallbackPosition) == "Vector3" then
            State.goldHoldPos = fallbackPosition + Vector3.new(0, 12, 0)
            TeleportTo(CFrame.new(fallbackPosition + Vector3.new(0, 12, 0)))
            RequestStreamAround(fallbackPosition)
            task.wait(0.45)
            stationPart, stationPrompt = FindTradingPostStation()
            stationPosition = stationPart and stationPart.Position or State.goldSellPos
        end
    end
    local didSell = false
    local soldCount = 0
    if stationPosition and stationPrompt and stationPrompt.Parent then
        local rootPart = GetRootPart()
        if rootPart and (rootPart.Position - stationPosition).Magnitude > 90 then
            local flightPosition = Vector3.new(
                rootPart.Position.X,
                math.max(rootPart.Position.Y, State.flyHeight or 80),
                rootPart.Position.Z
            )
            local flightTarget = Vector3.new(
                stationPosition.X,
                math.max(stationPosition.Y + 4, State.flyHeight or 80),
                stationPosition.Z
            )
            local flightSpeed = 1200
            local hasArrived = false
            local flightStartTime = os.clock()
            local flightConnection = RunService.RenderStepped:Connect(function(deltaTime)
                deltaTime = math.min(math.max(deltaTime or 0, 0), 0.05)
                local flightRoot = GetRootPart()
                if not flightRoot then
                    hasArrived = true
                    return
                end
                local offset = flightTarget - flightPosition
                local remainingDistance = offset.Magnitude
                local stepDistance = flightSpeed * deltaTime
                if remainingDistance <= math.max(stepDistance, 18) then
                    flightPosition = flightTarget
                    hasArrived = true
                else
                    flightPosition = flightPosition + offset / remainingDistance * stepDistance
                end
                SetCharacterNoClip(true)
                SetPlatformStand(true)
                flightRoot.Anchored = false
                flightRoot.AssemblyLinearVelocity = Vector3.zero
                flightRoot.AssemblyAngularVelocity = Vector3.zero
                flightRoot.CFrame = CFrame.new(flightPosition)
            end)
            while not hasArrived and IsSessionActive() and os.clock() - flightStartTime < 8 do
                RequestStreamAround(flightPosition)
                task.wait(0.08)
            end
            if flightConnection then
                flightConnection:Disconnect()
            end
        end
        State.goldHoldPos = stationPosition + Vector3.new(0, 2, 0)
        local holdConnection = RunService.RenderStepped:Connect(function()
            local holdRoot = GetRootPart()
            if holdRoot then
                SetCharacterNoClip(true)
                SetPlatformStand(true)
                holdRoot.Anchored = false
                holdRoot.AssemblyLinearVelocity = Vector3.zero
                holdRoot.AssemblyAngularVelocity = Vector3.zero
                holdRoot.CFrame = CFrame.new(stationPosition + Vector3.new(0, 2, 0))
            end
        end)
        for _ = 1, 3 do
            RequestStreamAround(stationPosition)
            task.wait(0.25)
        end
        if KnitServices.ShopService and stationPrompt then
            local quoteCompleted, quote, quoteError = false, nil, nil
            local sellWindowId = 0
            for attempt = 1, 3 do
                State.sellWid = (State.sellWid or 0) + 1
                sellWindowId = State.sellWid
                quoteCompleted, quote, quoteError = RunWithTimeout(function()
                    local awaitOk, awaitQuote, awaitError = KnitServices.ShopService:GetSellQuote(stationPrompt, sellWindowId):await()
                    return awaitOk and awaitQuote or nil, awaitError
                end, 3)
                if quoteCompleted and type(quote) == "table" then
                    break
                end
                if attempt < 3 then
                    task.wait(0.35)
                end
            end
            if quoteCompleted and type(quote) == "table" and type(quote.Items) == "table" then
                -- @fn:isSellableEntry
                local function isSellableEntry(entry)
                    if type(entry) ~= "table" or not entry.Sellable or (tonumber(entry.Count) or 0) <= 0 then
                        return false
                    end
                    if entry.Equipped == true or entry.InHotbar == true then
                        return false
                    end
                    local sourceName = string.lower(tostring(entry.Source or entry.Container or entry.Storage or ""))
                    if sourceName:find("hotbar", 1, true)
                        or sourceName:find("equip", 1, true)
                        or sourceName:find("tool", 1, true) then
                        return false
                    end
                    local searchText = string.lower(table.concat({
                        tostring(entry.Name or ""),
                        tostring(entry.DisplayName or ""),
                        tostring(entry.Category or ""),
                        tostring(entry.DisplayCategory or ""),
                        tostring(entry.ItemType or ""),
                        tostring(entry.Class or ""),
                        tostring(entry.Id or ""),
                    }, " "))
                    for _, keyword in ipairs({
                        "sword",
                        "pickaxe",
                        "hammer",
                        "cutlass",
                        "flintlock",
                        "gun",
                        "rifle",
                        "shotgun",
                        "revolver",
                        "pistol",
                        "cannon",
                        "weapon",
                        "armor",
                        "helmet",
                        "chest",
                        "legs",
                        "boots",
                        "ammo",
                        "tool",
                        "scepter",
                        "backpack",
                        "anvil",
                        "furnace",
                    }) do
                        if searchText:find(keyword, 1, true) then
                            return false
                        end
                    end
                    return true
                end
                local itemsToSell = {}
                for _, quoteItem in ipairs(quote.Items) do
                    if isSellableEntry(quoteItem) then
                        table.insert(itemsToSell, { Id = quoteItem.Id, Count = quoteItem.Count })
                        soldCount = soldCount + (tonumber(quoteItem.Count) or 0)
                        LogEvent("PIRATE_SELL_ITEM", string.format(
                            "%s x%s (Cat=%s)",
                            tostring(quoteItem.DisplayName or quoteItem.Name or quoteItem.Id),
                            tostring(quoteItem.Count),
                            tostring(quoteItem.Category or quoteItem.ItemType or "")
                        ))
                    end
                end
                if #itemsToSell > 0 then
                    local sellCompleted, sellResult = RunWithTimeout(function()
                        local awaitOk, awaitResult = KnitServices.ShopService:SellItems(stationPrompt, itemsToSell, quote.Version or 0):await()
                        return awaitOk and awaitResult
                    end, 3)
                    didSell = sellCompleted and sellResult ~= false
                end
            else
                LogEvent("PIRATE_GOLD_DBG", string.format(
                    "Quote fail: okQ=%s res=%s err=%s",
                    tostring(quoteCompleted),
                    tostring(quote),
                    tostring(quoteError)
                ))
            end
            pcall(function()
                KnitServices.ShopService:CloseSellWindow(sellWindowId)
            end)
        end
        task.wait(0.2)
        if didSell then
            State.pirateGoldPickedCount = 0
            State.ignoredGold = setmetatable({}, { __mode = "k" })
            State.lastStatus = string.format("Sold %d Gold Items!", soldCount)
        else
            State.goldSellSource = nil
            State.lastStatus = "Retrying Sell at Trading Post..."
        end
        LogEvent("PIRATE_GOLD", string.format(
            "ShopService SellItems -> %s (count=%d, usage=%s/%s)",
            tostring(didSell),
            soldCount,
            tostring(bagUsage),
            tostring(bagCapacity)
        ))
        if holdConnection then
            holdConnection:Disconnect()
        end
    else
        State.goldSellSource = nil
        LogEvent("PIRATE_GOLD_ERR", "TradingPost SaleStation not found")
    end
    State.goldHoldPos = nil
    SetCharacterNoClip(false)
    SetPlatformStand(false)
    local finalRootPart = GetRootPart()
    if finalRootPart then
        finalRootPart.Anchored = false
        finalRootPart.AssemblyLinearVelocity = Vector3.zero
    end
    if savedGlidePos then
        State.routeGlidePos = savedGlidePos
    end
    State.shredPauseGlide = false
    return didSell
end

do
    local gunPrep = State.GunPrep
    gunPrep.getCoins = function()
        local leaderstats = LocalPlayer and LocalPlayer:FindFirstChild("leaderstats")
        local coinsValue = leaderstats and leaderstats:FindFirstChild("Coins")
        if coinsValue and tonumber(coinsValue.Value) then
            return tonumber(coinsValue.Value)
        end
        return tonumber(LocalPlayer and LocalPlayer:GetAttribute("Coins")) or 0
    end
    gunPrep.findShotgun = function()
        local character = GetCharacter()
        if character then
            for _, child in ipairs(character:GetChildren()) do
                if child:IsA("Tool") and string.lower(child.Name):find("shotgun", 1, true) then
                    return child
                end
            end
        end
        local backpack = LocalPlayer and LocalPlayer:FindFirstChild("Backpack")
        if backpack then
            for _, tool in ipairs(backpack:GetChildren()) do
                if tool:IsA("Tool") and string.lower(tool.Name):find("shotgun", 1, true) then
                    return tool
                end
            end
        end
        return nil
    end
    gunPrep.getAmmoTotal = function(shotgun)
        local reserveAmmo = tonumber(LocalPlayer and LocalPlayer:GetAttribute("Shotgun_Ammo")) or 0
        local loadedAmmo = shotgun and tonumber(GetToolAmmo(shotgun)) or 0
        return reserveAmmo + loadedAmmo
    end
    gunPrep.isSellable = function(item)
        if not item or not item.Parent then
            return false
        end
        if CollectionService:HasTag(item, "ShopItem") then
            return false
        end
        local fullName = tostring(item:GetFullName())
        if fullName:find("CutScene", 1, true) then
            return false
        end
        local sellValue = tonumber(item:GetAttribute("Value") or item:GetAttribute("SellValue")) or 0
        if sellValue <= 0 then
            return false
        end
        local category = string.lower(tostring(item:GetAttribute("Category") or item:GetAttribute("DisplayCategory") or ""))
        local itemName = string.lower(tostring(item.Name or ""))
        if category:find("ammo", 1, true)
            or category:find("gun", 1, true)
            or category:find("weapon", 1, true)
            or category:find("armor", 1, true)
            or category:find("tool", 1, true) then
            return false
        end
        if itemName:find("ammo", 1, true)
            or itemName:find("shotgun", 1, true)
            or itemName:find("rifle", 1, true)
            or itemName:find("pistol", 1, true) then
            return false
        end
        return true
    end
    gunPrep.findShopItem = function(origin, matchesItem)
        local closestItem, closestDistance = nil, math.huge
        for _, shopItem in ipairs(CollectionService:GetTagged("ShopItem")) do
            if shopItem and shopItem.Parent and not tostring(shopItem:GetFullName()):find("CutScene", 1, true) then
                if matchesItem(shopItem) then
                    local itemPosition = GetInstancePosition(shopItem)
                    if itemPosition then
                        local distance = (itemPosition - origin).Magnitude
                        if distance < closestDistance then
                            closestDistance = distance
                            closestItem = shopItem
                        end
                    end
                end
            end
        end
        return closestItem
    end
    gunPrep.tryBuy = function(matchesItem, quantity, itemLabel, minCoins)
        if not KnitServices.ShopService or not KnitServices.DragService then
            return false
        end
        local rootPart = GetRootPart()
        local playerPosition = rootPart and rootPart.Position or Vector3.zero
        local shopItem = gunPrep.findShopItem(playerPosition, matchesItem)
        if not shopItem then
            local startPosition = Workspace:GetAttribute("Start_Position")
            if typeof(startPosition) == "Vector3" then
                State.routeGlidePaused = true
                SetPlatformStand(false)
                TeleportTo(CFrame.new(startPosition + Vector3.new(0, 28, 0)))
                RequestStreamAround(startPosition)
                task.wait(0.5)
                rootPart = GetRootPart()
                shopItem = gunPrep.findShopItem(rootPart and rootPart.Position or startPosition, matchesItem)
            end
        end
        if not shopItem then
            State.routeGlidePaused = false
            if State.activeMode == "Gun" then
                StartRouteGlide("Gun", 1500)
            end
            State.lastStatus = "Flying to find " .. tostring(itemLabel) .. " shop..."
            return true
        end
        -- @fn:findNearestBuyPart
        local function findNearestBuyPart(position, maxDistance)
            local closestPart, closestDistance = nil, math.huge
            for _, buyPart in ipairs(CollectionService:GetTagged("BuyPart")) do
                if buyPart and buyPart.Parent and not tostring(buyPart:GetFullName()):find("CutScene", 1, true) then
                    local partPosition = GetInstancePosition(buyPart)
                    if partPosition and position then
                        local partDistance = (partPosition - position).Magnitude
                        if partDistance <= (maxDistance or math.huge) and partDistance < closestDistance then
                            closestDistance = partDistance
                            closestPart = buyPart
                        end
                    end
                end
            end
            return closestPart
        end
        local shopItemPosition = GetInstancePosition(shopItem)
        local buyPart = findNearestBuyPart(shopItemPosition, 120)
        if not buyPart and shopItemPosition then
            State.routeGlidePaused = true
            if State.wasUnderground then
                ReleaseFromUnderground()
            end
            TeleportTo(CFrame.new(shopItemPosition + Vector3.new(0, 8, 0)))
            RequestStreamAround(shopItemPosition)
            task.wait(0.45)
            buyPart = findNearestBuyPart(shopItemPosition, 120)
        end
        if not buyPart then
            State.routeGlidePaused = false
            if State.activeMode == "Gun" then
                StartRouteGlide("Gun", 1500)
            end
            return true
        end
        local buyContainer = buyPart.Parent
        local purchaseTable = buyContainer and (buyContainer:FindFirstChild("Purchase_Table", true) or buyPart)
        local purchasePosition = GetInstancePosition(purchaseTable) or GetInstancePosition(buyPart)
        if not purchasePosition then
            return false
        end
        State.routeGlidePaused = true
        State.underTargetPos = nil
        State.underLookAt = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        SetPlatformStand(false)
        TeleportTo(CFrame.new(purchasePosition + Vector3.new(0, 4, 0)))
        RequestStreamAround(purchasePosition)
        task.wait(0.25)
        local boughtCount = 0
        for _ = 1, quantity or 1 do
            if not IsSessionActive() then
                break
            end
            if minCoins and gunPrep.getCoins() < minCoins then
                break
            end
            local currentItem = shopItem
            if not currentItem or not currentItem.Parent or not CollectionService:HasTag(currentItem, "ShopItem") then
                currentItem = gunPrep.findShopItem(purchasePosition, matchesItem)
                if not currentItem then
                    break
                end
                local currentItemPosition = GetInstancePosition(currentItem)
                if not currentItemPosition or (currentItemPosition - purchasePosition).Magnitude > 65 then
                    break
                end
            end
            State.lastStatus = string.format("Buying %s (#%d)...", tostring(itemLabel), boughtCount + 1)
            RunWithTimeout(function()
                return KnitServices.DragService:Request(currentItem):await()
            end, 2)
            task.wait(0.1)
            for _ = 1, 3 do
                pcall(function()
                    local dropCFrame = CFrame.new(purchasePosition + Vector3.new(0, 2.2, 0))
                    if currentItem:IsA("Model") then
                        currentItem:PivotTo(dropCFrame)
                        for _, descendant in ipairs(currentItem:GetDescendants()) do
                            if descendant:IsA("BasePart") then
                                descendant.AssemblyLinearVelocity = Vector3.zero
                            end
                        end
                    elseif currentItem:IsA("BasePart") then
                        currentItem.AssemblyLinearVelocity = Vector3.zero
                        currentItem.CFrame = dropCFrame
                    end
                end)
                task.wait(0.08)
            end
            pcall(function()
                KnitServices.DragService:Cancel(false)
            end)
            local cost = 0
            for _ = 1, 10 do
                cost = tonumber(buyPart:GetAttribute("Cost")) or 0
                if cost > 0 then
                    break
                end
                task.wait(0.1)
            end
            local buyCompleted, buyResult = RunWithTimeout(function()
                local awaitOk, awaitResult = KnitServices.ShopService:Buy(buyPart):await()
                return awaitOk and awaitResult
            end, 3)
            if not (buyCompleted and buyResult ~= false) then
                local buyPrompt = buyPart:FindFirstChildWhichIsA("ProximityPrompt", true) or buyContainer
                    and buyContainer:FindFirstChild("Register")
                    and buyContainer.Register:FindFirstChildWhichIsA("ProximityPrompt", true)
                if buyPrompt and typeof(fireproximityprompt) == "function" then
                    pcall(fireproximityprompt, buyPrompt)
                end
            end
            task.wait(0.45)
            local itemsFolder = Workspace:FindFirstChild("Items")
            local purchasedItem = currentItem
                and currentItem.Parent
                and not CollectionService:HasTag(currentItem, "ShopItem")
                and currentItem or nil
            if not purchasedItem and itemsFolder then
                for _, child in ipairs(itemsFolder:GetChildren()) do
                    if matchesItem(child) and not CollectionService:HasTag(child, "ShopItem") then
                        local childPosition = GetInstancePosition(child)
                        if childPosition and (childPosition - purchasePosition).Magnitude <= 35 then
                            purchasedItem = child
                            break
                        end
                    end
                end
            end
            if purchasedItem then
                local purchasedPosition = GetInstancePosition(purchasedItem)
                if purchasedPosition then
                    TeleportTo(CFrame.new(purchasedPosition + Vector3.new(0, 2, 0)))
                    task.wait(0.12)
                end
                if KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup then
                    RunWithTimeout(function()
                        return KnitServices.CarryInventoryService:Pickup(purchasedItem):await()
                    end, 2)
                end
                task.wait(0.12)
                if purchasedItem.Parent == itemsFolder then
                    pcall(function()
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                        task.wait(0.05)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                    end)
                    task.wait(0.15)
                end
                boughtCount = boughtCount + 1
            end
            LogEvent("GUN_PREP", string.format(
                "Buy %s #%d (Cost=%d Coins=%d) -> ok=%s",
                tostring(itemLabel),
                boughtCount,
                cost,
                gunPrep.getCoins(),
                tostring(buyCompleted)
            ))
            shopItem = nil
            if cost <= 0 and not purchasedItem then
                break
            end
        end
        State.routeGlidePaused = false
        return boughtCount > 0
    end
    gunPrep.collectAndSell = function(targetCoins)
        local rootPart = GetRootPart()
        if not rootPart then
            return true
        end
        local startCoins = gunPrep.getCoins()
        local bagUsage, bagCapacityRaw = GetCarryInventoryUsage()
        local bagCapacity = bagCapacityRaw or 15
        if bagUsage and bagUsage >= bagCapacity then
            State.lastStatus = string.format("Bag full (%d/%d) -> Selling loot...", bagUsage, bagCapacity)
            SellInventoryAtTradingPost(bagCapacity, bagUsage)
            return true
        end
        local itemsFolder = Workspace:FindFirstChild("Items")
        local lootEntries = {}
        if itemsFolder then
            for _, child in ipairs(itemsFolder:GetChildren()) do
                if gunPrep.isSellable(child) then
                    local childPosition = GetInstancePosition(child)
                    if childPosition then
                        local sellValue = tonumber(child:GetAttribute("Value") or child:GetAttribute("SellValue")) or 0
                        table.insert(lootEntries, {
                            item = child,
                            pos = childPosition,
                            val = sellValue,
                            dist = (childPosition - rootPart.Position).Magnitude,
                        })
                    end
                end
            end
        end
        table.sort(lootEntries, function(left, right)
            if left.val ~= right.val then
                return left.val > right.val
            end
            return left.dist < right.dist
        end)
        if #lootEntries == 0 then
            State.shredPauseGlide = false
            State.routeGlidePaused = false
            if State.activeMode == "Gun" then
                StartRouteGlide("Gun", 1500)
            end
            State.lastStatus = string.format(
                "Flying & scanning for loot (Bag %d/%d | Coins %d/%d)...",
                bagUsage or 0,
                bagCapacity,
                startCoins,
                targetCoins
            )
            return true
        end
        if State.activeMode == "Gun" then
            StartRouteGlide("Gun", 1500)
        end
        State.shredPauseGlide = true
        State.routeGlidePaused = true
        local earnedCoins = 0
        local pickedCount = 0
        local holdTarget = nil
        local holdConnection = RunService.RenderStepped:Connect(function()
            if not holdTarget then
                return
            end
            local holdRoot = GetRootPart()
            if holdRoot then
                SetCharacterNoClip(true)
                SetPlatformStand(true)
                holdRoot.Anchored = false
                holdRoot.AssemblyLinearVelocity = Vector3.zero
                holdRoot.AssemblyAngularVelocity = Vector3.zero
                holdRoot.CFrame = CFrame.new(holdTarget)
            end
        end)
        for _, entry in ipairs(lootEntries) do
            if not IsSessionActive() then
                break
            end
            local currentUsage, currentCapacity = GetCarryInventoryUsage()
            if currentUsage and currentUsage >= (currentCapacity or bagCapacity) then
                break
            end
            if startCoins + earnedCoins >= targetCoins and pickedCount >= 1 then
                break
            end
            if entry.item and entry.item.Parent == itemsFolder then
                local holdPosition = entry.pos + Vector3.new(0, 3, 0)
                State.goldHoldPos = holdPosition
                holdTarget = holdPosition
                State.lastStatus = string.format(
                    "Looting %s ($%d) | Coins: %d/%d",
                    tostring(entry.item.Name),
                    entry.val,
                    startCoins + earnedCoins,
                    targetCoins
                )
                task.wait(0.18)
                local pickedUp = false
                for _ = 1, 2 do
                    if entry.item.Parent ~= itemsFolder then
                        pickedUp = true
                        break
                    end
                    if KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup then
                        local pickupCompleted, pickupResult = RunWithTimeout(function()
                            return KnitServices.CarryInventoryService:Pickup(entry.item):await()
                        end, 2)
                        pickedUp = pickupCompleted and pickupResult ~= false
                    end
                    if not pickedUp then
                        pcall(function()
                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                            task.wait(0.04)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                        end)
                    end
                    task.wait(0.1)
                end
                if pickedUp or entry.item.Parent ~= itemsFolder then
                    pickedCount = pickedCount + 1
                    earnedCoins = earnedCoins + entry.val
                end
            end
        end
        holdTarget = nil
        if holdConnection then
            holdConnection:Disconnect()
        end
        State.goldHoldPos = nil
        local finalRoot = GetRootPart()
        if finalRoot then
            finalRoot.Anchored = false
            finalRoot.AssemblyLinearVelocity = Vector3.zero
        end
        SetCharacterNoClip(false)
        SetPlatformStand(false)
        local finalUsage, finalCapacity = GetCarryInventoryUsage()
        if (finalUsage or 0) > 0
            and (finalUsage >= (finalCapacity or bagCapacity) or startCoins + earnedCoins >= targetCoins) then
            State.lastStatus = string.format("Selling loot (%d items)...", finalUsage or pickedCount)
            SellInventoryAtTradingPost(finalCapacity or bagCapacity, finalUsage)
            local sellRoot = GetRootPart()
            if sellRoot then
                sellRoot.Anchored = false
                sellRoot.AssemblyLinearVelocity = Vector3.zero
            end
            SetCharacterNoClip(false)
            SetPlatformStand(false)
        end
        State.shredPauseGlide = false
        State.routeGlidePaused = false
        if State.activeMode == "Gun" then
            StartRouteGlide("Gun", 1500)
        end
        return true
    end
    gunPrep.isShotgunItem = function(item)
        local itemName = string.lower(tostring(item.Name or ""))
        local displayName = string.lower(tostring(item:GetAttribute("DisplayName") or ""))
        return (itemName == "shotgun" or displayName == "shotgun") and not itemName:find("ammo", 1, true)
    end
    gunPrep.isAmmoItem = function(ammoItem)
        local ammoItemName = string.lower(tostring(ammoItem.Name or ""))
        local ammoDisplayName = string.lower(tostring(ammoItem:GetAttribute("DisplayName") or ""))
        return ammoItemName:find("shotgun", 1, true) and ammoItemName:find("ammo", 1, true)
            or ammoDisplayName == "shotgun ammo"
    end
    gunPrep.runLootSellStep = function()
        local lootRoot = GetRootPart()
        if not lootRoot then
            return
        end
        StartRouteGlide("LootSell", 1500)
        local coins = gunPrep.getCoins()
        local sellThresholdCoins = math.max(500, tonumber(State.gunPrepTargetCoins) or 740)
        local ammoBoxCount = math.clamp(tonumber(State.gunPrepAmmoBoxes) or 4, 1, 12)
        local shotgun = gunPrep.findShotgun()
        if State.autoPrepShotgun then
            if not shotgun and coins >= 500 then
                if tick() - (State.lastShotgunBuyTry or 0) >= 2 then
                    State.lastShotgunBuyTry = tick()
                    gunPrep.tryBuy(gunPrep.isShotgunItem, 1, "Shotgun", 500)
                end
                return
            end
            if shotgun then
                local ammoTotal = gunPrep.getAmmoTotal(shotgun)
                local ammoTarget = ammoBoxCount * 12
                if ammoTotal < ammoTarget and coins >= 60 then
                    if tick() - (State.lastShotgunBuyTry or 0) >= 2 then
                        State.lastShotgunBuyTry = tick()
                        local boxesToBuy = math.max(1, math.ceil((ammoTarget - ammoTotal) / 12))
                        gunPrep.tryBuy(gunPrep.isAmmoItem, boxesToBuy, "Shotgun Ammo", 60)
                    end
                    return
                elseif ammoTotal >= ammoTarget then
                    StopActiveMode(string.format("Ready! Shotgun + %d Ammo (Coins: %d)", ammoTotal, gunPrep.getCoins()))
                    if Library then
                        Library:Notify(
                            string.format("Shotgun + %d Ammo ready! Start Boss Gun Quest now.", ammoTotal),
                            5
                        )
                    end
                    return
                end
            end
        end
        local lootBagUsage, lootBagCapacityRaw = GetCarryInventoryUsage()
        local lootBagCapacity = lootBagCapacityRaw or 15
        if lootBagUsage and lootBagUsage >= lootBagCapacity then
            State.lastStatus = string.format("Bag full (%d/%d) -> Flying to TradingPost...", lootBagUsage, lootBagCapacity)
            SellInventoryAtTradingPost(lootBagCapacity, lootBagUsage)
            return
        end
        local lootItemsFolder = Workspace:FindFirstChild("Items")
        local lootCandidates = {}
        if lootItemsFolder then
            for _, lootChild in ipairs(lootItemsFolder:GetChildren()) do
                if gunPrep.isSellable(lootChild) then
                    local lootChildPosition = GetInstancePosition(lootChild)
                    if lootChildPosition then
                        local lootSellValue = tonumber(lootChild:GetAttribute("Value") or lootChild:GetAttribute("SellValue")) or 0
                        table.insert(lootCandidates, {
                            item = lootChild,
                            pos = lootChildPosition,
                            val = lootSellValue,
                            dist = (lootChildPosition - lootRoot.Position).Magnitude,
                        })
                    end
                end
            end
        end
        table.sort(lootCandidates, function(leftEntry, rightEntry)
            if leftEntry.val ~= rightEntry.val then
                return leftEntry.val > rightEntry.val
            end
            return leftEntry.dist < rightEntry.dist
        end)
        if #lootCandidates == 0 then
            State.goldHoldPos = nil
            State.shredPauseGlide = false
            State.routeGlidePaused = false
            State.lastStatus = string.format(
                "Flying & scanning loot (Bag %d/%d | Coins %d)",
                lootBagUsage or 0,
                lootBagCapacity,
                coins
            )
            return
        end
        State.shredPauseGlide = true
        local lootedValue = 0
        for _, lootEntry in ipairs(lootCandidates) do
            if not IsSessionActive() or State.activeMode ~= "LootSell" then
                break
            end
            local lootUsage, lootCapacity = GetCarryInventoryUsage()
            if lootUsage and lootUsage >= (lootCapacity or lootBagCapacity) then
                break
            end
            if lootEntry.item and lootEntry.item.Parent == lootItemsFolder then
                State.goldHoldPos = lootEntry.pos + Vector3.new(0, 2.5, 0)
                State.lastStatus = string.format(
                    "Looting %s ($%d) | Bag %d/%d",
                    tostring(lootEntry.item.Name),
                    lootEntry.val,
                    lootUsage or 0,
                    lootCapacity or lootBagCapacity
                )
                task.wait(0.16)
                local lootPickedUp = false
                for _ = 1, 2 do
                    if lootEntry.item.Parent ~= lootItemsFolder then
                        lootPickedUp = true
                        break
                    end
                    if KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup then
                        local lootPickupCompleted, lootPickupResult = RunWithTimeout(function()
                            return KnitServices.CarryInventoryService:Pickup(lootEntry.item):await()
                        end, 2)
                        lootPickedUp = lootPickupCompleted and lootPickupResult ~= false
                    end
                    if not lootPickedUp then
                        pcall(function()
                            VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                            task.wait(0.04)
                            VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                        end)
                    end
                    task.wait(0.1)
                end
                if lootPickedUp or lootEntry.item.Parent ~= lootItemsFolder then
                    lootedValue = lootedValue + lootEntry.val
                end
            end
        end
        State.goldHoldPos = nil
        State.shredPauseGlide = false
        local sellUsage, sellCapacity = GetCarryInventoryUsage()
        if (sellUsage or 0) > 0
            and (sellUsage >= (sellCapacity or lootBagCapacity) or coins + lootedValue >= sellThresholdCoins) then
            State.lastStatus = string.format("Flying to sell %d items...", sellUsage)
            SellInventoryAtTradingPost(sellCapacity or lootBagCapacity, sellUsage)
        end
    end
    gunPrep.checkMidFightAmmo = function()
        local ammoShotgun = gunPrep.findShotgun()
        if not ammoShotgun then
            return false
        end
        local shotgunAmmoTotal = gunPrep.getAmmoTotal(ammoShotgun)
        local currentCoins = gunPrep.getCoins()
        local ammoBoxTarget = math.clamp(tonumber(State.gunPrepAmmoBoxes) or 4, 1, 12)
        if shotgunAmmoTotal <= 0 and currentCoins >= 60 then
            if tick() - (State.lastShotgunBuyTry or 0) < 5 then
                return false
            end
            if not State.gunAmmoReturnPos then
                local currentRoot = GetRootPart()
                if currentRoot and (State.inDungeonSession
                    or State.enteredBossRoom
                    or State.waveStarted
                    or #GetNearbyMobs(State.gunRange) > 0) then
                    State.gunAmmoReturnPos = currentRoot.Position
                    LogEvent("GUN_PREP", string.format(
                        "Saved room return pos: (%.0f, %.0f, %.0f)",
                        currentRoot.Position.X,
                        currentRoot.Position.Y,
                        currentRoot.Position.Z
                    ))
                end
            end
            State.lastShotgunBuyTry = tick()
            local didBuyAmmo = gunPrep.tryBuy(gunPrep.isAmmoItem, ammoBoxTarget, "Shotgun Ammo", 60)
            if not didBuyAmmo then
                State.lastShotgunBuyTry = tick() + 8
            end
            return didBuyAmmo
        end
        if State.gunAmmoReturnPos and shotgunAmmoTotal > 0 then
            local returnPosition = State.gunAmmoReturnPos
            State.gunAmmoReturnPos = nil
            State.routeGlidePaused = true
            State.lastStatus = "Returning to unfinished Boss room..."
            LogEvent("GUN_PREP", string.format(
                "Returning to saved room: (%.0f, %.0f, %.0f)",
                returnPosition.X,
                returnPosition.Y,
                returnPosition.Z
            ))
            TeleportTo(CFrame.new(returnPosition + Vector3.new(0, 4, 0)))
            RequestStreamAround(returnPosition)
            task.wait(0.35)
            return true
        end
        return false
    end
end

-- @fn:RunPirateGoldStep
local function RunPirateGoldStep()
    local rootPart = GetRootPart()
    if not rootPart then
        return
    end
    StartRouteGlide("PirateGold", 1500)
    local itemsFolder = Workspace:FindFirstChild("Items")
    local goldCandidates = {}
    if itemsFolder then
        for _, item in ipairs(itemsFolder:GetChildren()) do
            if IsGoldItem(item) then
                local itemPosition = GetInstancePosition(item)
                if itemPosition then
                    table.insert(
                        goldCandidates,
                        { item = item, pos = itemPosition, dist = (itemPosition - rootPart.Position).Magnitude }
                    )
                end
            end
        end
    end
    table.sort(goldCandidates, function(left, right)
        return left.dist < right.dist
    end)
    local bagUsage, bagCapacity = GetCarryInventoryUsage()
    local bagLimit = bagCapacity or 15
    local isBagFull = bagUsage and bagUsage >= bagLimit or (State.pirateGoldPickedCount or 0) >= bagLimit
    if isBagFull then
        SellInventoryAtTradingPost(bagLimit, bagUsage)
        return
    end
    if #goldCandidates == 0 then
        State.goldHoldPos = nil
        State.shredPauseGlide = false
        local maxLaps = tonumber(State.goldSearchLaps) or 0
        if maxLaps > 0 and (State.goldLapCount or 0) >= maxLaps then
            local remainingUsage = bagUsage or 0
            if remainingUsage > 0 or (State.pirateGoldPickedCount or 0) > 0 then
                State.lastStatus = "No Gold left -> Selling remaining bag..."
                SellInventoryAtTradingPost(bagLimit, bagUsage)
                task.wait(0.3)
            end
            if State.goldAutoReturnLobby then
                StopActiveMode("Gold Laps Done -> Returning Lobby...")
                pcall(function()
                    if KnitServices.TeleportManagerService
                        and KnitServices.TeleportManagerService.TeleportToLobby then
                        KnitServices.TeleportManagerService:TeleportToLobby(true):await()
                    end
                end)
            else
                StopActiveMode(string.format("Gold Laps Complete (%d/%d)", State.goldLapCount or 0, maxLaps))
            end
        end
        return
    end
    State.shredPauseGlide = true
    for _, candidate in ipairs(goldCandidates) do
        if not IsSessionActive() or State.activeMode ~= "PirateGold" then
            break
        end
        local currentUsage, currentCapacity = GetCarryInventoryUsage()
        local currentLimit = currentCapacity or bagLimit
        if currentUsage and currentUsage >= currentLimit or (State.pirateGoldPickedCount or 0) >= currentLimit then
            break
        end
        if candidate.item and candidate.item.Parent == itemsFolder then
            State.goldHoldPos = candidate.pos + Vector3.new(0, 2, 0)
            rootPart = GetRootPart()
            if rootPart then
                SetCharacterNoClip(true)
                SetPlatformStand(true)
                rootPart.Anchored = false
                rootPart.AssemblyLinearVelocity = Vector3.zero
                rootPart.CFrame = CFrame.new(State.goldHoldPos)
            end
            task.wait(0.15)
            local wasPickedUp = false
            for attempt = 1, 2 do
                if candidate.item.Parent ~= itemsFolder then
                    wasPickedUp = true
                    break
                end
                if KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup then
                    local finishedInTime, pickupResult = RunWithTimeout(function()
                        return KnitServices.CarryInventoryService:Pickup(candidate.item):await()
                    end, 2.5)
                    wasPickedUp = finishedInTime and pickupResult ~= false
                end
                if not wasPickedUp then
                    pcall(function()
                        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.F, false, game)
                        task.wait(0.04)
                        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.F, false, game)
                    end)
                end
                task.wait(0.1)
                if candidate.item.Parent ~= itemsFolder then
                    wasPickedUp = true
                    break
                end
                if attempt == 1 then
                    task.wait(0.08)
                end
            end
            if candidate.item and candidate.item.Parent == itemsFolder then
                if State.ignoredGold then
                    State.ignoredGold[candidate.item] = true
                end
            else
                State.pirateGoldPickedCount = (State.pirateGoldPickedCount or 0) + 1
                State.lastStatus = string.format(
                    "Picked Gold: %s (%s/%s)",
                    tostring(candidate.item.Name),
                    tostring((currentUsage or 0) + 1),
                    tostring(currentLimit)
                )
                if tick() - State.lastAttackLog >= 3 then
                    State.lastAttackLog = tick()
                    LogEvent("PIRATE_PICK", string.format("CarryPickup -> %s", tostring(candidate.item.Name)))
                end
            end
        end
    end
    State.goldHoldPos = nil
    State.shredPauseGlide = false
end

-- @section:Prospector
local ORE_TYPE_NAMES = { "Coal", "Copper", "Gold", "Diamond", "Ruby", "Emerald", "HeartGem" }
local oreNodeCache = {}
local oreCacheTimestamp = 0

-- @fn:ClassifyOreNode
local function ClassifyOreNode(oreNode)
    if not oreNode or not oreNode.Parent then
        return nil, false, false
    end
    local rawOreType = tostring(oreNode:GetAttribute("SessionOreType")
        or oreNode:GetAttribute("SessionOreModel")
        or oreNode:GetAttribute("Ore_Model")
        or oreNode.Name
        or "")
    local oreModelName = tostring(oreNode:GetAttribute("SessionOreModel") or oreNode:GetAttribute("Ore_Model") or oreNode.Name or "")
    local isWorm = string.lower(oreModelName):find("wormnode", 1, true) ~= nil
        or string.lower(oreNode.Name or ""):find("worm", 1, true) ~= nil
    local cleanedOreName = string.lower(rawOreType):gsub("^orenode_", ""):gsub("^wormnode_", ""):gsub("^ore_", ""):gsub("%d+$", ""):gsub(
        "[^%a]",
        ""
    )
    local oreType = nil
    local isGem = false
    if cleanedOreName:find("coal", 1, true) then
        oreType = "Coal"
    elseif cleanedOreName:find("iron", 1, true) or cleanedOreName:find("copper", 1, true) then
        oreType = "Copper"
    elseif cleanedOreName:find("gold", 1, true) then
        oreType = "Gold"
    elseif cleanedOreName:find("diamond", 1, true) then
        oreType = "Diamond"
        isGem = true
    elseif cleanedOreName:find("ruby", 1, true) then
        oreType = "Ruby"
        isGem = true
    elseif cleanedOreName:find("emerald", 1, true) then
        oreType = "Emerald"
        isGem = true
    elseif cleanedOreName:find("heartgem", 1, true) or cleanedOreName:find("heart", 1, true) then
        oreType = "HeartGem"
        isGem = true
    end
    return oreType, isGem, isWorm
end

-- @fn:GetNodeHealth
local function GetNodeHealth(node)
    if not node or not node.Parent then
        return nil
    end
    local healthValue = node:FindFirstChild("Health")
    if healthValue and (healthValue:IsA("NumberValue") or healthValue:IsA("IntValue")) then
        return healthValue.Value
    end
    local healthAttribute = node:GetAttribute("Health")
    if typeof(healthAttribute) == "number" then
        return healthAttribute
    end
    return nil
end

-- @fn:IsOreMineable
local function IsOreMineable(oreNodeToCheck)
    if not oreNodeToCheck or not oreNodeToCheck.Parent then
        return false
    end
    if oreNodeToCheck:GetAttribute("OreLoaded") == false then
        return false
    end
    local skipUntil = State.skippedOres and State.skippedOres[oreNodeToCheck]
    if typeof(skipUntil) == "number" and tick() < skipUntil then
        return false
    end
    local health = GetNodeHealth(oreNodeToCheck)
    if health ~= nil and health <= 0 then
        return false
    end
    return GetInstancePosition(oreNodeToCheck) ~= nil
end

-- @fn:ForEachOreNode
local function ForEachOreNode(callback)
    local now = os.clock()
    if now - oreCacheTimestamp < 0.4 and #oreNodeCache > 0 then
        for index = 1, #oreNodeCache do
            local cachedNode = oreNodeCache[index]
            if cachedNode and cachedNode.Parent then
                callback(cachedNode)
            end
        end
        return
    end
    table.clear(oreNodeCache)
    oreCacheTimestamp = now
    local seenNodes = {}
    -- @fn:registerOreNode
    local function registerOreNode(candidateNode)
        if not candidateNode or not candidateNode.Parent or seenNodes[candidateNode] then
            return
        end
        local sessionOreType = candidateNode:GetAttribute("SessionOreType")
        local sessionOreModel = candidateNode:GetAttribute("SessionOreModel") or candidateNode:GetAttribute("Ore_Model")
        local hasOreTag = CollectionService:HasTag(candidateNode, "Ore")
        local lowerName = string.lower(candidateNode.Name or "")
        local hasOreNodeName = lowerName:find("orenode_", 1, true) ~= nil or lowerName:find("wormnode_", 1, true) ~= nil
        if not hasOreTag
            and not (type(sessionOreType) == "string" and sessionOreType ~= "")
            and not (type(sessionOreModel) == "string" and sessionOreModel ~= "")
            and not hasOreNodeName then
            return
        end
        seenNodes[candidateNode] = true
        table.insert(oreNodeCache, candidateNode)
        callback(candidateNode)
    end
    pcall(function()
        for _, taggedNode in ipairs(CollectionService:GetTagged("Ore")) do
            registerOreNode(taggedNode)
        end
    end)
    local chunksFolder = Workspace:FindFirstChild("Chunks")
    if chunksFolder then
        pcall(function()
            for _, chunkDescendant in ipairs(chunksFolder:GetDescendants()) do
                if chunkDescendant:IsA("Model") or chunkDescendant:IsA("BasePart") then
                    local chunkDescendantName = string.lower(chunkDescendant.Name or "")
                    if chunkDescendantName:find("orenode_", 1, true)
                        or chunkDescendantName:find("wormnode_", 1, true)
                        or chunkDescendantName:find("ore_node", 1, true)
                        or chunkDescendant:GetAttribute("SessionOreType") ~= nil then
                        registerOreNode(chunkDescendant)
                    end
                end
            end
        end)
    end
    pcall(function()
        for _, workspaceChild in ipairs(Workspace:GetChildren()) do
            if workspaceChild:IsA("Model") and (workspaceChild.Name == "Mineshaft"
                or workspaceChild.Name == "VoidMineshaft"
                or CollectionService:HasTag(workspaceChild, "Mineshaft")) then
                local searchRoot = workspaceChild:FindFirstChild("Nodes") or workspaceChild
                for _, mineshaftDescendant in ipairs(searchRoot:GetDescendants()) do
                    if mineshaftDescendant:IsA("Model") or mineshaftDescendant:IsA("BasePart") then
                        local mineshaftDescendantName = string.lower(mineshaftDescendant.Name or "")
                        if mineshaftDescendantName:find("orenode_", 1, true)
                            or mineshaftDescendantName:find("wormnode_", 1, true)
                            or mineshaftDescendantName:find("ore_node", 1, true)
                            or mineshaftDescendant:GetAttribute("SessionOreType") ~= nil then
                            registerOreNode(mineshaftDescendant)
                        end
                    end
                end
            end
        end
    end)
end

-- @fn:FindNearestOre
local function FindNearestOre(questProgress)
    local playerRoot = GetRootPart()
    if not playerRoot then
        return nil, nil, nil
    end
    local playerPosition = playerRoot.Position
    local allowGems = true
    local allowOres = true
    if State.prospectorAutoQuestFilter and questProgress then
        local gemsComplete = questProgress.gems.active and questProgress.gems.cur >= questProgress.gems.req
        local oresComplete = questProgress.ores.active and questProgress.ores.cur >= questProgress.ores.req
        if gemsComplete and not oresComplete then
            allowGems = false
        end
        if oresComplete and not gemsComplete then
            allowOres = false
        end
    end
    local selectedOreTypes = State.prospectorOreTypes or {}
    local bestNode, bestPosition, bestOreType, bestScore = nil, nil, nil, math.huge
    ForEachOreNode(function(candidateOre)
        if not IsOreMineable(candidateOre) then
            return
        end
        local candidateOreType, candidateIsGem, candidateIsWorm = ClassifyOreNode(candidateOre)
        if not candidateOreType then
            return
        end
        if State.prospectorSkipDeathWorm and candidateIsWorm then
            return
        end
        if not selectedOreTypes[candidateOreType] then
            return
        end
        if candidateIsGem and not allowGems then
            return
        end
        if not candidateIsGem and not allowOres then
            return
        end
        local nodePosition = GetInstancePosition(candidateOre)
        if not nodePosition or nodePosition.Y < -6000 or nodePosition.Y > 5000 then
            return
        end
        local distance = (nodePosition - playerPosition).Magnitude
        local weightedDistance = distance
        if candidateIsGem and allowGems then
            weightedDistance = weightedDistance - 120
        end
        if weightedDistance < bestScore then
            bestScore = weightedDistance
            bestNode = candidateOre
            bestPosition = nodePosition
            bestOreType = candidateOreType
        end
    end)
    return bestNode, bestPosition, bestOreType
end

-- @fn:IsMineshaftModel
local function IsMineshaftModel(model)
    if not model or not model:IsA("Model") or not model.Parent then
        return false
    end
    if model.Name == "Mineshaft" or model.Name == "VoidMineshaft" then
        return true
    end
    if CollectionService:HasTag(model, "Mineshaft") and model:FindFirstChild("Gate_Mineshaft", true) then
        return true
    end
    return false
end

-- @fn:FindMineshaftEntrance
local function FindMineshaftEntrance(mineshaft)
    if not mineshaft then
        return nil, nil
    end
    local gate = mineshaft:FindFirstChild("Gate_Mineshaft")
        or mineshaft:FindFirstChild("Gate_Cave")
        or mineshaft:FindFirstChild("Gate_Mineshaft", true)
        or mineshaft:FindFirstChild("Gate_Cave", true)
        or mineshaft:FindFirstChild("Gate", true)
    local entranceHitbox = nil
    if gate then
        entranceHitbox = gate:FindFirstChild("EntranceHitbox") or gate:FindFirstChild("EntranceHitbox", true)
    end
    if not entranceHitbox then
        entranceHitbox = mineshaft:FindFirstChild("EntranceHitbox", true)
    end
    return entranceHitbox, gate
end

-- @fn:FindNearestMineshaft
local function FindNearestMineshaft(maxDistance)
    local playerRoot = GetRootPart()
    if not playerRoot then
        return nil, nil
    end
    local playerPosition = playerRoot.Position
    local searchRadius = maxDistance or 3000
    local now = tick()
    local bestMineshaft, bestEntrancePosition, bestDistance = nil, nil, math.huge
    local checkedMineshafts = {}
    -- @fn:considerMineshaft
    local function considerMineshaft(candidateModel)
        if not candidateModel or checkedMineshafts[candidateModel] or not IsMineshaftModel(candidateModel) then
            return
        end
        checkedMineshafts[candidateModel] = true
        local visitedUntil = State.visitedMinesUntil and State.visitedMinesUntil[candidateModel]
        if typeof(visitedUntil) == "number" and now < visitedUntil then
            return
        end
        local entranceHitbox, gate = FindMineshaftEntrance(candidateModel)
        local entrancePosition = entranceHitbox and GetInstancePosition(entranceHitbox)
            or gate and GetInstancePosition(gate)
            or GetInstancePosition(candidateModel)
        if entrancePosition and entrancePosition.Y > -6000 and entrancePosition.Y < 5000 then
            local horizontalDistance = Vector3.new(entrancePosition.X - playerPosition.X, 0, entrancePosition.Z - playerPosition.Z).Magnitude
            if horizontalDistance <= searchRadius and horizontalDistance < bestDistance then
                bestDistance = horizontalDistance
                bestMineshaft = candidateModel
                bestEntrancePosition = entrancePosition
            end
        end
    end
    pcall(function()
        for _, taggedMineshaft in ipairs(CollectionService:GetTagged("Mineshaft")) do
            considerMineshaft(taggedMineshaft)
        end
    end)
    pcall(function()
        for _, workspaceChild in ipairs(Workspace:GetChildren()) do
            if workspaceChild:IsA("Model") then
                considerMineshaft(workspaceChild)
            end
        end
        local chunksFolder = Workspace:FindFirstChild("Chunks")
        if chunksFolder then
            for _, chunkDescendant in ipairs(chunksFolder:GetDescendants()) do
                if chunkDescendant:IsA("Model")
                    and (chunkDescendant.Name == "Mineshaft" or chunkDescendant.Name == "VoidMineshaft") then
                    considerMineshaft(chunkDescendant)
                end
            end
        end
    end)
    return bestMineshaft, bestEntrancePosition
end

-- @fn:MineOreNode
local function MineOreNode(oreNode, orePosition, oreType)
    local pickaxe = FindBestTool(IsPickaxeTool)
    if not pickaxe then
        State.goldHoldPos = nil
        State.lastStatus = "No Pickaxe found!"
        return false
    end
    if not EquipTool(pickaxe) then
        return false
    end
    pcall(function()
        if pickaxe:GetAttribute("Range") ~= nil then
            pickaxe:SetAttribute("Range", 30000)
        end
    end)
    State.routeGlidePaused = true
    local undergroundDepth = tonumber(State.prospectorUnderDepth) or 9
    local holdPosition = Vector3.new(orePosition.X, orePosition.Y - undergroundDepth, orePosition.Z)
    State.goldHoldPos = holdPosition
    State.lastStatus = "Mining " .. tostring(oreType) .. "..."
    local rootPart = GetRootPart()
    if rootPart then
        SetCharacterNoClip(true)
        SetPlatformStand(true)
        rootPart.Anchored = false
        rootPart.AssemblyLinearVelocity = Vector3.zero
        rootPart.AssemblyAngularVelocity = Vector3.zero
        rootPart.CFrame = CFrame.new(holdPosition, orePosition)
    end
    task.wait(0.08)
    local lastHealth = nil
    local lastProgressTime = os.clock()
    local deadline = os.clock() + 45
    local wasSkipped = false
    while IsSessionActive() and State.activeMode == "Prospector" and os.clock() < deadline do
        if not IsOreMineable(oreNode) then
            break
        end
        local currentPickaxe = FindBestTool(IsPickaxeTool)
        if currentPickaxe then
            EquipTool(currentPickaxe)
            pcall(function()
                currentPickaxe:Activate()
            end)
            pcall(SwingActiveTool)
            if KnitServices.ToolService and KnitServices.ToolService.Update then
                pcall(function()
                    KnitServices.ToolService.Update:Fire({ "Swing", { oreNode } })
                end)
            end
        end
        local health = GetNodeHealth(oreNode)
        if health ~= nil then
            if health <= 0 then
                break
            end
            if lastHealth == nil or health < lastHealth then
                lastHealth = health
                lastProgressTime = os.clock()
            elseif os.clock() - lastProgressTime >= 6 then
                State.skippedOres[oreNode] = tick() + 30
                LogEvent("PROSPECTOR", "Skipped stuck ore: " .. tostring(oreType))
                wasSkipped = true
                break
            end
        elseif os.clock() - lastProgressTime >= 6 then
            State.skippedOres[oreNode] = tick() + 30
            LogEvent("PROSPECTOR", "Skipped stuck ore (no HP): " .. tostring(oreType))
            wasSkipped = true
            break
        end
        task.wait(0.07)
    end
    if not wasSkipped and os.clock() >= deadline and IsOreMineable(oreNode) then
        State.skippedOres[oreNode] = tick() + 30
        LogEvent("PROSPECTOR", "Skipped timeout ore: " .. tostring(oreType))
    end
    return true
end

-- @fn:EnterAndMineMineshaft
local function EnterAndMineMineshaft(mineshaft, entrancePosition)
    local savedGlidePosition = State.routeGlidePos
    State.routeGlidePaused = true
    State.goldHoldPos = Vector3.new(entrancePosition.X, State.flyHeight or 70, entrancePosition.Z)
    State.lastStatus = "Entering Mineshaft: " .. tostring(mineshaft.Name)
    LogEvent("PROSPECTOR", "Entering Mineshaft: " .. tostring(mineshaft.Name))
    local rootPart = GetRootPart()
    if rootPart then
        SetCharacterNoClip(true)
        SetPlatformStand(true)
        rootPart.Anchored = false
        rootPart.AssemblyLinearVelocity = Vector3.zero
        rootPart.AssemblyAngularVelocity = Vector3.zero
        rootPart.CFrame = CFrame.new(State.goldHoldPos)
    end
    RequestStreamAround(entrancePosition)
    local entranceHitbox, gate = FindMineshaftEntrance(mineshaft)
    local forwardDirection = nil
    local entrancePart = entranceHitbox and entranceHitbox:IsA("BasePart") and entranceHitbox
        or gate and gate:IsA("BasePart") and gate
    if entrancePart then
        local lookVector = entrancePart.CFrame.LookVector
        local flatLookVector = Vector3.new(lookVector.X, 0, lookVector.Z)
        if flatLookVector.Magnitude > 0.05 then
            forwardDirection = flatLookVector.Unit
        end
    end
    if not forwardDirection then
        forwardDirection = GetDungeonDirection()
    end
    local streamHeight = State.flyHeight or 70
    for step = 0, 8 do
        if not IsSessionActive() or State.activeMode ~= "Prospector" then
            break
        end
        local streamPosition = entrancePosition + forwardDirection * 90 * step
        streamPosition = Vector3.new(streamPosition.X, streamHeight, streamPosition.Z)
        if typeof(LocalPlayer.RequestStreamAroundAsync) == "function" then
            task.spawn(function()
                pcall(function()
                    LocalPlayer:RequestStreamAroundAsync(streamPosition, 0.4)
                end)
            end)
        end
        task.wait(0.06)
    end
    RequestStreamAround(entrancePosition)
    task.wait(0.2)
    oreCacheTimestamp = 0
    local minedCount = 0
    while IsSessionActive() and State.activeMode == "Prospector" and minedCount < 60 do
        local questProgress = GetProspectorProgress()
        local oreNode, orePosition, oreType = FindNearestOre(questProgress)
        if not oreNode or not orePosition then
            break
        end
        if (orePosition - entrancePosition).Magnitude > 1500 then
            break
        end
        if not MineOreNode(oreNode, orePosition, oreType) then
            break
        end
        minedCount = minedCount + 1
        oreCacheTimestamp = 0
        task.wait(0.03)
    end
    if State.visitedMinesUntil then
        State.visitedMinesUntil[mineshaft] = tick() + 90
    end
    State.goldHoldPos = nil
    if savedGlidePosition then
        State.routeGlidePos = savedGlidePosition
    end
    State.routeGlidePaused = false
    LogEvent(
        "PROSPECTOR",
        string.format("Left Mineshaft %s (mined %d ores)", tostring(mineshaft.Name), minedCount)
    )
end

-- @fn:RunProspectorStep
local function RunProspectorStep()
    local rootPart = GetRootPart()
    if not rootPart then
        return
    end
    StartRouteGlide("Prospector", 1200)
    if State.prospectorJoinMines then
        local mineshaft, entrancePosition = FindNearestMineshaft(3000)
        if mineshaft and entrancePosition then
            EnterAndMineMineshaft(mineshaft, entrancePosition)
            return
        end
    end
    local questProgress = GetProspectorProgress()
    local oreNode, orePosition, oreType = FindNearestOre(questProgress)
    if not oreNode or not orePosition then
        State.goldHoldPos = nil
        State.underTargetPos = nil
        if State.wasUnderground then
            ReleaseFromUnderground()
        end
        local maxLaps = tonumber(State.prospectorLaps) or 0
        if State.prospectorFlyHunt and maxLaps > 0 and (State.prospectorLapCount or 0) >= maxLaps then
            if State.prospectorAutoReturnLobby then
                StopActiveMode("Prospector: Laps done -> Lobby")
                LogEvent(
                    "PROSPECTOR",
                    string.format(
                        "Completed %d/%d laps -> TeleportToLobby",
                        State.prospectorLapCount,
                        maxLaps
                    )
                )
                if KnitServices.TeleportManagerService and KnitServices.TeleportManagerService.TeleportToLobby then
                    pcall(function()
                        KnitServices.TeleportManagerService:TeleportToLobby(true):await()
                    end)
                end
                return
            end
        end
        if State.prospectorFlyHunt then
            State.routeGlidePaused = false
            State.lastStatus = string.format("Prospector: Gliding (Lap %d)...", State.prospectorLapCount or 0)
            StartRouteGlide("Prospector", 1200)
        else
            State.routeGlidePaused = true
            State.lastStatus = "Prospector: Scanning for Ores/Gems..."
        end
        return
    end
    MineOreNode(oreNode, orePosition, oreType)
    State.goldHoldPos = nil
    State.routeGlidePaused = false
end

-- @section:Quest Loop
-- @fn:StartQuestLoop
local function StartQuestLoop()
    CancelTrackedTask("mainLoop")
    CancelTrackedTask("underLock")
    CancelTrackedTask("routeGlide")
    State.shredPauseGlide = false
    State.seekingAmmo = false
    State.routeGlidePaused = false
    State.routeGlidePos = nil
    State.routeGlideMode = nil
    if State.activeMode ~= "Melee" and State.activeMode ~= "Gun" then
        State.inDungeonSession = false
        State.underTargetPos = nil
        State.underLookAt = nil
    end
    State.connections.underLock = RunService.Heartbeat:Connect(function()
        if not IsSessionActive() or State.activeMode == "None" or IsLobby() then
            return
        end
        local rootPart = GetRootPart()
        if not rootPart then
            return
        end
        if (State.underAttack or State.activeMode == "PirateFlintlock") and State.underTargetPos then
            State.wasUnderground = true
            SetCharacterNoClip(true)
            SetPlatformStand(true)
            rootPart.Anchored = false
            rootPart.AssemblyLinearVelocity = Vector3.zero
            rootPart.AssemblyAngularVelocity = Vector3.zero
            if State.underLookAt then
                rootPart.CFrame = CFrame.new(State.underTargetPos, State.underLookAt)
            else
                rootPart.CFrame = CFrame.new(State.underTargetPos)
            end
        elseif State.wasUnderground then
            ReleaseFromUnderground()
        end
    end)
    State.connections.mainLoop = task.spawn(function()
        LogEvent("SYS", "Quest loop started: mode=" .. tostring(State.activeMode))
        while IsSessionActive() and State.activeMode ~= "None" do
            if IsLobby() then
                State.lastStatus = "In Lobby: Join a match to farm"
                task.wait(0.8)
            else
                local success, errorMessage = pcall(function()
                    if State.autoStopOnComplete then
                        if State.activeMode == "Melee" or State.activeMode == "Gun" then
                            local bossProgress = GetExecutionerProgress()
                            if State.activeMode == "Melee"
                                and bossProgress.melee.active
                                and bossProgress.melee.cur >= bossProgress.melee.req then
                                StopActiveMode("Melee Quest Complete!")
                                if Library then
                                    Library:Notify("Melee Quest Complete!", 5)
                                end
                                return
                            elseif State.activeMode == "Gun"
                                and bossProgress.gun.active
                                and bossProgress.gun.cur >= bossProgress.gun.req then
                                StopActiveMode("Gun Quest Complete!")
                                if Library then
                                    Library:Notify("Gun Quest Complete!", 5)
                                end
                                return
                            end
                        elseif State.activeMode == "Samurai" then
                            local samuraiProgress = GetSamuraiProgress()
                            local critsDone = not samuraiProgress.crits.active
                                or samuraiProgress.crits.cur >= samuraiProgress.crits.req
                            local killsDone = not samuraiProgress.kills.active
                                or samuraiProgress.kills.cur >= samuraiProgress.kills.req
                            if (samuraiProgress.crits.active or samuraiProgress.kills.active)
                                and critsDone
                                and killsDone then
                                StopActiveMode("Samurai Quest Complete!")
                                if Library then
                                    Library:Notify("Samurai Quest Complete!", 5)
                                end
                                return
                            end
                        elseif State.activeMode == "BountyHunter" then
                            local bountyProgress = GetBountyHunterProgress()
                            local banditsDone = not bountyProgress.bandit.active
                                or bountyProgress.bandit.cur >= bountyProgress.bandit.req
                            local crazyMinersDone = not bountyProgress.crazy.active
                                or bountyProgress.crazy.cur >= bountyProgress.crazy.req
                            if (bountyProgress.bandit.active or bountyProgress.crazy.active)
                                and banditsDone
                                and crazyMinersDone then
                                StopActiveMode("Bounty Hunter Quest Complete!")
                                if Library then
                                    Library:Notify("Bounty Hunter Quest Complete!", 5)
                                end
                                return
                            end
                        elseif State.activeMode == "Blacksmith" then
                            local blacksmithProgress = GetBlacksmithProgress()
                            if blacksmithProgress.hammer.active
                                and blacksmithProgress.hammer.cur >= blacksmithProgress.hammer.req then
                                StopActiveMode("Blacksmith Hammer Quest Complete!")
                                if Library then
                                    Library:Notify("Blacksmith Hammer Quest Complete!", 5)
                                end
                                return
                            end
                        elseif State.activeMode == "PirateFlintlock" then
                            local flintlockProgress = GetPirateProgress()
                            if flintlockProgress.flintlock.active
                                and flintlockProgress.flintlock.cur >= flintlockProgress.flintlock.req then
                                StopActiveMode("Pirate Flintlock Quest Complete!")
                                if Library then
                                    Library:Notify("Pirate Flintlock Quest Complete!", 5)
                                end
                                return
                            end
                        elseif State.activeMode == "PirateCutlass" then
                            local cutlassProgress = GetPirateProgress()
                            if cutlassProgress.cutlass.active
                                and cutlassProgress.cutlass.cur >= cutlassProgress.cutlass.req then
                                StopActiveMode("Pirate Cutlass Quest Complete!")
                                if Library then
                                    Library:Notify("Pirate Cutlass Quest Complete!", 5)
                                end
                                return
                            end
                        elseif State.activeMode == "PirateGold" then
                            local goldProgress = GetPirateProgress()
                            if goldProgress.gold.active and goldProgress.gold.cur >= goldProgress.gold.req then
                                StopActiveMode("Pirate Sell Gold Quest Complete!")
                                if Library then
                                    Library:Notify("Pirate Sell Gold Quest Complete!", 5)
                                end
                                return
                            end
                        elseif State.activeMode == "Prospector" then
                            local prospectorProgress = GetProspectorProgress()
                            local gemsDone = not prospectorProgress.gems.active
                                or prospectorProgress.gems.cur >= prospectorProgress.gems.req
                            local oresDone = not prospectorProgress.ores.active
                                or prospectorProgress.ores.cur >= prospectorProgress.ores.req
                            if (prospectorProgress.gems.active or prospectorProgress.ores.active)
                                and gemsDone
                                and oresDone then
                                StopActiveMode("Prospector Quest Complete!")
                                if Library then
                                    Library:Notify("Prospector Quest Complete!", 5)
                                end
                                return
                            end
                        end
                    end
                    if State.activeMode == "None" then
                        return
                    end
                    if State.activeMode == "Samurai" then
                        RunSamuraiAttack()
                    elseif State.activeMode == "BountyHunter" then
                        RunBountyHunterAttack()
                    elseif State.activeMode == "Blacksmith" then
                        RunBlacksmithStep()
                    elseif State.activeMode == "ShredScrap" then
                        RunShredScrapStep()
                    elseif State.activeMode == "PirateFlintlock" then
                        RunPirateFlintlockStep()
                    elseif State.activeMode == "PirateCutlass" then
                        RunPirateCutlassStep()
                    elseif State.activeMode == "PirateGold" then
                        RunPirateGoldStep()
                    elseif State.activeMode == "LootSell" then
                        State.GunPrep.runLootSellStep()
                    elseif State.activeMode == "Prospector" then
                        RunProspectorStep()
                    else
                        local dungeonHandled = RunDungeonStep()
                        if not IsDungeonLoopActive() or dungeonHandled then
                            if State.activeMode == "Melee" then
                                RunMeleeQuestAttack()
                            elseif State.activeMode == "Gun" then
                                RunGunQuestAttack()
                            end
                        end
                    end
                end)
                if not success then
                    LogEvent("ERR", "Loop error: " .. tostring(errorMessage))
                    State.lastStatus = "ERR: " .. tostring(errorMessage)
                end
                local loopInterval = State.activeMode == "Gun" and State.gunInterval
                    or State.activeMode == "PirateFlintlock" and (State.pirateShootInterval or 0.12)
                    or State.activeMode == "PirateCutlass" and (State.pirateCutlassInterval or 0.1)
                    or State.attackInterval
                task.wait(loopInterval)
            end
        end
        SetPlatformStand(false)
    end)
end

-- @section:Obsidian Libraries
-- @fn:LoadObsidianLibraries
local function LoadObsidianLibraries()
    -- @fn:fetchModule
    local function fetchModule(modulePath)
        local moduleSource = game:HttpGet(ObsidianBaseUrl .. modulePath, true)
        local compiledChunk, compileError = loadstring(moduleSource, modulePath)
        if not compiledChunk then
            error(compileError)
        end
        return compiledChunk()
    end
    local library = fetchModule("Library.lua")
    local themeManager = fetchModule("addons/ThemeManager.lua")
    local saveManager = fetchModule("addons/SaveManager.lua")
    themeManager:SetLibrary(library)
    saveManager:SetLibrary(library)
    return library, themeManager, saveManager
end

-- @section:Lobby Party
-- @fn:IsPartyZoneAvailable
local function IsPartyZoneAvailable(zone)
    if typeof(zone) ~= "Instance" then
        return false
    end
    local playerCount = tonumber(zone:GetAttribute("PlayerCount")) or 0
    local zoneState = tonumber(zone:GetAttribute("State")) or 0
    return playerCount < 1 and zoneState <= 1
end

-- @fn:FindAvailablePartyZone
local function FindAvailablePartyZone()
    for _, zone in ipairs(CollectionService:GetTagged("PartyZone")) do
        if IsPartyZoneAvailable(zone) then
            return zone
        end
    end
    return nil
end

-- @fn:ResolvePromiseValue
local function ResolvePromiseValue(promiseOrValue)
    if promiseOrValue and typeof(promiseOrValue) == "table" and typeof(promiseOrValue.await) == "function" then
        local awaitSucceeded, awaitedValue = pcall(function()
            return promiseOrValue:await()
        end)
        return awaitSucceeded and awaitedValue
    end
    return promiseOrValue
end

-- @fn:TryCreateLobbyParty
local function TryCreateLobbyParty()
    if State.lobbyPartyBusy then
        return false
    end
    if not IsLobby() then
        State.lastStatus = "Lobby Party only runs in Lobby"
        return false
    end
    State.lobbyPartyBusy = true
    local success, result = pcall(function()
        local knit = GetKnit()
        if not knit then
            return false
        end
        local teleportService = KnitServices.TeleportManagerService
        if not teleportService then
            pcall(function()
                teleportService = knit.GetService("TeleportManagerService")
            end)
            KnitServices.TeleportManagerService = teleportService
        end
        if not teleportService then
            State.lastStatus = "TeleportManagerService not ready"
            return false
        end
        local partyZone = FindAvailablePartyZone()
        if not partyZone then
            State.lastStatus = "Waiting for empty PartyZone..."
            return false
        end
        local partyController = nil
        pcall(function()
            partyController = knit.GetController("PartyCreateController")
        end)
        local hasClaimedZone = false
        for _ = 1, 5 do
            local rootPart = GetRootPart()
            if not rootPart then
                break
            end
            if not IsPartyZoneAvailable(partyZone) and (tonumber(partyZone:GetAttribute("PlayerCount")) or 0) > 1 then
                break
            end
            local zoneCFrame = partyZone:IsA("BasePart") and partyZone.CFrame or partyZone:GetPivot()
            local heightOffset = partyZone:IsA("BasePart") and partyZone.Size.Y * 0.5 + 2 or 4
            rootPart.CFrame = zoneCFrame + Vector3.new(0, heightOffset, 0)
            rootPart.AssemblyLinearVelocity = Vector3.zero
            rootPart.AssemblyAngularVelocity = Vector3.zero
            task.wait(0.2)
            pcall(function()
                ResolvePromiseValue(teleportService:TouchedZone(partyZone))
            end)
            task.wait(0.35)
            local zonePlayerCount = tonumber(partyZone:GetAttribute("PlayerCount")) or 0
            if partyController and partyController.Zone == partyZone or zonePlayerCount == 1 then
                hasClaimedZone = true
                break
            end
            if zonePlayerCount > 1 then
                break
            end
        end
        if not hasClaimedZone or partyController and partyController.Zone and partyController.Zone ~= partyZone then
            if partyController and partyController.Zone and partyController.Zone ~= partyZone then
                pcall(function()
                    teleportService:ExitZone(partyController.Zone)
                end)
            end
            State.lastStatus = "Failed to claim PartyZone"
            return false
        end
        if (tonumber(partyZone:GetAttribute("PlayerCount")) or 0) > 1 then
            pcall(function()
                teleportService:ExitZone(partyZone)
            end)
            return false
        end
        local modeName = State.lobbyMode == "Ranked" and "Ranked" or "Unranked"
        local partySize = math.clamp(math.floor(tonumber(State.lobbyPartySize) or 1), 1, 8)
        if partyController
            and partyController.Zone == partyZone
            and partyController.CreateUI
            and partyController.CreateUI.MapSelect then
            pcall(function()
                partyController:UpdatePlayerCount(partySize)
            end)
            local mapButton = partyController.CreateUI.MapSelect:FindFirstChild(modeName)
            if mapButton then
                partyController.SelectedMapButton = mapButton
                pcall(function()
                    partyController:UpdateMapSelection()
                end)
            end
            pcall(function()
                partyController:StartParty()
            end)
        else
            local createSucceeded, createResult = pcall(function()
                return teleportService:CreatedZone(partyZone, partySize, "Earth", modeName == "Ranked")
            end)
            if not createSucceeded or ResolvePromiseValue(createResult) == false then
                pcall(function()
                    teleportService:ExitZone(partyZone)
                end)
                State.lastStatus = "CreatedZone failed"
                return false
            end
        end
        State.lastStatus = string.format("Lobby Party: %s (%d/8)", modeName, partySize)
        LogEvent("LOBBY", "Started party: " .. modeName .. " size=" .. tostring(partySize))
        return true
    end)
    State.lobbyPartyBusy = false
    return success and result == true
end

-- @section:Hub UI
-- NOTE: Luau caps a chunk at 200 local registers, so hub state lives on State and helpers on Fn.
-- Each tab is built by its own Fn.init<Tab>() so its groupbox locals stay on a separate stack frame.
State.sessionStartTime = os.clock()
State.infoRunning = false
State.hubConnections = {}
State.farmToggles = {}
State.progressBoxes = {}
State.ui = {}
State.infoConfig = {
    hubName = "Steamy",
    scriptName = "Sushi Quest",
    author = "Steamy",
    version = _G.SteamyScriptVersion,
    themeFolder = "Steamy",
    saveFolder = "SushiQuest",
    discordInviteCode = "qeG8k2nhGV",
    discordInviteUrl = "https://discord.gg/qeG8k2nhGV",
}
-- Primary feature toggles, tinted green by Fn.applyFeatureToggleColors.
State.featureToggleIds = {
    "FarmBossMelee",
    "FarmBossGun",
    "FarmSamurai",
    "FarmBountyHunter",
    "FarmBlacksmith",
    "AutoShredScrap",
    "FarmPirateFlintlock",
    "FarmPirateCutlass",
    "FarmPirateGold",
    "FarmProspector",
    "AutoFlyLootSell",
    "AutoDungeonLoop",
    "AutoLobbyParty",
}
-- Rows are { label, key on the quest table returned by `get` }; shared by the progress boxes and the quest log line.
State.questSpecs = {
    Executioner = { get = GetExecutionerProgress, rows = { { "Melee", "melee" }, { "Gun", "gun" } } },
    Samurai = { get = GetSamuraiProgress, rows = { { "Crits", "crits" }, { "Kills", "kills" } } },
    ["Bounty Hunter"] = {
        get = GetBountyHunterProgress,
        rows = { { "Bandits", "bandit" }, { "Crazy", "crazy" } },
    },
    Blacksmith = {
        get = GetBlacksmithProgress,
        rows = { { "Hammer", "hammer" }, { "Anvil", "anvil" } },
        extra = function()
            return "Cogs: " .. (tonumber(State.anvilCogs) or 0)
        end,
    },
    Pirate = {
        get = GetPirateProgress,
        rows = { { "Flintlock", "flintlock" }, { "Cutlass", "cutlass" }, { "Gold", "gold" } },
    },
    Prospector = { get = GetProspectorProgress, rows = { { "Gems", "gems" }, { "Ores", "ores" } } },
}

-- @section:Executor Gate
-- @fn:setIdentity
function Fn.setIdentity()
    local env = getfenv()
    local setter = env.setthreadidentity or env.setidentity or env.setthreadcontext
    if type(setter) == "function" then
        pcall(setter, 8)
    end
end

-- @fn:getExecutorName
function Fn.getExecutorName()
    local env = getfenv()
    if type(env.identifyexecutor) == "function" then
        local ok, name, version = pcall(env.identifyexecutor)
        if ok and type(name) == "string" and name ~= "" then
            if type(version) == "string" and version ~= "" and not name:find(version, 1, true) then
                return name .. " " .. version
            end
            return name
        end
    end
    if type(env.getexecutorname) == "function" then
        local ok, name = pcall(env.getexecutorname)
        if ok and type(name) == "string" and name ~= "" then
            return name
        end
    end
    return "Unknown"
end

-- @fn:isExecutorSupported
function Fn.isExecutorSupported()
    local lowerName = Fn.getExecutorName():lower()
    return lowerName:find("solara", 1, true) == nil and lowerName:find("xeno", 1, true) == nil
end

-- @section:Shared Helpers
-- @fn:trackConnection
function Fn.trackConnection(connection)
    table.insert(State.hubConnections, connection)
    return connection
end

-- @fn:shortText
function Fn.shortText(text, maxLength)
    text = tostring(text)
    if #text <= maxLength then
        return text
    end
    return text:sub(1, maxLength - 3) .. "..."
end

-- @fn:copyToClipboard
function Fn.copyToClipboard(text, label)
    local env = getfenv()
    local setClipboard = env.setclipboard or env.toclipboard or (type(env.Clipboard) == "table" and env.Clipboard.set)
    if type(setClipboard) ~= "function" then
        Library:Notify("Clipboard unsupported", 3)
        return false
    end
    if pcall(setClipboard, tostring(text)) then
        Library:Notify((label or "Text") .. " copied", 3)
        return true
    end
    Library:Notify("Copy failed", 3)
    return false
end

-- @fn:formatDuration
function Fn.formatDuration(totalSeconds)
    local clamped = math.max(0, math.floor(tonumber(totalSeconds) or 0))
    return string.format("%02d:%02d:%02d", math.floor(clamped / 3600), math.floor((clamped % 3600) / 60), clamped % 60)
end

-- @fn:getHttpRequestFunc
function Fn.getHttpRequestFunc()
    local env = getfenv()
    local request = env.request
        or env.http_request
        or (type(env.http) == "table" and env.http.request)
        or (type(env.syn) == "table" and env.syn.request)
    return type(request) == "function" and request or nil
end

-- @fn:fetchDiscordInvite
function Fn.fetchDiscordInvite(inviteCode)
    local url = "https://discord.com/api/v9/invites/" .. tostring(inviteCode) .. "?with_counts=true"
    local httpRequest = Fn.getHttpRequestFunc()
    local rawBody
    if httpRequest then
        local ok, response = pcall(httpRequest, {
            Url = url,
            Method = "GET",
            Headers = { ["Accept"] = "application/json" },
        })
        if
            ok
            and type(response) == "table"
            and type(response.Body) == "string"
            and (not response.StatusCode or (response.StatusCode >= 200 and response.StatusCode < 300))
        then
            rawBody = response.Body
        end
    end
    if not rawBody then
        local ok, body = pcall(game.HttpGet, game, url)
        if ok and type(body) == "string" and body ~= "" then
            rawBody = body
        end
    end
    if not rawBody then
        return nil, "HTTP request failed"
    end
    local okJson, decoded = pcall(game:GetService("HttpService").JSONDecode, game:GetService("HttpService"), rawBody)
    if not okJson or type(decoded) ~= "table" then
        return nil, "Invalid JSON response"
    end
    return {
        guildName = type(decoded.guild) == "table" and decoded.guild.name or nil,
        onlineCount = tonumber(decoded.approximate_presence_count),
        memberCount = tonumber(decoded.approximate_member_count),
    }
end

-- @fn:destroyObsidianUIs
function Fn.destroyObsidianUIs()
    pcall(function()
        if Library and Library.ScreenGui then
            Library.ScreenGui.Enabled = false
            Library.ScreenGui:Destroy()
        end
    end)
    local function destroyIn(parent)
        if not parent then
            return
        end
        for _, child in ipairs(parent:GetChildren()) do
            if child:IsA("ScreenGui") and (child.Name == "Obsidian" or child.Name == "ObsidianLoading") then
                pcall(function()
                    child.Enabled = false
                    child:Destroy()
                end)
            end
        end
    end
    pcall(function()
        if typeof(gethui) == "function" then
            destroyIn(gethui())
        end
    end)
    pcall(function()
        local coreGui = game:GetService("CoreGui")
        destroyIn(coreGui)
        destroyIn(coreGui:FindFirstChild("RobloxGui"))
    end)
    pcall(function()
        destroyIn(LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui"))
    end)
end

-- @fn:loadWindowIcon
function Fn.loadWindowIcon()
    local iconUrl = "https://steamy.xeismonium.my.id/Logo.png"
    local filePath = "steamy_logo.png"
    local windowIcon
    pcall(function()
        if typeof(writefile) ~= "function" or typeof(isfile) ~= "function" then
            return
        end
        if not isfile(filePath) then
            local ok, data = pcall(game.HttpGet, game, iconUrl)
            if ok and data and #data > 0 then
                pcall(writefile, filePath, data)
            end
        end
        if isfile(filePath) and typeof(getcustomasset) == "function" then
            local ok, asset = pcall(getcustomasset, filePath)
            if ok and asset then
                windowIcon = asset
            end
        end
    end)
    return windowIcon
end

-- @fn:applyFeatureToggleColors
function Fn.applyFeatureToggleColors()
    local idleColor = Color3.fromRGB(85, 215, 130)
    local activeColor = Color3.fromRGB(102, 255, 153)
    for _, toggleId in ipairs(State.featureToggleIds) do
        local toggle = Library.Toggles[toggleId]
        if toggle and toggle.TextLabel and not toggle._steamyColorHooked then
            toggle._steamyColorHooked = true
            if Library.Registry and Library.Registry[toggle.TextLabel] then
                Library.Registry[toggle.TextLabel].TextColor3 = nil
            end
            local originalDisplay = toggle.Display
            toggle.Display = function(self, ...)
                if originalDisplay then
                    originalDisplay(self, ...)
                end
                if self.TextLabel then
                    self.TextLabel.TextColor3 = self.Value and activeColor or idleColor
                end
            end
            toggle.TextLabel.TextColor3 = toggle.Value and activeColor or idleColor
        end
    end
end

-- @fn:applyDropdownIconSpacing
-- Dropdowns with option icons shift their text right so the icon does not overlap it.
function Fn.applyDropdownIconSpacing()
    local function applySpacing(dropdown)
        local button = dropdown.Container and dropdown.Container:FindFirstChildOfClass("TextButton")
        if button and button.Position.X.Offset > 0 and button.Position.X.Offset < 20 then
            button.Position = UDim2.fromOffset(20, 0)
            button.Size = UDim2.new(1, -14, 0, 21)
        end
    end
    for _, option in pairs(Library.Options) do
        if type(option) == "table" and option.Type == "Dropdown" and option.Display and not option._steamySpacingHooked then
            option._steamySpacingHooked = true
            local originalDisplay = option.Display
            option.Display = function(self, ...)
                originalDisplay(self, ...)
                applySpacing(self)
            end
            applySpacing(option)
        end
    end
end

-- @section:UI Builders
-- @fn:addToggle
-- opts: Text, Tooltip, Default, Key (State field to mirror), OnChange (extra callback).
function Fn.addToggle(groupbox, id, opts)
    return groupbox:AddToggle(id, {
        Text = opts.Text,
        Tooltip = opts.Tooltip,
        Default = opts.Default,
        Callback = function(isEnabled)
            if opts.Key then
                State[opts.Key] = isEnabled
            end
            if opts.OnChange then
                opts.OnChange(isEnabled)
            end
        end,
    })
end

-- @fn:addSlider
-- opts: Text, Tooltip, Suffix, Default, Min, Max, Rounding, Key (State field to mirror), OnChange (extra callback).
function Fn.addSlider(groupbox, id, opts)
    return groupbox:AddSlider(id, {
        Text = opts.Text,
        Tooltip = opts.Tooltip,
        Suffix = opts.Suffix,
        Default = opts.Default,
        Min = opts.Min,
        Max = opts.Max,
        Rounding = opts.Rounding or 0,
        Callback = function(value)
            if opts.Key then
                State[opts.Key] = value
            end
            if opts.OnChange then
                opts.OnChange(value)
            end
        end,
    })
end

-- @fn:disableOtherFarmToggles
function Fn.disableOtherFarmToggles(exceptMode)
    for mode, toggle in pairs(State.farmToggles) do
        if mode ~= exceptMode and toggle.Value then
            toggle:SetValue(false)
        end
    end
end

-- @fn:addFarmToggle
-- Farm modes are mutually exclusive; onStart runs after the other modes are stopped and before the loop starts.
function Fn.addFarmToggle(groupbox, mode, id, text, tooltip, onStart)
    State.farmToggles[mode] = groupbox:AddToggle(id, {
        Text = text,
        Tooltip = tooltip,
        Default = false,
        Callback = function(isEnabled)
            if isEnabled then
                Fn.disableOtherFarmToggles(mode)
                if onStart then
                    onStart()
                end
                State.activeMode = mode
                State.lastStatus = "Starting " .. text .. "..."
                StartQuestLoop()
            elseif State.activeMode == mode then
                StopActiveMode("Idle")
            end
            Fn.refreshProgress()
        end,
    })
end

-- @fn:addProgressBox
function Fn.addProgressBox(groupbox, spec)
    local box = { spec = spec, rows = {} }
    box.class = groupbox:AddLabel("Lv ... | Active: ...")
    for index, row in ipairs(spec.rows) do
        box.rows[index] = groupbox:AddLabel(row[1] .. ": ...")
    end
    if spec.extra then
        box.extra = groupbox:AddLabel("...")
    end
    box.status = groupbox:AddLabel("Status: Idle")
    table.insert(State.progressBoxes, box)
end

-- @fn:refreshProgress
function Fn.refreshProgress()
    local statusText = "Status: " .. Fn.shortText(State.lastStatus, 32)
    State.ui.placeLabel:SetText(IsLobby() and "Place: Lobby" or "Place: In-Game")
    State.ui.lobbyStatus:SetText(statusText)
    for _, box in ipairs(State.progressBoxes) do
        local quest = box.spec.get()
        box.class:SetText(string.format("Lv %d | Active: %s", quest.level, quest.selected))
        for index, row in ipairs(box.spec.rows) do
            local counter = quest[row[2]]
            box.rows[index]:SetText(string.format("%s: %d/%d", row[1], counter.cur, counter.req))
        end
        if box.extra then
            box.extra:SetText(box.spec.extra())
        end
        box.status:SetText(statusText)
    end
end

-- @fn:refreshQuestData
function Fn.refreshQuestData()
    RefreshClassData()
    Fn.refreshProgress()
end

-- @fn:equipClass
function Fn.equipClass(className, method)
    local classService = KnitServices.ClassService
    if not (classService and classService[method]) then
        Library:Notify("Class service unavailable", 3)
        return
    end
    local ok = pcall(function()
        classService[method](classService, className):await()
    end)
    Fn.refreshQuestData()
    Library:Notify(ok and (className .. " equipped") or (className .. ": lobby only"), 3)
end

-- @fn:addClassButtons
function Fn.addClassButtons(groupbox, className, method)
    local buttonRow = groupbox:AddButton({
        Text = "Equip",
        Tooltip = "Lobby only",
        Func = function()
            Fn.equipClass(className, method)
        end,
    })
    buttonRow:AddButton({ Text = "Refresh", Func = Fn.refreshQuestData })
end

-- @fn:addMenuControls
function Fn.addMenuControls(groupbox)
    groupbox:AddLabel("Menu Key"):AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu keybind" })
    Library.ToggleKeybind = Library.Options.MenuKeybind
    groupbox:AddLabel("Unload Key"):AddKeyPicker("UnloadKeybind", { Default = "Delete", NoUI = true, Text = "Unload keybind" })
    Library.Options.UnloadKeybind:OnClick(function()
        task.defer(Fn.unloadHub)
    end)
    groupbox:AddButton("Unload Hub", function()
        task.defer(Fn.unloadHub)
    end)
end

-- @section:Actions
-- @fn:buyShotgunNow
function Fn.buyShotgunNow()
    local gunPrep = State.GunPrep
    if not gunPrep.findShotgun() and gunPrep.getCoins() >= 500 then
        gunPrep.tryBuy(gunPrep.isShotgunItem, 1, "Shotgun", 500)
    end
    if gunPrep.getCoins() >= 60 then
        gunPrep.tryBuy(gunPrep.isAmmoItem, tonumber(State.gunPrepAmmoBoxes) or 4, "Shotgun Ammo", 60)
    end
end

-- @fn:enterNearestGate
function Fn.enterNearestGate()
    local gate = FindNearestDungeonGate()
    if not gate then
        Library:Notify("No dungeon gate found", 3)
        return
    end
    local gatePosition = GetInstancePosition(gate)
    if not gatePosition then
        return
    end
    TeleportTo(CFrame.new(gatePosition + Vector3.new(0, 4, 0)))
    task.wait(0.25)
    local enterPrompt = FindGateEnterPrompt(gate)
    if enterPrompt then
        TriggerProximityPrompt(enterPrompt)
        Library:Notify("Entered " .. gate.Name, 3)
    else
        Library:Notify(gate.Name .. ": no enter prompt", 3)
    end
end

-- @fn:inspectNearby
function Fn.inspectNearby()
    local reportLines = { "=== NPCs ===" }
    for _, npc in ipairs(GetNearbyMobs(500)) do
        local humanoid = npc:FindFirstChildOfClass("Humanoid")
        local attributeParts = {}
        for attributeName, attributeValue in pairs(npc:GetAttributes()) do
            table.insert(attributeParts, tostring(attributeName) .. "=" .. tostring(attributeValue))
        end
        table.insert(
            reportLines,
            string.format(
                "%s | Boss=%s | HP=%.0f/%.0f | %s",
                npc.Name,
                tostring(IsBossMob(npc)),
                humanoid and humanoid.Health or 0,
                humanoid and humanoid.MaxHealth or 0,
                table.concat(attributeParts, ", ")
            )
        )
    end
    table.insert(reportLines, "=== Nearby Prompts / Portals (150 studs) ===")
    local rootPart = GetRootPart()
    local rootPosition = rootPart and rootPart.Position
    if rootPosition then
        for _, descendant in ipairs(Workspace:GetDescendants()) do
            if descendant:IsA("ProximityPrompt") and descendant.Enabled then
                local promptPosition = GetInstancePosition(descendant.Parent)
                if promptPosition and (promptPosition - rootPosition).Magnitude <= 150 then
                    table.insert(
                        reportLines,
                        string.format(
                            "[Prompt] %s | Action='%s' Obj='%s'",
                            descendant:GetFullName(),
                            tostring(descendant.ActionText),
                            tostring(descendant.ObjectText)
                        )
                    )
                end
            elseif descendant:IsA("BasePart") then
                local lowerName = string.lower(descendant.Name)
                if
                    (
                        lowerName:find("portal", 1, true)
                        or lowerName:find("exit", 1, true)
                        or lowerName:find("tele", 1, true)
                        or lowerName:find("gate", 1, true)
                        or lowerName:find("pad", 1, true)
                    ) and (descendant.Position - rootPosition).Magnitude <= 150
                then
                    table.insert(
                        reportLines,
                        string.format(
                            "[Part] %s (%.1f studs)",
                            descendant:GetFullName(),
                            (descendant.Position - rootPosition).Magnitude
                        )
                    )
                end
            end
        end
    end
    local reportText = table.concat(reportLines, "\n")
    print(reportText)
    Fn.copyToClipboard(reportText, #reportLines .. " lines")
end

-- @fn:copyDebugLog
function Fn.copyDebugLog()
    Fn.copyToClipboard(#State.logBuffer > 0 and table.concat(State.logBuffer, "\n") or "Debug log is empty.", "Log")
end

-- @fn:logQuestProgress
function Fn.logQuestProgress()
    local spec = State.questSpecs[GetSamuraiProgress().selected] or State.questSpecs.Executioner
    local quest = spec.get()
    local parts = { string.format("%s Lv%d", quest.selected, quest.level) }
    for _, row in ipairs(spec.rows) do
        local counter = quest[row[2]]
        table.insert(parts, string.format("%s=%d/%d", row[1], counter.cur, counter.req))
    end
    LogEvent("QUEST", table.concat(parts, " | "))
end

-- @fn:skipCutscene
function Fn.skipCutscene()
    if not State.autoSkipCutscene then
        return
    end
    local playerGui = LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui")
    local cutsceneGui = playerGui and playerGui:FindFirstChild("CutSceneUI")
    local skipButton = cutsceneGui and cutsceneGui:FindFirstChild("Skip")
    local isSkipVisible = skipButton and skipButton.Visible == true
    if Workspace:GetAttribute("InCutScene") ~= true and not isSkipVisible then
        return
    end
    local knit = GetKnit()
    if not knit then
        return
    end
    local cutsceneController, cutsceneService
    pcall(function()
        cutsceneController = knit.GetController("CutSceneController")
    end)
    pcall(function()
        cutsceneService = knit.GetService("CutSceneService")
    end)
    local currentCutscene = cutsceneController and cutsceneController.CurrentCutScene
    if not currentCutscene then
        if cutsceneController and cutsceneController.AbortCutScene then
            pcall(function()
                cutsceneController:AbortCutScene()
            end)
        end
        return
    end
    local now = os.clock()
    if State._skippedScene == currentCutscene and now - (State._skippedAt or 0) < 0.3 then
        return
    end
    State._skippedScene = currentCutscene
    State._skippedAt = now
    local cutsceneContext = cutsceneController and cutsceneController.CurrentCutSceneContext
    if cutsceneService then
        if cutsceneContext and cutsceneContext.Private and cutsceneContext.RuntimeId ~= nil then
            pcall(function()
                cutsceneService:VoteSkipPrivate(cutsceneContext.RuntimeId, currentCutscene)
            end)
        else
            pcall(function()
                cutsceneService:VoteSkip(currentCutscene)
            end)
        end
    end
    if cutsceneController and cutsceneController.AbortCutScene then
        pcall(function()
            cutsceneController:AbortCutScene()
        end)
    end
end

-- @section:Info Tab
-- @fn:initInfoTab
function Fn.initInfoTab()
    local infoTab = State.infoTab
    local config = State.infoConfig
    State.infoRunning = true

    local MarketplaceService = game:GetService("MarketplaceService")
    local Stats = game:GetService("Stats")

    -- Key on the left, right-aligned value on the right; returns an object with :SetValue.
    local function addInfoRow(groupbox, keyText, initialValue)
        local row = groupbox:AddLabel(tostring(keyText), false)
        if not row or not row.TextLabel then
            return { SetValue = function() end }
        end
        local keyLabel = row.TextLabel
        keyLabel.TextTransparency = 0.25
        keyLabel.TextTruncate = Enum.TextTruncate.AtEnd

        local valueLabel = Instance.new("TextLabel")
        valueLabel.Name = "Value"
        valueLabel.BackgroundTransparency = 1
        valueLabel.Size = UDim2.new(0.55, 0, 1, 0)
        valueLabel.FontFace = keyLabel.FontFace
        valueLabel.TextSize = keyLabel.TextSize
        valueLabel.TextColor3 = keyLabel.TextColor3
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right
        valueLabel.TextTruncate = Enum.TextTruncate.AtEnd
        valueLabel.Text = tostring(initialValue or "")
        valueLabel.Parent = keyLabel

        Fn.trackConnection(keyLabel:GetPropertyChangedSignal("TextColor3"):Connect(function()
            valueLabel.TextColor3 = keyLabel.TextColor3
        end))
        Fn.trackConnection(keyLabel:GetPropertyChangedSignal("FontFace"):Connect(function()
            valueLabel.FontFace = keyLabel.FontFace
        end))
        return {
            SetValue = function(_, newValue)
                valueLabel.Text = tostring(newValue or "")
            end,
        }
    end

    -- @ui:Game & Server
    local gameGroup = infoTab:AddLeftGroupbox("Game & Server", "globe")
    local gameNameRow = addInfoRow(gameGroup, "Game", config.scriptName)
    task.spawn(function()
        local ok, info = pcall(MarketplaceService.GetProductInfo, MarketplaceService, game.PlaceId)
        if State.infoRunning and ok and type(info) == "table" and type(info.Name) == "string" and info.Name ~= "" then
            gameNameRow:SetValue(info.Name)
        end
    end)
    addInfoRow(gameGroup, "Place ID", tostring(game.PlaceId))
    addInfoRow(gameGroup, "Game ID", tostring(game.GameId))
    addInfoRow(gameGroup, "Place Version", tostring(game.PlaceVersion))
    addInfoRow(gameGroup, "Job ID", game.JobId ~= "" and game.JobId or "Solo / Studio")
    local playersRow = addInfoRow(gameGroup, "Players", string.format("%d / %d", #Players:GetPlayers(), Players.MaxPlayers))
    local function updatePlayers()
        if State.infoRunning then
            playersRow:SetValue(string.format("%d / %d", #Players:GetPlayers(), Players.MaxPlayers))
        end
    end
    Fn.trackConnection(Players.PlayerAdded:Connect(updatePlayers))
    Fn.trackConnection(Players.PlayerRemoving:Connect(updatePlayers))
    local serverUptimeRow = addInfoRow(gameGroup, "Server Uptime", Fn.formatDuration(Workspace.DistributedGameTime))
    local copyIdRow = gameGroup:AddButton({
        Text = "Copy Place ID",
        Func = function()
            Fn.copyToClipboard(tostring(game.PlaceId), "Place ID")
        end,
    })
    copyIdRow:AddButton({
        Text = "Copy Game ID",
        Func = function()
            Fn.copyToClipboard(tostring(game.GameId), "Game ID")
        end,
    })
    local copyJobRow = gameGroup:AddButton({
        Text = "Copy Job ID",
        Func = function()
            if game.JobId == "" then
                Library:Notify("No Job ID (Studio/Solo)", 3)
                return
            end
            Fn.copyToClipboard(game.JobId, "Job ID")
        end,
    })
    copyJobRow:AddButton({
        Text = "Copy Join Script",
        Tooltip = "Join snippet",
        Func = function()
            if game.JobId == "" then
                Library:Notify("No Job ID (Studio/Solo)", 3)
                return
            end
            Fn.copyToClipboard(
                string.format(
                    'game:GetService("TeleportService"):TeleportToPlaceInstance(%d, %q, game:GetService("Players").LocalPlayer)',
                    game.PlaceId,
                    game.JobId
                ),
                "Join script"
            )
        end,
    })

    -- @ui:Player & Session
    local playerGroup = infoTab:AddLeftGroupbox("Player & Session", "user")
    addInfoRow(playerGroup, "Display Name", LocalPlayer and LocalPlayer.DisplayName or "Unknown")
    addInfoRow(playerGroup, "Username", "@" .. (LocalPlayer and LocalPlayer.Name or "Unknown"))
    addInfoRow(playerGroup, "User ID", tostring(LocalPlayer and LocalPlayer.UserId or 0))
    addInfoRow(playerGroup, "Account Age", string.format("%d days", LocalPlayer and LocalPlayer.AccountAge or 0))
    addInfoRow(playerGroup, "Executor", Fn.getExecutorName())
    local fpsRow = addInfoRow(playerGroup, "FPS", "--")
    local pingRow = addInfoRow(playerGroup, "Ping", "--")
    local sessionUptimeRow = addInfoRow(playerGroup, "Session Uptime", Fn.formatDuration(os.clock() - State.sessionStartTime))

    -- @ui:Hub & Credits
    local hubGroup = infoTab:AddRightGroupbox("Hub & Credits", "info")
    addInfoRow(hubGroup, "Script", config.scriptName)
    addInfoRow(hubGroup, "Author", config.author)
    addInfoRow(hubGroup, "Version", config.version)

    -- @ui:Discord & Community
    local discordGroup = infoTab:AddRightGroupbox("Discord & Community", "message-circle")
    addInfoRow(discordGroup, "Invite", "discord.gg/" .. config.discordInviteCode)
    local discordServerRow = addInfoRow(discordGroup, "Server", "Fetching...")
    local discordMembersRow = addInfoRow(discordGroup, "Members", "Fetching...")
    local discordFetching = false
    local function refreshDiscordInfo(showNotify)
        if discordFetching or not State.infoRunning then
            return
        end
        discordFetching = true
        discordServerRow:SetValue("Fetching...")
        discordMembersRow:SetValue("Fetching...")
        task.spawn(function()
            local data = Fn.fetchDiscordInvite(config.discordInviteCode)
            discordFetching = false
            if not State.infoRunning then
                return
            end
            if data then
                discordServerRow:SetValue(data.guildName or (config.hubName .. " Community"))
                if data.onlineCount and data.memberCount then
                    discordMembersRow:SetValue(string.format("%d online / %d total", data.onlineCount, data.memberCount))
                elseif data.memberCount then
                    discordMembersRow:SetValue(string.format("%d total", data.memberCount))
                elseif data.onlineCount then
                    discordMembersRow:SetValue(string.format("%d online", data.onlineCount))
                else
                    discordMembersRow:SetValue("Unknown")
                end
            else
                discordServerRow:SetValue(config.hubName .. " Community")
                discordMembersRow:SetValue("Unavailable")
            end
            if showNotify then
                Library:Notify(data and "Discord info updated" or "Discord info unavailable", 3)
            end
        end)
    end
    local discordButtonRow = discordGroup:AddButton({
        Text = "Copy Invite",
        Func = function()
            Fn.copyToClipboard(config.discordInviteUrl, "Invite")
        end,
    })
    discordButtonRow:AddButton({
        Text = "Refresh Info",
        Func = function()
            refreshDiscordInfo(true)
        end,
    })
    refreshDiscordInfo(false)

    -- FPS, ping and uptimes refresh once per second.
    local frames = 0
    local elapsed = 0
    Fn.trackConnection(RunService.RenderStepped:Connect(function(deltaTime)
        if not State.infoRunning then
            return
        end
        frames = frames + 1
        elapsed = elapsed + deltaTime
        if elapsed < 1 then
            return
        end
        local fps = math.floor((frames / elapsed) + 0.5)
        frames = 0
        elapsed = 0
        local pingText = "N/A"
        local okPing, pingValue = pcall(function()
            local network = Stats:FindFirstChild("Network")
            local items = network and network:FindFirstChild("ServerStatsItem")
            local dataPing = items and items:FindFirstChild("Data Ping")
            return dataPing and dataPing:GetValue()
        end)
        if okPing and type(pingValue) == "number" then
            pingText = math.floor(pingValue + 0.5) .. " ms"
        end
        fpsRow:SetValue(tostring(fps))
        pingRow:SetValue(pingText)
        sessionUptimeRow:SetValue(Fn.formatDuration(os.clock() - State.sessionStartTime))
        serverUptimeRow:SetValue(Fn.formatDuration(Workspace.DistributedGameTime))
    end))
end

-- @fn:initUnsupportedTab
function Fn.initUnsupportedTab()
    local tab = State.unsupportedTab
    -- @ui:Unsupported Executor
    local noticeGroup = tab:AddLeftGroupbox("Unsupported Executor", "alert-triangle")
    noticeGroup:AddLabel("Executor: " .. Fn.getExecutorName(), true)
    noticeGroup:AddLabel("Not supported. Main tabs are hidden.", true)
    noticeGroup:AddButton({
        Text = "Copy Discord Invite",
        Func = function()
            Fn.copyToClipboard(State.infoConfig.discordInviteUrl, "Invite")
        end,
    })
    -- @ui:Menu
    Fn.addMenuControls(tab:AddRightGroupbox("Menu", "settings"))
end

-- @section:Feature Tabs
-- @fn:initLobbyTab
function Fn.initLobbyTab(tab)
    -- @ui:Party
    local partyGroup = tab:AddLeftGroupbox("Party", "users")
    partyGroup:AddDropdown("LobbyMode", {
        Text = "Mode",
        Values = { "Unranked", "Ranked" },
        Default = 1,
        Multi = false,
        ValueImages = { Unranked = "users", Ranked = "trophy" },
        Callback = function(selectedMode)
            State.lobbyMode = selectedMode == "Ranked" and "Ranked" or "Unranked"
        end,
    })
    Fn.addSlider(partyGroup, "LobbyPartySize", {
        Text = "Party Size",
        Default = 1,
        Min = 1,
        Max = 8,
        OnChange = function(partySize)
            State.lobbyPartySize = math.clamp(math.floor(tonumber(partySize) or 1), 1, 8)
        end,
    })
    partyGroup:AddButton({
        Text = "Start Party",
        Tooltip = "Create or join a party",
        Func = function()
            task.spawn(function()
                local didStart = TryCreateLobbyParty()
                Library:Notify(
                    didStart and string.format("Starting %s (%d/8)", State.lobbyMode, State.lobbyPartySize)
                        or Fn.shortText(State.lastStatus, 40),
                    4
                )
            end)
        end,
    })
    Fn.addToggle(partyGroup, "AutoLobbyParty", {
        Text = "Auto Party",
        Tooltip = "Retry while in lobby",
        Default = false,
        OnChange = function(isEnabled)
            State.autoLobbyParty = isEnabled
            if isEnabled and IsLobby() then
                task.spawn(function()
                    while IsSessionActive() and State.autoLobbyParty and IsLobby() do
                        if TryCreateLobbyParty() then
                            break
                        end
                        task.wait(2)
                    end
                end)
            end
        end,
    })
    -- @ui:Lobby Status
    local statusGroup = tab:AddRightGroupbox("Status", "info")
    State.ui.placeLabel = statusGroup:AddLabel(IsLobby() and "Place: Lobby" or "Place: In-Game")
    State.ui.lobbyStatus = statusGroup:AddLabel("Status: Idle")
    Fn.addToggle(statusGroup, "AutoSkipCutscene", {
        Text = "Skip Cutscenes",
        Default = true,
        Key = "autoSkipCutscene",
    })
end

-- @fn:initExecutionerTab
function Fn.initExecutionerTab(tab)
    -- @ui:Executioner Progress
    local progressGroup = tab:AddLeftGroupbox("Progress", "clipboard-list")
    Fn.addProgressBox(progressGroup, State.questSpecs.Executioner)
    progressGroup:AddButton({ Text = "Refresh", Func = Fn.refreshQuestData })
    Fn.addToggle(progressGroup, "AutoStopComplete", {
        Text = "Stop When Done",
        Tooltip = "Stop when quest done",
        Default = true,
        Key = "autoStopOnComplete",
    })
    -- @ui:Melee Farm
    local meleeGroup = tab:AddLeftGroupbox("Melee", "sword")
    Fn.addFarmToggle(meleeGroup, "Melee", "FarmBossMelee", "Melee Quest", "Swords only")
    Fn.addSlider(meleeGroup, "MeleeRange", {
        Text = "Aura Range",
        Default = 55,
        Min = 15,
        Max = 120,
        Key = "auraRange",
    })
    -- @ui:Gun Farm
    local gunGroup = tab:AddRightGroupbox("Gun", "crosshair")
    Fn.addFarmToggle(gunGroup, "Gun", "FarmBossGun", "Gun Quest", "Guns only")
    Fn.addSlider(gunGroup, "GunRange", {
        Text = "Gun Range",
        Default = 140,
        Min = 40,
        Max = 300,
        Key = "gunRange",
    })
    Fn.addToggle(gunGroup, "GunHeadshot", { Text = "Headshots Only", Default = true, Key = "headshotOnly" })
    Fn.addToggle(gunGroup, "GunAutoReload", { Text = "Auto Reload", Default = true, Key = "autoReload" })
    Fn.addSlider(gunGroup, "BossHoverHeight", {
        Text = "Hover Height",
        Tooltip = "Height above the boss",
        Default = 20,
        Min = 12,
        Max = 40,
        Key = "bossHoverHeight",
    })
    -- @ui:Loot & Shop
    local shopGroup = tab:AddRightGroupbox("Loot & Shop", "shopping-cart")
    Fn.addFarmToggle(shopGroup, "LootSell", "AutoFlyLootSell", "Loot & Sell", "Fly, loot and sell for coins", function()
        State.goldHoldPos = nil
    end)
    Fn.addToggle(shopGroup, "AutoPrepShotgun", {
        Text = "Auto Buy Gear",
        Tooltip = "Shotgun + ammo",
        Default = true,
        Key = "autoPrepShotgun",
    })
    Fn.addSlider(shopGroup, "GunPrepTargetCoins", {
        Text = "Target Coins",
        Default = 740,
        Min = 500,
        Max = 1500,
        Key = "gunPrepTargetCoins",
    })
    Fn.addSlider(shopGroup, "GunPrepAmmoBoxes", {
        Text = "Ammo Boxes",
        Default = 4,
        Min = 1,
        Max = 12,
        Key = "gunPrepAmmoBoxes",
    })
    shopGroup:AddButton({
        Text = "Buy Now",
        Tooltip = "Shotgun + ammo",
        Func = function()
            task.spawn(Fn.buyShotgunNow)
        end,
    })
end

-- @fn:initSamuraiTab
function Fn.initSamuraiTab(tab)
    -- @ui:Samurai Progress
    local progressGroup = tab:AddLeftGroupbox("Progress", "clipboard-list")
    Fn.addProgressBox(progressGroup, State.questSpecs.Samurai)
    Fn.addClassButtons(progressGroup, "Samurai", "SelectClass")
    -- @ui:Samurai Farm
    local farmGroup = tab:AddRightGroupbox("Farm", "sword")
    Fn.addFarmToggle(farmGroup, "Samurai", "FarmSamurai", "Samurai Farm", "Katana only")
    Fn.addSlider(farmGroup, "SamuraiRange", {
        Text = "Aura Range",
        Default = 65,
        Min = 15,
        Max = 120,
        Key = "samuraiRange",
    })
    Fn.addToggle(farmGroup, "SamuraiFlyHunt", {
        Text = "Fly Hunt",
        Tooltip = "Fly the tunnel for mobs",
        Default = true,
        Key = "samuraiFlyHunt",
    })
    Fn.addToggle(farmGroup, "SamuraiSkipStone", {
        Text = "Skip Stone Lv1",
        Tooltip = "Stone enemies at Lv1",
        Default = true,
        Key = "samuraiSkipStone",
    })
    Fn.addToggle(farmGroup, "SamuraiSkipMoleMan", {
        Text = "Skip Heavy Mobs",
        Tooltip = "MoleMan and heavy mobs",
        Default = true,
        Key = "samuraiSkipMoleMan",
    })
    Fn.addToggle(farmGroup, "DisableCorpseCollision", {
        Text = "No Corpse Collision",
        Default = true,
        Key = "disableCorpseCollision",
    })
end

-- @fn:initBountyHunterTab
function Fn.initBountyHunterTab(tab)
    -- @ui:Bounty Hunter Progress
    local progressGroup = tab:AddLeftGroupbox("Progress", "clipboard-list")
    Fn.addProgressBox(progressGroup, State.questSpecs["Bounty Hunter"])
    Fn.addClassButtons(progressGroup, "Bounty Hunter", "SelectClass")
    -- @ui:Bounty Hunter Farm
    local farmGroup = tab:AddRightGroupbox("Farm", "sword")
    Fn.addFarmToggle(farmGroup, "BountyHunter", "FarmBountyHunter", "Bounty Farm")
    Fn.addSlider(farmGroup, "BountyRange", {
        Text = "Aura Range",
        Default = 65,
        Min = 15,
        Max = 120,
        Key = "bountyRange",
    })
    Fn.addToggle(farmGroup, "BountyFlyHunt", {
        Text = "Fly Hunt",
        Tooltip = "Fly the tunnel for mobs",
        Default = true,
        Key = "bountyFlyHunt",
    })
end

-- @fn:initBlacksmithTab
function Fn.initBlacksmithTab(tab)
    -- @ui:Blacksmith Progress
    local progressGroup = tab:AddLeftGroupbox("Progress", "clipboard-list")
    Fn.addProgressBox(progressGroup, State.questSpecs.Blacksmith)
    Fn.addClassButtons(progressGroup, "Blacksmith", "SelectClass")
    -- @ui:Anvil
    local anvilGroup = tab:AddLeftGroupbox("Anvil", "wrench")
    Fn.addToggle(anvilGroup, "AutoPlaceAnvil", {
        Text = "Auto Place",
        Tooltip = "Place anvil on drill",
        Default = false,
        OnChange = function(isEnabled)
            State.autoPlaceAnvil = isEnabled
            if isEnabled and not FindPlacedAnvil() then
                task.spawn(PlaceAnvilOnDrill)
            end
        end,
    })
    Fn.addToggle(anvilGroup, "AutoUpgradeAnvil", {
        Text = "Auto Upgrade",
        Tooltip = "Cheapest upgrade first",
        Default = false,
        OnChange = function(isEnabled)
            State.autoUpgradeAnvil = isEnabled
            if isEnabled then
                StartAnvilUpgradeLoop()
            else
                CancelTrackedTask("anvilLoop")
            end
        end,
    })
    Fn.addToggle(anvilGroup, "AutoReturnLobbyAnvilMax", {
        Text = "Lobby When Maxed",
        Tooltip = "Lobby when anvil maxed",
        Default = false,
        Key = "autoReturnLobbyOnAnvilMax",
    })
    Fn.addFarmToggle(anvilGroup, "ShredScrap", "AutoShredScrap", "Shred Scrap", "Shred scrap for cogs")
    -- @ui:Blacksmith Farm
    local farmGroup = tab:AddRightGroupbox("Farm", "hammer")
    Fn.addFarmToggle(farmGroup, "Blacksmith", "FarmBlacksmith", "Hammer Farm")
    Fn.addSlider(farmGroup, "BlacksmithRange", {
        Text = "Aura Range",
        Default = 65,
        Min = 15,
        Max = 120,
        Key = "blacksmithRange",
    })
    Fn.addToggle(farmGroup, "BlacksmithFlyHunt", {
        Text = "Fly Hunt",
        Tooltip = "Fly the tunnel for mobs",
        Default = true,
        Key = "blacksmithFlyHunt",
    })
    Fn.addToggle(farmGroup, "BlacksmithSkipMoleMan", {
        Text = "Skip Heavy Mobs",
        Tooltip = "MoleMan and heavy mobs",
        Default = true,
        Key = "blacksmithSkipMoleMan",
    })
end

-- @fn:initPirateTab
function Fn.initPirateTab(tab)
    -- @ui:Pirate Progress
    local progressGroup = tab:AddLeftGroupbox("Progress", "clipboard-list")
    Fn.addProgressBox(progressGroup, State.questSpecs.Pirate)
    Fn.addClassButtons(progressGroup, "Pirate", "EquipClass")
    -- @ui:Gold Sell Farm
    local goldGroup = tab:AddLeftGroupbox("Gold", "coins")
    Fn.addFarmToggle(goldGroup, "PirateGold", "FarmPirateGold", "Gold Farm", "Collect and sell gold items", function()
        State.goldLapCount = 0
        State.goldHoldPos = nil
    end)
    Fn.addSlider(goldGroup, "GoldSearchLaps", {
        Text = "Search Laps",
        Tooltip = "0 = unlimited",
        Default = 2,
        Min = 0,
        Max = 10,
        OnChange = function(lapCount)
            State.goldSearchLaps = math.floor(tonumber(lapCount) or 0)
        end,
    })
    Fn.addToggle(goldGroup, "GoldAutoReturnLobby", {
        Text = "Sell & Lobby",
        Tooltip = "Lobby after the laps",
        Default = false,
        Key = "goldAutoReturnLobby",
    })
    -- @ui:Flintlock Farm
    local flintlockGroup = tab:AddRightGroupbox("Flintlock", "crosshair")
    Fn.addFarmToggle(flintlockGroup, "PirateFlintlock", "FarmPirateFlintlock", "Flintlock Farm", "Flintlock only")
    Fn.addSlider(flintlockGroup, "PirateRange", {
        Text = "Aura Range",
        Default = 85,
        Min = 20,
        Max = 150,
        Key = "pirateRange",
    })
    Fn.addSlider(flintlockGroup, "PirateShootInterval", {
        Text = "Fire Interval",
        Suffix = "s",
        Default = 0.12,
        Min = 0.05,
        Max = 0.5,
        Rounding = 2,
        Key = "pirateShootInterval",
    })
    Fn.addToggle(flintlockGroup, "PirateFlyHunt", {
        Text = "Fly Hunt",
        Tooltip = "Fly the tunnel for mobs",
        Default = true,
        Key = "pirateFlyHunt",
    })
    Fn.addToggle(flintlockGroup, "HuntDungeonJails", {
        Text = "Hunt Corridors",
        Tooltip = "Dungeon corridor mobs",
        Default = false,
        Key = "huntDungeonJails",
        OnChange = function(isEnabled)
            if not isEnabled then
                State.activeJailDetour = nil
            end
        end,
    })
    Fn.addToggle(flintlockGroup, "PirateSkipMoleMan", {
        Text = "Skip Heavy Mobs",
        Tooltip = "MoleMan and heavy mobs",
        Default = true,
        Key = "pirateSkipMoleMan",
    })
    Fn.addToggle(flintlockGroup, "AutoBuyPistolAmmo", {
        Text = "Auto Buy Ammo",
        Tooltip = "Buy ammo when low",
        Default = false,
        Key = "autoBuyPistolAmmo",
        OnChange = function(isEnabled)
            if not isEnabled then
                State.seekingAmmo = false
            end
        end,
    })
    flintlockGroup:AddButton({
        Text = "Buy Ammo",
        Func = function()
            task.spawn(BuyPistolAmmo, true)
        end,
    })
    -- @ui:Cutlass Farm
    local cutlassGroup = tab:AddRightGroupbox("Cutlass", "sword")
    Fn.addFarmToggle(cutlassGroup, "PirateCutlass", "FarmPirateCutlass", "Cutlass Farm", nil, function()
        State.mobLapCount = 0
    end)
    Fn.addSlider(cutlassGroup, "PirateCutlassRange", {
        Text = "Aura Range",
        Default = 65,
        Min = 15,
        Max = 120,
        Key = "pirateCutlassRange",
    })
    Fn.addSlider(cutlassGroup, "PirateCutlassInterval", {
        Text = "Swing Interval",
        Suffix = "s",
        Default = 0.1,
        Min = 0.05,
        Max = 0.5,
        Rounding = 2,
        Key = "pirateCutlassInterval",
    })
    Fn.addToggle(cutlassGroup, "PirateCutlassFlyHunt", {
        Text = "Fly Hunt",
        Tooltip = "Fly the tunnel for mobs",
        Default = true,
        Key = "pirateCutlassFlyHunt",
    })
    Fn.addToggle(cutlassGroup, "PirateCutlassSkipMoleMan", {
        Text = "Skip Heavy Mobs",
        Tooltip = "MoleMan and heavy mobs",
        Default = true,
        Key = "pirateCutlassSkipMoleMan",
    })
    Fn.addSlider(cutlassGroup, "MobSearchLaps", {
        Text = "Search Laps",
        Tooltip = "0 = unlimited",
        Default = 2,
        Min = 0,
        Max = 10,
        OnChange = function(lapCount)
            State.mobSearchLaps = math.floor(tonumber(lapCount) or 0)
        end,
    })
    Fn.addToggle(cutlassGroup, "MobAutoReturnLobby", {
        Text = "Lobby When Empty",
        Tooltip = "Lobby when no mobs",
        Default = false,
        Key = "mobAutoReturnLobby",
    })
end

-- @fn:initProspectorTab
function Fn.initProspectorTab(tab)
    -- @ui:Prospector Progress
    local progressGroup = tab:AddLeftGroupbox("Progress", "clipboard-list")
    Fn.addProgressBox(progressGroup, State.questSpecs.Prospector)
    Fn.addClassButtons(progressGroup, "Prospector", "EquipClass")
    -- @ui:Ores
    local oresGroup = tab:AddRightGroupbox("Ores", "box")
    Fn.addFarmToggle(oresGroup, "Prospector", "FarmProspector", "Ore Farm", "Mine ores and gems", function()
        State.prospectorLapCount = 0
        State.goldHoldPos = nil
    end)
    oresGroup:AddDropdown("ProspectorOreTypes", {
        Text = "Ore Types",
        Values = ORE_TYPE_NAMES,
        Default = {
            Coal = true,
            Copper = true,
            Gold = true,
            Diamond = true,
            Ruby = true,
            Emerald = true,
            HeartGem = true,
        },
        Multi = true,
        ValueImages = {
            Coal = "flame",
            Copper = "circle",
            Gold = "coins",
            Diamond = "gem",
            Ruby = "gem",
            Emerald = "gem",
            HeartGem = "heart",
        },
        Callback = function(selectedOres)
            if type(selectedOres) ~= "table" then
                return
            end
            local oreTypeSet = {}
            for optionKey, optionValue in pairs(selectedOres) do
                if type(optionKey) == "string" and optionValue == true then
                    oreTypeSet[optionKey] = true
                elseif type(optionValue) == "string" then
                    oreTypeSet[optionValue] = true
                end
            end
            State.prospectorOreTypes = oreTypeSet
        end,
    })
    Fn.addSlider(oresGroup, "ProspectorLaps", {
        Text = "Laps",
        Tooltip = "0 = unlimited",
        Default = 2,
        Min = 0,
        Max = 10,
        OnChange = function(lapCount)
            State.prospectorLaps = math.floor(tonumber(lapCount) or 0)
        end,
    })
    Fn.addToggle(oresGroup, "ProspectorAutoReturnLobby", {
        Text = "Lobby After Laps",
        Default = false,
        Key = "prospectorAutoReturnLobby",
    })
    Fn.addToggle(oresGroup, "ProspectorJoinMines", {
        Text = "Join Mines",
        Tooltip = "Mine inside the mines",
        Default = true,
        Key = "prospectorJoinMines",
    })
    Fn.addToggle(oresGroup, "ProspectorSkipDeathWorm", {
        Text = "Skip DeathWorm",
        Tooltip = "Ores guarded by worms",
        Default = true,
        Key = "prospectorSkipDeathWorm",
    })
    Fn.addToggle(oresGroup, "ProspectorSmartQuest", {
        Text = "Smart Filter",
        Tooltip = "Follow the quest target",
        Default = true,
        Key = "prospectorAutoQuestFilter",
    })
    Fn.addToggle(oresGroup, "ProspectorFlyHunt", {
        Text = "Fly Hunt",
        Tooltip = "Fly the tunnel for ores",
        Default = true,
        Key = "prospectorFlyHunt",
    })
    Fn.addSlider(oresGroup, "ProspectorUnderDepth", {
        Text = "Dig Depth",
        Default = 9,
        Min = 4,
        Max = 15,
        OnChange = function(depth)
            State.prospectorUnderDepth = tonumber(depth) or 9
        end,
    })
end

-- @fn:initDungeonTab
function Fn.initDungeonTab(tab)
    -- @ui:Dungeon Automation
    local dungeonGroup = tab:AddLeftGroupbox("Dungeon", "door-open")
    Fn.addToggle(dungeonGroup, "AutoDungeonLoop", {
        Text = "Auto Dungeon",
        Tooltip = "Enter, fight, exit",
        Default = false,
        Key = "autoDungeonLoop",
        OnChange = function(isEnabled)
            LogEvent("DUNGEON", "Auto Dungeon Loop " .. (isEnabled and "enabled" or "disabled"))
        end,
    })
    local gateRow = dungeonGroup:AddButton({
        Text = "Enter Gate",
        Tooltip = "Warp to nearest gate",
        Func = Fn.enterNearestGate,
    })
    gateRow:AddButton({
        Text = "Reset Cleared",
        Tooltip = "Forget cleared gates",
        Func = function()
            table.clear(State.completedDungeons)
            State.currentDungeonGate = nil
            Library:Notify("Cleared list reset", 2)
        end,
    })
    -- @ui:Combat & Positioning
    local combatGroup = tab:AddRightGroupbox("Combat", "shield")
    Fn.addToggle(combatGroup, "SkipStoneBoss", {
        Text = "Skip Stone Boss",
        Tooltip = "Mark and leave",
        Default = true,
        Key = "skipStoneBoss",
    })
    Fn.addToggle(combatGroup, "SkipHighHpMobs", { Text = "Skip High-HP", Default = true, Key = "skipHighHpMobs" })
    Fn.addSlider(combatGroup, "MaxMobHp", {
        Text = "Max Mob HP",
        Default = 600,
        Min = 200,
        Max = 5000,
        Key = "maxMobHp",
    })
    Fn.addToggle(combatGroup, "UndergroundAttack", {
        Text = "Underground",
        Tooltip = "Dodge from below",
        Default = true,
        Key = "underAttack",
        OnChange = function(isEnabled)
            if not isEnabled then
                State.underTargetPos = nil
                SetCharacterNoClip(false)
                SetPlatformStand(false)
            end
        end,
    })
    Fn.addSlider(combatGroup, "UndergroundDepth", {
        Text = "Depth",
        Default = 14,
        Min = 4,
        Max = 24,
        Key = "underDepth",
    })
    Fn.addToggle(combatGroup, "BossPriority", { Text = "Boss Priority", Default = true, Key = "bossPriority" })
    Fn.addToggle(combatGroup, "SafeHover", { Text = "Hover Above", Default = false, Key = "safeHover" })
end

-- @fn:initSettingsTab
function Fn.initSettingsTab(tab)
    -- @ui:Menu
    Fn.addMenuControls(tab:AddLeftGroupbox("Menu", "settings"))
    -- @ui:Debug
    local debugGroup = tab:AddRightGroupbox("Debug", "terminal")
    debugGroup:AddButton({
        Text = "Inspect Nearby",
        Tooltip = "Copy NPCs and portals",
        Func = Fn.inspectNearby,
    })
    Fn.addToggle(debugGroup, "LiveDebugLog", {
        Text = "Debug Log",
        Tooltip = "Log to file and memory",
        Default = true,
        Key = "debugLog",
        OnChange = function(isEnabled)
            LogEvent("SYS", "Debug log " .. (isEnabled and "enabled" or "disabled"))
        end,
    })
    local logRow = debugGroup:AddButton({ Text = "Copy Log", Func = Fn.copyDebugLog })
    logRow:AddButton({
        Text = "Clear Log",
        Func = function()
            ClearDebugLog()
            Library:Notify("Log cleared", 2)
        end,
    })
end

-- @section:Addons
-- @fn:initAddons
function Fn.initAddons()
    local config = State.infoConfig
    SaveManager:IgnoreThemeSettings()
    SaveManager:SetIgnoreIndexes({ "MenuKeybind" })
    ThemeManager:SetFolder(config.themeFolder)
    SaveManager:SetFolder(config.saveFolder)
    ThemeManager:SetDefaultTheme({
        FontColor = "ffffff",
        MainColor = "242424",
        AccentColor = "3db488",
        BackgroundColor = "1c1c1c",
        OutlineColor = "373737",
        FontFace = "Code",
    })
    ThemeManager:ApplyToTab(State.settingsTab)
    SaveManager:BuildConfigSection(State.settingsTab)
    ThemeManager:LoadDefault()
    local _, hasDefaultTheme = ThemeManager:GetDefaultTheme()
    if not hasDefaultTheme then
        if Library.Options.ThemeManager_ThemeList then
            Library.Options.ThemeManager_ThemeList:SetValue("Mint")
        end
        if Library.Options.FontFace then
            Library.Options.FontFace:SetValue("Code")
        end
        Library:SetFont(Enum.Font.Code)
    end
    Fn.applyFeatureToggleColors()
    Fn.applyDropdownIconSpacing()
    SaveManager:LoadAutoloadConfig()
end

-- @section:Lifecycle
-- @fn:startBackgroundTasks
function Fn.startBackgroundTasks()
    State.connections.cutsceneSkipper = task.spawn(function()
        while IsSessionActive() do
            pcall(Fn.skipCutscene)
            task.wait(0.25)
        end
    end)
    State.connections.uiRefresh = task.spawn(function()
        while IsSessionActive() do
            pcall(Fn.refreshProgress)
            task.wait(1)
        end
    end)
    task.spawn(function()
        LoadGameServices()
        local classService = KnitServices.ClassService
        if classService and classService.UpdateClasses and IsSessionActive() then
            State.connections.updateClasses = classService.UpdateClasses:Connect(function()
                RefreshClassData()
                Fn.logQuestProgress()
                Fn.refreshProgress()
            end)
        end
        Fn.refreshQuestData()
    end)
end

-- @fn:unloadHub
function Fn.unloadHub()
    Fn.setIdentity()
    -- Stop the active farm first so the character is released (noclip, anchored, platform stand) before the loops die.
    if State.activeMode ~= "None" then
        pcall(StopActiveMode, "Unloaded")
    end
    State.unloaded = true
    State.infoRunning = false
    for taskKey in pairs(State.connections) do
        CancelTrackedTask(taskKey)
    end
    for _, connection in ipairs(State.hubConnections) do
        pcall(connection.Disconnect, connection)
    end
    table.clear(State.hubConnections)
    Fn.destroyObsidianUIs()
    pcall(function()
        if Library and Library.Unload then
            Library:Unload()
        end
    end)
    _G.UnloadHub = nil
end

-- @fn:initHub
function Fn.initHub()
    Fn.setIdentity()
    Fn.destroyObsidianUIs()
    Library, ThemeManager, SaveManager = LoadObsidianLibraries()
    if game:GetService("UserInputService").TouchEnabled then
        Library.IsMobile = true
    end
    local window = Library:CreateWindow({
        Title = State.infoConfig.hubName,
        Footer = "For suggestions, bug reports, or feedback, please join our Discord.",
        Icon = Fn.loadWindowIcon(),
        IconSize = UDim2.fromOffset(26, 26),
        Center = true,
        AutoShow = true,
        Resizable = true,
        ShowCustomCursor = true,
    })
    _G.UnloadHub = Fn.unloadHub

    State.executorSupported = Fn.isExecutorSupported()
    if not State.executorSupported then
        -- @ui:Unsupported
        State.unsupportedTab = window:AddTab("Unsupported", "alert-triangle")
    end
    -- @ui:Info
    State.infoTab = window:AddTab("Info", "info")
    Fn.initInfoTab()
    if not State.executorSupported then
        Fn.initUnsupportedTab()
        Library:Notify("Unsupported executor: " .. Fn.getExecutorName(), 6)
        return
    end

    -- @ui:Lobby
    Fn.initLobbyTab(window:AddTab("Lobby", "users"))
    -- @ui:Executioner
    Fn.initExecutionerTab(window:AddTab("Executioner", "skull"))
    -- @ui:Samurai
    Fn.initSamuraiTab(window:AddTab("Samurai", "swords"))
    -- @ui:Bounty Hunter
    Fn.initBountyHunterTab(window:AddTab("Bounty Hunter", "target"))
    -- @ui:Blacksmith
    Fn.initBlacksmithTab(window:AddTab("Blacksmith", "hammer"))
    -- @ui:Pirate
    Fn.initPirateTab(window:AddTab("Pirate", "crosshair"))
    -- @ui:Prospector
    Fn.initProspectorTab(window:AddTab("Prospector", "gem"))
    -- @ui:Dungeon & Combat
    Fn.initDungeonTab(window:AddTab("Dungeon", "door-open"))
    -- @ui:Settings
    State.settingsTab = window:AddTab("Settings", "settings")
    Fn.initSettingsTab(State.settingsTab)

    Fn.initAddons()
    Fn.startBackgroundTasks()
    Fn.refreshProgress()
    Library:Notify(State.infoConfig.scriptName .. " " .. State.infoConfig.version .. " loaded", 4)
end

Fn.initHub()
