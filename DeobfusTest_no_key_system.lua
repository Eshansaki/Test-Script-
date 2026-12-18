-- Decompiled/normalized from LuaObfuscator Alpha 0.10.9 output.
-- Numeric constant expressions simplified; identifiers renamed generically.
-- Flattened control flow is retained; review before execution.

--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]
--
if not game:IsLoaded () then
    game.Loaded:Wait ();
end
task.wait (0.5 + 0);
if not game:IsLoaded () then
    game.Loaded:Wait ();
end
task.wait (0.4);
local _GENV = ((typeof (getgenv) == "function") and getgenv ()) or _G;
if (type (_GENV.SUSHI_NORMAL_UNLOAD) == "function") then
    pcall (_GENV.SUSHI_NORMAL_UNLOAD);
end
if (type (_GENV.KLZE_DTEC_UNLOAD) == "function") then
    pcall (_GENV.KLZE_DTEC_UNLOAD);
end
local obf_0 = {};
_GENV.__SUSHI_NORMAL_SESSION = obf_0;
local obf_1 = game:GetService ("Players");
local obf_2 = game:GetService ("ReplicatedStorage");
local obf_3 = game:GetService ("RunService");
local obf_4 = game:GetService ("Workspace");
local obf_5 = game:GetService ("CollectionService");
local obf_6 = game:GetService ("Lighting");
local obf_7 = game:GetService ("VirtualUser");
local obf_8 = game:GetService ("UserInputService");
local obf_9 = obf_1.LocalPlayer;
local obf_10 = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/";
local obf_11 = "https://discord.gg/gV73FN5aRB";
local obf_12 = 74507545904779;
local obf_13 = { unloaded = false, activeMode = "None", flyHeight = 70, flySpeed = 1400, instantTeleport = true, lootRange = 1200, enterDungeons = false, enterMines = false, skipTruckLoot = true, minCoinValue = 0, blacklistCats = {}, dumpMode = "Auto Sell (TradingPost)", dumpThreshold = 12, startPosSaved = nil, autoFuel = false, fuelThreshold = 85, fuelRange = 1200, fuelBusy = false, lastFuelTick = 0, oreTypes = { Coal = true, Copper = true, Gold = true, Diamond = true, Ruby = true, Emerald = true, HeartGem = true}, oreJoinMines = true, oreSkipDeathWorm = true, oreCollectDrops = true, oreAvoidMobs = true, oreUnderDepth = 12, killAura = false, auraRange = 55, auraInterval = 0.35 0, syncServerSwing = true, auraUnderground = false, auraUnderDepth = 9, _auraUnderActive = false, _auraTarget = nil, _auraReturnPos = nil, autoShoot = false, shootRange = 150, shootInterval = 0.1, headshotOnly = true, bulletWarp = true, autoReload = true, fastReload = true, ignoreIronMobs = true, wallCheck = true, zeroSpread = true, _isReloading = false, _shootBusy = false, _lastShootTick = 0, selectedShopLabel = nil, shopList = {}, walkSpeedEnabled = false, walkSpeed = 40, antiStun = true, freeFly = false, freeFlySpeed = 80, noclip = false, fullbright = true, autoSkipCutscenes = true, antiAfk = true, _wsHum = nil, espItems = false, espOres = false, espNpcs = false, holdPos = nil, holdLookAt = nil, routePos = nil, routePaused = false, inDungeon = false, sellWid = 0, sellCooldownUntil = 0, smeltCooldownUntil = 0, shredderPos = nil, sellPos = nil, sellSource = nil, furnacePos = nil, furnaceModel = nil, lastStatus = "Idle", ignoredItems = setmetatable ({}, { __mode = "k"}), visitedDungeons = setmetatable ({}, { __mode = "k"}), visitedMines = setmetatable ({}, { __mode = "k"}), skippedOres = setmetatable ({}, { __mode = "k"}), espObjects = {}, connections = {}};
local obf_14 = nil;
local obf_15 = {};
local obf_16, obf_17, obf_18 = nil, nil, nil;
local function
    obf_19 () return not obf_13.unloaded and (_GENV.__SUSHI_NORMAL_SESSION == obf_0);
end
local function
    obf_20 (obf_146) local obf_147 = obf_13.connections [obf_146];
    if obf_147 then
        local obf_854 = 0;
        while true do
            if (0 == obf_854) then
                if (typeof (obf_147) == "thread") then
                    pcall (task.cancel, obf_147);
                else pcall (function
                    () obf_147:Disconnect ();
                end
                );
            end
            obf_13.connections [obf_146] = nil;
            break;
        end
    end
end
end
local function
    obf_21 (obf_148, obf_149) local obf_150 = 0;
    local obf_151;
    local obf_152;
    local obf_153;
    local obf_154;
    local obf_155;
    local obf_156;
    while true do
        if (obf_150 == (1 + 0)) then
            obf_155 = task.spawn (function
                () local obf_1053, obf_1054, obf_1055, obf_1056 = pcall (obf_148);
                if obf_1053 then
                    obf_152, obf_153, obf_154 = obf_1054, obf_1055, obf_1056;
                end
                obf_151 = true;
            end
            );
            obf_156 = os.clock () + (obf_149 or (3 + 0));
            obf_150 = 2;
        end
        if (obf_150 == 0) then
            obf_151 = false;
            obf_152, obf_153, obf_154 = nil, nil, nil;
            obf_150 = 1;
        end
        if (obf_150 == (1500 - (1410 + 87))) then
            return true, obf_152, obf_153, obf_154;
        end
        if (obf_150 == (2 - 0)) then
            while not obf_151 and (os.clock () < obf_156) and obf_19 () do
                task.wait (1156.03 - (1074 + 82));
            end
            if not obf_151 then
                local obf_1135 = 0;
                while true do
                    if (obf_1135 == 0) then
                        pcall (task.cancel, obf_155);
                        return false, nil, nil, nil;
                    end
                end
            end
            obf_150 = 3;
        end
    end
end
local function
    obf_22 () local obf_157 = obf_2:WaitForChild ("Packages", 38 - 23);
    if not obf_157 then
        return false;
    end
    local obf_158 = obf_157:WaitForChild ("Knit", 1470 - (990 + 465));
    if not obf_158 then
        return false;
    end
    local obf_159, obf_160 = pcall (require, obf_158);
    if (not obf_159 or not obf_160) then
        return false;
    end
    obf_14 = obf_160;
    pcall (function
        () obf_14.OnStart ():await ();
    end
    );
    for obf_689, obf_690 in ipairs ({ "ToolService", "InteractionService", "TeleportManagerService", "CarryInventoryService", "ShopService", "DragService", "CutSceneService", "DrillService", "PlayerService", "OreService", "StationService", "CraftingService", "AnvilService", "ClassService"}) do
        pcall (function
            () obf_15 [obf_690] = obf_14.GetService (obf_690);
        end
        );
    end
    return obf_15.ToolService ~= nil;
end
local function
    obf_23 () return obf_9 and obf_9.Character;
end
local function
    obf_24 () local obf_161 = obf_23 ();
    return obf_161 and (obf_161:FindFirstChild ("HumanoidRootPart") or obf_161.PrimaryPart);
end
local function
    obf_25 () local obf_162 = obf_23 ();
    return obf_162 and obf_162:FindFirstChildOfClass ("Humanoid");
end
local function
    obf_26 (obf_163) local obf_164 = 0;
    local obf_165;
    while true do
        if (obf_164 == (0 + 0)) then
            obf_165 = obf_23 ();
            if not obf_165 then
                return;
            end
            obf_164 = 1;
        end
        if (obf_164 == (1 + 0)) then
            obf_13._origCollide = obf_13._origCollide or setmetatable ({}, { __mode = "k"});
            if obf_163 then
                for obf_1251, obf_1252 in ipairs (obf_165:GetDescendants ()) do
                    if obf_1252:IsA ("BasePart") then
                        local obf_1371 = 0;
                        while true do
                            if (obf_1371 == (0 - 0)) then
                                if (obf_13._origCollide [obf_1252] == nil) then
                                    obf_13._origCollide [obf_1252] = obf_1252.CanCollide;
                                end
                                if obf_1252.CanCollide then
                                    obf_1252.CanCollide = false;
                                end
                                break;
                            end
                        end
                    end
                end
            else local obf_1136 = 0;
            while true do
                if (obf_1136 == 0) then
                    for obf_1441, obf_1442 in ipairs (obf_165:GetDescendants ()) do
                        if obf_1442:IsA ("BasePart") then
                            local obf_1504 = obf_13._origCollide [obf_1442];
                            if (obf_1504 ~= nil) then
                                obf_1442.CanCollide = obf_1504;
                            elseif ((obf_1442.Name == "HumanoidRootPart") or (obf_1442.Name == "Torso") or (obf_1442.Name == "UpperTorso") or (obf_1442.Name == "LowerTorso") or (obf_1442.Name == "Head")) then
                                obf_1442.CanCollide = true;
                            end
                        end
                    end
                    table.clear (obf_13._origCollide);
                    break;
                end
            end
        end
        break;
    end
end
end
local function
    obf_27 (obf_166) local obf_167 = 0;
    local obf_168;
    while true do
        if (obf_167 == (0 - 0)) then
            obf_168 = obf_25 ();
            if obf_168 then
                obf_168.PlatformStand = obf_166;
            end
            break;
        end
    end
end
local function
    obf_28 (obf_169) if ((typeof (obf_169) == "Vector3") and obf_9 and (typeof (obf_9.RequestStreamAroundAsync) == "function")) then
        task.spawn (function
            () pcall (function
                () obf_9:RequestStreamAroundAsync (obf_169);
            end
            );
        end
        );
    end
end
local function
    obf_29 (obf_170) if (not obf_170 or not obf_170.Parent) then
        return nil;
    end
    if obf_170:IsA ("BasePart") then
        return obf_170.Position;
    end
    if obf_170:IsA ("Attachment") then
        return obf_170.WorldPosition;
    end
    if obf_170:IsA ("Model") then
        local obf_856 = 0;
        local obf_857;
        local obf_858;
        local obf_859;
        while true do
            if (obf_856 == (815 - (98 + 717))) then
                obf_857, obf_858 = pcall (function
                    () return obf_170:GetPivot ();
                end
                );
                if (obf_857 and (typeof (obf_858) == "CFrame")) then
                    return obf_858.Position;
                end
                obf_856 = 1;
            end
            if (obf_856 == (1 - 0)) then
                obf_859 = obf_170.PrimaryPart or obf_170:FindFirstChildWhichIsA ("BasePart", true);
                return (obf_859 and obf_859.Position) or nil;
            end
        end
    end
    local obf_171 = obf_170:FindFirstChildWhichIsA ("BasePart", true);
    return (obf_171 and obf_171.Position) or nil;
end
local function
    obf_30 () local obf_172 = obf_4:GetAttribute ("Start_Position");
    local obf_173 = obf_4:GetAttribute ("End_Position");
    if ((typeof (obf_172) == "Vector3") and (typeof (obf_173) == "Vector3")) then
        local obf_860 = 0;
        local obf_861;
        while true do
            if (obf_860 == (0 - 0)) then
                obf_861 = Vector3.new (obf_173.X - obf_172.X, 0, obf_173.Z - obf_172.Z);
                if (obf_861.Magnitude > (31 - 21)) then
                    return obf_172, obf_173, obf_861.Unit, obf_861.Magnitude;
                end
                break;
            end
        end
    end
    return Vector3.new (-740, 14, - (127 + 644)), Vector3.new (33172, 14, - (2144 - 1373)), Vector3.new (1, 0, 0), 33912;
end
local function
    obf_31 (obf_174, obf_175, obf_176) local obf_177 = 0;
    local obf_178;
    local obf_179;
    local obf_180;
    local obf_181;
    local obf_182;
    local obf_183;
    local obf_184;
    local obf_185;
    local obf_186;
    local obf_187;
    local obf_188;
    while true do
        if (obf_177 == (3 + 0)) then
            obf_185 = obf_176 or math.clamp ((obf_179 / obf_182) + 1.5 0, 2.5 -1, 5 + 5);
            obf_186 = obf_3.RenderStepped:Connect (function
                (obf_1057) if (not obf_19 () or (obf_13.activeMode == "None")) then
                    local obf_1253 = 0;
                    while true do
                        if (obf_1253 == (0 - 0)) then
                            obf_183 = true;
                            return;
                        end
                    end
                end
                obf_1057 = math.min (math.max (obf_1057 or 0, 0 + 0), 0.05 - 0);
                local obf_1058 = obf_24 ();
                if not obf_1058 then
                    obf_183 = true;
                    return;
                end
                local obf_1059 = obf_174 - obf_181;
                local obf_1060 = obf_1059.Magnitude;
                local obf_1061 = obf_182 * obf_1057;
                if (obf_1060 <= math.max (obf_1061, 13 + 1)) then
                    obf_181 = obf_174;
                    obf_183 = true;
                else obf_181 = obf_181 + ((obf_1059 / obf_1060) * obf_1061);
            end
            obf_26 (true);
            obf_27 (true);
            obf_1058.Anchored = false;
            obf_1058.AssemblyLinearVelocity = Vector3.zero;
            obf_1058.AssemblyAngularVelocity = Vector3.zero;
            obf_1058.CFrame = CFrame.new (obf_181);
        end
        );
        obf_187 = 0;
        obf_177 = 4;
    end
    if (obf_177 == (326 - (192 + 134))) then
        obf_178 = obf_24 ();
        if (not obf_178 or (typeof (obf_174) ~= "Vector3")) then
            return false;
        end
        obf_179 = (obf_178.Position - obf_174).Magnitude;
        obf_177 = 1;
    end
    if (6 == obf_177) then
        return true;
    end
    if (obf_177 == (1 + 0)) then
        if (obf_13.instantTeleport or (obf_179 <= (12 + 0))) then
            local obf_1138 = 0;
            while true do
                if (obf_1138 == (555 - (83 + 468))) then
                    return true;
                end
                if (obf_1138 == (1806 - (1202 + 604))) then
                    obf_13.holdPos = obf_174;
                    obf_26 (true);
                    obf_1138 = 1;
                end
                if (obf_1138 == (1 - 0)) then
                    obf_27 (true);
                    obf_178.Anchored = false;
                    obf_1138 = 2;
                end
                if (3 == obf_1138) then
                    obf_178.CFrame = CFrame.new (obf_174);
                    if (obf_179 > (221 - 141)) then
                        obf_28 (obf_174);
                        task.wait (325.15 - (45 + 280));
                    end
                    obf_1138 = 4;
                end
                if (obf_1138 == 2) then
                    obf_178.AssemblyLinearVelocity = Vector3.zero;
                    obf_178.AssemblyAngularVelocity = Vector3.zero;
                    obf_1138 = 3;
                end
            end
        end
        obf_180 = obf_13.holdPos;
        obf_181 = obf_178.Position;
        obf_177 = 2;
    end
    if (obf_177 == (2 + 0)) then
        obf_182 = math.max (tonumber (obf_175) or obf_13.flySpeed or 1400, 36 + 164);
        obf_183 = false;
        obf_184 = os.clock ();
        obf_177 = 3;
    end
    if (5 == obf_177) then
        obf_188 = obf_24 ();
        if obf_188 then
            local obf_1139 = 0;
            while true do
                if (0 == obf_1139) then
                    obf_188.Anchored = false;
                    obf_188.AssemblyLinearVelocity = Vector3.zero;
                    obf_1139 = 1;
                end
                if (obf_1139 == (2 - 1)) then
                    obf_188.AssemblyAngularVelocity = Vector3.zero;
                    obf_188.CFrame = CFrame.new (obf_174);
                    break;
                end
            end
        end
        if (obf_180 == nil) then
        end
        obf_177 = 6;
    end
    if (4 == obf_177) then
        while not obf_183 and obf_19 () and (obf_13.activeMode ~= "None") and ((os.clock () - obf_184) < obf_185) do
            if ((os.clock () - obf_187) > (0.25 - 0)) then
                local obf_1254 = 0;
                while true do
                    if (obf_1254 == (0 - 0)) then
                        obf_187 = os.clock ();
                        obf_28 (obf_181);
                        break;
                    end
                end
            end
            task.wait (0.03 + 0);
        end
        if obf_186 then
            obf_186:Disconnect ();
        end
        obf_13.holdPos = obf_174;
        obf_177 = 5;
    end
end
end
local function
    obf_32 () local obf_189 = 0;
    local obf_190;
    local obf_191;
    while true do
        if (obf_189 == (2 - 1)) then
            if ((typeof (obf_190) == "number") and (typeof (obf_191) == "number") and (obf_191 > 0)) then
                return obf_190, obf_191;
            end
            if (obf_15.CarryInventoryService and obf_15.CarryInventoryService.GetInventory) then
                local obf_1140 = 0;
                local obf_1141;
                local obf_1142;
                local obf_1143;
                local obf_1144;
                while true do
                    if (obf_1140 == (95 - (51 + 44))) then
                        obf_1141, obf_1142, obf_1143 = obf_21 (function
                            () return obf_15.CarryInventoryService:GetInventory ():await ();
                        end
                        , 1.5 + 1);
                        obf_1144 = ((typeof (obf_1142) == "table") and obf_1142) or ((obf_1142 == true) and (typeof (obf_1143) == "table") and obf_1143) or nil;
                        obf_1140 = 1;
                    end
                    if (obf_1140 == (1318 - (1114 + 203))) then
                        if obf_1144 then
                            return tonumber (obf_1144.Usage) or 0, tonumber (obf_1144.Capacity) or 15;
                        end
                        break;
                    end
                end
            end
            obf_189 = 2;
        end
        if (obf_189 == (665 - (174 + 489))) then
            return 0, 15;
        end
        if (obf_189 == (1905 - (830 + 1075))) then
            obf_190 = obf_9 and obf_9:GetAttribute ("CarryUsage");
            obf_191 = obf_9 and obf_9:GetAttribute ("CarryCapacity");
            obf_189 = 1;
        end
    end
end
local function
    obf_33 () local obf_192, obf_193 = obf_32 ();
    return (obf_193 > (0 - 0)) and (obf_192 >= obf_193);
end
local function
    obf_34 () local obf_194 = 0;
    local obf_195;
    local obf_196;
    local obf_197;
    while true do
        if (obf_194 == (0 + 0)) then
            if (obf_13.dumpMode == "None") then
                return false;
            end
            if ((obf_13.dumpMode == "Auto Sell (TradingPost)") and (tick () < (obf_13.sellCooldownUntil or (1162 - (171 + 991))))) then
                return false;
            end
            obf_194 = 1;
        end
        if (obf_194 == (4 - 3)) then
            if ((obf_13.dumpMode == "Smelt at Furnace Only") and (tick () < (obf_13.smeltCooldownUntil or (0 - 0)))) then
                return false;
            end
            if ((obf_13.dumpMode == "Smelt at Furnace & Sell") and (tick () < (obf_13.sellCooldownUntil or (0 + 0))) and (tick () < (obf_13.smeltCooldownUntil or (0 + 0)))) then
                return false;
            end
            obf_194 = 2;
        end
        if (3 == obf_194) then
            obf_197 = math.min (math.max (math.floor (tonumber (obf_13.dumpThreshold) or 12), 1 + 0), obf_196);
            return (obf_195 >= obf_197) or (obf_195 >= obf_196);
        end
        if (obf_194 == (6 - 4)) then
            obf_195, obf_196 = obf_32 ();
            if (obf_195 <= (0 - 0)) then
                return false;
            end
            obf_194 = 3;
        end
    end
end
local function
    obf_35 (obf_198, obf_199) if (typeof (obf_198) ~= "Vector3") then
        return false;
    end
    local obf_200 = obf_4:FindFirstChild ("Npc");
    if not obf_200 then
        return false;
    end
    local obf_201 = obf_199 or 35;
    for obf_691, obf_692 in ipairs (obf_200:GetChildren ()) do
        local obf_693 = 0;
        local obf_694;
        while true do
            if (obf_693 == (158 - (91 + 67))) then
                obf_694 = obf_692:FindFirstChildOfClass ("Humanoid");
                if (obf_694 and (obf_694.Health > (0 - 0))) then
                    local obf_1255 = obf_29 (obf_692);
                    if (obf_1255 and ((obf_1255 - obf_198).Magnitude <= obf_201)) then
                        return true;
                    end
                end
                break;
            end
        end
    end
    return false;
end
local function
    obf_36 (obf_202) local obf_203 = 0;
    local obf_204;
    local obf_205;
    local obf_206;
    local obf_207;
    local obf_208;
    local obf_209;
    while true do
        if (0 == obf_203) then
            if (not obf_202 or not obf_202.Parent) then
                return false;
            end
            obf_204 = obf_4:FindFirstChild ("Items");
            if (obf_204 and not obf_202:IsDescendantOf (obf_204)) then
                return false;
            end
            obf_205 = obf_29 (obf_202);
            obf_203 = 1;
        end
        if (obf_203 == (2 + 1)) then
            for obf_1067 = 1, 2 do
                if (not obf_202.Parent or (obf_204 and not obf_202:IsDescendantOf (obf_204))) then
                    obf_209 = true;
                    break;
                end
                if (obf_15.CarryInventoryService and obf_15.CarryInventoryService.Pickup) then
                    local obf_1256 = 0;
                    local obf_1257;
                    local obf_1258;
                    while true do
                        if (obf_1256 == (0 + 0)) then
                            obf_1257, obf_1258 = obf_21 (function
                                () return obf_15.CarryInventoryService:Pickup (obf_202):await ();
                            end
                            , 773 - (326 + 445));
                            obf_209 = obf_1257 and (obf_1258 ~= false);
                            break;
                        end
                    end
                end
                task.wait (0.06 - 0);
                if (not obf_202.Parent or (obf_204 and not obf_202:IsDescendantOf (obf_204))) then
                    obf_209 = true;
                    break;
                end
                if (obf_1067 == (2 - 1)) then
                    task.wait (0.06);
                end
            end
            if (not obf_209 and obf_202.Parent and (not obf_204 or obf_202:IsDescendantOf (obf_204))) then
                obf_13.ignoredItems [obf_202] = tick ();
                return false;
            end
            return true;
        end
        if (obf_203 == (2 - 1)) then
            if not obf_205 then
                return false;
            end
            if (obf_13.oreAvoidMobs and (obf_13.activeMode == "OreFarm") and obf_35 (obf_205, 733 - (530 + 181))) then
                obf_13.ignoredItems [obf_202] = tick ();
                return false;
            end
            obf_206 = obf_205 + Vector3.new (0, 2, 0 - 0);
            obf_207 = obf_24 ();
            obf_203 = 2;
        end
        if (obf_203 == (4 - 2)) then
            obf_208 = (obf_207 and (obf_207.Position - obf_205).Magnitude) or 999;
            if (obf_208 > (41 + 99)) then
                obf_31 (obf_206, obf_13.flySpeed, 8.5 - 5);
            else obf_13.holdPos = obf_206;
            if obf_207 then
                obf_26 (true);
                obf_27 (true);
                obf_207.Anchored = false;
                obf_207.AssemblyLinearVelocity = Vector3.zero;
                obf_207.AssemblyAngularVelocity = Vector3.zero;
                obf_207.CFrame = CFrame.new (obf_206);
            end
        end
        task.wait (((obf_208 <= (8 + 20)) and (0.08 - 0)) or (0.13 - 0));
        obf_209 = false;
        obf_203 = 3;
    end
end
end
local function
    obf_37 () local obf_210 = obf_24 ();
    local obf_211 = (obf_210 and obf_210.Position) or Vector3.zero;
    local obf_212, obf_213, obf_214 = nil, nil, math.huge;
    for obf_695, obf_696 in ipairs (obf_4:GetDescendants ()) do
        if (obf_696:IsA ("ProximityPrompt") and (obf_696.Name == "Station") and not tostring (obf_696:GetFullName ()):find ("CutScene", 1, true)) then
            local obf_941 = 0;
            local obf_942;
            local obf_943;
            local obf_944;
            while true do
                if (obf_941 == (0 - 0)) then
                    obf_942 = tostring (obf_696:GetAttribute ("Module") or "");
                    obf_943 = tostring (obf_696:GetFullName ());
                    obf_941 = 1;
                end
                if (obf_941 == (1 - 0)) then
                    obf_944 = obf_943:find ("TradingCampTutorial", 1, true) ~= nil;
                    if (not obf_944 and ((obf_942 == "TradingPost") or (obf_942 == "BountyPost") or obf_943:find ("TradingPost", 1, true))) then
                        local obf_1384 = obf_696:FindFirstAncestorWhichIsA ("BasePart");
                        if obf_1384 then
                            local obf_1481 = (obf_1384.Position - obf_211).Magnitude;
                            if (obf_1481 < obf_214) then
                                obf_214 = obf_1481;
                                obf_212 = obf_1384;
                                obf_213 = obf_696;
                            end
                        end
                    end
                    break;
                end
            end
        end
    end
    if (obf_212 and obf_213) then
        local obf_862 = 0;
        while true do
            if (obf_862 == (0 + 0)) then
                obf_13.sellPos = obf_212.Position;
                obf_13.sellSource = obf_213;
                break;
            end
        end
    end
    return obf_212, obf_213;
end
local function
    obf_38 () local function
        obf_215 (obf_697) if (not obf_697 or not obf_697.Parent) then
            return false;
        end
        local obf_698 = obf_697;
        while obf_698 and (obf_698 ~= obf_4) do
            local obf_863 = tostring (obf_698.Name or "");
            if (obf_863:find ("^CutScene") or (obf_863 == "SellSpot") or (obf_863 == "SellPart") or (obf_863 == "Sell_Table") or (obf_863 == "TradeSell") or (obf_863 == "BountySell")) then
                return false;
            end
            obf_698 = obf_698.Parent;
        end
        return true;
    end
    local function
        obf_216 (obf_699) local obf_700 = 0;
        while true do
            if (0 == obf_700) then
                if not obf_699 then
                    return nil;
                end
                return (obf_699:IsA ("BasePart") and obf_699) or obf_699:FindFirstChildWhichIsA ("BasePart", true);
            end
        end
    end
    local obf_217 = obf_4:FindFirstChild ("Chunks");
    local obf_218 = obf_217 and obf_217:FindFirstChild ("Fortresses");
    local obf_219 = obf_218 and obf_218:FindFirstChild ("Start");
    local obf_220 = obf_219 and obf_219:FindFirstChild ("Fortress");
    local obf_221 = obf_220 and obf_220:FindFirstChild ("CraftingShack");
    local obf_222 = obf_221 and obf_221:FindFirstChild ("Rotators");
    if obf_222 then
        local obf_865 = 0;
        local obf_866;
        local obf_867;
        while true do
            if (obf_865 == (0 - 0)) then
                obf_866 = obf_222:FindFirstChild ("ScrapCollect") or obf_222:FindFirstChild ("ScrapShredder");
                obf_867 = obf_216 (obf_866);
                obf_865 = 1;
            end
            if (1 == obf_865) then
                if obf_867 then
                    local obf_1325 = 0;
                    while true do
                        if (0 == obf_1325) then
                            obf_13.shredderPos = obf_867.Position;
                            return obf_867;
                        end
                    end
                end
                break;
            end
        end
    end
    for obf_701, obf_702 in ipairs (obf_5:GetTagged ("ScrapCollector")) do
        if obf_215 (obf_702) then
            local obf_945 = obf_216 (obf_702);
            if obf_945 then
                obf_13.shredderPos = obf_945.Position;
                return obf_945;
            end
        end
    end
    for obf_703, obf_704 in ipairs (obf_4:GetDescendants ()) do
        if (((obf_704.Name == "ScrapCollect") or (obf_704.Name == "ScrapShredder")) and obf_215 (obf_704)) then
            local obf_946 = obf_216 (obf_704);
            if obf_946 then
                local obf_1153 = 0;
                while true do
                    if (obf_1153 == (0 - 0)) then
                        obf_13.shredderPos = obf_946.Position;
                        return obf_946;
                    end
                end
            end
        end
    end
    return nil;
end
local function
    obf_39 () if (not obf_15.ShopService or not obf_15.ShopService.GetSellQuote) then
        return false, 0;
    end
    local obf_223, obf_224 = obf_37 ();
    local obf_225 = (obf_223 and obf_223.Position) or obf_13.sellPos;
    if (not obf_224 or not obf_224.Parent) then
        obf_224 = (obf_13.sellSource and obf_13.sellSource.Parent and obf_13.sellSource) or nil;
    end
    if (not obf_225 or not obf_224) then
        local obf_868 = obf_4:GetAttribute ("Start_Position");
        if (typeof (obf_868) == "Vector3") then
            obf_31 (obf_868 + Vector3.new (0, 12, 0 - 0), obf_13.flySpeed, 2 + 4);
            obf_28 (obf_868);
            task.wait (0.45);
            obf_223, obf_224 = obf_37 ();
            obf_225 = (obf_223 and obf_223.Position) or obf_13.sellPos;
        end
    end
    if (not obf_225 or not obf_224 or not obf_224.Parent) then
        local obf_869 = 0;
        while true do
            if (obf_869 == (0 - 0)) then
                obf_13.lastStatus = "TradingPost not found";
                return false, 0;
            end
        end
    end
    obf_13.lastStatus = "Flying to TradingPost...";
    obf_31 (obf_225 + Vector3.new (0, 5.5 -3, 0), obf_13.flySpeed, 1855 - (559 + 1288));
    obf_13.holdPos = obf_225 + Vector3.new (0, 456.5 -454, 0 - 0);
    for obf_705 = 1, 2 do
        local obf_706 = 0;
        while true do
            if (obf_706 == (0 + 0)) then
                obf_28 (obf_225);
                task.wait (0.2 + 0);
                break;
            end
        end
    end
    local obf_228 = nil;
    for obf_707 = 1, 3 do
        obf_13.sellWid + = 1 local obf_708, obf_709 = obf_21 (function
            () local obf_870, obf_871 = obf_15.ShopService:GetSellQuote (obf_224, obf_13.sellWid):await ();
            return (obf_870 and obf_871) or nil;
        end
        , 2 + 1);
        if (obf_708 and (type (obf_709) == "table") and (type (obf_709.Items) == "table")) then
            obf_228 = obf_709;
            break;
        end
        if (obf_707 < (3 + 0)) then
            task.wait (0.3);
        end
    end
    local obf_229, obf_230 = false, 0;
    if not obf_228 then
        obf_13.sellCooldownUntil = tick () 8;
        obf_13.lastStatus = "Sell Quote failed (no response)";
        return false, 0;
    end
    if (type (obf_228.Items) == "table") then
        local function
            obf_874 (obf_947) local obf_948 = 0;
            local obf_949;
            while true do
                if (obf_948 == 2) then
                    return true;
                end
                if (obf_948 == (0 - 0)) then
                    if ((type (obf_947) ~= "table") or not obf_947.Sellable or ((tonumber (obf_947.Count) or (0 + 0)) <= (1604 - (1032 + 572)))) then
                        return false;
                    end
                    if (obf_947.Equipped == true) then
                        return false;
                    end
                    obf_948 = 1;
                end
                if (obf_948 == (1 + 0)) then
                    obf_949 = string.lower (table.concat ({ tostring (obf_947.Name or ""), tostring (obf_947.DisplayName or ""), tostring (obf_947.Category or ""), tostring (obf_947.DisplayCategory or ""), tostring (obf_947.ItemType or ""), tostring (obf_947.Class or ""), tostring (obf_947.Id or "")}, " "));
                    for obf_1326, obf_1327 in ipairs ({ "pickaxe", "hammer", "sword", "cutlass", "flintlock", "gun", "rifle", "shotgun", "revolver", "pistol", "cannon", "weapon", "armor", "helmet", "chest", "legs", "boots", "scepter", "staff", "sack", "backpack", "key", "anvil", "furnace"}) do
                        if obf_949:find (obf_1327, 1, true) then
                            return false;
                        end
                    end
                    obf_948 = 2;
                end
            end
        end
        local obf_875 = {};
        for obf_950, obf_951 in ipairs (obf_228.Items) do
            if obf_874 (obf_951) then
                local obf_1155 = 0;
                while true do
                    if (0 == obf_1155) then
                        table.insert (obf_875, { Id = obf_951.Id, Count = obf_951.Count});
                        obf_230 + = (tonumber (obf_951.Count) or (0 + 0)) break;
                    end
                end
            end
        end
        if (# obf_875 > (0 + 0)) then
            local obf_1068, obf_1069 = obf_21 (function
                () local obf_1156, obf_1157 = obf_15.ShopService:SellItems (obf_224, obf_875, obf_228.Version or (842 - (497 + 345))):await ();
                return obf_1156 and obf_1157;
            end
            , 1 + 2);
            obf_229 = obf_1068 and (obf_1069 ~= false);
        end
    end
    if (obf_229 and (obf_230 > 0)) then
        local obf_876 = 0;
        while true do
            if (obf_876 == 1) then
                if obf_16 then
                    obf_16:Notify ("Sold " ..tostring (obf_230) .." items (TradingPost)", 3);
                end
                break;
            end
            if (obf_876 == (0 + 0)) then
                obf_13.sellCooldownUntil = 0;
                obf_13.lastStatus = "Sold " ..tostring (obf_230) .." items!";
                obf_876 = 1;
            end
        end
    else obf_13.sellCooldownUntil = tick () 10;
    obf_13.lastStatus = string.format ("Sell 0/%d items (qItems=%d)", select (1, obf_32 ()), ((type (obf_228.Items) == "table") and # obf_228.Items) or - (1 - 0));
end
return obf_229, obf_230;
end
local function
    obf_40 (obf_231) if (not obf_231 or not obf_231:IsA ("Tool")) then
        return true;
    end
    if (obf_231:GetAttribute ("Ammo") ~= nil) then
        return true;
    end
    local obf_232 = tonumber (obf_231:GetAttribute ("Damage")) or 0;
    if (obf_232 > (0 + 0)) then
        return true;
    end
    local obf_233 = string.lower (tostring (obf_231:GetAttribute ("Class") or ""));
    local obf_234 = string.lower (tostring (obf_231:GetAttribute ("Category") or ""));
    local obf_235 = string.lower (tostring (obf_231.Name or ""));
    local obf_236 = obf_233 .." " ..obf_234 .." " ..obf_235;
    for obf_710, obf_711 in ipairs ({ "pickaxe", "hammer", "sword", "knife", "blade", "melee", "gun", "rifle", "shotgun", "revolver", "pistol", "rpg", "blackhole", "cannon", "armor", "helmet", "chest", "legs", "boots", "medkit", "bandage", "potion", "sack", "bag", "backpack", "watch", "wrench", "teleporter", "dynamite", "nuke", "grenade", "landmine", "sentry", "flamethrower", "frosthrower", "furnace", "anvil", "compass", "lantern", "key"}) do
        if obf_236:find (obf_711, 1, true) then
            return true;
        end
    end
    return false;
end
local function
    obf_41 (obf_237) local obf_238 = 0;
    while true do
        if (1 == obf_238) then
            if obf_15.ToolService.Drop then
                local obf_1160 = 0;
                local obf_1161;
                local obf_1162;
                local obf_1163;
                local obf_1164;
                while true do
                    if (obf_1160 == (1 - 0)) then
                        if (obf_1162 and (obf_237.Parent ~= obf_1161)) then
                            pcall (function
                                () obf_1162:EquipTool (obf_237);
                            end
                            );
                            task.wait (0.08 + 0);
                        end
                        obf_1163, obf_1164 = obf_21 (function
                            () local obf_1443, obf_1444 = obf_15.ToolService:Drop ():await ();
                            return obf_1443 and (obf_1444 ~= false);
                        end
                        , 278 - (259 + 17));
                        obf_1160 = 2;
                    end
                    if (2 == obf_1160) then
                        if (obf_1163 and obf_1164) then
                            return true;
                        end
                        break;
                    end
                    if (obf_1160 == (0 - 0)) then
                        obf_1161 = obf_23 ();
                        obf_1162 = obf_25 ();
                        obf_1160 = 1;
                    end
                end
            end
            return false;
        end
        if (obf_238 == (181 - (92 + 89))) then
            if (not obf_237 or not obf_237.Parent or not obf_15.ToolService) then
                return false;
            end
            if obf_15.ToolService.DropSpecificItem then
                local obf_1165 = 0;
                local obf_1166;
                local obf_1167;
                while true do
                    if (obf_1165 == (591 - (396 + 195))) then
                        obf_1166, obf_1167 = obf_21 (function
                            () local obf_1445 = 0;
                            local obf_1446;
                            local obf_1447;
                            while true do
                                if (obf_1445 == (0 - 0)) then
                                    obf_1446, obf_1447 = obf_15.ToolService:DropSpecificItem (obf_237):await ();
                                    return obf_1446 and (obf_1447 ~= false);
                                end
                            end
                        end
                        , 2 + 0);
                        if (obf_1166 and obf_1167) then
                            return true;
                        end
                        break;
                    end
                end
            end
            obf_238 = 1;
        end
    end
end
local function
    obf_42 () local obf_239 = 0;
    for obf_712 = 1, 35 do
        if not obf_19 () then
            break;
        end
        local obf_713 = nil;
        local obf_714 = obf_23 ();
        local obf_715 = obf_9 and obf_9:FindFirstChildOfClass ("Backpack");
        for obf_879, obf_880 in ipairs ({ obf_714, obf_715}) do
            if obf_880 then
                for obf_1168, obf_1169 in ipairs (obf_880:GetChildren ()) do
                    if (obf_1169:IsA ("Tool") and not obf_40 (obf_1169)) then
                        obf_713 = obf_1169;
                        break;
                    end
                end
            end
            if obf_713 then
                break;
            end
        end
        if not obf_713 then
            break;
        end
        if obf_41 (obf_713) then
            obf_239 + = 1 task.wait (440.08 - (249 + 191));
        else break;
    end
end
return obf_239;
end
local function
    obf_43 () local obf_240 = obf_38 ();
    local obf_241 = (obf_240 and obf_240.Position) or obf_13.shredderPos;
    if not obf_241 then
        local obf_881 = obf_4:GetAttribute ("Start_Position");
        if (typeof (obf_881) == "Vector3") then
            obf_31 (obf_881 + Vector3.new (0, 15, 0 + 0), obf_13.flySpeed, 17 - 11);
            obf_28 (obf_881);
            task.wait (0.45 + 0);
            obf_240 = obf_38 ();
            obf_241 = (obf_240 and obf_240.Position) or obf_13.shredderPos;
        end
    end
    if not obf_241 then
        obf_13.lastStatus = "ScrapCollect not found";
        return false;
    end
    obf_13.lastStatus = "Flying to ScrapCollect...";
    obf_31 (obf_241 + Vector3.new (0, 4, 0 - 0), obf_13.flySpeed, 1197 - (442 + 747));
    obf_13.holdPos = obf_241 + Vector3.new (0, 4, 1135 - (832 + 303));
    obf_28 (obf_241);
    task.wait (946.3 - (88 + 858));
    local obf_244 = false;
    if (obf_15.CarryInventoryService and obf_15.CarryInventoryService.DropInventory) then
        local obf_883 = 0;
        local obf_884;
        local obf_885;
        while true do
            if (0 == obf_883) then
                obf_884, obf_885 = obf_21 (function
                    () return obf_15.CarryInventoryService:DropInventory ():await ();
                end
                , 3 + 0);
                obf_244 = obf_884 and (obf_885 ~= false);
                break;
            end
        end
    end
    local obf_245 = obf_42 ();
    if (obf_245 > (0 + 0)) then
        obf_244 = true;
    end
    task.wait (789.2 - (766 + 23));
    obf_13.lastStatus = (obf_244 and string.format ("Dumped to Shredder! (+%d hotbar)", obf_245)) or "Shredder drop failed";
    if (obf_244 and obf_16) then
        obf_16:Notify ("Dumped bag & hotbar items to ScrapCollect!", 14 - 11);
    end
    return obf_244;
end
local function
    obf_44 () local obf_246 = obf_13.startPosSaved or obf_4:GetAttribute ("Start_Position");
    if (typeof (obf_246) ~= "Vector3") then
        return false;
    end
    obf_13.lastStatus = "Flying to Start Pos...";
    obf_31 (obf_246 + Vector3.new (0, 4, 0 + 0), obf_13.flySpeed, 8);
    obf_13.holdPos = obf_246 + Vector3.new (0, 4, 483 - (397 + 86));
    task.wait (0.2 + 0);
    if (obf_15.CarryInventoryService and obf_15.CarryInventoryService.DropInventory) then
        obf_21 (function
            () return obf_15.CarryInventoryService:DropInventory ():await ();
        end
        , 5 - 2);
    end
    local obf_249 = obf_42 ();
    task.wait (0.2 + 0);
    obf_13.lastStatus = string.format ("Dropped at Start Pos! (+%d hotbar)", obf_249);
    return true;
end
local function
    obf_45 () local obf_250 = obf_24 ();
    local obf_251 = (obf_250 and obf_250.Position) or Vector3.zero;
    local obf_252, obf_253, obf_254 = nil, nil, math.huge;
    for obf_716, obf_717 in ipairs (obf_4:GetDescendants ()) do
        if (obf_717:IsA ("ProximityPrompt") and (obf_717.Name == "Station") and not tostring (obf_717:GetFullName ()):find ("CutScene", 1, true)) then
            local obf_952 = tostring (obf_717:GetAttribute ("Module") or "");
            local obf_953 = tostring (obf_717.ObjectText or "");
            if ((obf_952 == "Furnace") or (obf_953 == "Furnace")) then
                local obf_1170 = obf_717:FindFirstAncestorOfClass ("Model");
                local obf_1171 = (obf_1170 and obf_29 (obf_1170)) or obf_29 (obf_717.Parent);
                if (obf_1170 and obf_1171) then
                    local obf_1328 = 0;
                    local obf_1329;
                    while true do
                        if (obf_1328 == (913 - (910 + 3))) then
                            obf_1329 = (obf_1171 - obf_251).Magnitude;
                            if (obf_1329 < obf_254) then
                                obf_254 = obf_1329;
                                obf_252 = obf_1170;
                                obf_253 = obf_1171;
                            end
                            break;
                        end
                    end
                end
            end
        end
    end
    if not obf_252 then
        for obf_954, obf_955 in ipairs (obf_4:GetChildren ()) do
            if ((obf_955.Name == "FurnaceCampsite") or (obf_955.Name == "FurnacePost")) then
                local obf_1172 = 0;
                local obf_1173;
                while true do
                    if (obf_1172 == 0) then
                        obf_1173 = obf_29 (obf_955);
                        if obf_1173 then
                            local obf_1485 = (obf_1173 - obf_251).Magnitude;
                            if (obf_1485 < obf_254) then
                                obf_254 = obf_1485;
                                obf_253 = obf_1173;
                                obf_252 = obf_955:FindFirstChild ("Furnace", true) or obf_955;
                            end
                        end
                        break;
                    end
                end
            end
        end
    end
    if (obf_252 and obf_253) then
        local obf_886 = 0;
        while true do
            if (obf_886 == (1684 - (1466 + 218))) then
                obf_13.furnaceModel = obf_252;
                obf_13.furnacePos = obf_253;
                break;
            end
        end
    end
    return obf_252, obf_253;
end
local function
    obf_46 () if (not obf_15.StationService or not obf_15.StationService.GetState) then
        local obf_887 = 0;
        while true do
            if (obf_887 == (1190 - (50 + 1140))) then
                obf_13.lastStatus = "StationService unavailable";
                return false, 0;
            end
        end
    end
    local obf_255, obf_256 = obf_45 ();
    if ((not obf_255 or not obf_256) and obf_13.furnacePos) then
        local obf_888 = 0;
        while true do
            if (0 == obf_888) then
                obf_256 = obf_13.furnacePos;
                obf_13.lastStatus = "Warping to cached Furnace...";
                obf_888 = 1;
            end
            if (obf_888 == (810 - (329 + 479))) then
                obf_28 (obf_256);
                task.wait (0.4 + 0);
                obf_888 = 3;
            end
            if (obf_888 == (3 + 0)) then
                obf_255, obf_256 = obf_45 ();
                break;
            end
            if (obf_888 == (3 - 2)) then
                obf_31 (obf_256 + Vector3.new (0, 3, 0 + 0), obf_13.flySpeed, 747 - (396 + 343));
                obf_13.holdPos = obf_256 + Vector3.new (0, 3, 1389 - (135 + 1254));
                obf_888 = 2;
            end
        end
    end
    if (not obf_255 or not obf_255.Parent or not obf_256) then
        local obf_889 = 0;
        while true do
            if (obf_889 == (4 - 3)) then
                return false, 0;
            end
            if (obf_889 == (1527 - (389 + 1138))) then
                obf_13.lastStatus = "Furnace not found";
                if obf_16 then
                    obf_16:Notify ("Furnace not found in Workspace yet", 577 - (102 + 472));
                end
                obf_889 = 1;
            end
        end
    end
    obf_13.lastStatus = "Warping to Furnace...";
    obf_31 (obf_256 + Vector3.new (0, 3, 0 - 0), obf_13.flySpeed, 5 + 3);
    obf_13.holdPos = obf_256 + Vector3.new (0, 3, 0 - 0);
    obf_28 (obf_256);
    task.wait (0.25 + 0);
    local obf_259 = obf_45 ();
    if (obf_259 and obf_259.Parent) then
        obf_255 = obf_259;
    end
    local function
        obf_260 () local obf_718 = 0;
        local obf_719;
        local obf_720;
        while true do
            if (0 == obf_718) then
                obf_719, obf_720 = obf_21 (function
                    () local obf_1181 = 0;
                    local obf_1182;
                    local obf_1183;
                    while true do
                        if (obf_1181 == 0) then
                            obf_1182, obf_1183 = obf_15.StationService:GetState (obf_255):await ();
                            return (obf_1182 and obf_1183) or nil;
                        end
                    end
                end
                , 1692 - (1201 + 488));
                return (obf_719 and (type (obf_720) == "table") and obf_720) or nil;
            end
        end
    end
    local function
        obf_261 (obf_721) local obf_722 = 0;
        local obf_723;
        while true do
            if (obf_722 == (1465 - (157 + 1307))) then
                for obf_1184, obf_1185 in pairs (obf_721) do
                    if (type (obf_1185) == "table") then
                        obf_723 + = math.max (tonumber (obf_1185.Count) or 1, 1)
                    end
                end
                return obf_723;
            end
            if (obf_722 == (0 - 0)) then
                if (type (obf_721) ~= "table") then
                    return 0;
                end
                obf_723 = 0;
                obf_722 = 1;
            end
        end
    end
    local function
        obf_262 (obf_724) local obf_725 = 0;
        local obf_726;
        while true do
            if (obf_725 == 1) then
                for obf_1186, obf_1187 in pairs (obf_724.Ready) do
                    if ((type (obf_1187) == "table") and obf_1187.Id) then
                        local obf_1330 = 0;
                        local obf_1331;
                        local obf_1332;
                        local obf_1333;
                        local obf_1334;
                        local obf_1335;
                        local obf_1336;
                        while true do
                            if (obf_1330 == (0 - 0)) then
                                obf_1331 = math.max (tonumber (obf_1187.Count) or 1, 2 - 1);
                                obf_1332, obf_1333, obf_1334 = obf_21 (function
                                    () return obf_15.StationService:CollectOutput (obf_255, obf_1187.Id, obf_1331):await ();
                                end
                                , 2.5);
                                obf_1330 = 1;
                            end
                            if (1 == obf_1330) then
                                obf_1335 = (obf_1332 and obf_1333 and tonumber (obf_1334)) or 0;
                                if (obf_1335 > (1026 - (834 + 192))) then
                                    obf_726 + = obf_1335 obf_1331 - = obf_1335
                                else local obf_1524, obf_1525, obf_1526 = obf_21 (function
                                    () return obf_15.StationService:CollectOutput (obf_255, obf_1187.Id):await ();
                                end
                                , 1.5 + 1);
                                local obf_1527 = (obf_1524 and obf_1525 and tonumber (obf_1526)) or 0;
                                if (obf_1527 > (0 + 0)) then
                                    local obf_1557 = 0;
                                    while true do
                                        if (obf_1557 == (0 - 0)) then
                                            obf_726 + = obf_1527 obf_1331 - = obf_1527 break;
                                        end
                                    end
                                end
                            end
                            obf_1330 = 2;
                        end
                        if (obf_1330 == (1 + 1)) then
                            obf_1336 = 0;
                            while (obf_1331 > (362 - (112 + 250))) and (obf_1336 < (10 + 15)) and obf_19 () do
                                obf_1336 + = 1 task.wait (0.06 + 0);
                                local obf_1505, obf_1506, obf_1507 = obf_21 (function
                                    () return obf_15.StationService:CollectOutput (obf_255, obf_1187.Id):await ();
                                end
                                , 2.5 + 0);
                                local obf_1508 = (obf_1505 and obf_1506 and tonumber (obf_1507)) or 0;
                                if (obf_1508 <= 0) then
                                    break;
                                end
                                obf_726 + = obf_1508 obf_1331 - = obf_1508
                            end
                            break;
                        end
                    end
                end
            end
            return obf_726;
        end
        if (obf_725 == (0 + 0)) then
            if ((type (obf_724) ~= "table") or (type (obf_724.Ready) ~= "table")) then
                return 0;
            end
            obf_726 = 0;
            obf_725 = 1;
        end
    end
end
local obf_263 = obf_260 ();
if not obf_263 then
    local obf_890 = 0;
    while true do
        if (obf_890 == 0) then
            obf_13.lastStatus = "Furnace GetState failed";
            return false, 0;
        end
    end
end
local obf_264 = 0;
local obf_265 = 0;
while (obf_265 < (15 - 11)) and obf_19 () do
    obf_265 + = 1 local obf_727 = 0;
    if (type (obf_263.Inventory) == "table") then
        for obf_1070, obf_1071 in ipairs (obf_263.Inventory) do
            if ((type (obf_1071) == "table") and (obf_1071.Applicable == true) and obf_1071.Id) then
                local obf_1259 = math.max (tonumber (obf_1071.Count) or 1, 603 - (512 + 90));
                local obf_1260, obf_1261, obf_1262 = obf_21 (function
                    () return obf_15.StationService:Add (obf_255, obf_1071.Id, obf_1259):await ();
                end
                , 1908.5 - (1665 + 241));
                local obf_1263 = (obf_1260 and obf_1261 and tonumber (obf_1262)) or 0;
                if ((obf_1263 <= (0 + 0)) and tonumber (obf_263.WindowVersion) and (obf_263.WindowVersion ~= obf_1259)) then
                    local obf_1387 = 0;
                    local obf_1388;
                    local obf_1389;
                    local obf_1390;
                    while true do
                        if (0 == obf_1387) then
                            obf_1388, obf_1389, obf_1390 = obf_21 (function
                                () return obf_15.StationService:Add (obf_255, obf_1071.Id, obf_263.WindowVersion):await ();
                            end
                            , 2.5);
                            obf_1263 = (obf_1388 and obf_1389 and tonumber (obf_1390)) or 0;
                            break;
                        end
                    end
                end
                if (obf_1263 > (0 - 0)) then
                    obf_264 + = obf_1263 obf_727 + = obf_1263
                end
                task.wait (1099.06 - (35 + 1064));
            end
        end
    end
    if (obf_727 <= (233 - (85 + 148))) then
        break;
    end
    obf_263 = obf_260 ();
    if not obf_263 then
        break;
    end
end
local obf_266 = 0;
obf_263 = obf_260 () or obf_263;
local obf_267 = tonumber (obf_263 and obf_263.Duration) or 2;
local obf_268 = obf_264 + obf_261 (obf_263 and obf_263.Waiting) + ((obf_263 and (obf_263.Active ~= nil) and (2 - 1)) or (0 + 0)) + obf_261 (obf_263 and obf_263.Ready);
local obf_269 = os.clock () + math.clamp ((obf_268 * (obf_267 + 0.8)) 8, 8, 1319 - (233 + 1026));
local obf_270 = 0;
while obf_19 () and (os.clock () < obf_269) do
    obf_263 = obf_260 ();
    if not obf_263 then
        break;
    end
    local obf_728 = obf_261 (obf_263.Waiting);
    local obf_729 = ((type (obf_263.Active) == "table") and (1 + 0)) or 0;
    local obf_730 = obf_261 (obf_263.Ready);
    if ((obf_730 > (1947 - (414 + 1533))) or (obf_263.CanCollect == true)) then
        obf_270 = 0;
        obf_13.lastStatus = string.format ("Collecting smelted bars (%d ready)...", obf_730);
        local obf_957 = obf_262 (obf_263);
        obf_266 + = obf_957 if ((obf_957 <= 0) and (obf_728 <= (555 - (443 + 112))) and (obf_729 <= (0 + 0))) then
            obf_270 + = 1 if (obf_270 >= (1 + 3)) then
                break;
            end
        end
        task.wait (221.15 - (55 + 166));
    elseif ((obf_728 > (0 + 0)) or (obf_729 > (0 + 0))) then
        obf_270 = 0;
        obf_13.lastStatus = string.format ("Smelting %d ores (active=%d)...", obf_728 + obf_729, obf_729);
        task.wait (297.45 - (36 + 261));
    else obf_270 + = 1 if (obf_270 >= (1371 - (34 + 1334))) then
        break;
    end
    task.wait (0.35 - 0);
end
end
pcall (function
    () if obf_15.StationService.Close then
        obf_15.StationService:Close (obf_255);
    end
end
);
if ((obf_264 > 0) or (obf_266 > (0 + 0))) then
    local obf_891 = 0;
    while true do
        if (obf_891 == (1283 - (1035 + 248))) then
            obf_13.smeltCooldownUntil = 0;
            obf_13.lastStatus = string.format ("Smelted %d / Collected %d bars!", obf_264, obf_266);
            obf_891 = 1;
        end
        if (obf_891 == 1) then
            if obf_16 then
                obf_16:Notify (string.format ("Furnace: Smelted %d, Collected %d bars!", obf_264, obf_266), 2 + 1);
            end
            break;
        end
    end
else local obf_892 = 0;
while true do
    if (obf_892 == (0 - 0)) then
        obf_13.smeltCooldownUntil = tick () 10;
        obf_13.lastStatus = "No smeltable ores — resuming";
        break;
    end
end
end
return (obf_264 > (1133 - (549 + 584))) or (obf_266 > (685 - (314 + 371))), obf_266;
end
local function
    obf_47 (obf_271) local obf_272 = 0;
    local obf_273;
    local obf_274;
    while true do
        if (obf_272 == (1 - 0)) then
            obf_13.routePaused = true;
            obf_274 = false;
            obf_272 = 2;
        end
        if (obf_272 == (968 - (478 + 490))) then
            if (not obf_271 and not obf_34 ()) then
                return false;
            end
            obf_273 = obf_13.routePos;
            obf_272 = 1;
        end
        if (obf_272 == (3 + 1)) then
            return obf_274;
        end
        if (2 == obf_272) then
            if (obf_13.dumpMode == "Auto Sell (TradingPost)") then
                obf_274 = select (1, obf_39 ());
            elseif (obf_13.dumpMode == "Smelt at Furnace & Sell") then
                local obf_1337 = 0;
                while true do
                    if (obf_1337 == (0 - 0)) then
                        obf_46 ();
                        task.wait (1379.25 - (1055 + 324));
                        obf_1337 = 1;
                    end
                    if (obf_1337 == (1341 - (1093 + 247))) then
                        obf_274 = select (1, obf_39 ());
                        break;
                    end
                end
            elseif (obf_13.dumpMode == "Smelt at Furnace Only") then
                obf_274 = select (1, obf_46 ());
            elseif (obf_13.dumpMode == "Dump on Shredder") then
                obf_274 = obf_43 ();
            elseif (obf_13.dumpMode == "Drop at Start Pos") then
                obf_274 = obf_44 ();
            end
            obf_13.holdPos = nil;
            obf_272 = 3;
        end
        if (obf_272 == (2 + 1)) then
            if obf_273 then
                obf_13.routePos = obf_273;
            end
            obf_13.routePaused = false;
            obf_272 = 4;
        end
    end
end
local function
    obf_48 (obf_275) local obf_276 = 0;
    local obf_277;
    local obf_278;
    local obf_279;
    while true do
        if (obf_276 == (5 - 3)) then
            obf_279 = obf_29 (obf_277);
            if (not obf_278 or not obf_279) then
                return false;
            end
            obf_276 = 3;
        end
        if (obf_276 == (1 - 0)) then
            if not obf_277 then
                return false;
            end
            obf_278 = obf_29 (obf_275);
            obf_276 = 2;
        end
        if (0 == obf_276) then
            if not obf_13.skipTruckLoot then
                return false;
            end
            obf_277 = obf_4:FindFirstChild ("Drill");
            obf_276 = 1;
        end
        if (obf_276 == (10 - 7)) then
            return (obf_278 - obf_279).Magnitude <= 32;
        end
    end
end
local function
    obf_49 (obf_280, obf_281) if (not obf_280 or not obf_280.Parent) then
        return false;
    end
    local obf_282 = obf_13.ignoredItems [obf_280];
    if (obf_282 and ((tick () - obf_282) < (115 - 70))) then
        return false;
    end
    local obf_283, obf_284 = pcall (function
        () return obf_5:HasTag (obf_280, "ShopItem");
    end
    );
    if (obf_283 and obf_284) then
        return false;
    end
    if obf_48 (obf_280) then
        return false;
    end
    if ((obf_280:GetAttribute ("Corpse") ~= nil) or (obf_280:GetAttribute ("IsCorpse") == true) or obf_280:FindFirstChildOfClass ("Humanoid")) then
        return false;
    end
    local obf_285 = tostring (obf_280:GetAttribute ("Category") or obf_280:GetAttribute ("DisplayCategory") or "");
    local obf_286 = tostring (obf_280:GetAttribute ("Class") or "");
    local obf_287 = string.lower (obf_285 .." " ..obf_286);
    if obf_281 then
        local obf_893 = 0;
        local obf_894;
        local obf_895;
        while true do
            if (obf_893 == (2 - 1)) then
                return (obf_287:find ("scrap", 1, true) ~= nil) or (obf_894:find ("scrap", 1, true) ~= nil) or (obf_895:find ("scrap", 1, true) ~= nil);
            end
            if (obf_893 == 0) then
                obf_894 = string.lower (obf_280.Name or "");
                obf_895 = string.lower (tostring (obf_280:GetAttribute ("DisplayName") or ""));
                obf_893 = 1;
            end
        end
    end
    local obf_288 = string.lower (obf_280.Name or "");
    if (obf_287:find ("corpse", 1, true) or obf_287:find ("pickaxe", 1, true) or obf_287:find ("sword", 1, true) or obf_287:find ("armor", 1, true) or obf_287:find ("ammo", 1, true) or obf_287:find ("gun", 1, true) or obf_287:find ("rifle", 1, true) or obf_287:find ("shotgun", 1, true) or obf_287:find ("revolver", 1, true) or obf_288:find ("key", 1, true)) then
        return false;
    end
    if (obf_13.blacklistCats and obf_13.blacklistCats [obf_285]) then
        return false;
    end
    if ((tonumber (obf_13.minCoinValue) or (811 - (721 + 90))) > (0 + 0)) then
        local obf_896 = tonumber (obf_280:GetAttribute ("Value")) or 0;
        if (obf_896 < obf_13.minCoinValue) then
            return false;
        end
    end
    return true;
end
local function
    obf_50 (obf_289, obf_290, obf_291) local obf_292 = obf_4:FindFirstChild ("Items");
    if not obf_292 then
        return {};
    end
    local obf_293 = {};
    for obf_731, obf_732 in ipairs (obf_292:GetChildren ()) do
        if obf_49 (obf_732, obf_291) then
            local obf_962 = obf_29 (obf_732);
            if obf_962 then
                local obf_1195 = 0;
                local obf_1196;
                while true do
                    if (0 == obf_1195) then
                        obf_1196 = (obf_962 - obf_289).Magnitude;
                        if (obf_1196 <= obf_290) then
                            table.insert (obf_293, { item = obf_732, pos = obf_962, dist = obf_1196});
                        end
                        break;
                    end
                end
            end
        end
    end
    table.sort (obf_293, function
        (obf_733, obf_734) return obf_733.dist < obf_734.dist;
    end
    );
    return obf_293;
end
local function
    obf_51 (obf_294, obf_295, obf_296) local obf_297 = obf_24 ();
    if not obf_297 then
        return 0;
    end
    local obf_298 = obf_50 (obf_297.Position, obf_294, obf_295);
    if (# obf_298 == (0 + 0)) then
        return 0;
    end
    obf_13.routePaused = true;
    local obf_300 = 0;
    local obf_301 = obf_296 or 30;
    while (# obf_298 > (0 - 0)) and (obf_300 < obf_301) and obf_19 () and (obf_13.activeMode ~= "None") do
        if (obf_33 () or obf_34 ()) then
            break;
        end
        local obf_735 = obf_24 ();
        if not obf_735 then
            break;
        end
        local obf_736 = obf_735.Position;
        local obf_737, obf_738 = nil, math.huge;
        for obf_897 = # obf_298, 1, -1 do
            local obf_898 = 0;
            local obf_899;
            while true do
                if (obf_898 == (0 + 0)) then
                    obf_899 = obf_298 [obf_897];
                    if (not obf_899.item or not obf_899.item.Parent or not obf_49 (obf_899.item, obf_295)) then
                        table.remove (obf_298, obf_897);
                    else local obf_1338 = obf_29 (obf_899.item);
                    if not obf_1338 then
                        table.remove (obf_298, obf_897);
                    else local obf_1448 = 0;
                    local obf_1449;
                    while true do
                        if (0 == obf_1448) then
                            obf_1449 = (obf_1338 - obf_736).Magnitude;
                            if (obf_1449 < obf_738) then
                                obf_738 = obf_1449;
                                obf_737 = obf_897;
                            end
                            break;
                        end
                    end
                end
            end
            break;
        end
    end
end
if not obf_737 then
    break;
end
local obf_739 = table.remove (obf_298, obf_737);
obf_13.lastStatus = "Looting: " ..tostring (obf_739.item.Name);
if obf_36 (obf_739.item) then
    obf_300 + = 1
end
end
obf_13.holdPos = nil;
obf_13.routePaused = false;
return obf_300;
end
local function
    obf_52 (obf_303) local obf_304 = 0;
    local obf_305;
    while true do
        if (obf_304 == (514 - (203 + 310))) then
            if obf_305:find ("Tutorial", 1, true) then
                return false;
            end
            return (obf_305:find ("^DungeonGate_") ~= nil) or (obf_305 == "VampireMansion") or (obf_305 == "SoulPrison");
        end
        if (obf_304 == (0 + 0)) then
            if (not obf_303 or not obf_303:IsA ("Model")) then
                return false;
            end
            obf_305 = obf_303.Name or "";
            obf_304 = 1;
        end
    end
end
local function
    obf_53 (obf_306, obf_307) local obf_308 = 0;
    local obf_309;
    local obf_310;
    local obf_311;
    while true do
        if (0 == obf_308) then
            obf_309, obf_310, obf_311 = nil, nil, obf_307 or 900;
            for obf_1072, obf_1073 in ipairs (obf_4:GetChildren ()) do
                if (obf_52 (obf_1073) and not obf_13.visitedDungeons [obf_1073]) then
                    local obf_1264 = 0;
                    local obf_1265;
                    local obf_1266;
                    while true do
                        if (obf_1264 == (1534 - (709 + 825))) then
                            obf_1265 = obf_1073:FindFirstChild ("Gate", true) or obf_1073:FindFirstChild ("QueueSpot", true) or obf_1073;
                            obf_1266 = obf_29 (obf_1265) or obf_29 (obf_1073);
                            obf_1264 = 1;
                        end
                        if (obf_1264 == (1 - 0)) then
                            if obf_1266 then
                                local obf_1509 = (Vector3.new (obf_1266.X, 0, obf_1266.Z) - Vector3.new (obf_306.X, 0, obf_306.Z)).Magnitude;
                                if (obf_1509 < obf_311) then
                                    obf_311 = obf_1509;
                                    obf_309 = obf_1073;
                                    obf_310 = obf_1266;
                                end
                            end
                            break;
                        end
                    end
                end
            end
            obf_308 = 1;
        end
        if (obf_308 == (1 - 0)) then
            return obf_309, obf_310;
        end
    end
end
local function
    obf_54 (obf_312, obf_313) for obf_741, obf_742 in ipairs (obf_312:GetDescendants ()) do
        if (obf_742:IsA ("ProximityPrompt") and obf_742.Enabled) then
            local obf_963 = string.lower (tostring (obf_742.ActionText or ""));
            local obf_964 = string.lower (tostring (obf_742.ObjectText or ""));
            if obf_313 then
                if (obf_963:find ("exit", 1, true) or (obf_963 == "sair")) then
                    return obf_742;
                end
            elseif (obf_963:find ("enter", 1, true) or obf_964:find ("dungeon", 1, true)) then
                return obf_742;
            end
        end
    end
    return nil;
end
local function
    obf_55 (obf_314, obf_315) local obf_316 = 0;
    local obf_317;
    local obf_318;
    local obf_319;
    while true do
        if (obf_316 == (836 - (171 + 662))) then
            obf_319 = obf_54 (obf_4, true);
            if obf_319 then
                local obf_1198 = obf_29 (obf_319.Parent);
                local obf_1199 = obf_24 ();
                if (obf_1198 and obf_1199 and ((obf_1198 - obf_1199.Position).Magnitude <= (693 - (4 + 89)))) then
                    obf_31 (obf_1198 + Vector3.new (0, 2, 0 - 0), obf_13.flySpeed, 2 + 2);
                    obf_13.holdPos = obf_1198 + Vector3.new (0, 2, 0);
                    task.wait (1453.15 - (28 + 1425));
                    if (typeof (fireproximityprompt) == "function") then
                        pcall (fireproximityprompt, obf_319);
                    end
                    task.wait (0.45 + 0);
                end
            end
            obf_13.inDungeon = false;
            obf_13.holdPos = nil;
            obf_316 = 4;
        end
        if (obf_316 == (1 + 0)) then
            obf_13.lastStatus = "Entering " ..tostring (obf_314.Name);
            obf_31 (obf_315 + Vector3.new (0, 3, 743 - (588 + 155)), obf_13.flySpeed, 7 - 1);
            obf_13.holdPos = obf_315 + Vector3.new (0, 3, 297 - (45 + 252));
            obf_28 (obf_315);
            obf_316 = 2;
        end
        if (2 == obf_316) then
            task.wait (0.3 + 0);
            obf_318 = obf_54 (obf_314, false);
            if obf_318 then
                local obf_1200 = 0;
                local obf_1201;
                while true do
                    if (obf_1200 == (2 - 1)) then
                        task.wait (433.15 - (114 + 319));
                        if (typeof (fireproximityprompt) == "function") then
                            pcall (fireproximityprompt, obf_318);
                        end
                        obf_1200 = 2;
                    end
                    if (obf_1200 == (5 - 3)) then
                        task.wait (0.6 - 0);
                        break;
                    end
                    if (0 == obf_1200) then
                        obf_1201 = obf_29 (obf_318.Parent) or obf_315;
                        obf_13.holdPos = obf_1201 + Vector3.new (0, 2, 0 + 0);
                        obf_1200 = 1;
                    end
                end
            end
            for obf_1074 = 1, 3 do
                if (not obf_19 () or (obf_13.activeMode == "None")) then
                    break;
                end
                if (obf_33 () or obf_34 ()) then
                    obf_47 (true);
                    break;
                end
                local obf_1075 = obf_51 (900, obf_13.activeMode == "ScrapFarm", 1246 - (741 + 465));
                if (obf_1075 <= (0 - 0)) then
                    break;
                end
                task.wait (465.15 - (170 + 295));
            end
            obf_316 = 3;
        end
        if (4 == obf_316) then
            if obf_317 then
                obf_13.routePos = obf_317;
            end
            obf_13.routePaused = false;
            break;
        end
        if (obf_316 == (0 + 0)) then
            obf_13.visitedDungeons [obf_314] = tick ();
            obf_13.routePaused = true;
            obf_13.inDungeon = true;
            obf_317 = obf_13.routePos;
            obf_316 = 1;
        end
    end
end
local function
    obf_56 () local obf_320 = 0;
    local obf_321;
    local obf_322;
    local obf_323;
    local obf_324;
    while true do
        if (obf_320 == 2) then
            if (type (obf_323.Swing) ~= "function") then
                return false;
            end
            obf_324 = false;
            obf_320 = 3;
        end
        if (obf_320 == (1 + 0)) then
            if (not obf_321 or not obf_322 or not obf_322.ActiveTool) then
                return false;
            end
            obf_323 = obf_322.ActiveTool;
            obf_320 = 2;
        end
        if (obf_320 == (1230 - (957 + 273))) then
            if (not obf_14 or not obf_14.GetController) then
                return false;
            end
            obf_321, obf_322 = pcall (function
                () return obf_14.GetController ("ToolController");
            end
            );
            obf_320 = 1;
        end
        if (obf_320 == (1 + 2)) then
            pcall (function
                () if (typeof (obf_323) == "table") then
                    local obf_1267 = 0;
                    while true do
                        if (obf_1267 == (1399 - (653 + 746))) then
                            if (obf_323.Debounce ~= nil) then
                                obf_323.Debounce = false;
                            end
                            if (obf_323.debounce ~= nil) then
                                obf_323.debounce = false;
                            end
                            obf_1267 = 1;
                        end
                        if (obf_1267 == (1 + 0)) then
                            if (obf_323.CanSwing ~= nil) then
                                obf_323.CanSwing = true;
                            end
                            if (obf_323.canSwing ~= nil) then
                                obf_323.canSwing = true;
                            end
                            break;
                        end
                    end
                end
                obf_323:Swing ();
                obf_324 = true;
            end
            );
            return obf_324;
        end
    end
end
local function
    obf_57 () local obf_325 = obf_23 ();
    local obf_326 = obf_9 and obf_9:FindFirstChildOfClass ("Backpack");
    local obf_327, obf_328 = nil, -1;
    for obf_743, obf_744 in ipairs ({ obf_325, obf_326}) do
        if obf_744 then
            for obf_1076, obf_1077 in ipairs (obf_744:GetChildren ()) do
                if obf_1077:IsA ("Tool") then
                    local obf_1268 = 0;
                    local obf_1269;
                    while true do
                        if (obf_1268 == (0 + 0)) then
                            obf_1269 = tostring (obf_1077:GetAttribute ("Class") or "");
                            if ((obf_1269 == "Pickaxe") or obf_1077.Name:lower ():find ("pickaxe", 1, true)) then
                                local obf_1514 = 0;
                                local obf_1515;
                                while true do
                                    if (obf_1514 == (1780 - (389 + 1391))) then
                                        obf_1515 = tonumber (obf_1077:GetAttribute ("Pickaxe_Damage")) or tonumber (obf_1077:GetAttribute ("Damage")) or 1;
                                        if (obf_1515 > obf_328) then
                                            local obf_1570 = 0;
                                            while true do
                                                if (obf_1570 == (0 + 0)) then
                                                    obf_328 = obf_1515;
                                                    obf_327 = obf_1077;
                                                    break;
                                                end
                                            end
                                        end
                                        break;
                                    end
                                end
                            end
                            break;
                        end
                    end
                end
            end
        end
    end
    if obf_327 then
        pcall (function
            () if (obf_327:GetAttribute ("Range") ~= nil) then
                obf_327:SetAttribute ("Range", 3123 + 26877);
            end
        end
        );
        local obf_900 = (obf_325 and obf_325:FindFirstChildOfClass ("Tool")) or nil;
        if ((obf_900 ~= obf_327) and obf_15.ToolService) then
            local obf_1078 = 0;
            while true do
                if (obf_1078 == 0) then
                    if (obf_900 and obf_15.ToolService.UnequipTool) then
                        local obf_1450 = 0;
                        while true do
                            if (obf_1450 == (0 + 0)) then
                                pcall (function
                                    () obf_15.ToolService:UnequipTool ();
                                end
                                );
                                task.wait (951.05 - (783 + 168));
                                break;
                            end
                        end
                    end
                    if obf_15.ToolService.EquipTool then
                        pcall (function
                            () obf_15.ToolService:EquipTool (obf_327);
                        end
                        );
                        task.wait (0.08);
                    end
                    break;
                end
            end
        end
    end
    return obf_327;
end
local function
    obf_58 (obf_329) local obf_330 = 0;
    local obf_331;
    local obf_332;
    local obf_333;
    local obf_334;
    local obf_335;
    local obf_336;
    while true do
        if (obf_330 == (3 + 0)) then
            if obf_334:find ("coal", 1, true) then
                obf_335 = "Coal";
            elseif (obf_334:find ("iron", 1, true) or obf_334:find ("copper", 1, true)) then
                obf_335 = "Copper";
            elseif obf_334:find ("gold", 1, true) then
                obf_335 = "Gold";
            elseif obf_334:find ("diamond", 1, true) then
                local obf_1516 = 0;
                while true do
                    if (obf_1516 == (847 - (638 + 209))) then
                        obf_335 = "Diamond";
                        obf_336 = true;
                        break;
                    end
                end
            elseif obf_334:find ("ruby", 1, true) then
                local obf_1549 = 0;
                while true do
                    if (obf_1549 == (0 + 0)) then
                        obf_335 = "Ruby";
                        obf_336 = true;
                        break;
                    end
                end
            elseif obf_334:find ("emerald", 1, true) then
                obf_335 = "Emerald";
                obf_336 = true;
            elseif (obf_334:find ("heartgem", 1, true) or obf_334:find ("heart", 1, true)) then
                local obf_1572 = 0;
                while true do
                    if (obf_1572 == (0 - 0)) then
                        obf_335 = "HeartGem";
                        obf_336 = true;
                        break;
                    end
                end
            end
            return obf_335, obf_336, obf_333;
        end
        if (obf_330 == (5 - 3)) then
            obf_334 = string.lower (obf_331):gsub ("^orenode_", ""):gsub ("^wormnode_", ""):gsub ("^ore_", ""):gsub ("%d+$", ""):gsub ("[^%a]", "");
            obf_335, obf_336 = nil, false;
            obf_330 = 3;
        end
        if (obf_330 == (1 + 0)) then
            obf_332 = tostring (obf_329:GetAttribute ("SessionOreModel") or obf_329:GetAttribute ("Ore_Model") or obf_329.Name or "");
            obf_333 = (string.lower (obf_332):find ("wormnode", 1, true) ~= nil) or (string.lower (obf_329.Name or ""):find ("worm", 1, true) ~= nil);
            obf_330 = 2;
        end
        if (obf_330 == 0) then
            if (not obf_329 or not obf_329.Parent) then
                return nil, false, false;
            end
            obf_331 = tostring (obf_329:GetAttribute ("SessionOreType") or obf_329:GetAttribute ("SessionOreModel") or obf_329:GetAttribute ("Ore_Model") or obf_329.Name or "");
            obf_330 = 1;
        end
    end
end
local function
    obf_59 (obf_337) if (not obf_337 or not obf_337.Parent) then
        return nil;
    end
    local obf_338 = obf_337:FindFirstChild ("Health");
    if (obf_338 and (obf_338:IsA ("NumberValue") or obf_338:IsA ("IntValue"))) then
        return obf_338.Value;
    end
    local obf_339 = obf_337:GetAttribute ("Health");
    if (typeof (obf_339) == "number") then
        return obf_339;
    end
    return nil;
end
local function
    obf_60 (obf_340) if (not obf_340 or not obf_340.Parent) then
        return false;
    end
    if (obf_340:GetAttribute ("OreLoaded") == false) then
        return false;
    end
    local obf_341 = obf_13.skippedOres [obf_340];
    if ((typeof (obf_341) == "number") and (tick () < obf_341)) then
        return false;
    end
    local obf_342 = obf_59 (obf_340);
    if ((obf_342 ~= nil) and (obf_342 <= (0 + 0))) then
        return false;
    end
    return obf_29 (obf_340) ~= nil;
end
local function
    obf_61 (obf_343, obf_344) local obf_345 = 0;
    local obf_346;
    local obf_347;
    local obf_348;
    local obf_349;
    local obf_350;
    local obf_351;
    local obf_352;
    local obf_353;
    while true do
        if (obf_345 == (172 - (28 + 141))) then
            obf_352 = obf_4:FindFirstChild ("Chunks");
            obf_353 = obf_352 and obf_352:FindFirstChild ("Layers");
            obf_345 = 4;
        end
        if (0 == obf_345) then
            obf_346, obf_347, obf_348, obf_349 = nil, nil, nil, obf_344 or 1500;
            obf_350 = {};
            obf_345 = 1;
        end
        if (obf_345 == (2 + 0)) then
            for obf_1079, obf_1080 in ipairs (obf_5:GetTagged ("Ore")) do
                obf_351 (obf_1080);
            end
            if obf_13.oreJoinMines then
                for obf_1270, obf_1271 in ipairs (obf_5:GetTagged ("Mineshaft")) do
                    local obf_1272 = obf_1271:FindFirstChild ("Nodes");
                    if obf_1272 then
                        for obf_1451, obf_1452 in ipairs (obf_1272:GetChildren ()) do
                            obf_351 (obf_1452);
                        end
                    end
                end
            end
            obf_345 = 3;
        end
        if (obf_345 == 4) then
            if obf_353 then
                for obf_1273, obf_1274 in ipairs (obf_353:GetChildren ()) do
                    local obf_1275 = obf_1274:FindFirstChild ("Nodes");
                    if obf_1275 then
                        for obf_1453, obf_1454 in ipairs (obf_1275:GetChildren ()) do
                            obf_351 (obf_1454);
                        end
                    end
                end
            end
            return obf_346, obf_347, obf_348;
        end
        if (obf_345 == (1318 - (486 + 831))) then
            obf_351 = nil;
            function
                obf_351 (obf_1081) local obf_1082 = 0;
                local obf_1083;
                local obf_1084;
                local obf_1085;
                local obf_1086;
                local obf_1087;
                while true do
                    if (3 == obf_1082) then
                        obf_1086 = obf_29 (obf_1081);
                        if not obf_1086 then
                            return;
                        end
                        obf_1082 = 4;
                    end
                    if (2 == obf_1082) then
                        if (not obf_1083 or not obf_13.oreTypes [obf_1083]) then
                            return;
                        end
                        if (obf_1085 and obf_13.oreSkipDeathWorm) then
                            return;
                        end
                        obf_1082 = 3;
                    end
                    if (obf_1082 == (1264 - (668 + 595))) then
                        if not obf_60 (obf_1081) then
                            return;
                        end
                        obf_1083, obf_1084, obf_1085 = obf_58 (obf_1081);
                        obf_1082 = 2;
                    end
                    if (obf_1082 == (1369 - (213 + 1156))) then
                        if (not obf_1081 or obf_350 [obf_1081] or not obf_1081.Parent) then
                            return;
                        end
                        obf_350 [obf_1081] = true;
                        obf_1082 = 1;
                    end
                    if (obf_1082 == (10 - 6)) then
                        obf_1087 = (obf_1086 - obf_343).Magnitude;
                        if (obf_1087 < obf_349) then
                            local obf_1455 = 0;
                            while true do
                                if (obf_1455 == (899 - (142 + 757))) then
                                    obf_349 = obf_1087;
                                    obf_346 = obf_1081;
                                    obf_1455 = 1;
                                end
                                if (obf_1455 == (1 + 0)) then
                                    obf_347 = obf_1086;
                                    obf_348 = obf_1083;
                                    break;
                                end
                            end
                        end
                        break;
                    end
                end
            end
            obf_345 = 2;
        end
    end
end
local function
    obf_62 (obf_354, obf_355) local obf_356, obf_357, obf_358 = nil, nil, obf_355 or 900;
    for obf_745, obf_746 in ipairs (obf_5:GetTagged ("Mineshaft")) do
        local obf_747 = obf_13.visitedMines [obf_746];
        if (not obf_747 or (tick () >= obf_747)) then
            local obf_975 = obf_29 (obf_746);
            if obf_975 then
                local obf_1203 = 0;
                local obf_1204;
                while true do
                    if (obf_1203 == (1977 - (1053 + 924))) then
                        obf_1204 = (Vector3.new (obf_975.X, 0, obf_975.Z) - Vector3.new (obf_354.X, 0, obf_354.Z)).Magnitude;
                        if (obf_1204 < obf_358) then
                            obf_358 = obf_1204;
                            obf_356 = obf_746;
                            obf_357 = obf_975;
                        end
                        break;
                    end
                end
            end
        end
    end
    return obf_356, obf_357;
end
local function
    obf_63 (obf_359, obf_360, obf_361) if (obf_13.oreAvoidMobs and obf_35 (obf_360, 127 - 92)) then
        local obf_901 = 0;
        while true do
            if (obf_901 == (771 - (720 + 51))) then
                obf_13.skippedOres [obf_359] = tick () 25;
                obf_13.lastStatus = "Skipped ore (mob nearby)";
                obf_901 = 1;
            end
            if (obf_901 == (1 - 0)) then
                return false;
            end
        end
    end
    local obf_362 = obf_57 ();
    if not obf_362 then
        local obf_902 = 0;
        while true do
            if (obf_902 == (1083 - (286 + 797))) then
                obf_13.lastStatus = "No Pickaxe found!";
                return false;
            end
        end
    end
    obf_13.routePaused = true;
    local obf_364 = tonumber (obf_13.oreUnderDepth) or 12;
    local obf_365 = math.max (obf_360.Y - obf_364, - (43 - 31));
    local obf_366 = Vector3.new (obf_360.X, obf_365, obf_360.Z);
    obf_13.lastStatus = "Mining " ..tostring (obf_361 or obf_359.Name) .."...";
    obf_31 (obf_366, obf_13.flySpeed, 844 - (669 + 169));
    obf_13.holdPos = obf_366;
    obf_13.holdLookAt = obf_360;
    local obf_370 = obf_24 ();
    if obf_370 then
        local obf_903 = 0;
        while true do
            if (obf_903 == (0 - 0)) then
                obf_26 (true);
                obf_27 (true);
                obf_903 = 1;
            end
            if (obf_903 == (441 - (397 + 42))) then
                obf_370.AssemblyAngularVelocity = Vector3.zero;
                obf_370.CFrame = CFrame.new (obf_366, obf_360);
                break;
            end
            if (obf_903 == (1 + 0)) then
                obf_370.Anchored = false;
                obf_370.AssemblyLinearVelocity = Vector3.zero;
                obf_903 = 2;
            end
        end
    end
    task.wait (0.08 - 0);
    local obf_371 = nil;
    local obf_372 = os.clock ();
    local obf_373 = os.clock () 45;
    local obf_374 = false;
    while obf_19 () and (obf_13.activeMode == "OreFarm") and (os.clock () < obf_373) do
        if not obf_60 (obf_359) then
            break;
        end
        local obf_748 = obf_25 ();
        if (obf_748 and (obf_748.MaxHealth > (0 - 0)) and ((obf_748.Health / obf_748.MaxHealth) < (0.55 + 0))) then
            obf_13.skippedOres [obf_359] = tick () 30;
            obf_13.holdLookAt = nil;
            obf_13.holdPos = Vector3.new (obf_360.X, obf_13.flyHeight or 70, obf_360.Z);
            obf_13.lastStatus = "Low HP! Retreating to safe height...";
            task.wait 3;
            obf_374 = true;
            break;
        end
        if (obf_13.oreAvoidMobs and obf_35 (obf_360, 56 - 28)) then
            obf_13.skippedOres [obf_359] = tick () 25;
            obf_13.lastStatus = "Mob approached! Skipping ore...";
            obf_374 = true;
            break;
        end
        obf_13.holdPos = obf_366;
        local obf_750 = obf_57 ();
        if obf_750 then
            pcall (function
                () obf_750:Activate ();
            end
            );
            obf_56 ();
            if (obf_15.ToolService and obf_15.ToolService.Update) then
                pcall (function
                    () obf_15.ToolService.Update:Fire ({ "Swing", { obf_359}});
                end
                );
            end
        end
        local obf_751 = obf_59 (obf_359);
        if (obf_751 ~= nil) then
            if (obf_751 <= 0) then
                break;
            end
            if ((obf_371 == nil) or (obf_751 < obf_371)) then
                local obf_1214 = 0;
                while true do
                    if (obf_1214 == (0 + 0)) then
                        obf_371 = obf_751;
                        obf_372 = os.clock ();
                        break;
                    end
                end
            elseif ((os.clock () - obf_372) >= (16 - 10)) then
                obf_13.skippedOres [obf_359] = tick () 30;
                obf_374 = true;
                break;
            end
        elseif ((os.clock () - obf_372) >= (4 + 2)) then
            obf_13.skippedOres [obf_359] = tick () 30;
            obf_374 = true;
            break;
        end
        task.wait (1772.07 - (843 + 929));
    end
    if (not obf_374 and (os.clock () >= obf_373) and obf_60 (obf_359)) then
        obf_13.skippedOres [obf_359] = tick () 30;
    end
    obf_13.holdLookAt = nil;
    if (obf_13.oreCollectDrops and not obf_374 and not obf_33 ()) then
        local obf_905 = 0;
        while true do
            if (obf_905 == (262 - (30 + 232))) then
                task.wait (0.18 - 0);
                obf_51 (65, false, 8);
                break;
            end
        end
    end
    obf_13.holdPos = nil;
    obf_13.routePaused = false;
    return true;
end
local function
    obf_64 (obf_375, obf_376) local obf_377 = 0;
    local obf_378;
    local obf_379;
    local obf_380;
    local obf_381;
    local obf_382;
    local obf_383;
    while true do
        if (obf_377 == (782 - (55 + 722))) then
            if obf_378 then
                obf_13.routePos = obf_378;
            end
            obf_13.routePaused = false;
            break;
        end
        if (obf_377 == (1729 - (1165 + 561))) then
            for obf_1088 = 0, 8 do
                if (not obf_19 () or (obf_13.activeMode ~= "OreFarm")) then
                    break;
                end
                obf_28 (Vector3.new (obf_376.X + (obf_382.X * (82 + 8) * obf_1088), obf_379, obf_376.Z + (obf_382.Z * 90 * obf_1088)));
                task.wait (0.06);
            end
            task.wait (0.2 - 0);
            obf_383 = 0;
            obf_377 = 4;
        end
        if (1 == obf_377) then
            obf_380 = Vector3.new (obf_376.X, obf_379, obf_376.Z);
            obf_13.lastStatus = "Entering Mineshaft: " ..tostring (obf_375.Name);
            obf_31 (obf_380, obf_13.flySpeed, 111 - (95 + 10));
            obf_377 = 2;
        end
        if (obf_377 == (0 - 0)) then
            obf_378 = obf_13.routePos;
            obf_13.routePaused = true;
            obf_379 = obf_13.flyHeight or 70;
            obf_377 = 1;
        end
        if (obf_377 == (6 - 4)) then
            obf_13.holdPos = obf_380;
            obf_28 (obf_376);
            obf_381, obf_381, obf_382 = obf_30 ();
            obf_377 = 3;
        end
        if (obf_377 == (885 - (581 + 300))) then
            while obf_19 () and (obf_13.activeMode == "OreFarm") and (obf_383 < (1280 - (855 + 365))) do
                if (obf_13.oreCollectDrops and obf_34 ()) then
                    obf_47 (false);
                end
                local obf_1089, obf_1090, obf_1091 = obf_61 (obf_376, 3767 - 2267);
                if (not obf_1089 or not obf_1090) then
                    break;
                end
                if not obf_63 (obf_1089, obf_1090, obf_1091) then
                    break;
                end
                obf_383 + = 1 task.wait (0.03 + 0);
            end
            obf_13.visitedMines [obf_375] = tick () 90;
            obf_13.holdPos = nil;
            obf_377 = 5;
        end
    end
end
local function
    obf_65 (obf_384) obf_20 ("routeGlide");
    local obf_385, obf_386, obf_387, obf_388 = obf_30 ();
    local obf_389 = obf_24 ();
    if obf_389 then
        obf_13.routePos = Vector3.new (obf_389.Position.X, obf_13.flyHeight, obf_389.Position.Z);
    else obf_13.routePos = Vector3.new (obf_385.X, obf_13.flyHeight, obf_385.Z);
end
local obf_390 = 0;
obf_13.connections.routeGlide = obf_3.RenderStepped:Connect (function
    (obf_752) if (not obf_19 () or (obf_13.activeMode ~= obf_384)) then
        obf_20 ("routeGlide");
        return;
    end
    local obf_753 = obf_24 ();
    if not obf_753 then
        return;
    end
    if obf_13.holdPos then
        local obf_989 = 0;
        while true do
            if (2 == obf_989) then
                obf_753.AssemblyAngularVelocity = Vector3.zero;
                if (obf_13.holdLookAt and ((obf_13.holdLookAt - obf_13.holdPos).Magnitude > (286.1 - (156 + 130)))) then
                    obf_753.CFrame = CFrame.new (obf_13.holdPos, obf_13.holdLookAt);
                else obf_753.CFrame = CFrame.new (obf_13.holdPos);
            end
            obf_989 = 3;
        end
        if (obf_989 == (1 - 0)) then
            obf_753.Anchored = false;
            obf_753.AssemblyLinearVelocity = Vector3.zero;
            obf_989 = 2;
        end
        if (obf_989 == (0 + 0)) then
            obf_26 (true);
            obf_27 (true);
            obf_989 = 1;
        end
        if (obf_989 == (2 + 1)) then
            return;
        end
    end
end
if obf_13.routePaused then
    return;
end
obf_752 = math.min (math.max (obf_752 or 0, 69 - (10 + 59)), 0.05 + 0);
local obf_754 = math.max (tonumber (obf_13.flySpeed) or 1400, 1363 - (671 + 492));
local obf_755 = obf_13.routePos or Vector3.new (obf_753.Position.X, obf_13.flyHeight, obf_753.Position.Z);
local obf_756 = Vector3.new (obf_755.X + (obf_387.X * obf_754 * obf_752), obf_13.flyHeight, obf_755.Z + (obf_387.Z * obf_754 * obf_752));
local obf_757 = (Vector3.new (obf_756.X - obf_385.X, 0, obf_756.Z - obf_385.Z)):Dot (obf_387);
if (obf_757 >= obf_388) then
    obf_756 = Vector3.new (obf_385.X, obf_13.flyHeight, obf_385.Z);
    obf_13.visitedDungeons = setmetatable ({}, { __mode = "k"});
    obf_13.ignoredItems = setmetatable ({}, { __mode = "k"});
end
obf_13.routePos = obf_756;
obf_26 (true);
obf_27 (true);
obf_753.Anchored = false;
obf_753.AssemblyLinearVelocity = Vector3.zero;
obf_753.AssemblyAngularVelocity = Vector3.zero;
obf_753.CFrame = CFrame.new (obf_756, obf_756 + obf_387);
if ((os.clock () - obf_390) >= (1215.3 - (369 + 846))) then
    local obf_992 = 0;
    while true do
        if (obf_992 == (0 + 0)) then
            obf_390 = os.clock ();
            obf_28 (obf_756);
            break;
        end
    end
end
end
);
end
local function
    obf_66 () local obf_392 = obf_4:FindFirstChild ("Drill");
    if not obf_392 then
        return nil;
    end
    local obf_393 = obf_392:FindFirstChild ("FuelTouchPart", true);
    if (obf_393 and obf_393:IsA ("BasePart")) then
        return obf_393;
    end
    local obf_394 = obf_392:FindFirstChild ("Furnace", true);
    if (obf_394 and obf_394:IsA ("BasePart")) then
        return obf_394;
    end
    local obf_395 = obf_392:FindFirstChild ("FuelGauge", true) or obf_392.PrimaryPart;
    local obf_396, obf_397 = nil, math.huge;
    if obf_395 then
        for obf_993, obf_994 in ipairs (obf_392:GetDescendants ()) do
            if (obf_994:IsA ("BasePart") and obf_5:HasTag (obf_994, "WeldPart")) then
                local obf_1217 = (obf_994.Position - obf_395.Position).Magnitude;
                if (obf_1217 < obf_397) then
                    local obf_1343 = 0;
                    while true do
                        if (obf_1343 == (0 + 0)) then
                            obf_397 = obf_1217;
                            obf_396 = obf_994;
                            break;
                        end
                    end
                end
            end
        end
    end
    return obf_396 or obf_392:FindFirstChildWhichIsA ("BasePart", true);
end
local function
    obf_67 (obf_398) local obf_399 = 0;
    while true do
        if (obf_399 == (380 - (262 + 118))) then
            if (obf_398.Name == "FuelTouchPart") then
                return obf_398.CFrame * CFrame.new (0, 0.4 0, 0);
            elseif (obf_398.Name == "Furnace") then
                return obf_398.CFrame * CFrame.new (0, 1, 0 - 0);
            end
            return obf_398.CFrame * CFrame.new (0, 1.2 0, 0);
        end
    end
end
local function
    obf_68 (obf_400, obf_401) if (not obf_400 or not obf_400.Parent) then
        return false;
    end
    return pcall (function
        () if obf_400:IsA ("Model") then
            local obf_995 = 0;
            while true do
                if (0 == obf_995) then
                    obf_400:PivotTo (obf_401);
                    for obf_1344, obf_1345 in ipairs (obf_400:GetDescendants ()) do
                        if obf_1345:IsA ("BasePart") then
                            local obf_1456 = 0;
                            while true do
                                if (obf_1456 == 0) then
                                    obf_1345.AssemblyLinearVelocity = Vector3.zero;
                                    obf_1345.AssemblyAngularVelocity = Vector3.zero;
                                    break;
                                end
                            end
                        end
                    end
                    break;
                end
            end
        elseif obf_400:IsA ("BasePart") then
            local obf_1218 = 0;
            while true do
                if (obf_1218 == (0 - 0)) then
                    obf_400.CFrame = obf_401;
                    obf_400.AssemblyLinearVelocity = Vector3.zero;
                    obf_1218 = 1;
                end
                if (obf_1218 == (177 - (50 + 126))) then
                    obf_400.AssemblyAngularVelocity = Vector3.zero;
                    break;
                end
            end
        end
    end
    );
end
local function
    obf_69 (obf_402) if (not obf_402 or not obf_402.Parent) then
        return false;
    end
    if obf_5:HasTag (obf_402, "ShopItem") then
        return false;
    end
    if obf_402:IsA ("Tool") then
        return false;
    end
    local obf_403 = string.lower (tostring (obf_402:GetAttribute ("Class") or ""));
    if ((obf_403 == "pickaxe") or (obf_403 == "sword") or (obf_403 == "gun") or (obf_403 == "armor")) then
        return false;
    end
    local obf_404 = obf_402:GetAttribute ("Fuel");
    if ((typeof (obf_404) == "number") and (obf_404 > (0 - 0))) then
        return true;
    end
    local obf_405 = tostring (obf_402:GetAttribute ("Category") or "");
    if ((obf_405 == "Corpse") or (obf_405 == "Fuel")) then
        return true;
    end
    local obf_406 = obf_402.Name;
    if ((obf_406 == "GasCan") or (obf_406 == "Ore_Coal") or (obf_406 == "Ore_VoidCoal") or (obf_406 == "PropaneTank")) then
        return true;
    end
    return false;
end
local function
    obf_70 (obf_407) local obf_408 = obf_66 ();
    if (not obf_408 or not obf_407 or not obf_407.Parent) then
        return false;
    end
    local obf_409 = obf_67 (obf_408);
    obf_68 (obf_407, obf_409);
    task.wait (0.08 + 0);
    obf_68 (obf_407, obf_408.CFrame);
    task.wait (0.08 + 0);
    local obf_410 = false;
    if obf_15.DragService then
        obf_410 = pcall (function
            () obf_15.DragService:Request (obf_407);
            task.wait (0.12 - 0);
            obf_68 (obf_407, obf_408.CFrame);
            task.wait (0.1);
            obf_15.DragService:Cancel ();
        end
        ) or obf_410;
    end
    if obf_15.InteractionService then
        obf_410 = pcall (function
            () obf_15.InteractionService:Interact (obf_407);
        end
        ) or obf_410;
    end
    return obf_410;
end
local function
    obf_71 (obf_411) if (not obf_411 or not obf_411:IsA ("Tool") or obf_40 (obf_411)) then
        return false;
    end
    local obf_412 = obf_411:GetAttribute ("Fuel");
    if ((typeof (obf_412) == "number") and (obf_412 > (1413 - (1233 + 180)))) then
        return true;
    end
    local obf_413 = tostring (obf_411:GetAttribute ("Category") or "");
    if ((obf_413 == "Fuel") or (obf_413 == "Corpse")) then
        return true;
    end
    local obf_414 = obf_411.Name;
    if ((obf_414 == "GasCan") or (obf_414 == "Ore_Coal") or (obf_414 == "Ore_VoidCoal") or (obf_414 == "PropaneTank") or (obf_414 == "Stool")) then
        return true;
    end
    return false;
end
local function
    obf_72 (obf_415) local obf_416 = obf_4:FindFirstChild ("Drill");
    if (not obf_416 or not obf_15.DragService) then
        return 0;
    end
    local obf_417 = tonumber (obf_416:GetAttribute ("Fuel")) or 0;
    local obf_418 = math.max (tonumber (obf_416:GetAttribute ("MaxFuel")) or 100, 1422 - (107 + 1314));
    local obf_419 = math.clamp ((tonumber (obf_13.fuelThreshold) or (40 + 45)) / 100, 0.1 0, 0.99 - 0);
    if (not obf_415 and (obf_417 >= (obf_418 * obf_419))) then
        return 0;
    end
    local obf_420 = obf_4:FindFirstChild ("Items");
    if not obf_420 then
        return 0;
    end
    local obf_421 = obf_24 ();
    local obf_422 = obf_66 ();
    local obf_423 = (obf_421 and obf_421.Position) or (obf_422 and obf_422.Position) or Vector3.zero;
    local obf_424 = math.clamp (tonumber (obf_13.fuelRange) or 1200, 100, 52 + 2948);
    local obf_425 = {};
    for obf_764, obf_765 in ipairs (obf_420:GetChildren ()) do
        if obf_69 (obf_765) then
            local obf_996 = obf_29 (obf_765);
            if obf_996 then
                local obf_1219 = (obf_996 - obf_423).Magnitude;
                if (obf_1219 <= obf_424) then
                    table.insert (obf_425, { item = obf_765, dist = obf_1219});
                end
            end
        end
    end
    table.sort (obf_425, function
        (obf_766, obf_767) return obf_766.dist < obf_767.dist;
    end
    );
    local obf_426 = 0;
    for obf_768, obf_769 in ipairs (obf_425) do
        if not obf_19 () then
            break;
        end
        obf_417 = tonumber (obf_416:GetAttribute ("Fuel")) or 0;
        if (obf_417 >= (obf_418 * (0.98 + 0))) then
            break;
        end
        if (obf_769.item and obf_769.item.Parent) then
            if obf_70 (obf_769.item) then
                obf_426 + = 1
            end
            task.wait (0.18 - 0);
        end
    end
    obf_417 = tonumber (obf_416:GetAttribute ("Fuel")) or 0;
    if ((obf_417 < (obf_418 * (0.98 + 0))) and obf_422) then
        for obf_997 = 1, 20 do
            if not obf_19 () then
                break;
            end
            obf_417 = tonumber (obf_416:GetAttribute ("Fuel")) or 0;
            if (obf_417 >= (obf_418 * (0.98 - 0))) then
                break;
            end
            local obf_998 = nil;
            local obf_999 = obf_23 ();
            local obf_1000 = obf_9 and obf_9:FindFirstChildOfClass ("Backpack");
            for obf_1092, obf_1093 in ipairs ({ obf_999, obf_1000}) do
                if obf_1093 then
                    for obf_1346, obf_1347 in ipairs (obf_1093:GetChildren ()) do
                        if obf_71 (obf_1347) then
                            obf_998 = obf_1347;
                            break;
                        end
                    end
                end
                if obf_998 then
                    break;
                end
            end
            if not obf_998 then
                break;
            end
            local obf_1001 = {};
            for obf_1094, obf_1095 in ipairs (obf_420:GetChildren ()) do
                obf_1001 [obf_1095] = true;
            end
            if not obf_41 (obf_998) then
                break;
            end
            task.wait (778.15 - (454 + 324));
            local obf_1002 = nil;
            for obf_1097, obf_1098 in ipairs (obf_420:GetChildren ()) do
                if (not obf_1001 [obf_1098] and obf_69 (obf_1098)) then
                    obf_1002 = obf_1098;
                    break;
                end
            end
            if (obf_1002 and obf_1002.Parent) then
                if obf_70 (obf_1002) then
                    obf_426 + = 1
                end
            end
            task.wait (0.18 + 0);
        end
    end
    return obf_426;
end
local function
    obf_73 () local obf_427 = 0;
    while true do
        if (obf_427 == (17 - (12 + 5))) then
            obf_20 ("autoFuel");
            if not obf_13.autoFuel then
                return;
            end
            obf_427 = 1;
        end
        if (obf_427 == (385 - (328 + 56))) then
            obf_13.connections.autoFuel = obf_3.Heartbeat:Connect (function
                () local obf_1099 = 0;
                while true do
                    if (obf_1099 == (513 - (433 + 79))) then
                        obf_13.lastFuelTick = tick ();
                        obf_13.fuelBusy = true;
                        obf_1099 = 2;
                    end
                    if (obf_1099 == (4 - 2)) then
                        task.spawn (function
                            () local obf_1401 = 0;
                            while true do
                                if (obf_1401 == (0 + 0)) then
                                    pcall (obf_72, false);
                                    obf_13.fuelBusy = false;
                                    break;
                                end
                            end
                        end
                        );
                        break;
                    end
                    if (obf_1099 == (1093 - (277 + 816))) then
                        if (not obf_19 () or not obf_13.autoFuel) then
                            obf_20 ("autoFuel");
                            return;
                        end
                        if (obf_13.fuelBusy or ((tick () - (obf_13.lastFuelTick or (0 + 0))) < (4.2 - 3))) then
                            return;
                        end
                        obf_1099 = 1;
                    end
                end
            end
            );
            break;
        end
    end
end
local function
    obf_74 () obf_13.activeMode = "None";
    obf_13.routePaused = false;
    obf_13.holdPos = nil;
    obf_13.holdLookAt = nil;
    obf_13.inDungeon = false;
    obf_20 ("routeGlide");
    obf_20 ("farmWorker");
    obf_27 (false);
    if not obf_13.noclip then
        obf_26 (false);
    end
    obf_13.lastStatus = "Idle";
end
local function
    obf_75 (obf_434) obf_74 ();
    if (game.PlaceId ~= obf_12) then
        local obf_908 = 0;
        while true do
            if (obf_908 == 0) then
                if obf_16 then
                    obf_16:Notify ("Please enter the mining map first!", 1 + 3);
                end
                return;
            end
        end
    end
    local obf_435 = obf_24 ();
    if obf_435 then
        obf_13.startPosSaved = obf_435.Position;
    end
    obf_13.activeMode = obf_434;
    obf_13.lastStatus = "Running: " ..obf_434;
    obf_65 (obf_434);
    obf_13.connections.farmWorker = task.spawn (function
        () while obf_19 () and (obf_13.activeMode == obf_434) do
            local obf_911, obf_912 = pcall (function
                () local obf_1004 = 0;
                local obf_1005;
                while true do
                    if (obf_1004 == (906 - (76 + 829))) then
                        if not obf_1005 then
                            return;
                        end
                        if (obf_434 == "LootFarm") then
                            local obf_1402 = 0;
                            local obf_1403;
                            while true do
                                if (obf_1402 == (4 - 3)) then
                                    if (obf_13.enterDungeons and not obf_33 ()) then
                                        local obf_1550, obf_1551 = obf_53 (obf_1005.Position, 1690 - 790);
                                        if (obf_1550 and obf_1551 and obf_54 (obf_1550, false)) then
                                            obf_55 (obf_1550, obf_1551);
                                            return;
                                        end
                                    end
                                    break;
                                end
                                if (obf_1402 == (0 - 0)) then
                                    obf_1403 = obf_51 (obf_13.lootRange, false, 18 + 12);
                                    if ((obf_1403 > (0 + 0)) and obf_34 ()) then
                                        local obf_1552 = 0;
                                        while true do
                                            if (obf_1552 == (0 - 0)) then
                                                obf_47 (false);
                                                return;
                                            end
                                        end
                                    end
                                    obf_1402 = 1;
                                end
                            end
                        elseif (obf_434 == "ScrapFarm") then
                            local obf_1486 = obf_51 (obf_13.lootRange, true, 1928 - (41 + 1857));
                            if ((obf_1486 > (0 + 0)) and obf_33 ()) then
                                local obf_1532 = 0;
                                local obf_1533;
                                while true do
                                    if (obf_1532 == (2 - 1)) then
                                        obf_47 (true);
                                        obf_13.dumpMode = obf_1533;
                                        break;
                                    end
                                    if (obf_1532 == (1470 - (1219 + 251))) then
                                        obf_1533 = obf_13.dumpMode;
                                        obf_13.dumpMode = "Dump on Shredder";
                                        obf_1532 = 1;
                                    end
                                end
                            end
                        elseif (obf_434 == "OreFarm") then
                            local obf_1534 = 0;
                            local obf_1535;
                            local obf_1536;
                            local obf_1537;
                            while true do
                                if (obf_1534 == (1671 - (1231 + 440))) then
                                    if obf_13.oreJoinMines then
                                        local obf_1573, obf_1574 = obf_62 (obf_1005.Position, 2674 - (1111 + 663));
                                        if (obf_1573 and obf_1574) then
                                            local obf_1588 = 0;
                                            while true do
                                                if (obf_1588 == (1579 - (874 + 705))) then
                                                    obf_64 (obf_1573, obf_1574);
                                                    return;
                                                end
                                            end
                                        end
                                    end
                                    obf_1535, obf_1536, obf_1537 = obf_61 (obf_1005.Position, 210 + 1290);
                                    obf_1534 = 1;
                                end
                                if (obf_1534 == (2 - 1)) then
                                    if (obf_1535 and obf_1536) then
                                        obf_63 (obf_1535, obf_1536, obf_1537);
                                        if (obf_13.oreCollectDrops and obf_34 ()) then
                                            obf_47 (false);
                                        end
                                    end
                                    break;
                                end
                            end
                        end
                        break;
                    end
                    if (obf_1004 == (0 + 0)) then
                        if obf_34 () then
                            obf_47 (false);
                            return;
                        end
                        obf_1005 = obf_24 ();
                        obf_1004 = 1;
                    end
                end
            end
            );
            if not obf_911 then
                obf_13.routePaused = false;
                obf_13.holdPos = nil;
                obf_13.holdLookAt = nil;
                obf_13.lastStatus = "Err: " ..tostring (obf_912):sub (1, 2 + 58);
            end
            task.wait (679.15 - (642 + 37));
        end
    end
    );
end
local function
    obf_76 (obf_439) local obf_440 = math.max (tonumber (obf_13.auraInterval) or (0.35 + 0), 0.15 - 0);
    if not obf_13.syncServerSwing then
        return obf_440;
    end
    local obf_441 = (obf_439 and tonumber (obf_439:GetAttribute ("AttackSpeed"))) or nil;
    if (obf_441 and (obf_441 > (0.2 + 0)) and (obf_441 <= (25 - 15))) then
        return math.clamp (((1 + 0) / obf_441) * (454.85 - (233 + 221)), 0.18 0, 0.65 + 0);
    end
    return obf_440;
end
local function
    obf_77 () if not obf_13._auraUnderActive then
        return;
    end
    obf_13._auraUnderActive = false;
    obf_13._auraTarget = nil;
    local obf_444 = obf_24 ();
    if obf_444 then
        local obf_913 = 0;
        local obf_914;
        while true do
            if (obf_913 == (1 + 0)) then
                obf_444.AssemblyLinearVelocity = Vector3.zero;
                break;
            end
            if (obf_913 == (805 - (266 + 539))) then
                obf_914 = obf_13._auraReturnPos;
                if obf_914 then
                    obf_444.CFrame = CFrame.new (obf_444.Position.X, math.max (obf_914.Y 2, obf_444.Position.Y + (tonumber (obf_13.auraUnderDepth) or (1234 - (636 + 589))) + (6 - 3)), obf_444.Position.Z);
                else obf_444.CFrame = CFrame.new (obf_444.Position + Vector3.new (0, (tonumber (obf_13.auraUnderDepth) or (8 + 1)) 3, 1015 - (657 + 358)));
            end
            obf_913 = 1;
        end
    end
end
obf_13._auraReturnPos = nil;
if not obf_13.noclip then
    obf_26 (false);
end
end
local function
    obf_78 () obf_20 ("killAura");
    obf_20 ("killAuraUnder");
    if not obf_13.killAura then
        local obf_915 = 0;
        while true do
            if (obf_915 == (0 - 0)) then
                obf_77 ();
                return;
            end
        end
    end
    obf_13.connections.killAuraUnder = obf_3.RenderStepped:Connect (function
        () if (not obf_19 () or not obf_13.killAura) then
            obf_20 ("killAuraUnder");
            obf_77 ();
            return;
        end
        if (not obf_13.auraUnderground or (obf_13.activeMode ~= "None") or obf_13.holdPos) then
            local obf_1006 = 0;
            while true do
                if (obf_1006 == 0) then
                    if obf_13._auraUnderActive then
                        obf_77 ();
                    end
                    return;
                end
            end
        end
        local obf_770 = obf_13._auraTarget;
        local obf_771 = obf_770 and obf_770.Parent and obf_770:FindFirstChildOfClass ("Humanoid");
        local obf_772 = obf_770 and obf_770.Parent and (obf_770:FindFirstChild ("HumanoidRootPart") or obf_770:FindFirstChild ("Head") or obf_770.PrimaryPart or obf_770:FindFirstChildWhichIsA ("BasePart"));
        local obf_773 = obf_24 ();
        if (not obf_773 or not obf_770 or not obf_771 or (obf_771.Health <= (0 + 0)) or not obf_772) then
            local obf_1007 = 0;
            while true do
                if (obf_1007 == (0 - 0)) then
                    if obf_13._auraUnderActive then
                        obf_77 ();
                    end
                    return;
                end
            end
        end
        if not obf_13._auraUnderActive then
            obf_13._auraReturnPos = obf_773.Position;
            obf_13._auraUnderActive = true;
        end
        obf_26 (true);
        local obf_774 = math.clamp (tonumber (obf_13.auraUnderDepth) or 9, 5, 13 + 5);
        local obf_775 = Vector3.new (obf_772.Position.X, obf_772.Position.Y - obf_774, obf_772.Position.Z);
        obf_773.AssemblyLinearVelocity = Vector3.zero;
        obf_773.AssemblyAngularVelocity = Vector3.zero;
        obf_773.CFrame = CFrame.lookAt (obf_775, obf_772.Position);
    end
    );
    obf_13.connections.killAura = task.spawn (function
        () while obf_19 () and obf_13.killAura do
            local obf_916 = 0;
            while true do
                if (obf_916 == (0 - 0)) then
                    pcall (function
                        () local obf_1281 = obf_24 ();
                        if not obf_1281 then
                            return;
                        end
                        local obf_1282 = obf_13._auraReturnPos or obf_1281.Position;
                        local obf_1283, obf_1284 = nil, obf_13.auraRange;
                        local obf_1285 = {};
                        local obf_1286 = {};
                        local function
                            obf_1287 (obf_1352) local obf_1353 = 0;
                            local obf_1354;
                            local obf_1355;
                            while true do
                                if (obf_1353 == (6 - 3)) then
                                    if (obf_1355 and (obf_1355.Health > (0 + 0))) then
                                        local obf_1538 = 0;
                                        local obf_1539;
                                        while true do
                                            if (obf_1538 == (0 - 0)) then
                                                obf_1539 = obf_1352:FindFirstChild ("HumanoidRootPart") or obf_1352:FindFirstChild ("Head") or obf_1352:FindFirstChildWhichIsA ("BasePart");
                                                if obf_1539 then
                                                    local obf_1575 = 0;
                                                    local obf_1576;
                                                    while true do
                                                        if (0 == obf_1575) then
                                                            obf_1576 = (obf_1539.Position - obf_1282).Magnitude;
                                                            if (obf_1576 <= obf_13.auraRange) then
                                                                table.insert (obf_1285, obf_1352);
                                                                if (obf_1576 < obf_1284) then
                                                                    obf_1284 = obf_1576;
                                                                    obf_1283 = obf_1352;
                                                                end
                                                            end
                                                            break;
                                                        end
                                                    end
                                                end
                                                break;
                                            end
                                        end
                                    end
                                    break;
                                end
                                if (obf_1353 == (1 - 0)) then
                                    if obf_1:GetPlayerFromCharacter (obf_1352) then
                                        return;
                                    end
                                    obf_1354 = string.lower (tostring (obf_1352:GetAttribute ("RealName") or obf_1352.Name or ""));
                                    obf_1353 = 2;
                                end
                                if (obf_1353 == (0 + 0)) then
                                    if (not obf_1352 or not obf_1352:IsA ("Model") or obf_1286 [obf_1352]) then
                                        return;
                                    end
                                    obf_1286 [obf_1352] = true;
                                    obf_1353 = 1;
                                end
                                if (obf_1353 == (3 - 1)) then
                                    if (obf_1354:find ("companion", 1, true) or obf_1354:find ("merchant", 1, true) or obf_1354:find ("trader", 1, true)) then
                                        return;
                                    end
                                    obf_1355 = obf_1352:FindFirstChildOfClass ("Humanoid");
                                    obf_1353 = 3;
                                end
                            end
                        end
                        local obf_1288 = obf_4:FindFirstChild ("Npc");
                        if obf_1288 then
                            for obf_1457, obf_1458 in ipairs (obf_1288:GetChildren ()) do
                                obf_1287 (obf_1458);
                            end
                        end
                        for obf_1356, obf_1357 in ipairs (obf_5:GetTagged ("NpcManager")) do
                            local obf_1358 = (obf_1357:IsA ("Model") and obf_1357) or obf_1357:FindFirstAncestorOfClass ("Model");
                            if obf_1358 then
                                obf_1287 (obf_1358);
                            end
                        end
                        obf_13._auraTarget = obf_1283;
                        if not obf_1283 then
                            if obf_13._auraUnderActive then
                                obf_77 ();
                            end
                            return;
                        end
                        local obf_1290 = nil;
                        if (obf_15.ToolService and obf_15.ToolService.Update) then
                            local obf_1404 = obf_23 ();
                            local obf_1405 = obf_1404 and obf_1404:FindFirstChildOfClass ("Tool");
                            obf_1290 = obf_1405;
                            if obf_1405 then
                                local obf_1488 = 0;
                                while true do
                                    if (obf_1488 == 0) then
                                        pcall (function
                                            () if (obf_1405:GetAttribute ("Range") ~= nil) then
                                                obf_1405:SetAttribute ("Range", 31217 - (841 + 376));
                                            end
                                        end
                                        );
                                        pcall (function
                                            () obf_1405:Activate ();
                                        end
                                        );
                                        break;
                                    end
                                end
                            end
                            obf_56 ();
                            local obf_1406 = ((# obf_1285 > (0 - 0)) and obf_1285) or { obf_1283};
                            obf_15.ToolService.Update:Fire ({ "Swing", obf_1406});
                        end
                        obf_13._lastAuraWait = obf_76 (obf_1290);
                    end
                    );
                    task.wait (obf_13._lastAuraWait or math.max (tonumber (obf_13.auraInterval) or (859.35 - (464 + 395)), 0.15 - 0));
                    break;
                end
            end
        end
        obf_77 ();
    end
    );
end
local function
    obf_79 (obf_448) local obf_449 = 0;
    local obf_450;
    local obf_451;
    while true do
        if (obf_449 == (0 + 0)) then
            if (not obf_448 or not obf_448:IsA ("Tool")) then
                return false;
            end
            obf_450 = string.lower (tostring (obf_448:GetAttribute ("Class") or ""));
            obf_449 = 1;
        end
        if (obf_449 == (838 - (467 + 370))) then
            obf_451 = string.lower (obf_448.Name);
            return (obf_448:GetAttribute ("Ammo") ~= nil) or (obf_450 == "gun") or (obf_451:find ("rifle", 1, true) ~= nil) or (obf_451:find ("shotgun", 1, true) ~= nil) or (obf_451:find ("revolver", 1, true) ~= nil) or (obf_451:find ("pistol", 1, true) ~= nil) or (obf_451:find ("rpg", 1, true) ~= nil) or (obf_451:find ("blackhole", 1, true) ~= nil);
        end
    end
end
local function
    obf_80 (obf_452) local obf_453 = 0;
    local obf_454;
    local obf_455;
    while true do
        if (obf_453 == (1070 - (728 + 340))) then
            if (obf_455 and obf_455:IsA ("ValueBase") and (typeof (obf_455.Value) == "number")) then
                return obf_455.Value;
            end
            return nil;
        end
        if (obf_453 == (0 + 0)) then
            if not obf_452 then
                return nil;
            end
            obf_454 = obf_452:GetAttribute ("Ammo");
            obf_453 = 1;
        end
        if (obf_453 == (2 - 1)) then
            if (typeof (obf_454) == "number") then
                return obf_454;
            end
            obf_455 = obf_452:FindFirstChild ("Ammo");
            obf_453 = 2;
        end
    end
end
local function
    obf_81 (obf_456) if (obf_13._isReloading or not obf_456) then
        return false;
    end
    obf_13._isReloading = true;
    task.spawn (function
        () local obf_780 = 0;
        local obf_781;
        local obf_782;
        while true do
            if (obf_780 == (522 - (150 + 370))) then
                obf_782 = os.clock ();
                while obf_19 () and ((os.clock () - obf_782) < obf_781) do
                    local obf_1223 = obf_80 (obf_456);
                    if ((obf_1223 ~= nil) and (obf_1223 > 0)) then
                        break;
                    end
                    task.wait (1282.03 - (74 + 1208));
                end
                obf_780 = 3;
            end
            if (obf_780 == 3) then
                obf_13._isReloading = false;
                break;
            end
            if (obf_780 == (1811 - (1564 + 246))) then
                if not obf_13.fastReload then
                    pcall (function
                        () local obf_1359 = game:GetService ("VirtualInputManager");
                        if obf_1359 then
                            local obf_1459 = 0;
                            while true do
                                if (obf_1459 == 1) then
                                    obf_1359:SendKeyEvent (false, Enum.KeyCode.R, false, game);
                                    break;
                                end
                                if (0 == obf_1459) then
                                    obf_1359:SendKeyEvent (true, Enum.KeyCode.R, false, game);
                                    task.wait (0.05 - 0);
                                    obf_1459 = 1;
                                end
                            end
                        end
                    end
                    );
                end
                obf_781 = (obf_13.fastReload and (390.18 - (14 + 376))) or (1.5 - 0);
                obf_780 = 2;
            end
            if (obf_780 == (46 - (45 + 1))) then
                pcall (function
                    () if (obf_15.ToolService and obf_15.ToolService.Update) then
                        local obf_1360 = 0;
                        while true do
                            if (obf_1360 == (1990 - (1282 + 708))) then
                                obf_15.ToolService.Update:Fire ({ "Reload", obf_456});
                                obf_15.ToolService.Update:Fire ({ "Reload"});
                                break;
                            end
                        end
                    end
                end
                );
                pcall (function
                    () if obf_14 then
                        local obf_1361 = 0;
                        local obf_1362;
                        while true do
                            if (obf_1361 == (1170 - (943 + 227))) then
                                obf_1362 = obf_14.GetController ("ToolController");
                                if (obf_1362 and obf_1362.ActiveTool) then
                                    local obf_1540 = 0;
                                    local obf_1541;
                                    while true do
                                        if (1 == obf_1540) then
                                            if (type (obf_1541.Reload) == "function") then
                                                obf_1541:Reload ();
                                            elseif (type (obf_1541.reload) == "function") then
                                                obf_1541:reload ();
                                            end
                                            break;
                                        end
                                        if (obf_1540 == (0 + 0)) then
                                            obf_1541 = obf_1362.ActiveTool;
                                            if obf_13.fastReload then
                                                local obf_1577 = 0;
                                                while true do
                                                    if (obf_1577 == (0 - 0)) then
                                                        if (obf_1541.ReloadTime ~= nil) then
                                                            obf_1541.ReloadTime = 0;
                                                        end
                                                        if (obf_1541.ReloadDuration ~= nil) then
                                                            obf_1541.ReloadDuration = 0;
                                                        end
                                                        obf_1577 = 1;
                                                    end
                                                    if (1 == obf_1577) then
                                                        if (obf_1541.Reloading ~= nil) then
                                                            obf_1541.Reloading = false;
                                                        end
                                                        if (obf_1541._reloading ~= nil) then
                                                            obf_1541._reloading = false;
                                                        end
                                                        break;
                                                    end
                                                end
                                            end
                                            obf_1540 = 1;
                                        end
                                    end
                                end
                                break;
                            end
                        end
                    end
                end
                );
                obf_780 = 1;
            end
        end
    end
    );
    return true;
end
local function
    obf_82 (obf_458) if (not obf_458 or not obf_79 (obf_458)) then
        return;
    end
    local obf_459 = obf_13.zeroSpread == true;
    local obf_460 = obf_13.fastReload == true;
    if (not obf_459 and not obf_460) then
        return;
    end
    pcall (function
        () if obf_459 then
            local obf_1011 = 0;
            while true do
                if (obf_1011 == (3 - 1)) then
                    if (obf_458:GetAttribute ("MaxSpread") ~= nil) then
                        obf_458:SetAttribute ("MaxSpread", 1667 - (586 + 1081));
                    end
                    break;
                end
                if (obf_1011 == (27 - (10 + 17))) then
                    if (obf_458:GetAttribute ("Spread") ~= nil) then
                        obf_458:SetAttribute ("Spread", 0 + 0);
                    end
                    if (obf_458:GetAttribute ("Inaccuracy") ~= nil) then
                        obf_458:SetAttribute ("Inaccuracy", 0);
                    end
                    obf_1011 = 1;
                end
                if (obf_1011 == (1 - 0)) then
                    if (obf_458:GetAttribute ("Recoil") ~= nil) then
                        obf_458:SetAttribute ("Recoil", 1908 - (242 + 1666));
                    end
                    if (obf_458:GetAttribute ("MinSpread") ~= nil) then
                        obf_458:SetAttribute ("MinSpread", 0 + 0);
                    end
                    obf_1011 = 2;
                end
            end
        end
        if obf_460 then
            local obf_1012 = 0;
            while true do
                if (obf_1012 == (942 - (850 + 90))) then
                    if (obf_458:GetAttribute ("BulletSpeed") ~= nil) then
                        obf_458:SetAttribute ("BulletSpeed", 17512 - 7513);
                    end
                    break;
                end
                if (obf_1012 == (1390 - (360 + 1030))) then
                    if (obf_458:GetAttribute ("ReloadTime") ~= nil) then
                        obf_458:SetAttribute ("ReloadTime", 0 + 0);
                    end
                    if (obf_458:GetAttribute ("ReloadDuration") ~= nil) then
                        obf_458:SetAttribute ("ReloadDuration", 0 + 0);
                    end
                    obf_1012 = 1;
                end
                if (obf_1012 == (2 - 1)) then
                    if (obf_458:GetAttribute ("ReloadSpeed") ~= nil) then
                        obf_458:SetAttribute ("ReloadSpeed", 0 - 0);
                    end
                    if (obf_458:GetAttribute ("ReloadCooldown") ~= nil) then
                        obf_458:SetAttribute ("ReloadCooldown", 0);
                    end
                    obf_1012 = 2;
                end
            end
        end
    end
    );
    pcall (function
        () for obf_917, obf_918 in ipairs (obf_458:GetDescendants ()) do
            if (obf_918:IsA ("NumberValue") or obf_918:IsA ("IntValue")) then
                local obf_1105 = string.lower (obf_918.Name);
                if (obf_459 and (obf_1105:find ("spread", 1, true) or obf_1105:find ("inaccuracy", 1, true) or obf_1105:find ("recoil", 1, true))) then
                    obf_918.Value = 0;
                elseif (obf_460 and (obf_1105:find ("reload", 1, true))) then
                    obf_918.Value = 0;
                end
            end
        end
    end
    );
    pcall (function
        () if obf_14 then
            local obf_1013 = obf_14.GetController ("ToolController");
            if (obf_1013 and obf_1013.ActiveTool and (typeof (obf_1013.ActiveTool) == "table")) then
                local obf_1224 = obf_1013.ActiveTool;
                if obf_459 then
                    if (obf_1224.Spread ~= nil) then
                        obf_1224.Spread = 0;
                    end
                    if (obf_1224.MinSpread ~= nil) then
                        obf_1224.MinSpread = 0;
                    end
                    if (obf_1224.MaxSpread ~= nil) then
                        obf_1224.MaxSpread = 0;
                    end
                    if (obf_1224.Inaccuracy ~= nil) then
                        obf_1224.Inaccuracy = 0;
                    end
                    if (obf_1224.CurrentSpread ~= nil) then
                        obf_1224.CurrentSpread = 0;
                    end
                    if (obf_1224.SpreadAngle ~= nil) then
                        obf_1224.SpreadAngle = Vector2.new (0, 0 - 0);
                    end
                    if (obf_1224.Recoil ~= nil) then
                        obf_1224.Recoil = 0;
                    end
                end
                if obf_460 then
                    if (obf_1224.ReloadTime ~= nil) then
                        obf_1224.ReloadTime = 0;
                    end
                    if (obf_1224.ReloadDuration ~= nil) then
                        obf_1224.ReloadDuration = 0;
                    end
                    if (obf_1224.ReloadSpeed ~= nil) then
                        obf_1224.ReloadSpeed = 0;
                    end
                    if (obf_1224.BulletSpeed ~= nil) then
                        obf_1224.BulletSpeed = 9999;
                    end
                end
                for obf_1293, obf_1294 in ipairs ({ "Config", "_config"}) do
                    local obf_1295 = 0;
                    local obf_1296;
                    while true do
                        if (obf_1295 == (0 + 0)) then
                            obf_1296 = obf_1224 [obf_1294];
                            if (typeof (obf_1296) == "table") then
                                if obf_459 then
                                    if (obf_1296.Spread ~= nil) then
                                        obf_1296.Spread = 0;
                                    end
                                    if (obf_1296.MinSpread ~= nil) then
                                        obf_1296.MinSpread = 0;
                                    end
                                    if (obf_1296.MaxSpread ~= nil) then
                                        obf_1296.MaxSpread = 0;
                                    end
                                    if (obf_1296.Inaccuracy ~= nil) then
                                        obf_1296.Inaccuracy = 0;
                                    end
                                    if (obf_1296.SpreadAngle ~= nil) then
                                        obf_1296.SpreadAngle = 0;
                                    end
                                end
                                if obf_460 then
                                    local obf_1553 = 0;
                                    while true do
                                        if (obf_1553 == (0 + 0)) then
                                            if (obf_1296.ReloadTime ~= nil) then
                                                obf_1296.ReloadTime = 0;
                                            end
                                            if (obf_1296.ReloadDuration ~= nil) then
                                                obf_1296.ReloadDuration = 0;
                                            end
                                            obf_1553 = 1;
                                        end
                                        if (obf_1553 == (1 + 0)) then
                                            if (obf_1296.ReloadSpeed ~= nil) then
                                                obf_1296.ReloadSpeed = 0;
                                            end
                                            if (obf_1296.BulletSpeed ~= nil) then
                                                obf_1296.BulletSpeed = 9999;
                                            end
                                            break;
                                        end
                                    end
                                end
                            end
                            break;
                        end
                    end
                end
            end
        end
    end
    );
end
local function
    obf_83 (obf_461) local obf_462 = 0;
    local obf_463;
    while true do
        if (obf_462 == (2 - 1)) then
            if (obf_463:find ("iron", 1, true) or obf_463:find ("stone", 1, true) or obf_463:find ("golem", 1, true) or obf_463:find ("rock", 1, true) or obf_463:find ("metal", 1, true) or obf_463:find ("armor", 1, true)) then
                return true;
            end
            for obf_1106, obf_1107 in ipairs (obf_461:GetDescendants ()) do
                if obf_1107:IsA ("BasePart") then
                    local obf_1297 = 0;
                    local obf_1298;
                    while true do
                        if (obf_1297 == (0 - 0)) then
                            obf_1298 = obf_1107.Material;
                            if ((obf_1298 == Enum.Material.Metal) or (obf_1298 == Enum.Material.CorrodedMetal) or (obf_1298 == Enum.Material.DiamondPlate) or (obf_1298 == Enum.Material.Rock) or (obf_1298 == Enum.Material.Slate) or (obf_1298 == Enum.Material.Granite)) then
                                return true;
                            end
                            break;
                        end
                    end
                end
            end
            obf_462 = 2;
        end
        if (obf_462 == (7 - 5)) then
            return false;
        end
        if (obf_462 == (0 - 0)) then
            if not obf_461 then
                return false;
            end
            obf_463 = string.lower (tostring (obf_461:GetAttribute ("RealName") or "") .." " ..tostring (obf_461.Name or ""));
            obf_462 = 1;
        end
    end
end
local function
    obf_84 (obf_464) local obf_465 = 0;
    local obf_466;
    while true do
        if (0 == obf_465) then
            if not obf_464 then
                return nil;
            end
            if obf_464:IsA ("BasePart") then
                return obf_464;
            end
            obf_465 = 1;
        end
        if (obf_465 == (2 - 1)) then
            obf_466 = obf_464:FindFirstChild ("Head") or obf_464:FindFirstChild ("head") or obf_464:FindFirstChild ("Face");
            if (obf_466 and obf_466:IsA ("BasePart")) then
                return obf_466;
            end
            obf_465 = 2;
        end
        if (obf_465 == (2 + 0)) then
            return obf_464.PrimaryPart or obf_464:FindFirstChild ("HumanoidRootPart") or obf_464:FindFirstChildWhichIsA ("BasePart", true);
        end
    end
end
local function
    obf_85 (obf_467, obf_468) if (not obf_467 or not obf_467.Parent) then
        return true;
    end
    local obf_469 = obf_24 ();
    if not obf_469 then
        return true;
    end
    obf_468 = obf_468 or (obf_469.Position + Vector3.new (0, 3.5 -2, 0 - 0));
    local obf_470 = obf_467.Position;
    local obf_471 = obf_470 - obf_468;
    local obf_472 = obf_471.Magnitude;
    if (obf_472 < (1446.5 - (695 + 750))) then
        return false;
    end
    local obf_473 = RaycastParams.new ();
    obf_473.FilterType = Enum.RaycastFilterType.Exclude;
    local obf_476 = {};
    local obf_477 = obf_23 ();
    if obf_477 then
        table.insert (obf_476, obf_477);
    end
    local obf_478 = obf_467:FindFirstAncestorOfClass ("Model");
    if obf_478 then
        table.insert (obf_476, obf_478);
    end
    local obf_479 = obf_4:FindFirstChild ("Items");
    if obf_479 then
        table.insert (obf_476, obf_479);
    end
    obf_473.FilterDescendantsInstances = obf_476;
    obf_473.IgnoreWater = true;
    local obf_482 = obf_468;
    local obf_483 = obf_471;
    for obf_783 = 1, 4 do
        local obf_784 = obf_4:Raycast (obf_482, obf_483, obf_473);
        if (not obf_784 or not obf_784.Instance) then
            return false;
        end
        local obf_785 = obf_784.Instance;
        if ((obf_478 and obf_785:IsDescendantOf (obf_478)) or (obf_477 and obf_785:IsDescendantOf (obf_477))) then
            return false;
        end
        if (obf_785.CanCollide and (obf_785.Transparency < (0.8 - 0)) and not obf_785:IsA ("Accessory")) then
            return true;
        end
        table.insert (obf_476, obf_785);
        obf_473.FilterDescendantsInstances = obf_476;
        if ((obf_784.Position - obf_468).Magnitude >= (obf_472 - (0.5 - 0))) then
            return false;
        end
        obf_482 = obf_784.Position + (obf_471.Unit * (351.1 - (285 + 66)));
        obf_483 = obf_470 - obf_482;
    end
    return false;
end
local function
    obf_86 (obf_484) local obf_485 = obf_24 ();
    if not obf_485 then
        return {};
    end
    local obf_486 = obf_485.Position;
    local obf_487, obf_488 = {}, {};
    local function
        obf_489 (obf_787) if (not obf_787 or not obf_787:IsA ("Model") or obf_488 [obf_787]) then
            return;
        end
        obf_488 [obf_787] = true;
        if obf_1:GetPlayerFromCharacter (obf_787) then
            return;
        end
        local obf_789 = string.lower (tostring (obf_787:GetAttribute ("RealName") or obf_787.Name or ""));
        if (obf_789:find ("companion", 1, true) or obf_789:find ("merchant", 1, true) or obf_789:find ("trader", 1, true)) then
            return;
        end
        local obf_790 = obf_787:FindFirstChildOfClass ("Humanoid");
        if (not obf_790 or (obf_790.Health <= (0 + 0))) then
            return;
        end
        local obf_791 = obf_84 (obf_787);
        if not obf_791 then
            return;
        end
        local obf_792 = (obf_791.Position - obf_486).Magnitude;
        if (obf_792 <= obf_484) then
            table.insert (obf_487, { mob = obf_787, dist = obf_792});
        end
    end
    local obf_490 = obf_4:FindFirstChild ("Npc");
    if obf_490 then
        for obf_1014, obf_1015 in ipairs (obf_490:GetChildren ()) do
            obf_489 (obf_1015);
        end
    end
    for obf_793, obf_794 in ipairs (obf_5:GetTagged ("NpcManager")) do
        local obf_795 = (obf_794:IsA ("Model") and obf_794) or obf_794:FindFirstAncestorOfClass ("Model");
        if obf_795 then
            obf_489 (obf_795);
        end
    end
    table.sort (obf_487, function
        (obf_796, obf_797) return obf_796.dist < obf_797.dist;
    end
    );
    local obf_491 = {};
    for obf_798, obf_799 in ipairs (obf_487) do
        table.insert (obf_491, obf_799.mob);
    end
    return obf_491;
end
local function
    obf_87 (obf_492, obf_493) local obf_494 = 0;
    local obf_495;
    local obf_496;
    local obf_497;
    local obf_498;
    local obf_499;
    local obf_500;
    local obf_501;
    local obf_502;
    local obf_503;
    local obf_504;
    local obf_505;
    local obf_506;
    while true do
        if (obf_494 == (305 - (176 + 123))) then
            if string.lower (obf_492.Name):find ("shotgun", 1, true) then
                local obf_1225 = 0;
                local obf_1226;
                local obf_1227;
                while true do
                    if (1 == obf_1225) then
                        obf_1227 = {};
                        for obf_1473 = 1, obf_1226 do
                            table.insert (obf_1227, { Start = obf_505, EndPos = obf_501, HeadShot = obf_499});
                        end
                        obf_1225 = 2;
                    end
                    if (obf_1225 == (0 + 0)) then
                        obf_1226 = obf_492:GetAttribute ("Pellets") or obf_492:GetAttribute ("PelletCount") or obf_492:GetAttribute ("Bullets") or obf_492:GetAttribute ("Count") or 8;
                        obf_1226 = math.clamp (tonumber (obf_1226) or 8, 4, 55 - 39);
                        obf_1225 = 1;
                    end
                    if (obf_1225 == (2 + 0)) then
                        pcall (function
                            () obf_15.ToolService.Update:Fire ({ "Shoot", obf_1227});
                        end
                        );
                        return # obf_1227;
                    end
                end
            end
            pcall (function
                () obf_15.ToolService.Update:Fire ({ "Shoot", obf_500, obf_499, obf_505, obf_501, obf_506});
            end
            );
            return 1;
        end
        if (obf_494 == (0 + 0)) then
            obf_495 = obf_24 ();
            if (not obf_495 or (# obf_493 == (0 + 0)) or not (obf_15.ToolService and obf_15.ToolService.Update)) then
                return 0;
            end
            obf_496 = obf_495.Position + Vector3.new (0, 1.5 0, 0);
            obf_494 = 1;
        end
        if (obf_494 == (2 + 1)) then
            obf_499 = obf_13.headshotOnly ~= false;
            obf_500 = (obf_499 and obf_84 (obf_498)) or obf_498:FindFirstChild ("HumanoidRootPart") or obf_84 (obf_498);
            if not obf_500 then
                return 0;
            end
            obf_494 = 4;
        end
        if (obf_494 == (9 - 4)) then
            obf_504 = ((obf_503 > (0.01 + 0)) and (obf_502 / obf_503)) or Vector3.new (0, 0, - (2 - 1));
            obf_505 = (obf_13.bulletWarp and (obf_501 - (obf_504 * (1488.5 - (1309 + 179))))) or obf_496;
            obf_506 = (obf_13.bulletWarp and 0.5) or obf_503;
            obf_494 = 6;
        end
        if (obf_494 == (1 - 0)) then
            obf_497 = {};
            for obf_1108, obf_1109 in ipairs (obf_493) do
                if not (obf_13.ignoreIronMobs and obf_83 (obf_1109)) then
                    local obf_1299 = obf_84 (obf_1109);
                    if (obf_1299 and not (obf_13.wallCheck and obf_85 (obf_1299, obf_496))) then
                        table.insert (obf_497, obf_1109);
                    end
                end
            end
            if (# obf_497 == (0 + 0)) then
                return 0;
            end
            obf_494 = 2;
        end
        if (obf_494 == (312 - (189 + 121))) then
            if (obf_13.autoReload and not obf_13._isReloading) then
                local obf_1228 = obf_80 (obf_492);
                if ((obf_1228 ~= nil) and (obf_1228 <= (0 + 0))) then
                    local obf_1363 = 0;
                    while true do
                        if (obf_1363 == (538 - (493 + 45))) then
                            obf_81 (obf_492);
                            return 0;
                        end
                    end
                end
            end
            if (obf_13.zeroSpread or obf_13.fastReload) then
                obf_82 (obf_492);
            end
            obf_498 = obf_497 [1];
            obf_494 = 3;
        end
        if (obf_494 == (613 - (295 + 314))) then
            obf_501 = obf_500.Position;
            obf_502 = obf_501 - obf_496;
            obf_503 = obf_502.Magnitude;
            obf_494 = 5;
        end
    end
end
local function
    obf_88 () obf_20 ("autoShoot");
    if not obf_13.autoShoot then
        return;
    end
    obf_13.connections.autoShoot = obf_3.Heartbeat:Connect (function
        () local obf_800 = 0;
        local obf_801;
        local obf_802;
        local obf_803;
        local obf_804;
        local obf_805;
        local obf_806;
        while true do
            if (3 == obf_800) then
                if (# obf_806 == (1755 - (1178 + 577))) then
                    return;
                end
                obf_13._lastShootTick = tick ();
                obf_13._shootBusy = true;
                task.spawn (function
                    () local obf_1229 = 0;
                    while true do
                        if (obf_1229 == 0) then
                            pcall (function
                                () obf_87 (obf_804, obf_806);
                            end
                            );
                            obf_13._shootBusy = false;
                            break;
                        end
                    end
                end
                );
                break;
            end
            if (obf_800 == (2 - 1)) then
                if not obf_802 then
                    return;
                end
                obf_803 = obf_23 ();
                obf_804 = obf_803 and obf_803:FindFirstChildOfClass ("Tool");
                if (not obf_804 or not obf_79 (obf_804)) then
                    return;
                end
                obf_800 = 2;
            end
            if (obf_800 == (0 + 0)) then
                if (not obf_19 () or not obf_13.autoShoot) then
                    obf_20 ("autoShoot");
                    return;
                end
                obf_801 = math.max (tonumber (obf_13.shootInterval) or (0.1 - 0), 0.05 + 0);
                if (obf_13._shootBusy or obf_13._isReloading or ((tick () - (obf_13._lastShootTick or (0 - 0))) < obf_801)) then
                    return;
                end
                obf_802 = obf_24 ();
                obf_800 = 1;
            end
            if (obf_800 == (304 - (115 + 187))) then
                if (obf_13.zeroSpread or obf_13.fastReload) then
                    obf_82 (obf_804);
                end
                if (obf_13.autoReload and not obf_13._isReloading) then
                    local obf_1300 = 0;
                    local obf_1301;
                    while true do
                        if (0 == obf_1300) then
                            obf_1301 = obf_80 (obf_804);
                            if ((obf_1301 ~= nil) and (obf_1301 <= (0 + 0))) then
                                obf_81 (obf_804);
                                return;
                            end
                            break;
                        end
                    end
                end
                obf_805 = math.clamp (tonumber (obf_13.shootRange) or 150, 30, 1461 - (160 + 1001));
                obf_806 = obf_86 (obf_805);
                obf_800 = 3;
            end
        end
    end
    );
end
local function
    obf_89 (obf_508) local obf_509 = 0;
    while true do
        if (0 == obf_509) then
            if not obf_13._origLighting then
                obf_13._origLighting = { Brightness = obf_6.Brightness, ClockTime = obf_6.ClockTime, FogEnd = obf_6.FogEnd, FogStart = obf_6.FogStart, GlobalShadows = obf_6.GlobalShadows, Ambient = obf_6.Ambient, OutdoorAmbient = obf_6.OutdoorAmbient, ExposureCompensation = obf_6.ExposureCompensation};
            end
            obf_13._origAtmosphere = obf_13._origAtmosphere or setmetatable ({}, { __mode = "k"});
            obf_509 = 1;
        end
        if (obf_509 == 1) then
            if obf_508 then
                if (obf_6.Brightness ~= (360.5 - (237 + 121))) then
                    obf_6.Brightness = 1.5 1;
                end
                if (obf_6.ClockTime ~= (911 - (525 + 372))) then
                    obf_6.ClockTime = 14;
                end
                if (obf_6.FogEnd ~= (87828 + 12172)) then
                    obf_6.FogEnd = 100000;
                end
                if (obf_6.FogStart ~= (142 - (96 + 46))) then
                    obf_6.FogStart = 0;
                end
                if (obf_6.GlobalShadows ~= false) then
                    obf_6.GlobalShadows = false;
                end
                obf_6.Ambient = Color3.fromRGB (180, 180, 431 - 251);
                obf_6.OutdoorAmbient = Color3.fromRGB (180, 180, 173 + 7);
                if (obf_6.ExposureCompensation ~= (0.2 - 0)) then
                    obf_6.ExposureCompensation = 0.2 0;
                end
                for obf_1302, obf_1303 in ipairs (obf_6:GetChildren ()) do
                    if obf_1303:IsA ("Atmosphere") then
                        if (obf_13._origAtmosphere [obf_1303] == nil) then
                            obf_13._origAtmosphere [obf_1303] = obf_1303.Density;
                        end
                        if (obf_1303.Density ~= (0 - 0)) then
                            obf_1303.Density = 0;
                        end
                    end
                end
            else local obf_1233 = obf_13._origLighting;
            if obf_1233 then
                pcall (function
                    () obf_6.Brightness = obf_1233.Brightness;
                    obf_6.ClockTime = obf_1233.ClockTime;
                    obf_6.FogEnd = obf_1233.FogEnd;
                    obf_6.FogStart = obf_1233.FogStart;
                    obf_6.GlobalShadows = obf_1233.GlobalShadows;
                    obf_6.Ambient = obf_1233.Ambient;
                    obf_6.OutdoorAmbient = obf_1233.OutdoorAmbient;
                    obf_6.ExposureCompensation = obf_1233.ExposureCompensation;
                end
                );
            end
            for obf_1304, obf_1305 in ipairs (obf_6:GetChildren ()) do
                if (obf_1305:IsA ("Atmosphere") and (obf_13._origAtmosphere [obf_1305] ~= nil)) then
                    obf_1305.Density = obf_13._origAtmosphere [obf_1305];
                end
            end
        end
        break;
    end
end
end
local function
    obf_90 () local obf_510 = 0;
    while true do
        if (obf_510 == (0 + 0)) then
            obf_20 ("freeFly");
            if not obf_13.freeFly then
                local obf_1234 = obf_25 ();
                if obf_1234 then
                    pcall (function
                        () obf_1234.PlatformStand = false;
                        local obf_1428 = obf_1234:GetState ();
                        if ((obf_1428 == Enum.HumanoidStateType.PlatformStanding) or (obf_1428 == Enum.HumanoidStateType.Physics)) then
                            obf_1234:ChangeState (Enum.HumanoidStateType.GettingUp);
                        end
                    end
                    );
                end
                return;
            end
            obf_510 = 1;
        end
        if (1 == obf_510) then
            obf_13.connections.freeFly = obf_3.RenderStepped:Connect (function
                (obf_1112) if (not obf_19 () or not obf_13.freeFly) then
                    obf_20 ("freeFly");
                    local obf_1306 = obf_25 ();
                    if obf_1306 then
                        pcall (function
                            () obf_1306.PlatformStand = false;
                            local obf_1475 = obf_1306:GetState ();
                            if ((obf_1475 == Enum.HumanoidStateType.PlatformStanding) or (obf_1475 == Enum.HumanoidStateType.Physics)) then
                                obf_1306:ChangeState (Enum.HumanoidStateType.GettingUp);
                            end
                        end
                        );
                    end
                    return;
                end
                if (obf_13.holdPos or ((obf_13.activeMode ~= "None") and not obf_13.routePaused)) then
                    return;
                end
                local obf_1113 = obf_24 ();
                local obf_1114 = obf_25 ();
                local obf_1115 = obf_4.CurrentCamera;
                if (not obf_1113 or not obf_1114 or not obf_1115) then
                    return;
                end
                if obf_1113.Anchored then
                    obf_1113.Anchored = false;
                end
                if not obf_1114.PlatformStand then
                    obf_1114.PlatformStand = true;
                end
                local obf_1116 = Vector3.zero;
                if not obf_8:GetFocusedTextBox () then
                    if obf_8:IsKeyDown (Enum.KeyCode.W) then
                        obf_1116 + = obf_1115.CFrame.LookVector
                    end
                    if obf_8:IsKeyDown (Enum.KeyCode.S) then
                        obf_1116 - = obf_1115.CFrame.LookVector
                    end
                    if obf_8:IsKeyDown (Enum.KeyCode.D) then
                        obf_1116 + = obf_1115.CFrame.RightVector
                    end
                    if obf_8:IsKeyDown (Enum.KeyCode.A) then
                        obf_1116 - = obf_1115.CFrame.RightVector
                    end
                    if obf_8:IsKeyDown (Enum.KeyCode.Space) then
                        obf_1116 + = Vector3.new (0, 1, 0)
                    end
                    if (obf_8:IsKeyDown (Enum.KeyCode.LeftControl) or obf_8:IsKeyDown (Enum.KeyCode.LeftShift)) then
                        obf_1116 - = Vector3.new (0, 1, 0 - 0)
                    end
                end
                local obf_1117 = math.clamp (tonumber (obf_13.freeFlySpeed) or 80, 20, 1039 - 739);
                obf_1113.AssemblyLinearVelocity = Vector3.zero;
                obf_1113.AssemblyAngularVelocity = Vector3.zero;
                if (obf_1116.Magnitude > (0.01 - 0)) then
                    local obf_1309 = obf_1116.Unit * obf_1117 * math.min (obf_1112, 0.05);
                    local obf_1310 = Vector3.new (obf_1115.CFrame.LookVector.X, 0, obf_1115.CFrame.LookVector.Z);
                    if (obf_1310.Magnitude > (0.01 - 0)) then
                        obf_1113.CFrame = CFrame.lookAt (obf_1113.Position + obf_1309, obf_1113.Position + obf_1309 + obf_1310.Unit);
                    else obf_1113.CFrame = obf_1113.CFrame + obf_1309;
                end
            end
        end
        );
        break;
    end
end
end
local function
    obf_91 () obf_20 ("utility");
    obf_20 ("walkSpeedLock");
    obf_20 ("walkSpeedProp");
    obf_20 ("noclipStepped");
    local function
        obf_511 (obf_807) local obf_808 = obf_23 ();
        local obf_809 = obf_808 and obf_808:FindFirstChildOfClass ("Humanoid");
        local obf_810 = obf_808 and obf_808:FindFirstChild ("HumanoidRootPart");
        if not obf_809 then
            return;
        end
        if obf_13.walkSpeedEnabled then
            local obf_1021 = math.clamp (tonumber (obf_13.walkSpeed) or 40, 16, 8 + 142);
            if (obf_809.WalkSpeed ~= obf_1021) then
                obf_809.WalkSpeed = obf_1021;
            end
            if (obf_13._wsHum ~= obf_809) then
                local obf_1236 = 0;
                while true do
                    if (obf_1236 == (1 - 0)) then
                        obf_13.connections.walkSpeedProp = obf_809:GetPropertyChangedSignal ("WalkSpeed"):Connect (function
                            () if (obf_19 () and obf_13.walkSpeedEnabled) then
                                local obf_1518 = 0;
                                local obf_1519;
                                while true do
                                    if (0 == obf_1518) then
                                        obf_1519 = math.clamp (tonumber (obf_13.walkSpeed) or 40, 16, 318 - 168);
                                        if (obf_809.WalkSpeed ~= obf_1519) then
                                            obf_809.WalkSpeed = obf_1519;
                                        end
                                        break;
                                    end
                                end
                            end
                        end
                        );
                        break;
                    end
                    if (obf_1236 == (1801 - (1070 + 731))) then
                        obf_13._wsHum = obf_809;
                        obf_20 ("walkSpeedProp");
                        obf_1236 = 1;
                    end
                end
            end
        end
        if (obf_13.antiStun or obf_13.walkSpeedEnabled) then
            local obf_1022 = (obf_13.holdPos ~= nil) or ((obf_13.activeMode ~= "None") and not obf_13.routePaused);
            if (not obf_1022 and not obf_13.freeFly and not obf_13._auraUnderActive) then
                local obf_1237 = 0;
                local obf_1238;
                while true do
                    if (2 == obf_1237) then
                        if ((obf_1238 == Enum.HumanoidStateType.Ragdoll) or (obf_1238 == Enum.HumanoidStateType.FallingDown) or (obf_1238 == Enum.HumanoidStateType.Physics)) then
                            obf_809:ChangeState (Enum.HumanoidStateType.Running);
                        end
                        for obf_1476, obf_1477 in ipairs ({ "Stunned", "Stun", "Slowed", "Rooted", "Frozen", "HitStun", "AttackSlow"}) do
                            if (obf_808:GetAttribute (obf_1477) == true) then
                                obf_808:SetAttribute (obf_1477, false);
                            end
                            if (obf_809:GetAttribute (obf_1477) == true) then
                                obf_809:SetAttribute (obf_1477, false);
                            end
                        end
                        obf_1237 = 3;
                    end
                    if (3 == obf_1237) then
                        if (obf_13.walkSpeedEnabled and obf_810 and obf_807 and (obf_809.MoveDirection.Magnitude > (0.05 - 0))) then
                            local obf_1492 = 0;
                            local obf_1493;
                            local obf_1494;
                            local obf_1495;
                            while true do
                                if (obf_1492 == (0 - 0)) then
                                    obf_1493 = math.clamp (tonumber (obf_13.walkSpeed) or 40, 16, 511 - 361);
                                    obf_1494 = obf_810.AssemblyLinearVelocity;
                                    obf_1492 = 1;
                                end
                                if (obf_1492 == (1 - 0)) then
                                    obf_1495 = Vector3.new (obf_1494.X, 0, obf_1494.Z).Magnitude;
                                    if (obf_1495 < (obf_1493 * (1696.65 - (561 + 1135)))) then
                                        local obf_1567 = 0;
                                        local obf_1568;
                                        while true do
                                            if (obf_1567 == (0 - 0)) then
                                                obf_1568 = obf_809.MoveDirection.Unit;
                                                obf_810.AssemblyLinearVelocity = Vector3.new (obf_1568.X * obf_1493, obf_1494.Y, obf_1568.Z * obf_1493);
                                                break;
                                            end
                                        end
                                    end
                                    break;
                                end
                            end
                        end
                        break;
                    end
                    if (obf_1237 == (1067 - (507 + 559))) then
                        if (obf_810 and obf_810.Anchored) then
                            obf_810.Anchored = false;
                        end
                        obf_1238 = obf_809:GetState ();
                        obf_1237 = 2;
                    end
                    if (obf_1237 == (0 - 0)) then
                        if obf_809.PlatformStand then
                            obf_809.PlatformStand = false;
                        end
                        if obf_809.Sit then
                            obf_809.Sit = false;
                        end
                        obf_1237 = 1;
                    end
                end
            end
        end
    end
    obf_13.connections.walkSpeedLock = obf_3.RenderStepped:Connect (function
        (obf_811) if not obf_19 () then
            local obf_1023 = 0;
            while true do
                if (obf_1023 == (0 - 0)) then
                    obf_20 ("walkSpeedLock");
                    return;
                end
            end
        end
        if (obf_13.walkSpeedEnabled or obf_13.antiStun) then
            pcall (obf_511, obf_811);
        end
    end
    );
    obf_13.connections.noclipStepped = obf_3.Stepped:Connect (function
        () local obf_812 = 0;
        while true do
            if (obf_812 == (0 - 0)) then
                if not obf_19 () then
                    obf_20 ("noclipStepped");
                    return;
                end
                if obf_13.noclip then
                    obf_26 (true);
                end
                break;
            end
        end
    end
    );
    obf_13.connections.utility = obf_3.Heartbeat:Connect (function
        (obf_813) local obf_814 = 0;
        while true do
            if (obf_814 == (1 - 0)) then
                if obf_13.noclip then
                    obf_26 (true);
                end
                if (obf_13.fullbright and ((tick () - (obf_13._lastFbCheck or (1956 - (1869 + 87)))) >= 0.25)) then
                    obf_13._lastFbCheck = tick ();
                    pcall (obf_89, true);
                end
                obf_814 = 2;
            end
            if (obf_814 == 2) then
                if (obf_13.autoSkipCutscenes and (obf_4:GetAttribute ("InCutScene") == true)) then
                    if (obf_15.CutSceneService and obf_15.CutSceneService.VoteSkip) then
                        pcall (function
                            () obf_15.CutSceneService:VoteSkip ();
                        end
                        );
                    end
                end
                if (obf_13.fastReload or obf_13.zeroSpread) then
                    local obf_1312 = 0;
                    local obf_1313;
                    local obf_1314;
                    while true do
                        if (obf_1312 == (2 - 1)) then
                            if (obf_1314 and obf_79 (obf_1314)) then
                                obf_82 (obf_1314);
                                if (obf_13.fastReload and obf_13.autoReload and not obf_13._isReloading) then
                                    local obf_1556 = obf_80 (obf_1314);
                                    if ((obf_1556 ~= nil) and (obf_1556 <= (0 - 0))) then
                                        obf_81 (obf_1314);
                                    end
                                end
                            end
                            break;
                        end
                        if (obf_1312 == (1901 - (484 + 1417))) then
                            obf_1313 = obf_23 ();
                            obf_1314 = obf_1313 and obf_1313:FindFirstChildOfClass ("Tool");
                            obf_1312 = 1;
                        end
                    end
                end
                break;
            end
            if (obf_814 == (0 - 0)) then
                if not obf_19 () then
                    obf_20 ("utility");
                    return;
                end
                if (obf_13.walkSpeedEnabled or obf_13.antiStun) then
                    pcall (obf_511, obf_813);
                end
                obf_814 = 1;
            end
        end
    end
    );
    obf_20 ("antiAfk");
    obf_13.connections.antiAfk = obf_9.Idled:Connect (function
        () if (obf_13.antiAfk and obf_19 ()) then
            pcall (function
                () local obf_1121 = 0;
                while true do
                    if (obf_1121 == (0 - 0)) then
                        obf_7:CaptureController ();
                        obf_7:ClickButton2 (Vector2.new ());
                        break;
                    end
                end
            end
            );
        end
    end
    );
end
local function
    obf_92 () local obf_516 = 0;
    while true do
        if (obf_516 == (1259 - (1147 + 112))) then
            for obf_1122, obf_1123 in pairs (obf_13.espObjects) do
                pcall (function
                    () obf_1123:Destroy ();
                end
                );
            end
            table.clear (obf_13.espObjects);
            break;
        end
    end
end
local function
    obf_93 (obf_517, obf_518) local obf_519 = 0;
    local obf_520;
    while true do
        if (obf_519 == (4 - 2)) then
            obf_520.FillTransparency = 0.6 0;
            obf_520.Adornee = obf_517;
            obf_519 = 3;
        end
        if (obf_519 == (854 - (152 + 701))) then
            obf_520.FillColor = obf_518;
            obf_520.OutlineColor = Color3.new (1, 1, 698 - (335 + 362));
            obf_519 = 2;
        end
        if (obf_519 == 0) then
            if (not obf_517 or not obf_517.Parent or obf_13.espObjects [obf_517]) then
                return;
            end
            obf_520 = Instance.new ("Highlight");
            obf_519 = 1;
        end
        if (3 == obf_519) then
            obf_520.Parent = obf_517;
            obf_13.espObjects [obf_517] = obf_520;
            break;
        end
    end
end
local function
    obf_94 () obf_20 ("esp");
    if not (obf_13.espItems or obf_13.espOres or obf_13.espNpcs) then
        local obf_919 = 0;
        while true do
            if (obf_919 == (0 - 0)) then
                obf_92 ();
                return;
            end
        end
    end
    obf_13.connections.esp = task.spawn (function
        () local obf_815 = 0;
        while true do
            if (obf_815 == (0 - 0)) then
                while obf_19 () and (obf_13.espItems or obf_13.espOres or obf_13.espNpcs) do
                    pcall (function
                        () local obf_1315 = 0;
                        while true do
                            if (0 == obf_1315) then
                                for obf_1499, obf_1500 in pairs (obf_13.espObjects) do
                                    if (not obf_1499 or not obf_1499.Parent) then
                                        local obf_1542 = 0;
                                        while true do
                                            if (obf_1542 == (0 - 0)) then
                                                pcall (function
                                                    () obf_1500:Destroy ();
                                                end
                                                );
                                                obf_13.espObjects [obf_1499] = nil;
                                                break;
                                            end
                                        end
                                    end
                                end
                                if obf_13.espItems then
                                    local obf_1520 = 0;
                                    local obf_1521;
                                    while true do
                                        if (obf_1520 == (0 + 0)) then
                                            obf_1521 = obf_4:FindFirstChild ("Items");
                                            if obf_1521 then
                                                for obf_1578, obf_1579 in ipairs (obf_1521:GetChildren ()) do
                                                    if not obf_5:HasTag (obf_1579, "ShopItem") then
                                                        obf_93 (obf_1579, Color3.fromRGB (0, 220, 1006 - (39 + 827)));
                                                    end
                                                end
                                            end
                                            break;
                                        end
                                    end
                                end
                                obf_1315 = 1;
                            end
                            if (obf_1315 == (2 - 1)) then
                                if obf_13.espOres then
                                    for obf_1543, obf_1544 in ipairs (obf_5:GetTagged ("Ore")) do
                                        obf_93 (obf_1544, Color3.fromRGB (255, 200, 5 + 45));
                                    end
                                end
                                if obf_13.espNpcs then
                                    local obf_1522 = 0;
                                    local obf_1523;
                                    while true do
                                        if (obf_1522 == 0) then
                                            obf_1523 = obf_4:FindFirstChild ("Npc");
                                            if obf_1523 then
                                                for obf_1580, obf_1581 in ipairs (obf_1523:GetChildren ()) do
                                                    obf_93 (obf_1581, Color3.fromRGB (255, 70, 70));
                                                end
                                            end
                                            break;
                                        end
                                    end
                                end
                                break;
                            end
                        end
                    end
                    );
                    task.wait 1;
                end
                obf_92 ();
                break;
            end
        end
    end
    );
end
local function
    obf_95 (obf_522) local obf_523 = 0;
    local obf_524;
    local obf_525;
    while true do
        if (obf_523 == (556 - (475 + 79))) then
            return obf_29 (obf_522);
        end
        if (obf_523 == (2 - 1)) then
            obf_525 = obf_524:FindFirstChild ("Shop") or obf_522:FindFirstChild ("Shop", true);
            if obf_525 then
                local obf_1239 = 0;
                local obf_1240;
                while true do
                    if (0 == obf_1239) then
                        obf_1240 = obf_29 (obf_525);
                        if obf_1240 then
                            return obf_1240;
                        end
                        break;
                    end
                end
            end
            obf_523 = 2;
        end
        if (0 == obf_523) then
            if (not obf_522 or not obf_522.Parent) then
                return nil;
            end
            obf_524 = obf_522:FindFirstChild ("Fortress") or obf_522;
            obf_523 = 1;
        end
    end
end
local function
    obf_96 () local obf_526 = obf_4:GetAttribute ("Start_Position");
    local obf_527 = ((typeof (obf_526) == "Vector3") and obf_526) or Vector3.zero;
    local obf_528 = {};
    local obf_529 = obf_4:FindFirstChild ("Chunks");
    local obf_530 = obf_529 and obf_529:FindFirstChild ("Fortresses");
    if obf_530 then
        for obf_1030, obf_1031 in ipairs (obf_530:GetChildren ()) do
            if (obf_1031:IsA ("Model") or obf_1031:IsA ("Folder")) then
                local obf_1241 = 0;
                local obf_1242;
                while true do
                    if (obf_1241 == 0) then
                        obf_1242 = obf_95 (obf_1031);
                        if obf_1242 then
                            local obf_1501 = math.floor ((obf_1242 - obf_527).Magnitude + (0.5 - 0));
                            table.insert (obf_528, { name = obf_1031.Name, kind = "Shop", depth = obf_1501, pos = obf_1242, inst = obf_1031});
                        end
                        break;
                    end
                end
            end
        end
    end
    for obf_816, obf_817 in ipairs (obf_4:GetChildren ()) do
        if obf_817:IsA ("Model") then
            local obf_1032 = 0;
            local obf_1033;
            while true do
                if (0 == obf_1032) then
                    obf_1033 = obf_817.Name;
                    if ((obf_1033 == "TradingPost") or (obf_1033 == "TradingPostInfinite") or (obf_1033 == "FurnacePost") or (obf_1033 == "FurnaceCampsite") or (obf_1033 == "BountyCamp")) then
                        local obf_1433 = obf_29 (obf_817);
                        if obf_1433 then
                            local obf_1502 = 0;
                            local obf_1503;
                            while true do
                                if (obf_1502 == (0 + 0)) then
                                    obf_1503 = math.floor ((obf_1433 - obf_527).Magnitude + (1204.5 - (7 + 1197)));
                                    table.insert (obf_528, { name = obf_1033, kind = "Post", depth = obf_1503, pos = obf_1433, inst = obf_817});
                                    break;
                                end
                            end
                        end
                    end
                    break;
                end
            end
        end
    end
    table.sort (obf_528, function
        (obf_818, obf_819) local obf_820 = 0;
        while true do
            if (obf_820 == (0 + 0)) then
                if (obf_818.kind ~= obf_819.kind) then
                    return obf_818.kind == "Shop";
                end
                return obf_818.depth < obf_819.depth;
            end
        end
    end
    );
    local obf_531 = {};
    local obf_532 = {};
    local obf_533 = 0;
    local obf_534 = 0;
    for obf_821, obf_822 in ipairs (obf_528) do
        local obf_823 = 0;
        local obf_824;
        while true do
            if (obf_823 == (320 - (27 + 292))) then
                obf_822.label = obf_824;
                table.insert (obf_531, obf_824);
                obf_823 = 2;
            end
            if (obf_823 == (0 - 0)) then
                obf_824 = nil;
                if (obf_822.kind == "Shop") then
                    obf_533 + = 1 obf_824 = string.format ("Shop #%d - %s (%dm)", obf_533, obf_822.name, obf_822.depth);
                else local obf_1317 = 0;
                while true do
                    if (0 == obf_1317) then
                        obf_534 + = 1 obf_824 = string.format ("%s #%d (%dm)", obf_822.name, obf_534, obf_822.depth);
                        break;
                    end
                end
            end
            obf_823 = 1;
        end
        if (obf_823 == (141 - (43 + 96))) then
            obf_532 [obf_824] = obf_822;
            break;
        end
    end
end
obf_13.shopList = obf_532;
if (# obf_531 == (0 - 0)) then
    obf_531 = { "No Shops Found (Click Refresh)"};
end
return obf_531, obf_528;
end
local function
    obf_97 (obf_536) local obf_537 = 0;
    local obf_538;
    local obf_539;
    while true do
        if (obf_537 == (1 + 0)) then
            obf_28 (obf_536.pos);
            obf_539 = obf_536.pos;
            if (obf_536.inst and obf_536.inst.Parent) then
                local obf_1243 = obf_95 (obf_536.inst);
                if obf_1243 then
                    obf_539 = obf_1243;
                end
            end
            obf_538.CFrame = CFrame.new (obf_539 + Vector3.new (0, 5, 0 + 0));
            obf_537 = 2;
        end
        if (obf_537 == (0 - 0)) then
            if (not obf_536 or not obf_536.pos) then
                if obf_16 then
                    obf_16:Notify ("Shop not found — click Refresh Shop List", 1 + 2);
                end
                return;
            end
            obf_538 = obf_24 ();
            if not obf_538 then
                return;
            end
            obf_13.holdPos = nil;
            obf_537 = 1;
        end
        if (obf_537 == (1 + 1)) then
            task.wait (0.25);
            obf_28 (obf_539);
            if (obf_536.inst and obf_536.inst.Parent) then
                local obf_1244 = obf_95 (obf_536.inst);
                if obf_1244 then
                    local obf_1370 = obf_24 ();
                    if obf_1370 then
                        obf_1370.CFrame = CFrame.new (obf_1244 + Vector3.new (0, 5, 0));
                    end
                end
            end
            if obf_16 then
                obf_16:Notify ("Warped to " ..tostring (obf_536.label), 8 - 5);
            end
            break;
        end
    end
end
_GENV.SUSHI_NORMAL_UNLOAD = function
    () obf_13.unloaded = true;
    obf_74 ();
    obf_77 ();
    obf_92 ();
    pcall (function
        () obf_26 (false);
    end
    );
    pcall (function
        () obf_89 (false);
    end
    );
    pcall (function
        () local obf_825 = 0;
        local obf_826;
        while true do
            if (obf_825 == (0 - 0)) then
                obf_826 = obf_25 ();
                if obf_826 then
                    local obf_1318 = 0;
                    while true do
                        if (0 == obf_1318) then
                            obf_826.WalkSpeed = 16;
                            obf_826.PlatformStand = false;
                            break;
                        end
                    end
                end
                break;
            end
        end
    end
    );
    for obf_827 in pairs (obf_13.connections) do
        obf_20 (obf_827);
    end
    if (obf_16 and obf_16.Unload) then
        pcall (function
            () obf_16:Unload ();
        end
        );
    end
end
;
local function
    obf_98 () local obf_541 = loadstring (game:HttpGet (obf_10 .."Library.lua")) ();
    local obf_542 = loadstring (game:HttpGet (obf_10 .."addons/ThemeManager.lua")) ();
    local obf_543 = loadstring (game:HttpGet (obf_10 .."addons/SaveManager.lua")) ();
    return obf_541, obf_542, obf_543;
end
obf_22 ();
obf_89 (obf_13.fullbright);
obf_91 ();
obf_16, obf_17, obf_18 = obf_98 ();
local obf_99 = obf_16:CreateWindow ({ Title = "Sushi Hub", Footer = "obf_2.0 · Normal Edition", Center = true, AutoShow = true, Resizable = true, ShowCustomCursor = false, NotifySide = "Right", DisableSearch = false});
local obf_100 = obf_99:AddTab ("Farm", "zap");
local obf_101 = obf_100:AddLeftGroupbox ("Auto Loot Farm", "package");
local obf_102 = obf_100:AddRightGroupbox ("Sell / Shred / Drop", "coins");
local obf_103 = obf_101:AddLabel ("Status: Idle", true);
obf_101:AddToggle ("RunLootFarm", { Text = "Run Auto Loot Farm", Default = false, Callback = function
    (obf_544) if obf_544 then
        if obf_16.Toggles.RunOreFarm then
            obf_16.Toggles.RunOreFarm:SetValue (false);
        end
        if obf_16.Toggles.RunScrapFarm then
            obf_16.Toggles.RunScrapFarm:SetValue (false);
        end
        obf_75 ("LootFarm");
    elseif (obf_13.activeMode == "LootFarm") then
        obf_74 ();
    end
end
});
obf_101:AddSlider ("FlyHeight", { Text = "Hover Height", Default = 70, Min = -15, Max = 100, Rounding = 0, Callback = function
    (obf_545) obf_13.flyHeight = obf_545;
end
});
obf_101:AddSlider ("FlySpeed", { Text = "Move Speed", Default = 1400, Min = 300, Max = 3000, Rounding = 0, Callback = function
    (obf_547) obf_13.flySpeed = obf_547;
end
});
obf_101:AddToggle ("InstantTeleport", { Text = "Instant Teleport (Fast)", Default = true, Callback = function
    (obf_549) obf_13.instantTeleport = obf_549;
end
});
obf_101:AddToggle ("EnterDungeons", { Text = "Enter Dungeons (Optional)", Default = false, Callback = function
    (obf_551) obf_13.enterDungeons = obf_551;
end
});
obf_101:AddToggle ("SkipTruckLoot", { Text = "Skip Loot On Truck", Default = true, Callback = function
    (obf_553) obf_13.skipTruckLoot = obf_553;
end
});
obf_101:AddInput ("MinCoinVal", { Default = "0", Numeric = true, Text = "Min Coin Value", Placeholder = "0 = collect all", Callback = function
    (obf_555) obf_13.minCoinValue = tonumber (obf_555) or 0;
end
});
obf_102:AddDropdown ("DumpMode", { Values = { "Auto Sell (TradingPost)", "Smelt at Furnace & Sell", "Smelt at Furnace Only", "Dump on Shredder", "Drop at Start Pos", "None"}, Default = 1, Text = "Dump Mode", Callback = function
    (obf_557) obf_13.dumpMode = obf_557;
end
});
obf_102:AddSlider ("DumpThreshold", { Text = "Dump At (items)", Default = 12, Min = 1, Max = 50, Rounding = 0, Callback = function
    (obf_559) obf_13.dumpThreshold = obf_559;
end
});
obf_102:AddButton ({ Text = "Smelt Now (Furnace)", Func = function
    () task.spawn (function
        () local obf_828 = 0;
        local obf_829;
        while true do
            if (obf_828 == (2 - 1)) then
                obf_13.holdPos = obf_829;
                break;
            end
            if (obf_828 == (0 - 0)) then
                obf_829 = obf_13.holdPos;
                obf_46 ();
                obf_828 = 1;
            end
        end
    end
    );
end
});
obf_102:AddButton ({ Text = "Sell Now (TradingPost)", Func = function
    () task.spawn (obf_39);
end
});
obf_102:AddButton ({ Text = "Shred Bag Now (ScrapCollect)", Func = function
    () task.spawn (obf_43);
end
});
obf_102:AddButton ({ Text = "Drop Bag & Hotbar Junk Now", Func = function
    () task.spawn (function
        () local obf_830 = 0;
        local obf_831;
        while true do
            if (obf_830 == (0 + 0)) then
                if (obf_15.CarryInventoryService and obf_15.CarryInventoryService.DropInventory) then
                    pcall (function
                        () obf_15.CarryInventoryService:DropInventory ():await ();
                    end
                    );
                end
                obf_831 = obf_42 ();
                obf_830 = 1;
            end
            if (obf_830 == 1) then
                obf_16:Notify (string.format ("Dropped Bag + %d loose hotbar items!", obf_831), 67 - (29 + 35));
                break;
            end
        end
    end
    );
end
});
local obf_104 = obf_100:AddRightGroupbox ("Auto Fuel Drill (เติมฟืนอัตโนมัติ)", "flame");
obf_104:AddToggle ("AutoFuelDrill", { Text = "Auto Fuel Drill (เติมฟืนรถเจาะออโต้)", Default = false, Tooltip = "ดูดถ่าน/น้ำมัน/ศพมอนรอบๆ เข้าเตาฟืนของรถเจาะอัตโนมัติเมื่อเชื้อเพลิงต่ำกว่าที่ตั้งไว้", Callback = function
    (obf_561) local obf_562 = 0;
    while true do
        if (0 == obf_562) then
            obf_13.autoFuel = obf_561;
            obf_73 ();
            break;
        end
    end
end
});
obf_104:AddSlider ("FuelThreshold", { Text = "Refuel Below (%)", Default = 85, Min = 10, Max = 98, Rounding = 0, Callback = function
    (obf_563) obf_13.fuelThreshold = obf_563;
end
});
obf_104:AddSlider ("FuelRange", { Text = "Fuel Scan Range (studs)", Default = 1200, Min = 100, Max = 2500, Rounding = 0, Callback = function
    (obf_565) obf_13.fuelRange = obf_565;
end
});
obf_104:AddButton ({ Text = "Refuel Drill Now (เติมฟืนทันที)", Func = function
    () task.spawn (function
        () local obf_832 = obf_72 (true);
        obf_16:Notify (string.format ("Auto Fuel: fed %d fuel items into Drill!", obf_832), 288 - (147 + 138));
    end
    );
end
});
local obf_105 = obf_99:AddTab ("Ores & Scrap", "gem");
local obf_106 = obf_105:AddLeftGroupbox ("Auto Ores", "gem");
local obf_107 = obf_105:AddRightGroupbox ("Scrap Shred Farm", "recycle");
obf_106:AddToggle ("RunOreFarm", { Text = "Run Auto Ores", Default = false, Callback = function
    (obf_567) if obf_567 then
        if obf_16.Toggles.RunLootFarm then
            obf_16.Toggles.RunLootFarm:SetValue (false);
        end
        if obf_16.Toggles.RunScrapFarm then
            obf_16.Toggles.RunScrapFarm:SetValue (false);
        end
        obf_75 ("OreFarm");
    elseif (obf_13.activeMode == "OreFarm") then
        obf_74 ();
    end
end
});
obf_106:AddDropdown ("OreTypes", { Values = { "Coal", "Copper", "Gold", "Diamond", "Ruby", "Emerald", "HeartGem"}, Default = { "Coal", "Copper", "Gold", "Diamond", "Ruby", "Emerald", "HeartGem"}, Multi = true, Text = "Ore Types", Callback = function
    (obf_568) obf_13.oreTypes = {};
    for obf_833, obf_834 in pairs (obf_568) do
        if obf_834 then
            obf_13.oreTypes [obf_833] = true;
        end
    end
end
});
obf_106:AddToggle ("OreCollectDrops", { Text = "Collect Ores Into Bag", Default = true, Callback = function
    (obf_570) obf_13.oreCollectDrops = obf_570;
end
});
obf_106:AddToggle ("OreJoinMines", { Text = "Mine in Mineshafts", Default = true, Callback = function
    (obf_572) obf_13.oreJoinMines = obf_572;
end
});
obf_106:AddToggle ("OreSkipWorm", { Text = "Skip DeathWorm Ores", Default = true, Callback = function
    (obf_574) obf_13.oreSkipDeathWorm = obf_574;
end
});
obf_106:AddToggle ("OreAvoidMobs", { Text = "Avoid Mobs & Low-HP Retreat", Default = true, Callback = function
    (obf_576) obf_13.oreAvoidMobs = obf_576;
end
});
obf_106:AddSlider ("OreDepth", { Text = "Underground Depth", Default = 12, Min = 8, Max = 18, Rounding = 0, Callback = function
    (obf_578) obf_13.oreUnderDepth = obf_578;
end
});
obf_106:AddButton ({ Text = "Smelt Now (Furnace)", Func = function
    () task.spawn (function
        () local obf_835 = 0;
        local obf_836;
        while true do
            if (0 == obf_835) then
                obf_836 = obf_13.holdPos;
                obf_46 ();
                obf_835 = 1;
            end
            if (obf_835 == 1) then
                obf_13.holdPos = obf_836;
                break;
            end
        end
    end
    );
end
});
obf_107:AddToggle ("RunScrapFarm", { Text = "Run Scrap Farm (Collect & Shred)", Default = false, Callback = function
    (obf_580) if obf_580 then
        if obf_16.Toggles.RunLootFarm then
            obf_16.Toggles.RunLootFarm:SetValue (false);
        end
        if obf_16.Toggles.RunOreFarm then
            obf_16.Toggles.RunOreFarm:SetValue (false);
        end
        obf_75 ("ScrapFarm");
    elseif (obf_13.activeMode == "ScrapFarm") then
        obf_74 ();
    end
end
});
local obf_108 = obf_99:AddTab ("Combat & ESP", "swords");
local obf_109 = obf_108:AddLeftGroupbox ("Combat", "swords");
local obf_110 = obf_108:AddRightGroupbox ("ESP", "eye");
obf_109:AddToggle ("KillAura", { Text = "Kill Aura (Melee)", Default = false, Callback = function
    (obf_581) obf_13.killAura = obf_581;
    obf_78 ();
end
});
obf_109:AddSlider ("AuraRange", { Text = "Aura Range", Default = 55, Min = 15, Max = 120, Rounding = 0, Callback = function
    (obf_583) obf_13.auraRange = obf_583;
end
});
obf_109:AddSlider ("AuraInterval", { Text = "Attack Interval (s)", Default = 0.35 0, Min = 1443.15 -1443, Max = 1, Rounding = 2, Callback = function
    (obf_585) obf_13.auraInterval = obf_585;
end
});
obf_109:AddToggle ("SyncServerSwing", { Text = "Sync Server Limit (ปรับจังหวะฟันตามลิมิตเซิร์ฟ)", Default = true, Tooltip = "อ่านค่า AttackSpeed จริงของดาบ/อีเต้อแล้วฟันให้ตรงลิมิตเซิร์ฟเวอร์อัตโนมัติ (ไม่ยิงคำสั่งทิ้ง)", Callback = function
    (obf_587) obf_13.syncServerSwing = obf_587;
end
});
obf_109:AddDivider ();
obf_109:AddToggle ("AuraUnderground", { Text = "Underground Attack (มุดดินตีมอน)", Default = false, Tooltip = "มุดลงใต้เท้ามอนสเตอร์แล้วฟันจากใต้ดิน (มอนตีไม่โดน พอหมดมอนจะเด้งกลับขึ้นมาเอง)", Callback = function
    (obf_589) obf_13.auraUnderground = obf_589;
    if not obf_589 then
        obf_77 ();
    end
end
});
obf_109:AddSlider ("AuraUnderDepth", { Text = "Underground Depth (ความลึก)", Default = 9, Min = 5, Max = 18, Rounding = 0, Callback = function
    (obf_591) obf_13.auraUnderDepth = obf_591;
end
});
local obf_111 = obf_108:AddLeftGroupbox ("Auto Gun (ปืน)", "crosshair");
obf_111:AddToggle ("AutoShootGuns", { Text = "Auto Shoot Guns (ยิงออโต้)", Default = false, Tooltip = "ถือปืนไว้ในมือแล้วระบบจะยิงมอนสเตอร์ในระยะให้อัตโนมัติ", Callback = function
    (obf_593) local obf_594 = 0;
    while true do
        if (0 == obf_594) then
            obf_13.autoShoot = obf_593;
            obf_88 ();
            break;
        end
    end
end
});
obf_111:AddSlider ("ShootRange", { Text = "Shoot Range (studs)", Default = 150, Min = 30, Max = 300, Rounding = 0, Callback = function
    (obf_595) obf_13.shootRange = math.clamp (tonumber (obf_595) or 150, 30, 29 + 271);
end
});
obf_111:AddSlider ("ShootInterval", { Text = "Shoot Interval (s)", Default = 0.1 0, Min = 1646.05 -1646, Max = 0.6 0, Rounding = 2, Callback = function
    (obf_597) obf_13.shootInterval = obf_597;
end
});
obf_111:AddToggle ("HeadshotOnly", { Text = "Always Headshot (เข้าหัวทุกนัด)", Default = true, Callback = function
    (obf_599) obf_13.headshotOnly = obf_599;
end
});
obf_111:AddToggle ("BulletWarp", { Text = "Bullet Warp Headshot (กระสุนวาปเข้าหัวไว)", Default = true, Tooltip = "เสกจุดยิงห่างหัวมอน 0.5 studs ให้กระสุนเข้าหัวทันทีแม่น 100%", Callback = function
    (obf_601) obf_13.bulletWarp = obf_601;
end
});
obf_111:AddToggle ("AutoReload", { Text = "Auto Reload (รีโหลดออโต้)", Default = true, Callback = function
    (obf_603) obf_13.autoReload = obf_603;
end
});
obf_111:AddToggle ("FastReload", { Text = "Fast / Instant Reload (รีโหลดไวไม่ต้องรอชักแม็ก)", Default = true, Tooltip = "ตั้งค่า ReloadTime = 0 และยิงรีโหลดตรงผ่าน Server ทันที", Callback = function
    (obf_605) obf_13.fastReload = obf_605;
end
});
obf_111:AddToggle ("IgnoreIronMobs", { Text = "Ignore Iron/Armored Mobs (ไม่ยิงตัวเหล็ก)", Default = true, Callback = function
    (obf_607) obf_13.ignoreIronMobs = obf_607;
end
});
obf_111:AddToggle ("GunWallCheck", { Text = "Wall Check (ไม่ยิงทะลุกำแพง)", Default = true, Callback = function
    (obf_609) obf_13.wallCheck = obf_609;
end
});
obf_111:AddToggle ("ShotgunZeroSpread", { Text = "Shotgun Zero Spread (ลูกซองไม่กระจาย)", Default = true, Callback = function
    (obf_611) obf_13.zeroSpread = obf_611;
end
});
obf_110:AddToggle ("EspItems", { Text = "Item ESP", Default = false, Callback = function
    (obf_613) local obf_614 = 0;
    while true do
        if (obf_614 == (182 - (156 + 26))) then
            obf_13.espItems = obf_613;
            obf_94 ();
            break;
        end
    end
end
});
obf_110:AddToggle ("EspOres", { Text = "Ore ESP", Default = false, Callback = function
    (obf_615) local obf_616 = 0;
    while true do
        if (obf_616 == (0 - 0)) then
            obf_13.espOres = obf_615;
            obf_94 ();
            break;
        end
    end
end
});
obf_110:AddToggle ("EspNpcs", { Text = "NPC / Enemy ESP", Default = false, Callback = function
    (obf_617) local obf_618 = 0;
    while true do
        if (obf_618 == (960 - (890 + 70))) then
            obf_13.espNpcs = obf_617;
            obf_94 ();
            break;
        end
    end
end
});
local obf_112 = obf_99:AddTab ("Player", "user");
local obf_113 = obf_112:AddLeftGroupbox ("Movement & Visuals", "user");
local obf_114 = obf_112:AddRightGroupbox ("Teleport", "map-pin");
local obf_115 = obf_113:AddToggle ("WalkSpeedOn", { Text = "WalkSpeed", Default = false, Callback = function
    (obf_619) obf_13.walkSpeedEnabled = obf_619;
    local obf_621 = obf_25 ();
    if obf_621 then
        obf_621.WalkSpeed = (obf_619 and math.clamp (tonumber (obf_13.walkSpeed) or 40, 16, 267 - (39 + 78))) or 16;
    end
end
});
obf_115:AddKeyPicker ("WalkSpeedKey", { Default = "Z", SyncToggleState = true, Mode = "Toggle", Text = "WalkSpeed"});
obf_113:AddSlider ("WalkSpeedVal", { Text = "Speed", Default = 40, Min = 16, Max = 150, Rounding = 0, Callback = function
    (obf_622) obf_13.walkSpeed = obf_622;
    if obf_13.walkSpeedEnabled then
        local obf_921 = obf_25 ();
        if obf_921 then
            obf_921.WalkSpeed = math.clamp (tonumber (obf_622) or 40, 16, 150);
        end
    end
end
});
obf_113:AddToggle ("AntiStunOn", { Text = "Anti-Stun & No Swing Slow (กันสตั้น/ฟันไม่หน่วง)", Default = true, Tooltip = "ล็อกความเร็วไม่ให้ตกตอนฟันดาบ และกันสตั้น/ล้มเดินต่อได้ตลอด", Callback = function
    (obf_624) obf_13.antiStun = obf_624;
end
});
local obf_116 = obf_113:AddToggle ("FreeFlyOn", { Text = "Free Fly (บินอิสระ WASD + Space/Ctrl)", Default = false, Callback = function
    (obf_626) obf_13.freeFly = obf_626;
    obf_90 ();
end
});
obf_116:AddKeyPicker ("FreeFlyKey", { Default = "X", SyncToggleState = true, Mode = "Toggle", Text = "Free Fly"});
obf_113:AddSlider ("FreeFlySpeedVal", { Text = "Fly Speed", Default = 80, Min = 20, Max = 300, Rounding = 0, Callback = function
    (obf_628) obf_13.freeFlySpeed = obf_628;
end
});
local obf_117 = obf_113:AddToggle ("NoclipOn", { Text = "Noclip", Default = false, Callback = function
    (obf_630) local obf_631 = 0;
    while true do
        if (obf_631 == (0 + 0)) then
            obf_13.noclip = obf_630;
            obf_26 (obf_630);
            break;
        end
    end
end
});
obf_117:AddKeyPicker ("NoclipKey", { Default = "C", SyncToggleState = true, Mode = "Toggle", Text = "Noclip"});
local obf_118 = obf_113:AddToggle ("FullbrightOn", { Text = "Fullbright", Default = true, Callback = function
    (obf_632) obf_13.fullbright = obf_632;
    obf_89 (obf_632);
end
});
obf_118:AddKeyPicker ("FullbrightKey", { Default = "V", SyncToggleState = true, Mode = "Toggle", Text = "Fullbright"});
obf_113:AddToggle ("AutoSkipCS", { Text = "Auto Skip Cutscenes", Default = true, Callback = function
    (obf_634) obf_13.autoSkipCutscenes = obf_634;
end
});
obf_113:AddToggle ("AntiAfkOn", { Text = "Anti-AFK", Default = true, Callback = function
    (obf_636) obf_13.antiAfk = obf_636;
end
});
obf_114:AddButton ({ Text = "Teleport to Drill", Func = function
    () local obf_638 = 0;
    local obf_639;
    local obf_640;
    local obf_641;
    while true do
        if (obf_638 == (0 + 0)) then
            obf_639 = obf_4:FindFirstChild ("Drill");
            obf_640 = obf_639 and obf_29 (obf_639);
            obf_638 = 1;
        end
        if (1 == obf_638) then
            obf_641 = obf_24 ();
            if (obf_640 and obf_641) then
                obf_641.CFrame = CFrame.new (obf_640 + Vector3.new (0, 6, 0 + 0));
            end
            break;
        end
    end
end
});
obf_114:AddButton ({ Text = "Teleport to Start", Func = function
    () local obf_642 = 0;
    local obf_643;
    local obf_644;
    while true do
        if (obf_642 == (3 - 2)) then
            if ((typeof (obf_643) == "Vector3") and obf_644) then
                obf_644.CFrame = CFrame.new (obf_643 + Vector3.new (0, 6, 1506 - (396 + 1110)));
            end
            break;
        end
        if (obf_642 == (0 + 0)) then
            obf_643 = obf_4:GetAttribute ("Start_Position");
            obf_644 = obf_24 ();
            obf_642 = 1;
        end
    end
end
});
obf_114:AddButton ({ Text = "Return to Lobby", Func = function
    () if (obf_15.TeleportManagerService and obf_15.TeleportManagerService.TeleportToLobby) then
        pcall (function
            () obf_15.TeleportManagerService:TeleportToLobby ();
        end
        );
    end
end
});
local obf_119 = obf_112:AddRightGroupbox ("Shop Warp (วาปร้านค้าทุกร้าน)", "shopping-bag");
local obf_120 = obf_96 ();
obf_13.selectedShopLabel = obf_120 [1];
local obf_123 = obf_119:AddDropdown ("ShopWarpSelect", { Values = obf_120, Default = 1, Text = "Select Shop / Post", Callback = function
    (obf_645) obf_13.selectedShopLabel = obf_645;
end
});
obf_119:AddButton ({ Text = "Warp to Selected Shop", Func = function
    () local obf_647 = 0;
    local obf_648;
    while true do
        if (1 == obf_647) then
            obf_97 (obf_648);
            break;
        end
        if (obf_647 == (601 - (473 + 128))) then
            obf_648 = obf_13.selectedShopLabel and obf_13.shopList [obf_13.selectedShopLabel];
            if not obf_648 then
                local obf_1247 = 0;
                local obf_1248;
                while true do
                    if (obf_1247 == (267 - (38 + 228))) then
                        obf_648 = (obf_13.selectedShopLabel and obf_13.shopList [obf_13.selectedShopLabel]) or obf_13.shopList [obf_1248 [1]];
                        break;
                    end
                    if (0 == obf_1247) then
                        obf_1248 = obf_96 ();
                        if (obf_123 and obf_123.SetValues) then
                            obf_123:SetValues (obf_1248);
                        end
                        obf_1247 = 1;
                    end
                end
            end
            obf_647 = 1;
        end
    end
end
});
obf_119:AddButton ({ Text = "Warp to Nearest Shop", Func = function
    () local obf_649, obf_650 = obf_96 ();
    local obf_651 = obf_24 ();
    if not obf_651 then
        return;
    end
    local obf_652, obf_653 = nil, math.huge;
    for obf_837, obf_838 in ipairs (obf_650) do
        if (obf_838.kind == "Shop") then
            local obf_1044 = 0;
            local obf_1045;
            while true do
                if (obf_1044 == (0 + 0)) then
                    obf_1045 = (obf_838.pos - obf_651.Position).Magnitude;
                    if (obf_1045 < obf_653) then
                        local obf_1434 = 0;
                        while true do
                            if (0 == obf_1434) then
                                obf_653 = obf_1045;
                                obf_652 = obf_838;
                                break;
                            end
                        end
                    end
                    break;
                end
            end
        end
    end
    obf_97 (obf_652 or obf_650 [1]);
end
});
obf_119:AddButton ({ Text = "Refresh Shop List (สแกนร้านทั้งหมด)", Func = function
    () local obf_654, obf_655 = obf_96 ();
    if (obf_123 and obf_123.SetValues) then
        obf_123:SetValues (obf_654);
        if (obf_123.SetValue and obf_654 [1]) then
            obf_123:SetValue (obf_654 [1]);
        end
    end
    obf_13.selectedShopLabel = obf_654 [1];
    obf_16:Notify (string.format ("Found %d Shops / Posts!", # obf_655), 1247 - (334 + 910));
end
});
local obf_124 = obf_99:AddTab ("Settings", "settings");
obf_17:SetLibrary (obf_16);
obf_18:SetLibrary (obf_16);
obf_18:IgnoreThemeSettings ();
obf_18:SetFolder ("SushiHub");
obf_17:SetFolder ("SushiHub");
obf_17:ApplyToTab (obf_124);
obf_18:BuildConfigSection (obf_124);
local obf_125 = obf_124:AddRightGroupbox ("Sushi Hub", "info");
obf_125:AddButton ({ Text = "Copy Discord Invite", Func = function
    () if (typeof (setclipboard) == "function") then
        setclipboard (obf_11);
        obf_16:Notify ("Copied Discord: " ..obf_11, 1 + 3);
    end
end
});
obf_125:AddButton ({ Text = "Unload Script", Func = function
    () if _GENV.SUSHI_NORMAL_UNLOAD then
        _GENV.SUSHI_NORMAL_UNLOAD ();
    end
end
});
obf_13.connections.statusUi = task.spawn (function
    () while obf_19 () do
        pcall (function
            () local obf_922, obf_923 = obf_32 ();
            obf_103:SetText (string.format ("Status: %s | Bag: %d/%d", tostring (obf_13.lastStatus), obf_922, obf_923));
        end
        );
        task.wait (0.5 + 0);
    end
end
);
obf_16:Notify ("Sushi Hub Normal loaded!", 4 + 0);
