-- Sushi Quest / KLZE Quest (keyless, readability-improved build)
-- Removed: startup key gate, saved-key validation, external key checks,
-- expiry/revocation watchdog, key-status footer, and Reset Saved Key control.
-- Existing automation logic and UI features are retained.
-- LuaObfuscator control-flow flattening remains in portions of this file.

--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]--
-- Key verification and expiry watchdog removed.
if not game:IsLoaded() then
  game.Loaded:Wait();
end
task.wait(0.5);
local _GENV=((typeof(getgenv)=="function") and getgenv()) or _G ;
if (type(_GENV.KLZE_QUEST_UNLOAD)=="function") then
  pcall(_GENV.KLZE_QUEST_UNLOAD);
end
local sessionToken={};
_GENV.__KLZE_QUEST_SESSION=sessionToken;
local Players=game:GetService("Players");
local ReplicatedStorage=game:GetService("ReplicatedStorage");
local RunService=game:GetService("RunService");
local Workspace=game:GetService("Workspace");
local CollectionService=game:GetService("CollectionService");
local VirtualInputManager=game:GetService("VirtualInputManager");
local LocalPlayer=Players.LocalPlayer;
local ObsidianBaseUrl="https://raw.githubusercontent.com/deividcomsono/Obsidian/main/";
local state={unloaded=false,activeMode="None",autoStopOnComplete=true,autoDungeonLoop=false,inDungeonSession=false,lobbyMode="Unranked",lobbyPartySize=466 -465 ,autoLobbyParty=false,lobbyPartyBusy=false,flyScan=true,flyHeight=37 + 33 ,flyStepStuds=111 + 9 ,completedDungeons=_GENV.KLZE_CLEARED_GATES or setmetatable({},{__mode="k"}) ,huntDungeonJails=false,visitedDungeonJails=setmetatable({},{__mode="k"}),activeJailDetour=nil,ignoredScrap=setmetatable({},{__mode="k"}),currentDungeonGate=nil,lastDungeonAction=0 -0 ,bossPriority=true,skipStoneBoss=true,skipHighHpMobs=true,maxMobHp=498 + 102 ,pirateCutlassInterval=0.1,mobSearchLaps=2 + 0 ,mobLapCount=0 + 0 ,mobAutoReturnLobby=false,skipCooldownUntil=1230 -1230 ,underAttack=true,underDepth=14,underTargetPos=nil,wasUnderground=false,safeHover=false,hoverHeight=4 + 10 ,auraRange=23 + 32 ,gunRange=140,attackInterval=0.35 -0 ,gunInterval=0.2 -0 ,headshotOnly=true,autoReload=true,isReloading=false,samuraiRange=198 -133 ,samuraiFlyHunt=true,samuraiSkipStone=true,samuraiSkipMoleMan=true,disableCorpseCollision=true,lastCorpseSweep=0 -0 ,lastSamuraiFly=1780 -1780 ,bountyRange=65,bountyFlyHunt=true,lastBountyFly=0 + 0 ,lastBountyFlyLog=0 + 0 ,blacksmithRange=65,blacksmithFlyHunt=true,blacksmithSkipMoleMan=true,lastBlacksmithFly=0 -0 ,lastBlacksmithFlyLog=0,autoUpgradeAnvil=false,autoPlaceAnvil=false,autoReturnLobbyOnAnvilMax=false,anvilCogs=951 -951 ,pirateRange=285 -200 ,pirateShootInterval=0.12 + 0 ,pirateFlyHunt=true,pirateSkipMoleMan=true,autoBuyPistolAmmo=false,autoPrepShotgun=true,gunPrepTargetCoins=680,gunPrepAmmoBoxes=4,bossHoverHeight=331 -311 ,lastShotgunBuyTry=0 -0 ,pirateGoldPickedCount=1212 -1212 ,goldSellPos=nil,goldSearchLaps=1 + 1 ,goldLapCount=0,goldAutoReturnLobby=false,goldHoldPos=nil,prospectorOreTypes={Coal=true,Copper=true,Gold=true,Diamond=true,Ruby=true,Emerald=true,HeartGem=true},prospectorSkipDeathWorm=true,prospectorAutoQuestFilter=true,prospectorFlyHunt=true,prospectorUnderDepth=30 -21 ,prospectorLaps=2 + 0 ,prospectorLapCount=1118 -1118 ,prospectorAutoReturnLobby=false,prospectorJoinMines=true,visitedMinesUntil=setmetatable({},{__mode="k"}),skippedOres=setmetatable({},{__mode="k"}),autoSkipCutscene=true,ignoredGold=setmetatable({},{__mode="k"}),lastShredFly=0,lastShredFlyLog=0,ignoredMobs=setmetatable({},{__mode="k"}),targetLockMob=nil,targetLockTime=0 + 0 ,targetLockHp=0 -0 ,connections={},classData=nil,lastStatus="Idle",debugLog=true,logBuffer={},seenMobLogs=setmetatable({},{__mode="k"}),lastAttackLog=0 -0 };
local debugLogFile="klze_quest_log.txt";
local function LogEvent(v158,v159) local v160=774 -774 ;
local v161;
while true do
  if (v160==1) then
    table.insert(state.logBuffer,v161);
    if ( #state.logBuffer>250) then
      table.remove(state.logBuffer,1);
    end
    v160=2;
  end
  if (v160==0) then
    if not state.debugLog then
      return;
    end
    v161=string.format("[%s][%s] %s",os.date("%H:%M:%S"),tostring(v158),tostring(v159));
    v160=1;
  end
  if (v160==2) then
    if (typeof(appendfile)=="function") then
      pcall(appendfile,debugLogFile,v161 .. "\n" );
    elseif (typeof(writefile)=="function") then
      pcall(writefile,debugLogFile,table.concat(state.logBuffer,"\n") .. "\n" );
    end
    break;
  end
end
end
local function ClearDebugLog() local v162=0;
while true do
  if (0==v162) then
    table.clear(state.logBuffer);
    table.clear(state.seenMobLogs);
    v162=1 + 0 ;
  end
  if (1==v162) then
    if (typeof(writefile)=="function") then
      pcall(writefile,debugLogFile,"");
    end
    break;
  end
end
end
local function LogMobDetails(v163) local v164=0 + 0 ;
local v165;
local v166;
while true do
  if (1==v164) then
    v165=v163:FindFirstChildOfClass("Humanoid");
    v166={};
    v164=2;
  end
  if (v164==0) then
    if ( not state.debugLog or not v163 or state.seenMobLogs[v163]) then
      return;
    end
    state.seenMobLogs[v163]=true;
    v164=1 + 0 ;
  end
  if (v164==2) then
    for v1617,v1618 in pairs(v163:GetAttributes()) do
      table.insert(v166,tostring(v1617) .. "=" .. tostring(v1618) );
    end
    LogEvent("MOB",string.format("%s | Parent=%s | HP=%.0f/%.0f | Attrs=[%s]",v163.Name,(v163.Parent and v163.Parent.Name) or "?" ,(v165 and v165.Health) or 0 ,(v165 and v165.MaxHealth) or 0 ,table.concat(v166,", ")));
    break;
  end
end
end
local KnitServices={};
_GENV.KLZE_CLEARED_GATES=state.completedDungeons;
local Knit=nil;
local ObsidianLibrary=nil;
local v18=101904716406265 + 1315706282 ;
local function IsLobby() return game.PlaceId==v18 ;
end
local function IsSessionActive() return not state.unloaded and (_GENV.__KLZE_QUEST_SESSION==sessionToken) ;
end
local function CancelTrackedTask(v167) local v168=0 -0 ;
local v169;
while true do
  if (v168==0) then
    v169=state.connections[v167];
    if v169 then
      local v1840=0;
      while true do
        if (v1840==0) then
          if (typeof(v169)=="thread") then
            pcall(task.cancel,v169);
          else
            pcall(function() v169:Disconnect();
          end
          );
        end
        state.connections[v167]=nil;
        break;
      end
    end
  end
  break;
end
end
end
local function GetKnit() if Knit then
  return Knit;
end
local v170=ReplicatedStorage:WaitForChild("Packages",20);
if not v170 then
  return nil;
end
local v171=v170:WaitForChild("Knit",52 -32 );
if not v171 then
  return nil;
end
local v172,v173=pcall(require,v171);
if (v172 and v173) then
  Knit=v173;
end
return Knit;
end
local function LoadGameServices() local v174=0 -0 ;
local v175;
while true do
  if (v174==2) then
    return (KnitServices.ClassService~=nil) and (KnitServices.ToolService~=nil) ;
  end
  if (v174==0) then
    v175=GetKnit();
    if not v175 then
      return false;
    end
    v174=1;
  end
  if (v174==1) then
    pcall(function() v175.OnStart():await();
  end
  );
  for v1619,v1620 in ipairs({"ClassService","QuestService","PlayerDataService","ToolService","InteractionService","TeleportManagerService","AnvilService","StationService","DragService","CarryInventoryService","ShopService"}) do
    pcall(function() KnitServices[v1620]=v175.GetService(v1620);
  end
  );
end
v174=2;
end
end
end
local function v24() return LocalPlayer and LocalPlayer.Character ;
end
local function v25() local v176=118 -118 ;
local v177;
while true do
  if (v176==0) then
    v177=v24();
    return v177 and v177:FindFirstChild("HumanoidRootPart") ;
  end
end
end
local function v26() local v178=771 -771 ;
local v179;
while true do
  if (0==v178) then
    v179=v24();
    return v179 and v179:FindFirstChildOfClass("Humanoid") ;
  end
end
end
local function v27() local v180=v24();
if not v180 then
  return nil;
end
for v885,v886 in ipairs(v180:GetChildren()) do
  if v886:IsA("Tool") then
    return v886;
  end
end
return nil;
end
local function v28(v181) if not v181 then
  return nil;
end
if v181:IsA("BasePart") then
  return v181.Position;
end
if v181:IsA("Model") then
  local v1276=v181.PrimaryPart or v181:FindFirstChildWhichIsA("BasePart",true) ;
  return (v1276 and v1276.Position) or nil ;
end
local v182=v181:FindFirstChildWhichIsA("BasePart",true);
return (v182 and v182.Position) or nil ;
end
local function v29(v183) local v184=v25();
if ( not v184 or not v183) then
  return false;
end
local v185=((typeof(v183)=="CFrame") and v183) or CFrame.new(v183) ;
pcall(function() local v887=1776 -1776 ;
local v888;
while true do
  if (v887==0) then
    v888=v26();
    if (v888 and (v888.Sit or v888.SeatPart)) then
      local v2002=0 + 0 ;
      while true do
        if (v2002==0) then
          v888.Sit=false;
          v888:ChangeState(Enum.HumanoidStateType.Jumping);
          break;
        end
      end
    end
    v887=3 -2 ;
  end
  if (v887==1) then
    v184.AssemblyLinearVelocity=Vector3.zero;
    v184.AssemblyAngularVelocity=Vector3.zero;
    v887=441 -439 ;
  end
  if (2==v887) then
    v184.CFrame=v185;
    break;
  end
end
end
);
return true;
end
local function v30(v186) if ( not v186 or not v186:IsA("Tool")) then
  return false;
end
local v187=string.lower(tostring(v186:GetAttribute("Class") or "" ));
local v188=string.lower(v186.Name);
return (v186:GetAttribute("Ammo")~=nil) or (v187=="gun") or (v188:find("rifle",801 -800 ,true)~=nil) or (v188:find("shotgun",1,true)~=nil) or (v188:find("revolver",1 -0 ,true)~=nil) or (v188:find("flintlock",786 -785 ,true)~=nil) or (v188:find("musket",1 -0 ,true)~=nil) or (v188:find("pistol",1 + 0 ,true)~=nil) or (v188:find("launcher",1,true)~=nil) or (v188:find("rpg",191 -190 ,true)~=nil) ;
end
local function v31(v189) if ( not v189 or not v189:IsA("Tool")) then
  return false;
end
if v30(v189) then
  return false;
end
local v190=string.lower(tostring(v189:GetAttribute("Class") or "" ));
local v191=string.lower(tostring(v189:GetAttribute("ActionType") or "" ));
local v192=string.lower(v189.Name);
if ((v190=="pickaxe") or (v192:find("pickaxe",1799 -1798 ,true)~=nil)) then
  return false;
end
return (v190=="sword") or (v190=="melee") or (v191=="swing") or (v192:find("sword",1,true)~=nil) or (v192:find("cutlass",1 + 0 ,true)~=nil) or (v192:find("hammer",1,true)~=nil) or (v192:find("executioner",1 + 0 ,true)~=nil) or (v192:find("blade",849 -848 ,true)~=nil) or (v192:find("axe",1,true)~=nil) or (v192:find("katana",1 + 0 ,true)~=nil) or (v192:find("scythe",3 -2 ,true)~=nil) ;
end
local function v32(v193) local v194=0 + 0 ;
local v195;
local v196;
while true do
  if (v194==0) then
    if ( not v193 or not v193:IsA("Tool")) then
      return false;
    end
    v195=string.lower(tostring(v193:GetAttribute("Class") or "" ));
    v194=1;
  end
  if (v194==1) then
    v196=string.lower(v193.Name);
    return (v195=="pickaxe") or (v196:find("pickaxe",1 + 0 ,true)~=nil) ;
  end
end
end
local function v33(v197) local v198=571 -571 ;
local v199;
while true do
  if (1==v198) then
    v199=string.lower(tostring(v197:GetAttribute("Mutations") or v197:GetAttribute("Mutation") or v197:GetAttribute("MutationModelName") or "" ));
    return (v199:find("stone",2 -1 ,true)~=nil) or (v199:find("iron",1 -0 ,true)~=nil) or (v199:find("armor",1,true)~=nil) ;
  end
  if (v198==0) then
    if ( not v197 or not v197.Parent) then
      return false;
    end
    if ((v197:GetAttribute("DeflectPart")==true) or (v197:GetAttribute("Mutation_Stone")==true)) then
      return true;
    end
    v198=1;
  end
end
end
local function v34(v200) if ( not v200 or not v200.Parent) then
  return false;
end
local v201=string.lower(tostring(v200.Name or "" ) .. " " .. tostring(v200:GetAttribute("RealName") or "" ) .. " " .. tostring(v200:GetAttribute("AwardType") or "" ) .. " " .. tostring(v200:GetAttribute("NpcSoundType") or "" ) );
if v201:find("mole",1,true) then
  return true;
end
local v202=v200:FindFirstChildOfClass("Humanoid");
if (v202 and (v202.MaxHealth>=2500) and (v200:GetAttribute("DungeonWaveNpc")~=true)) then
  return true;
end
return false;
end
local function v35(v203) if ( not state.skipHighHpMobs or not v203 or not v203.Parent) then
  return false;
end
local v204=v203:FindFirstChildOfClass("Humanoid");
local v205=tonumber(state.maxMobHp) or 1000 ;
if (v204 and (v204.MaxHealth>v205)) then
  return true;
end
return false;
end
local function v36() local v206=0;
local v207;
local v208;
local v209;
local v210;
while true do
  if (v206==0) then
    if not state.disableCorpseCollision then
      return;
    end
    v207=tick();
    v206=1 + 0 ;
  end
  if (v206==1) then
    if ((v207-state.lastCorpseSweep)<1.5) then
      return;
    end
    state.lastCorpseSweep=v207;
    v206=2;
  end
  if (v206==2) then
    v208=nil;
    function v208(v1625) for v1842,v1843 in ipairs(v1625:GetDescendants()) do
      if (v1843:IsA("BasePart") and v1843.CanCollide) then
        v1843.CanCollide=false;
      end
    end
  end
  v206=3;
end
if (v206==3) then
  v209=Workspace:FindFirstChild("Npc") or Workspace:FindFirstChild("NPC") ;
  if v209 then
    for v2003,v2004 in ipairs(v209:GetChildren()) do
      local v2005=0;
      local v2006;
      while true do
        if (v2005==0) then
          v2006=v2004:FindFirstChildOfClass("Humanoid");
          if (v2006 and (v2006.Health<=0)) then
            v208(v2004);
          end
          break;
        end
      end
    end
  end
  v206=2 + 2 ;
end
if (v206==4) then
  v210=Workspace:FindFirstChild("Items");
  if v210 then
    for v2007,v2008 in ipairs(v210:GetChildren()) do
      if ((v2008:GetAttribute("Corpse")~=nil) or (v2008:GetAttribute("IsCorpse")==true) or v2008:FindFirstChildOfClass("Humanoid")) then
        v208(v2008);
      end
    end
  end
  break;
end
end
end
local function v37(v211) local v212=0;
local v213;
while true do
  if (0==v212) then
    v213=tonumber(v211:GetAttribute("Damage")) or tonumber(v211:GetAttribute("BaseDamage")) or 0 ;
    if (((v211.Name=="Sword_Executioner") or (v211.Name=="Sword_Samurai") or (v211.Name=="Sword_BountyHunter")) and (v213==0)) then
      v213=105 -55 ;
    elseif ((v211.Name=="Sword_Wooden") and (v213==0)) then
      v213=5;
    end
    v212=1221 -1220 ;
  end
  if (v212==1) then
    return v213;
  end
end
end
local function v38(v214) local v215=0 -0 ;
local v216;
local v217;
local v218;
local v219;
local v220;
while true do
  if (v215==1) then
    v219=v24();
    v220=LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack") ;
    v215=1237 -1235 ;
  end
  if (v215==0) then
    v216,v217=nil, -1;
    v218={};
    v215=1;
  end
  if (v215==3) then
    for v1626,v1627 in ipairs(v218) do
      for v1844,v1845 in ipairs(v1627:GetChildren()) do
        if (v1845:IsA("Tool") and v214(v1845)) then
          local v2134=0 -0 ;
          local v2135;
          while true do
            if (v2134==0) then
              v2135=v37(v1845);
              if (v2135>v217) then
                v217=v2135;
                v216=v1845;
              end
              break;
            end
          end
        end
      end
    end
    return v216;
  end
  if (v215==2) then
    if v219 then
      table.insert(v218,v219);
    end
    if v220 then
      table.insert(v218,v220);
    end
    v215=1 + 2 ;
  end
end
end
local function v39(v221) if ( not KnitServices.ToolService or not v221) then
  return false;
end
local v222=v27();
if (v222==v221) then
  return true;
end
if v222 then
  local v1277=0 + 0 ;
  while true do
    if (0==v1277) then
      pcall(function() KnitServices.ToolService:UnequipTool();
    end
    );
    task.wait(0.05);
    break;
  end
end
end
local v223=pcall(function() KnitServices.ToolService:EquipTool(v221);
end
);
return v223;
end
local function v40(v224,v225) local v226=0;
local v227;
while true do
  if (0==v226) then
    if not v224 then
      return;
    end
    v227=v224:GetAttribute("HubBaseRange") or v224:GetAttribute("Range") or 10 ;
    v226=1164 -1163 ;
  end
  if (v226==1) then
    if not v224:GetAttribute("HubBaseRange") then
      v224:SetAttribute("HubBaseRange",v227);
    end
    v224:SetAttribute("Range",math.max(v227,tonumber(v225) or v227 ));
    break;
  end
end
end
local function v41(v228,v229) if not v228 then
  return nil;
end
local v230=v228:GetPivot();
local v231,v232,v233=pcall(function() return v228:GetBoundingBox();
end
);
local v234=v230.Position.Y-2 ;
local v235,v236=v230.Position.X,v230.Position.Z;
if (v231 and (typeof(v232)=="CFrame") and (typeof(v233)=="Vector3")) then
  v234=v232.Position.Y-(v233.Y * 0.5) ;
  v235,v236=v232.Position.X,v232.Position.Z;
end
return Vector3.new(v235,v234-(v229 or state.underDepth or 8) ,v236);
end
local function v42(v237) local v238=0 + 0 ;
local v239;
while true do
  if (v238==0) then
    v239=v24();
    if not v239 then
      return;
    end
    v238=1 + 0 ;
  end
  if (v238==1) then
    for v1628,v1629 in ipairs(v239:GetDescendants()) do
      if v1629:IsA("BasePart") then
        v1629.CanCollide= not v237;
      end
    end
    break;
  end
end
end
local function v43(v240) local v241=0;
local v242;
local v243;
while true do
  if (0==v241) then
    if not v240 then
      return nil;
    end
    v242=v240:GetAttribute("Ammo");
    v241=1;
  end
  if (v241==2) then
    if (v243 and v243:IsA("ValueBase") and (typeof(v243.Value)=="number")) then
      return v243.Value;
    end
    return nil;
  end
  if (v241==1) then
    if (typeof(v242)=="number") then
      return v242;
    end
    v243=v240:FindFirstChild("Ammo");
    v241=2;
  end
end
end
local function v44(v244) if (state.isReloading or not v244) then
  return false;
end
state.isReloading=true;
task.spawn(function() pcall(function() if (KnitServices.ToolService and KnitServices.ToolService.Update) then
  local v1630=0;
  while true do
    if (v1630==0) then
      KnitServices.ToolService.Update:Fire({"Reload",v244});
      KnitServices.ToolService.Update:Fire({"Reload"});
      break;
    end
  end
end
end
);
pcall(function() local v1280=GetKnit();
local v1281=v1280 and v1280.GetController("ToolController") ;
if (v1281 and v1281.ActiveTool) then
  if (type(v1281.ActiveTool.Reload)=="function") then
    v1281.ActiveTool:Reload();
  elseif (type(v1281.ActiveTool.reload)=="function") then
    v1281.ActiveTool:reload();
  end
end
end
);
task.spawn(function() pcall(function() VirtualInputManager:SendKeyEvent(true,Enum.KeyCode.R,false,game);
task.wait(0.03);
VirtualInputManager:SendKeyEvent(false,Enum.KeyCode.R,false,game);
end
);
end
);
local v889=os.clock() + 0.45 ;
while (os.clock()<v889) and IsSessionActive() do
  local v1282=v43(v244);
  if ((v1282~=nil) and (v1282>0)) then
    break;
  end
  task.wait(0.03);
end
state.isReloading=false;
end
);
return true;
end
local v45={[2]={BossMeleeKills=54 -29 ,BossGunKills=37 -12 },[179 -176 ]={BossMeleeKills=139 -89 ,BossGunKills=12 + 38 }};
local v46={[2]={MeleeCrits=25,MeleeKills=3913 -1413 },[3]={MeleeCrits=50,MeleeKills=5000}};
local v47={[2]={BanditMinerKills=50,CrazyMinerKills=50},[3]={BanditMinerKills=1069 -969 ,CrazyMinerKills=1521 -1421 }};
local v48={[2]={BlacksmithHammerKills=1500,BuyAnvilUpgrade=117 + 133 },[8 -5 ]={BuyAnvilUpgrade=213 + 287 ,ForgeScrap=2000}};
local v49={[2]={FlintlockKills=2978 -1478 ,SellGoldItems=1978 -1478 },[1913 -1910 ]={CutlassKills=52 + 2948 ,SellGoldItems=108 + 892 }};
local v50={[2]={MineGems=753 -503 ,MineOres=1929 -929 },[2 + 1 ]={MineGems=1144 -644 ,MineOres=2000}};
local function v51() local v246=0 + 0 ;
local v247;
local v248;
while true do
  if (1==v246) then
    if (v247 and (type(v248)=="table")) then
      if ( not v248.Catalog and state.classData and state.classData.Catalog) then
        v248.Catalog=state.classData.Catalog;
      end
      state.classData=v248;
    end
    return state.classData;
  end
  if (v246==0) then
    if not KnitServices.ClassService then
      return nil;
    end
    v247,v248=pcall(function() local v1631=0 -0 ;
    local v1632;
    local v1633;
    while true do
      if (0==v1631) then
        v1632,v1633=KnitServices.ClassService:GetClasses():await();
        return v1633;
      end
    end
  end
  );
  v246=434 -433 ;
end
end
end
local function v52(v249) local v250=state.classData;
if not v250 then
  return {selected="Unknown",className=v249 or "Unknown" ,level=0,objs={},reqs={}};
end
local v251=v249 or tostring(v250.SelectedClass or "None" ) ;
local v252=(v250.ClassProgress and v250.ClassProgress[v251]) or {} ;
local v253=tonumber(v252.Level) or 1 ;
local v254=v252.Objectives or {} ;
local v255=(v250.Catalog and v250.Catalog[v251]) or {} ;
local v256=v253 + 1 ;
local v257=(v255.Requirements and (v255.Requirements[v256] or v255.Requirements[tostring(v256)])) or ((v251=="Executioner") and v45[v256]) or ((v251=="Samurai") and v46[v256]) or ((v251=="Bounty Hunter") and v47[v256]) or ((v251=="Blacksmith") and v48[v256]) or ((v251=="Pirate") and v49[v256]) or ((v251=="Prospector") and v50[v256]) or {} ;
return {selected=tostring(v250.SelectedClass or "None" ),className=v251,level=v253,objs=v254,reqs=v257};
end
local function v53() local v258=0 + 0 ;
local v259;
local v260;
local v261;
while true do
  if (v258==1) then
    v261=tonumber(v259.reqs.BossGunKills) or 0 ;
    return {selected=v259.selected,level=v259.level,melee={cur=tonumber(v259.objs.BossMeleeKills) or 0 ,req=v260,active=v260>0 },gun={cur=tonumber(v259.objs.BossGunKills) or 0 ,req=v261,active=v261>0 },rawReqs=v259.reqs,rawObjs=v259.objs};
  end
  if (v258==0) then
    v259=v52("Executioner");
    v260=tonumber(v259.reqs.BossMeleeKills) or 0 ;
    v258=1094 -1093 ;
  end
end
end
local function v54() local v262=v52("Samurai");
local v263=tonumber(v262.reqs.MeleeCrits) or 0 ;
local v264=tonumber(v262.reqs.MeleeKills) or 0 ;
return {selected=v262.selected,level=v262.level,crits={cur=tonumber(v262.objs.MeleeCrits) or 0 ,req=v263,active=v263>0 },kills={cur=tonumber(v262.objs.MeleeKills) or 0 ,req=v264,active=v264>0 }};
end
local function v55() local v265=0;
local v266;
local v267;
local v268;
while true do
  if (v265==1) then
    v268=tonumber(v266.reqs.CrazyMinerKills) or 0 ;
    return {selected=v266.selected,level=v266.level,bandit={cur=tonumber(v266.objs.BanditMinerKills) or 0 ,req=v267,active=v267>0 },crazy={cur=tonumber(v266.objs.CrazyMinerKills) or 0 ,req=v268,active=v268>0 }};
  end
  if (v265==0) then
    v266=v52("Bounty Hunter");
    v267=tonumber(v266.reqs.BanditMinerKills) or 0 ;
    v265=2 -1 ;
  end
end
end
local function v56() local v269=v52("Blacksmith");
local v270=tonumber(v269.reqs.BlacksmithHammerKills) or 0 ;
local v271=tonumber(v269.reqs.BuyAnvilUpgrade) or 0 ;
local v272=tonumber(v269.reqs.ForgeScrap) or 0 ;
return {selected=v269.selected,level=v269.level,hammer={cur=tonumber(v269.objs.BlacksmithHammerKills) or 0 ,req=v270,active=v270>0 },anvil={cur=tonumber(v269.objs.BuyAnvilUpgrade) or 0 ,req=v271,active=v271>0 },forge={cur=tonumber(v269.objs.ForgeScrap) or 0 ,req=v272,active=v272>0 }};
end
local function v57() local v273=0;
local v274;
local v275;
local v276;
local v277;
while true do
  if (v273==0) then
    v274=v52("Pirate");
    v275=tonumber(v274.reqs.FlintlockKills) or 0 ;
    v273=1 -0 ;
  end
  if (v273==1) then
    v276=tonumber(v274.reqs.CutlassKills) or 0 ;
    v277=tonumber(v274.reqs.SellGoldItems) or 0 ;
    v273=1 + 1 ;
  end
  if (2==v273) then
    return {selected=v274.selected,level=v274.level,flintlock={cur=tonumber(v274.objs.FlintlockKills) or 0 ,req=v275,active=v275>0 },cutlass={cur=tonumber(v274.objs.CutlassKills) or 0 ,req=v276,active=v276>0 },gold={cur=tonumber(v274.objs.SellGoldItems) or 0 ,req=v277,active=v277>0 }};
  end
end
end
local function v58() local v278=0 + 0 ;
local v279;
local v280;
local v281;
while true do
  if (v278==0) then
    v279=v52("Prospector");
    v280=tonumber(v279.reqs.MineGems) or 0 ;
    v278=1;
  end
  if (v278==1) then
    v281=tonumber(v279.reqs.MineOres) or 0 ;
    return {selected=v279.selected,level=v279.level,gems={cur=tonumber(v279.objs.MineGems) or 0 ,req=v280,active=v280>0 },ores={cur=tonumber(v279.objs.MineOres) or 0 ,req=v281,active=v281>0 }};
  end
end
end
local function v59(v282) local v283=0;
while true do
  if (v283==0) then
    if ( not v282 or not v282:IsA("Model") or (v282.Parent~=Workspace)) then
      return false;
    end
    return tostring(v282.Name or "" ):find("DungeonGate_",1016 -1015 ,true)~=nil ;
  end
end
end
local function v60(v284) if not v284 then
  return false;
end
local v285=tonumber(v284:GetAttribute("MaxWave")) or 0 ;
local v286=tonumber(v284:GetAttribute("CurrentWave")) or 0 ;
local v287=tonumber(v284:GetAttribute("Enemy"));
if ((v285>0) and (v286>=v285) and (v287~=nil) and (v287<=0)) then
  return true;
end
return false;
end
local function v61(v288) local v289=v25();
local v290=v289 and v289.Position ;
if not v290 then
  return nil,math.huge;
end
local v291,v292=nil,math.huge;
for v891,v892 in ipairs(Workspace:GetChildren()) do
  if (v59(v892) and ( not v288 or ( not state.completedDungeons[v892] and not v60(v892)))) then
    local v1479=1187 -1187 ;
    local v1480;
    local v1481;
    while true do
      if (v1479==1) then
        if v1481 then
          local v2215=0 + 0 ;
          local v2216;
          while true do
            if (v2215==0) then
              v2216=(v1481-v290).Magnitude;
              if (v2216<v292) then
                v292=v2216;
                v291=v892;
              end
              break;
            end
          end
        end
        break;
      end
      if (v1479==0) then
        v1480=v892:FindFirstChild("QueueSpot",true) or v892:FindFirstChild("Path1") or v892:FindFirstChild("Gate") or v892 ;
        v1481=v28(v1480) or v28(v892) ;
        v1479=1833 -1832 ;
      end
    end
  end
end
return v291,v292;
end
local function v62() local v293=v25();
local v294=v293 and v293.Position ;
if not v294 then
  return nil;
end
local v295,v296=nil,math.huge;
for v893,v894 in ipairs(Workspace:GetDescendants()) do
  if (v894:IsA("ProximityPrompt") and v894.Enabled) then
    local v1482=string.lower(tostring(v894.ActionText or "" ));
    local v1483=string.lower(tostring(v894.ObjectText or "" ));
    local v1484=((v1483=="dungeon") and (v1482:find("exit",835 -834 ,true)~=nil)) or (v1482=="sair") ;
    if v1484 then
      local v1847=0;
      local v1848;
      local v1849;
      while true do
        if (v1847==1) then
          if ((v1849<=500) and (v1849<v296)) then
            local v2354=0 + 0 ;
            while true do
              if (v2354==0) then
                v296=v1849;
                v295=v894;
                break;
              end
            end
          end
          break;
        end
        if (v1847==0) then
          v1848=v28(v894.Parent);
          v1849=(v1848 and (v1848-v294).Magnitude) or math.huge ;
          v1847=4 -3 ;
        end
      end
    end
  end
end
return v295;
end
local function v63() local v297=0 -0 ;
while true do
  if (0==v297) then
    if (tick()<(state.skipCooldownUntil or 0)) then
      return false;
    end
    if state.inDungeonSession then
      return true;
    end
    v297=1;
  end
  if (v297==2) then
    return false;
  end
  if (v297==1) then
    if (LocalPlayer:GetAttribute("InDungeon")==true) then
      return true;
    end
    if (v62()~=nil) then
      return true;
    end
    v297=3 -1 ;
  end
end
end
local function v64(v298) local v299=1931 -1931 ;
local v300;
local v301;
while true do
  if (1==v299) then
    v301=v300 or v298 ;
    for v1634,v1635 in ipairs(v301:GetDescendants()) do
      if (v1635:IsA("ProximityPrompt") and v1635.Enabled) then
        local v2010=string.lower(tostring(v1635.ActionText or "" ));
        if (v2010:find("enter",1218 -1217 ,true) or (v2010=="")) then
          return v1635;
        end
      end
    end
    v299=2;
  end
  if (v299==0) then
    if not v298 then
      return nil;
    end
    v300=v298:FindFirstChild("Gate");
    v299=1 -0 ;
  end
  if (2==v299) then
    return nil;
  end
end
end
local function v65(v302) if not v302 then
  return false;
end
if (typeof(fireproximityprompt)=="function") then
  local v1283=0;
  while true do
    if (v1283==0) then
      pcall(fireproximityprompt,v302);
      return true;
    end
  end
end
pcall(function() local v895=859 -859 ;
while true do
  if (v895==0) then
    v302:InputHoldBegin();
    task.wait((v302.HoldDuration or 0) + 0.1 );
    v895=1 + 0 ;
  end
  if (v895==1) then
    v302:InputHoldEnd();
    break;
  end
end
end
);
return true;
end
local function v66(v303) local v304=0;
local v305;
local v306;
while true do
  if (v304==1) then
    if ((typeof(v305)=="number") and (tick()<v305)) then
      return false;
    end
    if Players:GetPlayerFromCharacter(v303) then
      return false;
    end
    v304=839 -837 ;
  end
  if (v304==2) then
    if (v303:GetAttribute("NpcFaction")=="FriendlyCompanion") then
      return false;
    end
    if (v303:GetAttribute("MimicChestDamageable")==false) then
      return false;
    end
    v304=3 + 0 ;
  end
  if (v304==0) then
    if ( not v303 or not v303.Parent) then
      return false;
    end
    v305=state.ignoredMobs[v303];
    v304=1;
  end
  if (v304==4) then
    if ((v303:GetAttribute("RuntimeChestModel")==true) and (v306.MaxHealth>100000000)) then
      return false;
    end
    return true;
  end
  if (v304==3) then
    v306=v303:FindFirstChildOfClass("Humanoid");
    if ( not v306 or (v306.Health<=0)) then
      return false;
    end
    v304=1286 -1282 ;
  end
end
end
local function v67(v307) if not v307 then
  return false;
end
if ((v307:GetAttribute("IsBoss")==true) or (v307:GetAttribute("Boss")==true)) then
  return true;
end
local v308=string.lower(tostring(v307.Name or "" ) .. " " .. tostring(v307:GetAttribute("RealName") or "" ) .. " " .. tostring(v307:GetAttribute("AwardType") or "" ) );
if state.currentDungeonGate then
  local v1284=string.lower(tostring(state.currentDungeonGate:GetAttribute("BossWaveName") or "" ));
  if ((v1284~="") and v308:find(v1284,2 -1 ,true)) then
    return true;
  end
end
if (v308:find("boss",4 -3 ,true) or v308:find("goblin_brute",1 + 0 ,true) or v308:find("mole man",391 -390 ,true) or v308:find("moleman",1 -0 ,true) or v308:find("lord",1 + 0 ,true) or v308:find("widow",1 + 0 ,true) or v308:find("king",1 + 0 ,true) or v308:find("queen",2 -1 ,true) or v308:find("golem",1 + 0 ,true) or v308:find("warden",79 -78 ,true) or v308:find("giant",2 -1 ,true) or v308:find("titan",1 + 0 ,true) or v308:find("chief",1,true) or v308:find("dragon",1 + 0 ,true) or v308:find("guardian",1 -0 ,true) or v308:find("champion",1,true) or v308:find("general",1 + 0 ,true) or v308:find("commander",1,true) or v308:find("colossus",902 -901 ,true) or v308:find("behemoth",1,true) or v308:find("reaper",2 -1 ,true)) then
  return true;
end
local v309=v307:FindFirstChildOfClass("Humanoid");
if ((v307:GetAttribute("DungeonWaveNpc")==true) and (v307:GetAttribute("GoblinScepterConvertible")==false)) then
  return true;
end
if ((v307:GetAttribute("DungeonWaveNpc")==true) and v309 and (v309.MaxHealth>=1200)) then
  return true;
end
local v310=v307.Parent;
while v310 and (v310~=Workspace) do
  if string.lower(v310.Name or "" ):find("wave",1869 -1868 ,true) then
    return true;
  end
  v310=v310.Parent;
end
return false;
end
local function v68() local v311=0 -0 ;
while true do
  if (v311==0) then
    if (state.activeMode=="Samurai") then
      return false;
    end
    return state.autoDungeonLoop==true ;
  end
end
end
local function v69(v312,v313) local v314=27 -27 ;
local v315;
local v316;
while true do
  if (v314==2) then
    if ((typeof(v315)=="Vector3") and (typeof(v316)=="Vector3")) then
      local v1850=Vector3.new(v316.X-v315.X ,0,v316.Z-v315.Z );
      if (v1850.Magnitude>0.1) then
        local v2138=v1850.Unit;
        local v2139=Vector3.new(v313.X-v315.X ,1732 -1732 ,v313.Z-v315.Z );
        local v2140=(v2139-(v2138 * v2139:Dot(v2138))).Magnitude;
        if (v2140>160) then
          return true;
        end
      end
    end
    return false;
  end
  if (v314==1) then
    v315=Workspace:GetAttribute("Start_Position");
    v316=Workspace:GetAttribute("End_Position");
    v314=1 + 1 ;
  end
  if (v314==0) then
    if ((v312:GetAttribute("DungeonWaveNpc")==true) or (v312:GetAttribute("SessionDungeonId")~=nil)) then
      return true;
    end
    if not v313 then
      return false;
    end
    v314=1 + 0 ;
  end
end
end
local function v70(v317) local v318=940 -940 ;
local v319;
local v320;
local v321;
local v322;
local v323;
local v324;
local v325;
while true do
  if (3==v318) then
    return v322;
  end
  if (v318==1) then
    v322,v323={},{};
    v324=nil;
    function v324(v1636) local v1637=1390 -1390 ;
    local v1638;
    while true do
      if (v1637==2) then
        if (v1638 and ((v321==math.huge) or ((v1638-v320).Magnitude<=v321))) then
          v323[v1636]=true;
          table.insert(v322,v1636);
        end
        break;
      end
      if (v1637==1) then
        v1638=v28(v1636);
        if ( not state.huntDungeonJails and not (v68() and state.inDungeonSession)) then
          if v69(v1636,v1638) then
            return;
          end
        end
        v1637=5 -3 ;
      end
      if (v1637==0) then
        if ( not v1636 or v323[v1636] or not v66(v1636)) then
          return;
        end
        if (v68() and state.inDungeonSession and (v1636:GetAttribute("DungeonWaveNpc")~=true)) then
          return;
        end
        v1637=1 -0 ;
      end
    end
  end
  v325=Workspace:FindFirstChild("Npc") or Workspace:FindFirstChild("NPC") ;
  v318=1663 -1661 ;
end
if (v318==2) then
  if v325 then
    for v2011,v2012 in ipairs(v325:GetChildren()) do
      if v2012:IsA("Model") then
        v324(v2012);
      end
    end
  end
  for v1639,v1640 in ipairs(CollectionService:GetTagged("NpcManager")) do
    if v1640:IsA("Model") then
      v324(v1640);
    end
  end
  if (( #v322==0) and ((tick() -(state.lastDeepMobScan or 0))>=1.5)) then
    state.lastDeepMobScan=tick();
    for v2013,v2014 in ipairs(Workspace:GetDescendants()) do
      if (v2014:IsA("Humanoid") and v2014.Parent and v2014.Parent:IsA("Model")) then
        if (v2014.Parent:GetAttribute("NpcFaction")=="Enemy") then
          v324(v2014.Parent);
        end
      end
    end
  end
  table.sort(v322,function(v1641,v1642) if state.bossPriority then
    local v2015=242 -242 ;
    local v2016;
    local v2017;
    while true do
      if (v2015==0) then
        v2016,v2017=v67(v1641),v67(v1642);
        if (v2016~=v2017) then
          return v2016;
        end
        break;
      end
    end
  end
  local v1643,v1644=v28(v1641),v28(v1642);
  if not v1643 then
    return false;
  end
  if not v1644 then
    return true;
  end
  return (v1643-v320).Magnitude<(v1644-v320).Magnitude ;
end
);
v318=3;
end
if (v318==0) then
  v319=v25();
  if not v319 then
    return {};
  end
  v320=v319.Position;
  v321=v317 or math.huge ;
  v318=2 -1 ;
end
end
end
local function v71() local v326=GetKnit();
if not v326 then
  return false;
end
local v327,v328=pcall(function() return v326.GetController("ToolController");
end
);
if ( not v327 or not v328 or not v328.ActiveTool) then
  return false;
end
local v329=v328.ActiveTool;
if (type(v329.Swing)~="function") then
  return false;
end
local v330=false;
pcall(function() local v897=0;
while true do
  if (v897==1) then
    v330=true;
    break;
  end
  if (v897==0) then
    if (typeof(v329)=="table") then
      local v2018=0 + 0 ;
      while true do
        if (v2018==1) then
          if (v329.CanSwing~=nil) then
            v329.CanSwing=true;
          end
          if (v329.canSwing~=nil) then
            v329.canSwing=true;
          end
          break;
        end
        if (0==v2018) then
          if (v329.Debounce~=nil) then
            v329.Debounce=false;
          end
          if (v329.debounce~=nil) then
            v329.debounce=false;
          end
          v2018=1;
        end
      end
    end
    v329:Swing();
    v897=1;
  end
end
end
);
return v330;
end
local function v72(v331,v332,v333) local v334=0;
while true do
  if (v334==1) then
    v71();
    return pcall(function() KnitServices.ToolService.Update:Fire({"Swing",v332});
  end
  );
end
if (0==v334) then
  v40(v331,v333);
  pcall(function() if (v331 and (type(v331.Activate)=="function")) then
    v331:Activate();
  end
end
);
v334=1 + 0 ;
end
end
end
local function v73(v335,v336) if not v335 then
  return false;
end
local v337=v335:FindFirstChildOfClass("Humanoid");
local v338=(v337 and v337.Health) or 0 ;
local v339=tick();
if ((v335~=state.targetLockMob) or (v338<(state.targetLockHp-0.5))) then
  local v1285=0 -0 ;
  while true do
    if (0==v1285) then
      state.targetLockMob=v335;
      state.targetLockTime=v339;
      v1285=1;
    end
    if (v1285==1) then
      state.targetLockHp=v338;
      return false;
    end
  end
end
if ((v339-state.targetLockTime)>=(v336 or 5)) then
  local v1286=0;
  while true do
    if (v1286==1) then
      LogEvent("SKIP","No HP drop for 5s, skipping mob: " .. tostring(v335.Name) );
      return true;
    end
    if (0==v1286) then
      state.ignoredMobs[v335]=v339 + 30 ;
      state.targetLockMob=nil;
      v1286=1;
    end
  end
end
return false;
end
local function v74(v340,v341) if (v67(v341) or not v33(v341)) then
  return false;
end
local v342=v38(v32);
if not v342 then
  return false;
end
if not v39(v342) then
  return false;
end
local v343={};
for v898,v899 in ipairs(v340) do
  if ( not v67(v899) and v33(v899)) then
    table.insert(v343,v899);
  end
end
if ( #v343==0) then
  return false;
end
local v344,v345=v72(v342,v343,state.auraRange);
if not v344 then
  LogEvent("ERR","Pickaxe swing failed: " .. tostring(v345) );
elseif ((tick() -state.lastAttackLog)>=3) then
  local v1645=0 + 0 ;
  while true do
    if (v1645==0) then
      state.lastAttackLog=tick();
      LogEvent("PICKAXE",string.format("Swing x%d (%s) -> %s", #v343,v342.Name,v341.Name));
      break;
    end
  end
end
state.lastStatus="Pickaxe -> " .. tostring(v341.Name) ;
return true;
end
local function v75() local v347=0 -0 ;
local v348;
local v349;
local v350;
local v351;
local v352;
local v353;
local v354;
while true do
  if (v347==2) then
    if v351 then
      local v1857=0 -0 ;
      while true do
        if (v1857==0) then
          v350();
          if v74(v348,v349) then
            return;
          end
          break;
        end
      end
    end
    v352=v38(v31);
    if not v352 then
      local v1858=0;
      while true do
        if (v1858==1) then
          return;
        end
        if (v1858==0) then
          state.underTargetPos=nil;
          state.lastStatus="No Melee/Sword found!";
          v1858=1 + 0 ;
        end
      end
    end
    if not v39(v352) then
      local v1859=0;
      while true do
        if (v1859==0) then
          state.underTargetPos=nil;
          return;
        end
      end
    end
    v347=3;
  end
  if (0==v347) then
    v348=v70(state.auraRange);
    if ( #v348==0) then
      state.underTargetPos=nil;
      state.lastStatus="Melee Quest: Scanning for Boss/Mobs...";
      return;
    end
    v349=v348[723 -722 ];
    if v73(v349,5) then
      local v1862=517 -517 ;
      while true do
        if (v1862==0) then
          state.underTargetPos=nil;
          return;
        end
      end
    end
    v347=1;
  end
  if (v347==3) then
    v350();
    v353,v354=v72(v352,v348,state.auraRange);
    if not v353 then
      LogEvent("ERR","Swing failed: " .. tostring(v354) );
    elseif ((tick() -state.lastAttackLog)>=3) then
      state.lastAttackLog=tick();
      LogEvent("MELEE",string.format("Swing x%d (%s) -> %s", #v348,v352.Name,v349.Name));
    end
    state.lastStatus="Melee Swing -> " .. tostring(v349.Name) ;
    break;
  end
  if (v347==1) then
    for v1646,v1647 in ipairs(v348) do
      LogMobDetails(v1647);
    end
    v350=nil;
    function v350() if state.underAttack then
      local v2019=1556 -1556 ;
      local v2020;
      while true do
        if (v2019==0) then
          v2020=v41(v349,state.underDepth);
          if v2020 then
            state.underTargetPos=v2020;
            v29(CFrame.new(v2020));
          end
          break;
        end
      end
    elseif state.safeHover then
      local v2221=0 + 0 ;
      local v2222;
      while true do
        if (v2221==1) then
          if v2222 then
            v29(CFrame.new(v2222 + Vector3.new(0,state.hoverHeight,0 + 0 ) ));
          end
          break;
        end
        if (v2221==0) then
          state.underTargetPos=nil;
          v2222=v28(v349);
          v2221=1446 -1445 ;
        end
      end
    else
      state.underTargetPos=nil;
    end
  end
  v351=v33(v349) and v38(v32) ;
  v347=6 -4 ;
end
end
end
state.GunPrep={};
local function v77() if (type(state.GunPrep.checkMidFightAmmo)=="function") then
  if state.GunPrep.checkMidFightAmmo() then
    return;
  end
end
local v355=v70(state.gunRange);
if ( #v355==0) then
  local v1287=0 -0 ;
  while true do
    if (v1287==2) then
      state.routeGlidePaused=false;
      state.lastStatus="Gun Quest: Scanning for Boss/Mobs...";
      v1287=6 -3 ;
    end
    if (v1287==0) then
      state.underTargetPos=nil;
      state.bossRoomLockXZ=nil;
      v1287=1311 -1310 ;
    end
    if (v1287==1) then
      state.goldHoldPos=nil;
      state.shredPauseGlide=false;
      v1287=2;
    end
    if (v1287==3) then
      return;
    end
  end
end
state.routeGlidePaused=true;
local v357=v355[300 -299 ];
for v900,v901 in ipairs(v355) do
  LogMobDetails(v901);
end
local v358=v357:FindFirstChild("Head") or v357.PrimaryPart or v357:FindFirstChildWhichIsA("BasePart",true) ;
local v359=v25();
if ( not v358 or not v359) then
  return;
end
local v360=v67(v357);
if not v360 then
  if (v33(v357) and v38(v32)) then
    local v1648=0 + 0 ;
    while true do
      if (v1648==0) then
        if state.underAttack then
          local v2304=269 -269 ;
          local v2305;
          while true do
            if (v2304==0) then
              v2305=v41(v357,state.underDepth);
              if v2305 then
                local v2502=0 + 0 ;
                while true do
                  if (0==v2502) then
                    state.underTargetPos=v2305;
                    v29(CFrame.new(v2305));
                    break;
                  end
                end
              end
              break;
            end
          end
        else
          state.underTargetPos=nil;
        end
        if v74(v355,v357) then
          local v2307=0 -0 ;
          while true do
            if (v2307==0) then
              state.lastStatus="Gun Quest (Pickaxe Iron) -> " .. tostring(v357.Name) ;
              return;
            end
          end
        end
        break;
      end
    end
  end
  local v1288=v38(v31);
  if v1288 then
    local v1649=0 -0 ;
    while true do
      if (v1649==1) then
        if v39(v1288) then
          local v2308=0;
          local v2309;
          while true do
            if (v2308==1) then
              if ( #v2309>0) then
                local v2503=0 + 0 ;
                while true do
                  if (v2503==0) then
                    v72(v1288,v2309,state.auraRange);
                    state.lastStatus="Gun Quest (Melee Mob) -> " .. tostring(v357.Name) ;
                    v2503=1;
                  end
                  if (v2503==1) then
                    return;
                  end
                end
              end
              break;
            end
            if (v2308==0) then
              v2309={};
              for v2477,v2478 in ipairs(v355) do
                if not v67(v2478) then
                  table.insert(v2309,v2478);
                end
              end
              v2308=1;
            end
          end
        end
        break;
      end
      if (v1649==0) then
        if state.underAttack then
          local v2310=v41(v357,state.underDepth);
          if v2310 then
            state.underTargetPos=v2310;
            v29(CFrame.new(v2310));
          end
        else
          state.underTargetPos=nil;
        end
        if v74(v355,v357) then
          return;
        end
        v1649=1 + 0 ;
      end
    end
  end
end
local v361=((type(state.GunPrep.findShotgun)=="function") and state.GunPrep.findShotgun()) or v38(v30) ;
if not v361 then
  state.lastStatus="No Gun! Run 'Auto Fly Loot & Sell' first.";
  return;
end
if not v39(v361) then
  return;
end
if state.autoReload then
  local v1290=v43(v361);
  if ((v1290~=nil) and (v1290<=0)) then
    v44(v361);
    state.lastStatus="Reloading " .. v361.Name .. "..." ;
    return;
  end
end
if v360 then
  local v1291=tonumber(state.bossHoverHeight) or 20 ;
  local v1292=state.dungeonFloorY or (v358.Position.Y-4) ;
  local v1293=state.bossArenaCenter;
  if (v1293 and ((Vector3.new(v1293.X-v358.Position.X ,0 -0 ,v1293.Z-v358.Position.Z )).Magnitude>110)) then
    v1293=nil;
  end
  if not v1293 then
    if not state.bossRoomLockXZ then
      state.bossRoomLockXZ=Vector3.new(v358.Position.X,v1292,v358.Position.Z);
    end
    v1293=state.bossRoomLockXZ;
  end
  local v1294=Vector3.new(v1293.X,v1292 + 2 ,v1293.Z);
  local v1295=v1291;
  local v1296=RaycastParams.new();
  v1296.FilterType=Enum.RaycastFilterType.Exclude;
  local v1299=v24();
  v1296.FilterDescendantsInstances=(v1299 and {v1299}) or {} ;
  local v1301=Workspace:Raycast(v1294,Vector3.new(689 -689 ,v1291 + 1 + 3 ,0 -0 ),v1296);
  if v1301 then
    v1295=math.max(1498 -1488 ,(v1301.Position.Y-v1292) -3.5 );
  end
  local v1302=Vector3.new(v1294.X,v1292 + v1295 ,v1294.Z);
  state.underTargetPos=v1302;
  v29(CFrame.new(v1302));
elseif state.underAttack then
  local v1652=v41(v357,state.underDepth);
  if v1652 then
    local v2022=0;
    while true do
      if (v2022==0) then
        state.underTargetPos=v1652;
        v29(CFrame.new(v1652));
        break;
      end
    end
  end
elseif state.safeHover then
  local v2023=0;
  while true do
    if (v2023==0) then
      state.underTargetPos=nil;
      v29(CFrame.new(v358.Position + Vector3.new(0,state.hoverHeight + 6 ,0) ));
      break;
    end
  end
else
  state.underTargetPos=nil;
end
if v74(v355,v357) then
  return;
end
local v362=v359.Position + Vector3.new(0 + 0 ,1.5 -0 ,0 -0 ) ;
local v363=v358.Position;
local v364=string.lower(v361.Name):find("shotgun",610 -609 ,true)~=nil ;
local v365=(v364 and math.clamp(tonumber(v361:GetAttribute("Pellets") or 8 ) or 8 ,12 -8 ,1771 -1755 )) or 1 ;
local v366={};
for v902=2 -1 ,v365 do
  table.insert(v366,{Start=v362,EndPos=v363,HeadShot=state.headshotOnly});
end
local v367,v368=pcall(function() KnitServices.ToolService.Update:Fire({"Shoot",v366});
end
);
if not v367 then
  LogEvent("ERR","Shoot failed: " .. tostring(v368) );
elseif ((tick() -state.lastAttackLog)>=3) then
  state.lastAttackLog=tick();
  LogEvent("GUN",string.format("Shoot x%d (%s) -> %s", #v366,v361.Name,v357.Name));
end
state.lastStatus="Gun Shoot -> " .. tostring(v357.Name) ;
end
local function v78() local v370=0;
local v371;
local v372;
while true do
  if (v370==0) then
    v371=Workspace:GetAttribute("Start_Position");
    v372=Workspace:GetAttribute("End_Position");
    v370=1 -0 ;
  end
  if (v370==1) then
    if ((typeof(v371)=="Vector3") and (typeof(v372)=="Vector3")) then
      local v1869=Vector3.new(v372.X-v371.X ,0 + 0 ,v372.Z-v371.Z );
      if (v1869.Magnitude>0.1) then
        return v1869.Unit;
      end
    end
    return Vector3.new(0 -0 ,1161 -1161 ,1 + 0 );
  end
end
end
local function v79(v373) local v374=0;
local v375;
while true do
  if (v374==0) then
    v375=v26();
    if v375 then
      pcall(function() v375.PlatformStand=v373==true ;
    end
    );
  end
  break;
end
end
end
local function v80(v376) if (typeof(LocalPlayer.RequestStreamAroundAsync)=="function") then
  task.spawn(function() pcall(function() LocalPlayer:RequestStreamAroundAsync(v376,1);
end
);
end
);
end
end
local function v81(v377) local v378=0 -0 ;
local v379;
local v380;
local v381;
local v382;
while true do
  if (v378==0) then
    v379=v78();
    v380=Vector3.new(v377.X,state.flyHeight,v377.Z) + (v379 * state.flyStepStuds) ;
    v378=1;
  end
  if (v378==1) then
    v381=Workspace:GetAttribute("Start_Position");
    v382=Workspace:GetAttribute("End_Position");
    v378=3 -1 ;
  end
  if (v378==2) then
    if ((typeof(v381)=="Vector3") and (typeof(v382)=="Vector3")) then
      local v1870=Vector3.new(v380.X-v382.X ,0,v380.Z-v382.Z );
      if (v1870:Dot(v379)>0) then
        v380=Vector3.new(v381.X,state.flyHeight,v381.Z);
      end
    end
    return v380,v379;
  end
end
end
local function v82(v383) return (v383=="Samurai") or (v383=="Bounty") or (v383=="BountyHunter") or (v383=="Blacksmith") or (v383=="PirateFlintlock") or (v383=="PirateCutlass") ;
end
local function v83(v384,v385) local v386,v387,v388=nil,nil,nil;
local v389=math.huge;
local v390=v385 or 900 ;
for v903,v904 in ipairs(Workspace:GetChildren()) do
  if (v904:IsA("Model") and (tostring(v904.Name or "" ):find("DungeonGate_",1 + 0 ,true)~=nil)) then
    local v1489=0 -0 ;
    local v1490;
    local v1491;
    while true do
      if (v1489==0) then
        v1490=v28(v904);
        v1491=(v1490 and Vector3.new(v1490.X-v384.X ,0 -0 ,v1490.Z-v384.Z ).Magnitude) or math.huge ;
        v1489=1;
      end
      if (1==v1489) then
        if (v1491<=v390) then
          for v2314,v2315 in ipairs(v904:GetChildren()) do
            if tostring(v2315.Name or "" ):match("^Dungeon_") then
              local v2409=v2315:FindFirstChild("Structure");
              if v2409 then
                for v2504,v2505 in ipairs(v2409:GetChildren()) do
                  if (v2505:IsA("Model") and not state.visitedDungeonJails[v2505] and tostring(v2505.Name or "" ):match("^DungeonJail_")) then
                    local v2521=0;
                    local v2522;
                    while true do
                      if (v2521==0) then
                        v2522=v28(v2505);
                        if v2522 then
                          local v2546=Vector3.new(v2522.X,v2522.Y + 10 ,v2522.Z);
                          local v2547=(v2546-v384).Magnitude;
                          if (v2547<v389) then
                            local v2551=0;
                            while true do
                              if (v2551==1) then
                                v387=v2546;
                                v388=v2409;
                                break;
                              end
                              if (v2551==0) then
                                v389=v2547;
                                v386=v2505;
                                v2551=1 + 0 ;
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
          end
        end
        break;
      end
    end
  end
end
return v386,v387,v388;
end
local function v84(v391,v392,v393) local v394=0 -0 ;
while true do
  if (v394==0) then
    if not v391 then
      return;
    end
    for v1654,v1655 in ipairs(v391:GetChildren()) do
      if (v1655:IsA("Model") and tostring(v1655.Name or "" ):match("^DungeonJail_")) then
        local v2026=v28(v1655);
        if (v2026 and ((Vector3.new(v2026.X,v2026.Y + 10 ,v2026.Z) -v392).Magnitude<=v393)) then
          state.visitedDungeonJails[v1655]=true;
        end
      end
    end
    break;
  end
end
end
local function v85(v395,v396) if (state.connections.routeGlide and (state.routeGlideMode==v395)) then
  return;
end
CancelTrackedTask("routeGlide");
state.routeGlideMode=v395;
state.activeJailDetour=nil;
state.goldHoldPos=nil;
if (v395=="PirateGold") then
  state.goldLapCount=0;
elseif (v395=="Prospector") then
  state.prospectorLapCount=0;
elseif v82(v395) then
  state.mobLapCount=0 -0 ;
end
local v400=nil;
local v401=0 + 0 ;
local v402=0 + 0 ;
local v403=0;
local v404=0 -0 ;
state.connections.routeGlide=RunService.RenderStepped:Connect(function(v905) if ( not IsSessionActive() or (state.activeMode~=v395)) then
  CancelTrackedTask("routeGlide");
  state.routeGlidePaused=false;
  state.routeGlidePos=nil;
  state.routeGlideMode=nil;
  state.activeJailDetour=nil;
  state.goldHoldPos=nil;
  return;
end
if state.goldHoldPos then
  local v1497=v25();
  if v1497 then
    local v1871=0;
    while true do
      if (1==v1871) then
        v1497.Anchored=false;
        v1497.AssemblyLinearVelocity=Vector3.zero;
        v1871=9 -7 ;
      end
      if (v1871==0) then
        v42(true);
        v79(true);
        v1871=1 + 0 ;
      end
      if (2==v1871) then
        v1497.AssemblyAngularVelocity=Vector3.zero;
        v1497.CFrame=CFrame.new(state.goldHoldPos);
        break;
      end
    end
  end
  return;
end
if (state.routeGlidePaused or state.shredPauseGlide or (state.underTargetPos~=nil) or state.inDungeonSession) then
  return;
end
local v906=v25();
if not v906 then
  return;
end
local v907,v908=pcall(function() v905=math.min(math.max(v905 or 0 ,0),0.05);
local v1305=v396 or 1500 ;
local v1306=v78();
local v1307=os.clock();
local v1308=state.routeGlidePos or Vector3.new(v906.Position.X,state.flyHeight,v906.Position.Z) ;
if not v400 then
  v400=Vector3.new(v1308.X,state.flyHeight,v1308.Z);
end
if (v1307<v401) then
  v42(true);
  v79(true);
  v906.Anchored=false;
  v906.AssemblyLinearVelocity=Vector3.zero;
  v906.AssemblyAngularVelocity=Vector3.zero;
  v906.CFrame=CFrame.new(v1308,v1308 + v1306 );
  return;
end
local v1309=(state.huntDungeonJails==true) and v82(v395) and not state.seekingAmmo ;
if (v1309 and not state.activeJailDetour and ((v1307-v404)>=0.35)) then
  v404=v1307;
  local v1662,v1663,v1664=v83(v400,900);
  if (v1662 and v1663) then
    state.activeJailDetour={room=v1662,pos=v1663,structure=v1664};
  end
elseif not v1309 then
  state.activeJailDetour=nil;
end
local v1310,v1311;
local v1312=state.activeJailDetour;
if (v1312 and v1312.room and v1312.room.Parent and not state.visitedDungeonJails[v1312.room]) then
  local v1665=v1312.pos-v1308 ;
  local v1666=v1665.Magnitude;
  local v1667=v1305 * v905 ;
  if (v1666<=math.max(v1667,12)) then
    local v2030=0 + 0 ;
    while true do
      if (v2030==0) then
        v1310=v1312.pos;
        state.visitedDungeonJails[v1312.room]=true;
        v2030=2 -1 ;
      end
      if (v2030==2) then
        v401=v1307 + 0.15 ;
        break;
      end
      if (v2030==1) then
        v84(v1312.structure,v1312.pos,85);
        state.activeJailDetour=nil;
        v2030=3 -1 ;
      end
    end
  else
    v1310=v1308 + ((v1665/v1666) * v1667) ;
  end
  v1311=((v1666>0.1) and (v1665/v1666)) or v1306 ;
else
  state.activeJailDetour=nil;
  local v1669=v400-v1308 ;
  local v1670=v1669.Magnitude;
  if (v1670>35) then
    local v2031=0 + 0 ;
    local v2032;
    while true do
      if (1==v2031) then
        v1311=v1669/v1670 ;
        break;
      end
      if (v2031==0) then
        v2032=v1305 * v905 ;
        v1310=((v1670<=v2032) and v400) or (v1308 + ((v1669/v1670) * v2032)) ;
        v2031=1 + 0 ;
      end
    end
  else
    v1310=Vector3.new(v400.X,state.flyHeight,v400.Z) + (v1306 * v1305 * v905) ;
    local v2033=Workspace:GetAttribute("Start_Position");
    local v2034=Workspace:GetAttribute("End_Position");
    if ((typeof(v2033)=="Vector3") and (typeof(v2034)=="Vector3")) then
      local v2231=0 + 0 ;
      local v2232;
      while true do
        if (v2231==0) then
          v2232=Vector3.new(v1310.X-v2034.X ,0 -0 ,v1310.Z-v2034.Z );
          if (v2232:Dot(v1306)>0) then
            local v2479=0;
            while true do
              if (v2479==1) then
                if (v395=="PirateGold") then
                  state.goldLapCount=(state.goldLapCount or 0) + 1 ;
                  LogEvent("PIRATE_GOLD","Completed search lap #" .. tostring(state.goldLapCount) );
                elseif (v395=="Prospector") then
                  local v2544=0 -0 ;
                  while true do
                    if (v2544==0) then
                      state.prospectorLapCount=(state.prospectorLapCount or 0) + 1 ;
                      LogEvent("PROSPECTOR","Completed ore search lap #" .. tostring(state.prospectorLapCount) );
                      break;
                    end
                  end
                elseif v82(v395) then
                  state.mobLapCount=(state.mobLapCount or 0) + 1 ;
                  LogEvent("MOB_FLY",string.format("%s completed search lap #%d",tostring(v395),state.mobLapCount));
                end
                break;
              end
              if (0==v2479) then
                v1310=Vector3.new(v2033.X,state.flyHeight,v2033.Z);
                table.clear(state.visitedDungeonJails);
                v2479=1 -0 ;
              end
            end
          end
          break;
        end
      end
    end
    v400=v1310;
    v1311=v1306;
  end
end
state.routeGlidePos=v1310;
v42(true);
v79(true);
v906.Anchored=false;
v906.AssemblyLinearVelocity=Vector3.zero;
v906.AssemblyAngularVelocity=Vector3.zero;
v906.CFrame=CFrame.new(v1310,v1310 + v1311 );
if ((v1307-v402)>=0.20000000000004547) then
  v402=v1307;
  v80(v1310);
end
if ((v1307-v403)>=0.5) then
  v403=v1307;
  if state.activeJailDetour then
    state.lastStatus=string.format("%s -> DungeonJail (Z=%.0f)...",tostring(v395),v1310.Z);
  else
    state.lastStatus=string.format("%s gliding (Z=%.0f)...",tostring(v395),v1310.Z);
  end
end
end
);
if ( not v907 and ((os.clock() -v403)>=2)) then
  v403=os.clock();
  LogEvent("GLIDE_ERR",tostring(v908));
end
end
);
end
local function v86() local v406=v25();
local v407=v406 and v406.Position ;
if not v407 then
  return nil;
end
local v408={};
if (state.currentDungeonGate and state.currentDungeonGate.Parent) then
  table.insert(v408,state.currentDungeonGate);
end
for v909,v910 in ipairs(Workspace:GetChildren()) do
  local v911=0;
  local v912;
  while true do
    if (v911==0) then
      v912=tostring(v910.Name or "" );
      if ((v59(v910) or v912:match("^Dungeon_")) and (v910~=state.currentDungeonGate)) then
        local v2037=0;
        local v2038;
        while true do
          if (v2037==0) then
            v2038=v28(v910);
            if ( not v2038 or ((v2038-v407).Magnitude<=2500)) then
              table.insert(v408,v910);
            end
            break;
          end
        end
      end
      break;
    end
  end
end
local v409,v410,v411,v412=nil,nil,nil,nil;
local v413,v414,v415=nil,nil,nil;
for v913,v914 in ipairs(v408) do
  for v1319,v1320 in ipairs(v914:GetDescendants()) do
    local v1321=0 -0 ;
    local v1322;
    while true do
      if (0==v1321) then
        v1322=string.lower(v1320.Name or "" );
        if (v1322=="arenagate") then
          if not v410 then
            v410=v28(v1320);
            v413=v1320:GetFullName();
          end
        elseif (v1322=="arenabarrier") then
          if not v411 then
            v411=v28(v1320);
            v414=v1320:GetFullName();
          end
        elseif (v1322=="arena") then
          if not v409 then
            local v2480=388 -388 ;
            while true do
              if (v2480==0) then
                if v1320:IsA("Model") then
                  local v2538,v2539=pcall(function() return v1320:GetBoundingBox();
                end
                );
                v409=(v2538 and v2539 and v2539.Position) or v28(v1320) ;
              else
                v409=v28(v1320);
              end
              state.bossArenaCenter=v409;
              v2480=2 -1 ;
            end
            if (v2480==1) then
              v415=v415 or v1320:GetFullName() ;
              break;
            end
          end
        end
      elseif ( not v412 and ((v1322=="cheststep") or (v1322=="wave") or v1322:match("^wave%d+$") or v1322:find("bossroom",1,true) or v1322:find("bossarena",1,true) or (v1320:GetAttribute("BossLocked")==true) or (v1320:GetAttribute("IsBossLocked")==true))) then
        local v2481=0 -0 ;
        while true do
          if (v2481==0) then
            v412=v28(v1320);
            if not v415 then
              v415=v1320:GetFullName();
            end
            break;
          end
        end
      end
      break;
    end
  end
end
if (v409 and v410) then
  break;
end
end
local v416=v410 or v411 ;
v415=v413 or v415 or v414 ;
v409=v409 or v412 ;
if ( not v409 and not v416) then
  return nil;
end
return {arenaPos=v409 or v416 ,gatePos=v416,path=v415};
end
local function v87() if not v68() then
  return false;
end
local v417=tick();
local v418=v25();
if not v418 then
  return false;
end
if v63() then
  local v1323={};
  for v1498,v1499 in ipairs(v70450) do
    if (v1499:GetAttribute("DungeonWaveNpc")==true) then
      table.insert(v1323,v1499);
    end
  end
  if ( #v1323>0) then
    state.waveStarted=true;
    local v1672=v1323[3 -2 ];
    if (state.skipStoneBoss and v67(v1672) and v33(v1672)) then
      local v2039=0;
      local v2040;
      local v2041;
      while true do
        if (v2039==1) then
          LogEvent("DUNGEON","Stone Boss detected (" .. v1672.Name .. ") -> Skipping dungeon!" );
          state.lastStatus="Skipped Stone Boss, moving on...";
          v2040=v78();
          v2039=2;
        end
        if (v2039==2) then
          v2041=Vector3.new(v418.Position.X,state.flyHeight,v418.Position.Z) + (v2040 * 180) ;
          state.inDungeonSession=false;
          state.waveStarted=false;
          v2039=776 -773 ;
        end
        if (v2039==0) then
          state.underTargetPos=nil;
          releaseFromUnderground();
          if state.currentDungeonGate then
            state.completedDungeons[state.currentDungeonGate]=true;
          end
          v2039=1;
        end
        if (v2039==4) then
          state.skipCooldownUntil=v417 + 3 ;
          v29(CFrame.new(v2041));
          return false;
        end
        if (v2039==3) then
          state.enteredBossRoom=false;
          state._dumpedGateTree=nil;
          state.currentDungeonGate=nil;
          v2039=10 -6 ;
        end
      end
    end
    if ((state.activeMode=="Gun") and v67(v1672)) then
      local v2042=tonumber(state.bossHoverHeight) or 20 ;
      local v2043=v1672:FindFirstChild("Head") or v1672.PrimaryPart or v1672:FindFirstChildWhichIsA("BasePart",true) ;
      local v2044=state.dungeonFloorY or (v2043 and (v2043.Position.Y-4)) or v418.Position.Y ;
      local v2045=state.bossArenaCenter;
      if (v2045 and v2043 and ((Vector3.new(v2045.X-v2043.Position.X ,853 -853 ,v2045.Z-v2043.Position.Z )).Magnitude>110)) then
        v2045=nil;
      end
      if ( not v2045 and v2043) then
        local v2233=0 + 0 ;
        while true do
          if (0==v2233) then
            if not state.bossRoomLockXZ then
              state.bossRoomLockXZ=Vector3.new(v2043.Position.X,v2044,v2043.Position.Z);
            end
            v2045=state.bossRoomLockXZ;
            break;
          end
        end
      end
      local v2046=(v2045 and Vector3.new(v2045.X,v2044 + 1 + 1 ,v2045.Z)) or nil ;
      if v2046 then
        local v2234=0;
        local v2235;
        local v2236;
        local v2237;
        local v2238;
        while true do
          if (v2234==2) then
            v2236.FilterDescendantsInstances=(v2237 and {v2237}) or {} ;
            v2238=Workspace:Raycast(v2046,Vector3.new(0 -0 ,v2042 + 4 ,0 -0 ),v2236);
            v2234=3;
          end
          if (v2234==3) then
            if v2238 then
              v2235=math.max(876 -866 ,(v2238.Position.Y-v2044) -3.5 );
            end
            state.underTargetPos=Vector3.new(v2046.X,v2044 + v2235 ,v2046.Z);
            break;
          end
          if (v2234==1) then
            v2236.FilterType=Enum.RaycastFilterType.Exclude;
            v2237=v24();
            v2234=5 -3 ;
          end
          if (v2234==0) then
            v2235=v2042;
            v2236=RaycastParams.new();
            v2234=1;
          end
        end
      end
    elseif state.underAttack then
      local v2239=v41(v1672,state.underDepth);
      if v2239 then
        state.underTargetPos=v2239;
      end
    else
      v79(false);
      local v2240=v28(v1672);
      local v2241=(v2240 and (v2240-v418.Position).Magnitude) or 0 ;
      local v2242=((state.activeMode=="Gun") and state.gunRange) or state.auraRange ;
      if (v2240 and (v2241>(v2242 * 0.8)) and ((v417-state.lastDungeonAction)>=0.4)) then
        state.lastDungeonAction=v417;
        v29(CFrame.new(v2240 + Vector3.new(0,3,0 -0 ) ));
      end
    end
    return true;
  end
  state.underTargetPos=nil;
  v79(false);
  if ((v417-state.lastDungeonAction)<1) then
    return true;
  end
  local v1325=v62();
  if v1325 then
    local v1673=0 -0 ;
    local v1674;
    while true do
      if (v1673==0) then
        state.lastDungeonAction=v417;
        v1674=v28(v1325.Parent);
        if v1674 then
          local v2327=0 + 0 ;
          while true do
            if (v2327==0) then
              v29(CFrame.new(v1674 + Vector3.new(0 -0 ,3,104 -104 ) ));
              task.wait(0.2);
              break;
            end
          end
        end
        v65(v1325);
        v1673=1;
      end
      if (v1673==4) then
        task.wait(1);
        return false;
      end
      if (v1673==1) then
        if state.currentDungeonGate then
          state.completedDungeons[state.currentDungeonGate]=true;
        end
        state.inDungeonSession=false;
        state.dungeonFloorY=nil;
        state.bossArenaCenter=nil;
        v1673=1 + 1 ;
      end
      if (2==v1673) then
        state.bossRoomLockXZ=nil;
        state.waveStarted=false;
        state.enteredBossRoom=false;
        state._dumpedGateTree=nil;
        v1673=3;
      end
      if (v1673==3) then
        LogEvent("DUNGEON","Fired Exit prompt: " .. tostring(v1325:GetFullName()) );
        state.currentDungeonGate=nil;
        state.lastStatus="Exited dungeon, scanning next...";
        state.underTargetPos=nil;
        v1673=4;
      end
    end
  end
  if (state.waveStarted or state.enteredBossRoom) then
    local v1675=0 + 0 ;
    while true do
      if (v1675==0) then
        state.lastStatus="Waiting for next wave / Boss...";
        return true;
      end
    end
  end
  state.lastDungeonAction=v417;
  local v1327=v86();
  if v1327 then
    state.enteredBossRoom=true;
    state.bossArenaCenter=v1327.arenaPos;
    local v1679=v26();
    local v1680=state.dungeonFloorY or v418.Position.Y ;
    if (v1327.gatePos and v1327.arenaPos and ((v1327.gatePos-v1327.arenaPos).Magnitude>1)) then
      local v2047=Vector3.new(v1327.gatePos.X-v1327.arenaPos.X ,0 -0 ,v1327.gatePos.Z-v1327.arenaPos.Z ).Unit;
      local v2048=Vector3.new(v1327.gatePos.X,v1680,v1327.gatePos.Z) + (v2047 * 8) ;
      local v2049=Vector3.new(v1327.arenaPos.X,v1680,v1327.arenaPos.Z);
      v29(CFrame.new(v2048,v2049));
      task.wait(0.15);
      if v1679 then
        v1679:MoveTo(v2049);
      end
      LogEvent("DUNGEON","Warped to Boss Door & walking in: " .. tostring(v1327.path) );
      state.lastStatus="Entering Boss Room door...";
      task.wait(1);
    else
      local v2051=0 + 0 ;
      local v2052;
      while true do
        if (v2051==3) then
          task.wait(0.8000000000000114);
          break;
        end
        if (v2051==1) then
          task.wait(0.15);
          if v1679 then
            v1679:MoveTo(v2052);
          end
          v2051=2 -0 ;
        end
        if (v2051==0) then
          v2052=Vector3.new(v1327.arenaPos.X,v1680,v1327.arenaPos.Z);
          v29(CFrame.new(v2052));
          v2051=1;
        end
        if (v2051==2) then
          LogEvent("DUNGEON","Warped to Boss Room: " .. tostring(v1327.path) );
          state.lastStatus="Warped to Boss Room!";
          v2051=3;
        end
      end
    end
  else
    if ((v417-(state.lastMazeLog or 0))>=3) then
      state.lastMazeLog=v417;
      LogEvent("MAZE",string.format("InDungeon=%s | Gate=%s | No BossRoom/Exit found yet",tostring(LocalPlayer:GetAttribute("InDungeon")),tostring((state.currentDungeonGate and state.currentDungeonGate.Name) or "nil" )));
      if (state.currentDungeonGate and not state._dumpedGateTree) then
        local v2243=0;
        local v2244;
        while true do
          if (0==v2243) then
            state._dumpedGateTree=true;
            v2244={};
            v2243=140 -139 ;
          end
          if (v2243==1) then
            for v2444,v2445 in ipairs(state.currentDungeonGate:GetDescendants()) do
              local v2446=string.lower(v2445.Name);
              if (v2445:IsA("Folder") or v2445:IsA("Model") or v2445:IsA("ProximityPrompt")) then
                if (v2446:find("dungeon") or v2446:find("wave") or v2446:find("boss") or v2446:find("door") or v2446:find("room") or v2446:find("chest") or v2446:find("arena") or v2446:find("gate")) then
                  table.insert(v2244,v2445.ClassName .. ":" .. v2445.Name );
                end
              end
              if ( #v2244>=35) then
                break;
              end
            end
            LogEvent("MAZE_TREE",table.concat(v2244,", "));
            break;
          end
        end
      end
    end
    local v1681=v26();
    if v1681 then
      v1681:MoveTo(v418.Position + (v418.CFrame.LookVector * 45) );
      state.lastStatus="Searching Boss Room in maze...";
    end
  end
  return true;
end
if ((v417-state.lastDungeonAction)<0.65) then
  return false;
end
state.underTargetPos=nil;
local v420=v61(true);
if not v420 then
  if state.flyScan then
    local v1682=0 + 0 ;
    local v1683;
    local v1684;
    while true do
      if (v1682==3) then
        LogEvent("FLY",string.format("Scanning ahead (Z=%.0f)...",v1684.Z));
        state.lastStatus=string.format("Flying scan (Z=%.0f)...",v1684.Z);
        break;
      end
      if (v1682==0) then
        state.lastDungeonAction=v417;
        v1683=v78();
        v1682=1 + 0 ;
      end
      if (v1682==1) then
        v1684=Vector3.new(v418.Position.X,state.flyHeight,v418.Position.Z) + (v1683 * state.flyStepStuds) ;
        v79(true);
        v1682=2;
      end
      if (v1682==2) then
        v29(CFrame.new(v1684,v1684 + v1683 ));
        v80(v1684);
        v1682=3;
      end
    end
  else
    state.lastStatus="Waiting for next DungeonGate_*...";
  end
  return false;
end
v79(false);
state.lastDungeonAction=v417;
if (state.currentDungeonGate~=v420) then
  local v1328=0 + 0 ;
  while true do
    if (v1328==0) then
      state.currentDungeonGate=v420;
      state.gateEnterTries=0;
      break;
    end
  end
end
state.gateEnterTries=(state.gateEnterTries or 0) + 1 ;
if (state.gateEnterTries>6) then
  local v1329=0;
  while true do
    if (v1329==0) then
      if v60(v420) then
        state.completedDungeons[v420]=true;
      end
      LogEvent("DUNGEON","Gate enter max tries, moving on: " .. v420.Name );
      v1329=1;
    end
    if (2==v1329) then
      return false;
    end
    if (v1329==1) then
      state.currentDungeonGate=nil;
      state.gateEnterTries=0 -0 ;
      v1329=1 + 1 ;
    end
  end
end
local v423=v420:FindFirstChild("QueueSpot",true) or v420:FindFirstChild("Path1") or v420:FindFirstChild("Gate") or v420 ;
local v424=v28(v423) or v28(v420) ;
if ( not v424 and v420:IsA("Model")) then
  local v1330,v1331=pcall(function() return v420:GetPivot().Position;
end
);
if (v1330 and v1331 and (v1331.Magnitude>5)) then
  v424=v1331;
end
end
if v424 then
  local v1332=972 -972 ;
  local v1333;
  while true do
    if (v1332==0) then
      v29(CFrame.new(v424 + Vector3.new(0,9 -5 ,0 + 0 ) ));
      v80(v424);
      v1332=2 -1 ;
    end
    if (v1332==1) then
      v1333=nil;
      for v2055=1 + 0 ,5 do
        v1333=v64(v420);
        if v1333 then
          break;
        end
        v80(v424);
        task.wait(0.3);
      end
      v1332=1303 -1301 ;
    end
    if (v1332==2) then
      if v1333 then
        local v2158=1543 -1543 ;
        local v2159;
        local v2160;
        while true do
          if (v2158==1) then
            LogEvent("DUNGEON","Entered gate: " .. v420.Name .. " (try " .. state.gateEnterTries .. ")" );
            state.lastStatus="Entered " .. v420.Name ;
            v2158=1712 -1710 ;
          end
          if (v2158==3) then
            if (v2160 and (((v2160.Position-v2159).Magnitude>15) or (LocalPlayer:GetAttribute("InDungeon")==true))) then
              state.inDungeonSession=true;
              state.dungeonFloorY=v2160.Position.Y;
              state.waveStarted=false;
              state.enteredBossRoom=false;
              state.completedDungeons[v420]=true;
              state.gateEnterTries=421 -421 ;
              LogEvent("DUNGEON","Confirmed inside dungeon: " .. v420.Name );
            end
            break;
          end
          if (v2158==0) then
            v2159=v418.Position;
            v65(v1333);
            v2158=1;
          end
          if (v2158==2) then
            task.wait(1);
            v2160=v25();
            v2158=13 -10 ;
          end
        end
      elseif (state.gateEnterTries>=3) then
        local v2330=0 -0 ;
        while true do
          if (v2330==0) then
            state.completedDungeons[v420]=true;
            LogEvent("DUNGEON","Skipped gate (no enabled Enter prompt): " .. v420.Name );
            v2330=1 + 0 ;
          end
          if (v2330==1) then
            state.lastStatus="Skipped " .. v420.Name .. " (no prompt)" ;
            break;
          end
        end
      end
      break;
    end
  end
else
  local v1334=408 -408 ;
  while true do
    if (v1334==0) then
      LogEvent("DUNGEON","Gate not streamed yet: " .. v420.Name );
      task.wait(0.5);
      break;
    end
  end
end
return false;
end
local function v88() local v425=0;
local v426;
while true do
  if (2==v425) then
    v79(false);
    break;
  end
  if (1==v425) then
    state.wasUnderground=false;
    v42(false);
    v425=901 -899 ;
  end
  if (v425==0) then
    v426=v25();
    if v426 then
      v426.Anchored=false;
      v426.AssemblyLinearVelocity=Vector3.zero;
      if state.wasUnderground then
        local v2161=0;
        local v2162;
        while true do
          if (v2161==0) then
            v2162=(state.dungeonFloorY and (state.dungeonFloorY + 3)) or (v426.Position.Y + (state.underDepth or 5) + 4) ;
            if (v426.Position.Y<(v2162-1)) then
              v426.CFrame=CFrame.new(v426.Position.X,v2162,v426.Position.Z);
            end
            break;
          end
        end
      end
    end
    v425=1;
  end
end
end
local function v89(v427) state.activeMode="None";
state.underTargetPos=nil;
state.goldHoldPos=nil;
state.shredPauseGlide=false;
CancelTrackedTask("underLock");
v88();
state.lastStatus=v427 or "Stopped" ;
end
local function v90() local v433=0 + 0 ;
local v434;
local v435;
local v436;
local v437;
local v438;
local v439;
local v440;
local v441;
local v442;
local v443;
local v444;
while true do
  if (v433==3) then
    if state.underAttack then
      local v1879=1086 -1086 ;
      local v1880;
      while true do
        if (v1879==0) then
          v1880=v41(v438,state.underDepth);
          if v1880 then
            local v2359=0;
            while true do
              if (v2359==0) then
                state.underTargetPos=v1880;
                v29(CFrame.new(v1880));
                break;
              end
            end
          end
          break;
        end
      end
    else
      local v1881=0;
      local v1882;
      local v1883;
      while true do
        if (v1881==0) then
          state.underTargetPos=nil;
          v1882=v28(v438);
          v1881=1 + 0 ;
        end
        if (v1881==1) then
          v1883=v25();
          if (v1882 and v1883 and ((v1882-v1883.Position).Magnitude>(state.samuraiRange * 0.8))) then
            v29(CFrame.new(v1882 + Vector3.new(1970 -1970 ,893 -890 ,52 -52 ) ));
          end
          break;
        end
      end
    end
    v439={};
    v440=v25();
    v441=v440 and v440.Position ;
    v433=6 -2 ;
  end
  if (v433==4) then
    for v1686,v1687 in ipairs(v437) do
      local v1688=0;
      local v1689;
      while true do
        if (v1688==0) then
          v1689=v28(v1687);
          if (v441 and v1689 and ((v1689-v441).Magnitude<=state.samuraiRange)) then
            table.insert(v439,v1687);
          end
          break;
        end
      end
    end
    if ( #v439==0) then
      v439={v438};
    end
    v442=v38(v31);
    if not v442 then
      local v1884=0;
      while true do
        if (v1884==0) then
          state.lastStatus="Samurai: No Katana/Sword found!";
          return;
        end
      end
    end
    v433=13 -8 ;
  end
  if (v433==5) then
    if not v39(v442) then
      return;
    end
    v443,v444=v72(v442,v439,state.samuraiRange);
    if not v443 then
      LogEvent("ERR","Samurai swing failed: " .. tostring(v444) );
    elseif ((tick() -state.lastAttackLog)>=3) then
      state.lastAttackLog=tick();
      LogEvent("SAMURAI",string.format("Swing x%d (%s) -> %s", #v439,v442.Name,v438.Name));
    end
    state.lastStatus="Samurai Swing -> " .. tostring(v438.Name) ;
    break;
  end
  if (0==v433) then
    v36();
    v434=v54();
    v435=(state.samuraiFlyHunt and math.huge) or state.samuraiRange ;
    v436=v70(v435);
    v433=1 + 0 ;
  end
  if (2==v433) then
    v79(false);
    v438=v437[1 + 0 ];
    if v73(v438,1650 -1645 ) then
      state.underTargetPos=nil;
      return;
    end
    for v1690,v1691 in ipairs(v437) do
      LogMobDetails(v1691);
    end
    v433=3;
  end
  if (v433==1) then
    v437={};
    for v1692,v1693 in ipairs(v436) do
      local v1694=0 + 0 ;
      local v1695;
      local v1696;
      while true do
        if (v1694==0) then
          v1695=state.samuraiSkipStone and (v434.level<2) and v33(v1693) ;
          v1696=state.samuraiSkipMoleMan and v34(v1693) ;
          v1694=1 + 0 ;
        end
        if (v1694==1) then
          if ( not v1695 and not v1696) then
            table.insert(v437,v1693);
          end
          break;
        end
      end
    end
    if ( #v437==0) then
      local v1886=0 + 0 ;
      while true do
        if (v1886==0) then
          state.underTargetPos=nil;
          state.underLookAt=nil;
          v1886=183 -182 ;
        end
        if (v1886==1) then
          if state.wasUnderground then
            v88();
          end
          if state.samuraiFlyHunt then
            state.routeGlidePaused=false;
            v85("Samurai",865 + 635 );
          else
            state.routeGlidePaused=true;
            state.lastStatus="Samurai: Waiting for enemies...";
          end
          v1886=2 -0 ;
        end
        if (v1886==2) then
          return;
        end
      end
    end
    state.routeGlidePaused=true;
    v433=962 -960 ;
  end
end
end
local function v91(v445,v446) if ( not v445 or not v445.Parent) then
  return false,false;
end
local v447=string.lower(tostring(v445.Name or "" ) .. " " .. tostring(v445:GetAttribute("RealName") or "" ) .. " " .. tostring(v445:GetAttribute("AwardType") or "" ) .. " " .. tostring(v445:GetAttribute("SessionAmbientNpcType") or "" ) .. " " .. tostring(v445:GetAttribute("MutationModelName") or "" ) );
local v448=v447:find("miner",1,true)~=nil ;
local v449=v447:find("bandit",118 -117 ,true)~=nil ;
local v450=v447:find("crazy",483 -482 ,true)~=nil ;
if (v449 and v446 and v446.bandit.active and (v446.bandit.cur>=v446.bandit.req)) then
  v449=false;
end
if (v450 and v446 and v446.crazy.active and (v446.crazy.cur>=v446.crazy.req)) then
  v450=false;
end
return v449 or v450 ,v448;
end
local function v92() local v451=0 -0 ;
local v452;
local v453;
local v454;
local v455;
local v456;
local v457;
local v458;
local v459;
local v460;
local v461;
local v462;
while true do
  if (v451==4) then
    for v1697,v1698 in ipairs(v455) do
      local v1699=0 + 0 ;
      local v1700;
      while true do
        if (v1699==0) then
          v1700=v28(v1698);
          if (v459 and v1700 and ((v1700-v459).Magnitude<=state.bountyRange)) then
            table.insert(v457,v1698);
          end
          break;
        end
      end
    end
    if ( #v457==0) then
      v457={v456};
    end
    v460=v38(v31);
    if not v460 then
      local v1887=0 + 0 ;
      while true do
        if (0==v1887) then
          state.lastStatus="Bounty Hunter: No Sword/Cleaver found!";
          return;
        end
      end
    end
    v451=5 + 0 ;
  end
  if (2==v451) then
    v79(false);
    v456=v455[1];
    if v73(v456,1 + 4 ) then
      local v1888=0;
      while true do
        if (v1888==0) then
          state.underTargetPos=nil;
          return;
        end
      end
    end
    for v1701,v1702 in ipairs(v455) do
      LogMobDetails(v1702);
    end
    v451=3;
  end
  if (v451==3) then
    if state.underAttack then
      local v1889=0 + 0 ;
      local v1890;
      while true do
        if (v1889==0) then
          v1890=v41(v456,state.underDepth);
          if v1890 then
            local v2363=0 -0 ;
            while true do
              if (v2363==0) then
                state.underTargetPos=v1890;
                v29(CFrame.new(v1890));
                break;
              end
            end
          end
          break;
        end
      end
    else
      local v1891=0;
      local v1892;
      local v1893;
      while true do
        if (v1891==0) then
          state.underTargetPos=nil;
          v1892=v28(v456);
          v1891=1;
        end
        if (v1891==1) then
          v1893=v25();
          if (v1892 and v1893 and ((v1892-v1893.Position).Magnitude>(state.bountyRange * 0.8))) then
            v29(CFrame.new(v1892 + Vector3.new(0 + 0 ,7 -4 ,0) ));
          end
          break;
        end
      end
    end
    v457={};
    v458=v25();
    v459=v458 and v458.Position ;
    v451=4;
  end
  if (v451==5) then
    if not v39(v460) then
      return;
    end
    v461,v462=v72(v460,v457,state.bountyRange);
    if not v461 then
      LogEvent("ERR","Bounty swing failed: " .. tostring(v462) );
    elseif ((tick() -state.lastAttackLog)>=3) then
      local v2164=1710 -1710 ;
      while true do
        if (v2164==0) then
          state.lastAttackLog=tick();
          LogEvent("BOUNTY",string.format("Swing x%d (%s) -> %s", #v457,v460.Name,v456.Name));
          break;
        end
      end
    end
    state.lastStatus="Bounty Swing -> " .. tostring(v456.Name) ;
    break;
  end
  if (v451==1) then
    v455={};
    for v1703,v1704 in ipairs(v454) do
      local v1705,v1706=v91(v1704,v452);
      if v1706 then
        LogMobDetails(v1704);
      end
      if (v1705 and not v33(v1704)) then
        table.insert(v455,v1704);
      end
    end
    if ( #v455==0) then
      state.underTargetPos=nil;
      state.underLookAt=nil;
      if state.wasUnderground then
        v88();
      end
      if state.bountyFlyHunt then
        state.routeGlidePaused=false;
        state.lastStatus="Bounty Hunter: Flying along tunnel...";
        v85("BountyHunter",850);
      else
        state.routeGlidePaused=true;
        state.lastStatus="Bounty Hunter: Waiting for Bandit/Crazy Miner...";
      end
      return;
    end
    state.routeGlidePaused=true;
    v451=715 -713 ;
  end
  if (v451==0) then
    v36();
    v452=v55();
    v453=(state.bountyFlyHunt and math.huge) or state.bountyRange ;
    v454=v70(v453);
    v451=1 -0 ;
  end
end
end
local function v93(v463) local v464=0 + 0 ;
local v465;
while true do
  if (v464==0) then
    if ( not v463 or not v463:IsA("Tool")) then
      return false;
    end
    v465=string.lower(v463.Name);
    v464=393 -392 ;
  end
  if (v464==1) then
    return (v465=="pickaxe_blacksmith") or ((v465:find("blacksmith",1 + 0 ,true)~=nil) and (v465:find("pickaxe",2 -1 ,true)~=nil)) or (v465:find("hammer",1,true)~=nil) ;
  end
end
end
local function v94() local v466=0 + 0 ;
local v467;
local v468;
local v469;
local v470;
local v471;
local v472;
local v473;
local v474;
local v475;
local v476;
while true do
  if (v466==1) then
    for v1707,v1708 in ipairs(v468) do
      if not (state.blacksmithSkipMoleMan and v34(v1708)) then
        table.insert(v469,v1708);
      end
    end
    if ( #v469==0) then
      local v1896=720 -720 ;
      while true do
        if (v1896==0) then
          state.underTargetPos=nil;
          state.underLookAt=nil;
          v1896=2 -1 ;
        end
        if (2==v1896) then
          return;
        end
        if (v1896==1) then
          if state.wasUnderground then
            v88();
          end
          if state.blacksmithFlyHunt then
            local v2365=0 + 0 ;
            while true do
              if (v2365==0) then
                state.routeGlidePaused=false;
                v85("Blacksmith",1168 + 332 );
                break;
              end
            end
          else
            state.routeGlidePaused=true;
            state.lastStatus="Blacksmith: Waiting for enemies...";
          end
          v1896=7 -5 ;
        end
      end
    end
    state.routeGlidePaused=true;
    v79(false);
    v466=2;
  end
  if (v466==5) then
    v475,v476=v72(v474,v471,state.blacksmithRange);
    if not v475 then
      LogEvent("ERR","Blacksmith swing failed: " .. tostring(v476) );
    elseif ((tick() -state.lastAttackLog)>=3) then
      state.lastAttackLog=tick();
      LogEvent("BLACKSMITH",string.format("Swing x%d (%s) -> %s", #v471,v474.Name,v470.Name));
    end
    state.lastStatus="Blacksmith Hammer -> " .. tostring(v470.Name) ;
    break;
  end
  if (v466==0) then
    v36();
    v467=(state.blacksmithFlyHunt and math.huge) or state.blacksmithRange ;
    v468=v70(v467);
    v469={};
    v466=1;
  end
  if (3==v466) then
    v471={};
    v472=v25();
    v473=v472 and v472.Position ;
    for v1709,v1710 in ipairs(v469) do
      local v1711=0 + 0 ;
      local v1712;
      while true do
        if (v1711==0) then
          v1712=v28(v1710);
          if (v473 and v1712 and ((v1712-v473).Magnitude<=state.blacksmithRange)) then
            table.insert(v471,v1710);
          end
          break;
        end
      end
    end
    v466=1 + 3 ;
  end
  if (v466==4) then
    if ( #v471==0) then
      v471={v470};
    end
    v474=v38(v93);
    if not v474 then
      state.lastStatus="Blacksmith: No Blacksmith Hammer found!";
      return;
    end
    if not v39(v474) then
      return;
    end
    v466=5;
  end
  if (v466==2) then
    v470=v469[1 -0 ];
    if v73(v470,5) then
      state.underTargetPos=nil;
      return;
    end
    for v1713,v1714 in ipairs(v469) do
      LogMobDetails(v1714);
    end
    if state.underAttack then
      local v1899=v41(v470,state.underDepth);
      if v1899 then
        local v2170=0;
        while true do
          if (v2170==0) then
            state.underTargetPos=v1899;
            v29(CFrame.new(v1899));
            break;
          end
        end
      end
    else
      state.underTargetPos=nil;
      local v1901=v28(v470);
      local v1902=v25();
      if (v1901 and v1902 and ((v1901-v1902.Position).Magnitude>(state.blacksmithRange * 0.8))) then
        v29(CFrame.new(v1901 + Vector3.new(0,367 -364 ,0 -0 ) ));
      end
    end
    v466=3 -0 ;
  end
end
end
local function v95() local v477=620 -620 ;
local v478;
local v479;
local v480;
local v481;
while true do
  if (v477==3) then
    for v1715,v1716 in ipairs(CollectionService:GetTagged("Anvil")) do
      if v478(v1716) then
        return v1716;
      end
    end
    for v1717,v1718 in ipairs(Workspace:GetDescendants()) do
      if ((v1718.Name=="Anvil") and v478(v1718)) then
        return v1718;
      end
    end
    v477=16 -12 ;
  end
  if (v477==4) then
    return nil;
  end
  if (v477==2) then
    v481=v480 and v480:FindFirstChild("Anvil") ;
    if v478(v481) then
      return v481;
    end
    v477=1667 -1664 ;
  end
  if (v477==0) then
    v478=nil;
    function v478(v1719) local v1720=0;
    local v1721;
    while true do
      if (v1720==0) then
        if ( not v1719 or not v1719.Parent) then
          return false;
        end
        v1721=v1719;
        v1720=493 -492 ;
      end
      if (v1720==1) then
        while v1721 and (v1721~=Workspace) do
          local v2254=0;
          while true do
            if (v2254==0) then
              if tostring(v1721.Name or "" ):find("^CutScene") then
                return false;
              end
              v1721=v1721.Parent;
              break;
            end
          end
        end
        return true;
      end
    end
  end
  v477=1;
end
if (1==v477) then
  v479=Workspace:FindFirstChild("Drill");
  v480=v479 and v479:FindFirstChild("CraftedPlaceables") ;
  v477=2;
end
end
end
local function v96() local v482=v24();
local v483=LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack") ;
for v915,v916 in ipairs({v482,v483}) do
  if v916 then
    for v1722,v1723 in ipairs(v916:GetChildren()) do
      if (v1723:IsA("Tool") and ((v1723.Name=="Anvil") or string.lower(v1723.Name):find("anvil",459 -458 ,true))) then
        return v1723;
      end
    end
  end
end
return nil;
end
local function v97() local v484=v96();
if not v484 then
  return false;
end
local v485=Workspace:FindFirstChild("Drill");
local v486=(v485 and v28(v485)) or Workspace:GetAttribute("Start_Position") ;
if (typeof(v486)~="Vector3") then
  return false;
end
local v487,v488=pcall(function() local v917=require(ReplicatedStorage:WaitForChild("Packages"):WaitForChild("Knit"));
return v917.GetController("PlaceablePlacementController");
end
);
if ( not v487 or not v488) then
  return false;
end
local v489=state.shredPauseGlide;
state.shredPauseGlide=true;
v79(false);
if not v39(v484) then
  if ((state.activeMode=="ShredScrap") and not v489) then
    state.shredPauseGlide=false;
  end
  return false;
end
local v491={Vector3.new(0 -0 ,26 -18 ,0),Vector3.new(1917 -1911 ,8,0 + 0 ),Vector3.new( -6,2 + 6 ,144 -144 ),Vector3.new(1270 -1270 ,164 -156 ,6),Vector3.new(1102 -1102 ,356 -348 , -6),Vector3.new(7 + 1 ,8,8),Vector3.new( -8,1612 -1604 , -8)};
local v492=false;
for v918,v919 in ipairs(v491) do
  if not IsSessionActive() then
    break;
  end
  v29(CFrame.new(v486 + v919 ));
  task.wait(0.20000000000004547);
  pcall(function() v488:UpdatePreview();
end
);
if (v488.ValidRegion and v488.PlacementOffset) then
  pcall(function() v488:TryPlace();
end
);
task.wait(0.45);
if v95() then
  v492=true;
  LogEvent("ANVIL","Auto-placed Anvil on Drill!");
  state.lastStatus="Placed Anvil on Drill!";
  break;
end
end
end
if ((state.activeMode=="ShredScrap") and not v489) then
  state.shredPauseGlide=false;
end
return v492;
end
local function v98() if not KnitServices.AnvilService then
  return;
end
local v493=state.activeMode=="ShredScrap" ;
if (v493 and ((tick() -(state.lastAnvilWarp or 0))<10)) then
  local v1336=v25();
  local v1337=v95();
  local v1338=v1337 and v28(v1337) ;
  if ( not v1336 or not v1338 or ((v1336.Position-v1338).Magnitude>15)) then
    return;
  end
end
local v494=state.shredPauseGlide;
local v495=v95();
if ( not v495 and state.autoPlaceAnvil) then
  v97();
  v495=v95();
end
if not v495 then
  local v1339=Workspace:FindFirstChild("Drill");
  local v1340=(v1339 and v28(v1339)) or Workspace:GetAttribute("Start_Position") ;
  if (typeof(v1340)=="Vector3") then
    state.shredPauseGlide=true;
    state.lastAnvilWarp=tick();
    v79(false);
    v29(CFrame.new(v1340 + Vector3.new(0 + 0 ,1063 -1055 ,0 + 0 ) ));
    v80(v1340);
    task.wait(0.35000000000002274);
    v495=v95();
  end
  if not v495 then
    local v1727=725 -725 ;
    while true do
      if (v1727==1) then
        state.lastStatus="Anvil not found (place Anvil on Drill)";
        return;
      end
      if (0==v1727) then
        if (v493 and not v494) then
          state.shredPauseGlide=false;
        end
        if ((tick() -(state.lastAnvilLog or 0))>=5) then
          local v2332=0;
          while true do
            if (v2332==0) then
              state.lastAnvilLog=tick();
              LogEvent("ANVIL_WAIT","Anvil not found (place Anvil on Drill)");
              break;
            end
          end
        end
        v1727=1898 -1897 ;
      end
    end
  end
end
local v496=v28(v495);
local v497=v25();
if (v496 and v497 and ((v497.Position-v496).Magnitude>15)) then
  local v1341=0 -0 ;
  while true do
    if (v1341==1) then
      v79(false);
      v29(CFrame.new(v496 + Vector3.new(0 + 0 ,1765 -1761 ,0) ));
      v1341=2;
    end
    if (v1341==2) then
      v80(v496);
      task.wait(0.3);
      break;
    end
    if (0==v1341) then
      state.shredPauseGlide=true;
      state.lastAnvilWarp=tick();
      v1341=1;
    end
  end
end
for v920=2 -1 ,10 do
  if ( not IsSessionActive() or not state.autoUpgradeAnvil) then
    break;
  end
  local v921,v922=pcall(function() local v1342=1068 -1068 ;
  local v1343;
  local v1344;
  while true do
    if (v1342==0) then
      v1343,v1344=KnitServices.AnvilService:GetStationState(v495):await();
      return (v1343 and v1344) or nil ;
    end
  end
end
);
if ( not v921 or (type(v922)~="table")) then
  if ((tick() -(state.lastAnvilLog or 0))>=5) then
    state.lastAnvilLog=tick();
    LogEvent("ANVIL_WAIT","GetStationState returned nil");
  end
  break;
end
state.anvilCogs=tonumber(v922.Cogs) or 0 ;
if (type(v922.Items)~="table") then
  break;
end
local v924=nil;
local v925=math.huge;
local v926=math.huge;
local v927=0 + 0 ;
for v1345,v1346 in ipairs(v922.Items) do
  local v1347=0;
  local v1348;
  while true do
    if (v1347==0) then
      v1348=v1346.Quote;
      if ((v1346.Applicable==true) and (type(v1348)=="table")) then
        v927=v927 + 1 ;
        if not v1348.AtLimit then
          local v2333=tonumber(v1348.Price) or math.huge ;
          if (v2333<v926) then
            v926=v2333;
          end
          if ((state.anvilCogs>=v2333) and (v2333<v925)) then
            local v2418=0;
            while true do
              if (v2418==0) then
                v925=v2333;
                v924=v1346;
                break;
              end
            end
          end
        end
      end
      break;
    end
  end
end
if not v924 then
  if ((v927>0) and (v926==math.huge) and state.autoReturnLobbyOnAnvilMax and (game.PlaceId~=101906032112547)) then
    local v1908=0 + 0 ;
    local v1909;
    while true do
      if (v1908==1) then
        state.shredPauseGlide=true;
        CancelTrackedTask("routeGlide");
        v79(false);
        v1909=Workspace:GetAttribute("End_Position");
        v1908=2;
      end
      if (v1908==0) then
        LogEvent("ANVIL_MAX_LOBBY","All Anvil items maxed! Finishing map & returning to Lobby...");
        state.lastStatus="Anvil Maxed! Returning to Lobby...";
        state.autoUpgradeAnvil=false;
        if (state.activeMode=="ShredScrap") then
          state.activeMode="None";
        end
        v1908=1;
      end
      if (2==v1908) then
        if (typeof(v1909)=="Vector3") then
          v29(CFrame.new(v1909 + Vector3.new(0 + 0 ,39 -27 ,0 -0 ) ));
          v80(v1909);
          task.wait(1.5);
        end
        if (KnitServices.TeleportManagerService and KnitServices.TeleportManagerService.TeleportToLobby) then
          pcall(function() KnitServices.TeleportManagerService:TeleportToLobby(true):await();
        end
        );
      end
      return;
    end
  end
end
if ((tick() -(state.lastAnvilLog or 0))>=5) then
  local v1910=0 + 0 ;
  while true do
    if (v1910==0) then
      state.lastAnvilLog=tick();
      LogEvent("ANVIL_WAIT",string.format("Cogs=%d, Need=%s",state.anvilCogs,((v926<math.huge) and tostring(v926)) or "Maxed" ));
      break;
    end
  end
end
break;
end
local v928=v924.Quote;
local v929,v930,v931=pcall(function() local v1349=0 + 0 ;
local v1350;
local v1351;
local v1352;
while true do
  if (v1349==0) then
    v1350,v1351,v1352=KnitServices.AnvilService:UpgradeSelection(v495,v924.Id,v928.Level,v928.Price):await();
    return v1350 and v1351 ,v1352;
  end
end
end
);
if (v929 and (v930~=false)) then
  LogEvent("ANVIL",string.format("Upgraded %s Lv%d -> Lv%d (-%d Cogs)",tostring(v924.DisplayName or v924.Name ),tonumber(v928.Level) or 0 ,(tonumber(v928.Level) or 0) + 1 ,tonumber(v928.Price) or 0 ));
  state.lastStatus="Upgraded " .. tostring(v924.DisplayName or v924.Name ) ;
  task.wait(0.15);
else
  LogEvent("ANVIL_ERR",string.format("UpgradeSelection failed: ok=%s res=%s err=%s",tostring(v929),tostring(v930),tostring(v931)));
  break;
end
end
if (v493 and not v494) then
  state.shredPauseGlide=false;
end
end
local function v99() CancelTrackedTask("anvilLoop");
if not state.autoUpgradeAnvil then
  return;
end
state.connections.anvilLoop=task.spawn(function() LogEvent("ANVIL","Auto Anvil Upgrade started");
while IsSessionActive() and state.autoUpgradeAnvil do
  if IsLobby() then
    state.lastStatus="In Lobby (Anvil disabled until in-game)";
    task.wait(1);
  else
    local v1729=v56();
    if (state.autoStopOnComplete and v1729.anvil.active and (v1729.anvil.cur>=v1729.anvil.req)) then
      state.autoUpgradeAnvil=false;
      LogEvent("ANVIL","Anvil Upgrade Quest Complete!");
      if ObsidianLibrary then
        ObsidianLibrary:Notify("Anvil Upgrade Quest Complete!",15 -10 );
      end
      break;
    end
    pcall(v98);
    task.wait(0.599999999999909);
  end
end
end
);
end
local function v100() local function v499(v932) local v933=0 -0 ;
local v934;
while true do
  if (v933==1) then
    while v934 and (v934~=Workspace) do
      local v1911=0 -0 ;
      local v1912;
      while true do
        if (v1911==1) then
          v934=v934.Parent;
          break;
        end
        if (v1911==0) then
          v1912=tostring(v934.Name or "" );
          if (v1912:find("^CutScene") or (v1912=="SellSpot") or (v1912=="SellPart") or (v1912=="Sell_Table") or (v1912=="TradeSell") or (v1912=="BountySell")) then
            return false;
          end
          v1911=1 + 0 ;
        end
      end
    end
    return true;
  end
  if (v933==0) then
    if ( not v932 or not v932.Parent) then
      return false;
    end
    v934=v932;
    v933=565 -564 ;
  end
end
end
local function v500(v935) if not v935 then
  return nil;
end
return (v935:IsA("BasePart") and v935) or v935:FindFirstChildWhichIsA("BasePart",true) ;
end
local v501=Workspace:FindFirstChild("Chunks");
local v502=v501 and v501:FindFirstChild("Fortresses") ;
local v503=v502 and v502:FindFirstChild("Start") ;
local v504=v503 and v503:FindFirstChild("Fortress") ;
local v505=v504 and v504:FindFirstChild("CraftingShack") ;
local v506=v505 and v505:FindFirstChild("Rotators") ;
if v506 then
  local v1354=0 -0 ;
  local v1355;
  local v1356;
  while true do
    if (v1354==1) then
      if v1356 then
        local v2172=36 -36 ;
        while true do
          if (v2172==0) then
            state.shredderPos=v1356.Position;
            return v1356;
          end
        end
      end
      break;
    end
    if (v1354==0) then
      v1355=v506:FindFirstChild("ScrapShredder") or v506:FindFirstChild("ScrapCollect") ;
      v1356=v500(v1355);
      v1354=1 -0 ;
    end
  end
end
for v936,v937 in ipairs(CollectionService:GetTagged("ScrapCollector")) do
  if v499(v937) then
    local v1511=0;
    local v1512;
    while true do
      if (v1511==0) then
        v1512=v500(v937);
        if v1512 then
          state.shredderPos=v1512.Position;
          return v1512;
        end
        break;
      end
    end
  end
end
for v938,v939 in ipairs(Workspace:GetDescendants()) do
  if (((v939.Name=="ScrapShredder") or (v939.Name=="ScrapCollect")) and v499(v939)) then
    local v1513=1088 -1088 ;
    local v1514;
    while true do
      if (v1513==0) then
        v1514=v500(v939);
        if v1514 then
          local v2262=0 + 0 ;
          while true do
            if (v2262==0) then
              state.shredderPos=v1514.Position;
              return v1514;
            end
          end
        end
        break;
      end
    end
  end
end
return nil;
end
local function v101(v507,v508) local v509=0;
local v510;
local v511;
local v512;
local v513;
local v514;
local v515;
while true do
  if (v509==3) then
    return true,v511,v512,v513;
  end
  if (v509==2) then
    while not v510 and (os.clock()<v515) do
      task.wait(0.03);
    end
    if not v510 then
      pcall(task.cancel,v514);
      return false,nil,nil;
    end
    v509=244 -241 ;
  end
  if (v509==0) then
    v510=false;
    v511,v512,v513=nil,nil,nil;
    v509=1;
  end
  if (v509==1) then
    v514=task.spawn(function() local v1730,v1731,v1732,v1733=pcall(v507);
    if v1730 then
      v511,v512,v513=v1731,v1732,v1733;
    end
    v510=true;
  end
  );
  v515=os.clock() + (v508 or 3) ;
  v509=3 -1 ;
end
end
end
local function v102() if ( not KnitServices.CarryInventoryService or not KnitServices.CarryInventoryService.GetInventory) then
  return nil,nil;
end
local v516,v517,v518=v101(function() return KnitServices.CarryInventoryService:GetInventory():await();
end
,3);
if not v516 then
  return nil,nil;
end
local v519=nil;
if (typeof(v517)=="table") then
  v519=v517;
elseif ((v517==true) and (typeof(v518)=="table")) then
  v519=v518;
end
if v519 then
  return tonumber(v519.Usage) or 0 ,tonumber(v519.Capacity) or 15 ;
end
return nil,nil;
end
local function v103(v520) local v521=0 + 0 ;
local v522;
local v523;
local v524;
local v525;
while true do
  if (v521==0) then
    if ( not v520 or not v520.Parent) then
      return false;
    end
    if (state.ignoredScrap and state.ignoredScrap[v520]) then
      return false;
    end
    v521=1 + 0 ;
  end
  if (v521==1) then
    v522,v523=pcall(function() return CollectionService:HasTag(v520,"ShopItem");
  end
  );
  if (v522 and v523) then
    return false;
  end
  v521=1 + 1 ;
end
if (4==v521) then
  if (v524:find("scrap",1427 -1426 ,true) or v525:find("scrap",1 -0 ,true)) then
    return true;
  end
  return false;
end
if (3==v521) then
  v524=string.lower(tostring(v520.Name or "" ));
  v525=string.lower(tostring(v520:GetAttribute("DisplayName") or "" ));
  v521=4;
end
if (v521==2) then
  if ((v520:GetAttribute("Corpse")~=nil) or (v520:GetAttribute("IsCorpse")==true) or v520:FindFirstChildOfClass("Humanoid")) then
    return false;
  end
  for v1734,v1735 in ipairs({"DisplayCategory","Category","Class","ItemType","Type"}) do
    local v1736=0;
    local v1737;
    while true do
      if (v1736==0) then
        v1737=v520:GetAttribute(v1735);
        if ((v1737~=nil) and string.lower(tostring(v1737)):find("scrap",1,true)) then
          return true;
        end
        break;
      end
    end
  end
  v521=2 + 1 ;
end
end
end
local function v104() v85("ShredScrap",4346 -2846 );
end
local function v105() local v526=v25();
if not v526 then
  if ((tick() -(state.lastShredFlyLog or 0))>=3) then
    state.lastShredFlyLog=tick();
    LogEvent("SHRED_WAIT","Waiting for character root...");
  end
  return;
end
v104();
local v527=Workspace:FindFirstChild("Items");
local function v528(v940) local v941={};
if v527 then
  for v1739,v1740 in ipairs(v527:GetChildren()) do
    if v103(v1740) then
      local v2057=v28(v1740);
      if v2057 then
        table.insert(v941,{item=v1740,pos=v2057,dist=(v2057-v940).Magnitude});
      end
    end
  end
end
table.sort(v941,function(v1357,v1358) return v1357.dist<v1358.dist ;
end
);
return v941;
end
local v529=v528(v526.Position);
local v530=v100();
local v531=(v530 and v530.Position) or state.shredderPos ;
local v532,v533=v102();
local v534=v533 or 15 ;
local v535=(v532 and (v532>=v534)) or ((state.shredPickedCount or 0)>=v534) ;
if v535 then
  local v1359=state.routeGlidePos;
  state.shredPauseGlide=true;
  state.underTargetPos=nil;
  if state.wasUnderground then
    v88();
  end
  if not v531 then
    local v1741=Workspace:GetAttribute("Start_Position");
    if (typeof(v1741)=="Vector3") then
      local v2058=0 -0 ;
      while true do
        if (v2058==0) then
          state.goldHoldPos=v1741 + Vector3.new(494 -494 ,1 + 14 ,491 -491 ) ;
          v29(CFrame.new(state.goldHoldPos));
          v2058=1;
        end
        if (v2058==2) then
          v530=v100();
          v531=(v530 and v530.Position) or state.shredderPos ;
          break;
        end
        if (v2058==1) then
          v80(v1741);
          task.wait(0.45);
          v2058=2 + 0 ;
        end
      end
    end
  end
  if v531 then
    local v1742=0 -0 ;
    local v1743;
    while true do
      if (1==v1742) then
        v1743=false;
        if (KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.DropInventory) then
          local v2335=318 -318 ;
          local v2336;
          local v2337;
          while true do
            if (v2335==0) then
              v2336,v2337=pcall(function() return KnitServices.CarryInventoryService:DropInventory():await();
            end
            );
            v1743=v2336 and (v2337~=false) ;
            break;
          end
        end
      end
      task.wait(0.2);
      state.shredPickedCount=0 -0 ;
      v1742=2 -0 ;
    end
    if (v1742==2) then
      state.ignoredScrap=setmetatable({},{__mode="k"});
      state.lastStatus="Dumped Scrap to Shredder!";
      LogEvent("SHRED",string.format("DropInventory -> %s (usage=%s/%s)",tostring(v1743),tostring(v532),tostring(v534)));
      break;
    end
    if (v1742==0) then
      state.goldHoldPos=v531 + Vector3.new(0 + 0 ,3 + 1 ,0 + 0 ) ;
      v29(CFrame.new(state.goldHoldPos));
      v80(v531);
      task.wait(0.35);
      v1742=1;
    end
  end
else
  LogEvent("SHRED_ERR",string.format("ScrapShredder not found (usage=%s/%s)",tostring(v532),tostring(v534)));
end
if v1359 then
  state.routeGlidePos=v1359;
end
state.goldHoldPos=nil;
state.shredPauseGlide=false;
return;
end
if ( #v529==0) then
  local v1363=1250 -1250 ;
  while true do
    if (v1363==0) then
      state.goldHoldPos=nil;
      state.shredPauseGlide=false;
      v1363=4 -3 ;
    end
    if (v1363==1) then
      return;
    end
  end
end
state.shredPauseGlide=true;
for v942,v943 in ipairs(v529) do
  if ( not IsSessionActive() or (state.activeMode~="ShredScrap")) then
    break;
  end
  local v944,v945=v102();
  local v946=v945 or v534 ;
  if ((v944 and (v944>=v946)) or ((state.shredPickedCount or 0)>=v946)) then
    break;
  end
  if (v943.item and (v943.item.Parent==v527)) then
    local v1515=0 + 0 ;
    local v1516;
    while true do
      if (v1515==3) then
        if (v943.item and (v943.item.Parent==v527)) then
          local v2263=0 + 0 ;
          while true do
            if (v2263==0) then
              if state.ignoredScrap then
                state.ignoredScrap[v943.item]=true;
              end
              LogEvent("SHRED_SKIP",string.format("Uncollectible %s (Cat=%s)",tostring(v943.item.Name),tostring(v943.item:GetAttribute("Category") or v943.item:GetAttribute("DisplayCategory") )));
              break;
            end
          end
        else
          local v2264=0 -0 ;
          while true do
            if (v2264==0) then
              state.shredPickedCount=(state.shredPickedCount or 0) + 1 ;
              state.lastStatus=string.format("Picked Scrap: %s (%s/%s)",tostring(v943.item.Name),tostring((v944 or 0) + 1 + 0 ),tostring(v946));
              v2264=1502 -1501 ;
            end
            if (v2264==1) then
              if ((tick() -state.lastAttackLog)>=3) then
                state.lastAttackLog=tick();
                LogEvent("SHRED_PICK",string.format("CarryPickup -> %s (ok=%s)",tostring(v943.item.Name),tostring(v1516)));
              end
              break;
            end
          end
        end
        break;
      end
      if (v1515==1) then
        if v526 then
          local v2265=0 + 0 ;
          while true do
            if (v2265==1) then
              v526.CFrame=CFrame.new(state.goldHoldPos);
              break;
            end
            if (v2265==0) then
              v526.Anchored=false;
              v526.AssemblyLinearVelocity=Vector3.zero;
              v2265=1033 -1032 ;
            end
          end
        end
        task.wait(0.15);
        v1515=2 -0 ;
      end
      if (v1515==2) then
        v1516=false;
        for v2177=2 -1 ,6 -4 do
          if (v943.item.Parent~=v527) then
            v1516=true;
            break;
          end
          if (KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup) then
            local v2338=0 + 0 ;
            local v2339;
            local v2340;
            while true do
              if (v2338==0) then
                v2339,v2340=v101(function() return KnitServices.CarryInventoryService:Pickup(v943.item):await();
              end
              ,619.5 -617 );
              v1516=v2339 and (v2340~=false) ;
              break;
            end
          end
        end
        if not v1516 then
          pcall(function() local v2372=129 -129 ;
          while true do
            if (v2372==0) then
              VirtualInputManager:SendKeyEvent(true,Enum.KeyCode.F,false,game);
              task.wait(0.04);
              v2372=1;
            end
            if (1==v2372) then
              VirtualInputManager:SendKeyEvent(false,Enum.KeyCode.F,false,game);
              break;
            end
          end
        end
        );
      end
      task.wait(0.1);
      if (v943.item.Parent~=v527) then
        v1516=true;
        break;
      end
      if (v2177==1) then
        task.wait(0.08000000000004093);
      end
    end
    v1515=2 + 1 ;
  end
  if (v1515==0) then
    state.goldHoldPos=v943.pos + Vector3.new(0,2 + 0 ,0) ;
    v526=v25();
    v1515=3 -2 ;
  end
end
end
end
state.goldHoldPos=nil;
state.shredPauseGlide=false;
end
local function v106(v538) local v539=0;
local v540;
while true do
  if (v539==1) then
    return (v540=="flintlock") or (v540:find("flintlock",1,true)~=nil) ;
  end
  if (0==v539) then
    if ( not v538 or not v538:IsA("Tool")) then
      return false;
    end
    v540=string.lower(v538.Name or "" );
    v539=3 -2 ;
  end
end
end
local function v107(v541) local v542=0 + 0 ;
local v543;
local v544;
while true do
  if (v542==0) then
    if ( not v541 or not v541:IsA("Tool")) then
      return false;
    end
    v543=string.lower(v541.Name or "" );
    v542=1;
  end
  if (v542==1) then
    v544=string.lower(tostring(v541:GetAttribute("DisplayName") or "" ));
    return (v543=="sword_pirate") or (v543:find("cutlass",3 -2 ,true)~=nil) or (v544=="cutlass") ;
  end
end
end
local function v108() v36();
local v545=((state.pirateCutlassFlyHunt~=false) and math.huge) or state.pirateCutlassRange or 65 ;
local v546=v70(v545);
local v547={};
for v947,v948 in ipairs(v546) do
  if ( not v33(v948) and not ((state.pirateCutlassSkipMoleMan~=false) and v34(v948)) and not v35(v948)) then
    table.insert(v547,v948);
  end
end
if ( #v547==0) then
  local v1364=0;
  local v1365;
  while true do
    if (1==v1364) then
      if state.wasUnderground then
        v88();
      end
      v1365=tonumber(state.mobSearchLaps) or 0 ;
      v1364=2 + 0 ;
    end
    if (v1364==0) then
      state.underTargetPos=nil;
      state.underLookAt=nil;
      v1364=1605 -1604 ;
    end
    if (2==v1364) then
      if ((state.pirateCutlassFlyHunt~=false) and (v1365>0) and ((state.mobLapCount or 0)>=v1365)) then
        if state.mobAutoReturnLobby then
          local v2341=1817 -1817 ;
          while true do
            if (1==v2341) then
              return;
            end
            if (v2341==0) then
              v89("No Mobs Left -> Returning Lobby...");
              pcall(function() if (KnitServices.TeleportManagerService and KnitServices.TeleportManagerService.TeleportToLobby) then
                KnitServices.TeleportManagerService:TeleportToLobby(true):await();
              end
            end
            );
            v2341=3 -2 ;
          end
        end
      end
    end
    if (state.pirateCutlassFlyHunt~=false) then
      state.routeGlidePaused=false;
      v85("PirateCutlass",1500);
    else
      local v2179=1306 -1306 ;
      while true do
        if (v2179==0) then
          state.routeGlidePaused=true;
          state.lastStatus="Pirate Cutlass: Waiting for enemies...";
          break;
        end
      end
    end
    v1364=3 -0 ;
  end
  if (v1364==3) then
    return;
  end
end
end
state.routeGlidePaused=true;
v79(false);
local v549=v547[411 -410 ];
if v73(v549,11 -6 ) then
  local v1366=1981 -1981 ;
  while true do
    if (v1366==0) then
      state.underTargetPos=nil;
      return;
    end
  end
end
for v949,v950 in ipairs(v547) do
  LogMobDetails(v950);
end
if state.underAttack then
  local v1367=0;
  local v1368;
  while true do
    if (v1367==0) then
      v1368=v41(v549,state.underDepth);
      if v1368 then
        state.underTargetPos=v1368;
        v29(CFrame.new(v1368));
      end
      break;
    end
  end
else
  state.underTargetPos=nil;
  local v1370=v28(v549);
  local v1371=v25();
  local v1372=state.pirateCutlassRange or 65 ;
  if (v1370 and v1371 and ((v1370-v1371.Position).Magnitude>(v1372 * 0.8))) then
    v29(CFrame.new(v1370 + Vector3.new(1179 -1179 ,3,1287 -1287 ) ));
  end
end
local v550={};
local v551=v25();
local v552=v551 and v551.Position ;
local v553=state.pirateCutlassRange or 65 ;
for v951,v952 in ipairs(v547) do
  local v953=1073 -1073 ;
  local v954;
  while true do
    if (v953==0) then
      v954=v28(v952);
      if (v552 and v954 and ((v954-v552).Magnitude<=v553)) then
        table.insert(v550,v952);
      end
      break;
    end
  end
end
if ( #v550==0) then
  v550={v549};
end
local v554=v38(v107);
if not v554 then
  local v1373=0 + 0 ;
  while true do
    if (v1373==0) then
      state.lastStatus="Pirate: No Cutlass found!";
      return;
    end
  end
end
if not v39(v554) then
  return;
end
local v555,v556=v72(v554,v550,v553);
if not v555 then
  LogEvent("ERR","Cutlass swing failed: " .. tostring(v556) );
elseif ((tick() -state.lastAttackLog)>=3) then
  state.lastAttackLog=tick();
  LogEvent("PIRATE_CUTLASS",string.format("Swing x%d (%s) -> %s", #v550,v554.Name,v549.Name));
end
state.lastStatus="Cutlass Swing -> " .. tostring(v549.Name) ;
end
local function v109(v558) local v559=0;
local v560;
local v561;
local v562;
while true do
  if (v559==1) then
    v561=LocalPlayer and LocalPlayer:FindFirstChildOfClass("Backpack") ;
    v562=v24();
    v559=4 -2 ;
  end
  if (v559==0) then
    v560=tonumber(LocalPlayer and LocalPlayer:GetAttribute("Pistol_Ammo") ) or 0 ;
    if v558 then
      local v1919=0;
      local v1920;
      local v1921;
      while true do
        if (v1919==0) then
          v1920=tonumber(v558:GetAttribute("Ammo"));
          v1921=tonumber(v558:GetAttribute("ReserveAmmo"));
          v1919=1 + 0 ;
        end
        if (v1919==1) then
          if (v1920~=nil) then
            v560=v560 + v1920 ;
          end
          if (v1921~=nil) then
            v560=v560 + v1921 ;
          end
          break;
        end
      end
    end
    v559=3 -2 ;
  end
  if (v559==2) then
    for v1746,v1747 in ipairs({v562,v561}) do
      if v1747 then
        for v2181,v2182 in ipairs(v1747:GetChildren()) do
          local v2183=0;
          local v2184;
          while true do
            if (v2183==0) then
              v2184=string.lower(v2182.Name or "" );
              if (v2184:find("pistol",1 + 0 ,true) and v2184:find("ammo",1,true)) then
                local v2458=tonumber(v2182:GetAttribute("Ammo") or v2182:GetAttribute("Amount") or v2182:GetAttribute("Count") ) or 1 ;
                v560=v560 + v2458 ;
              end
              break;
            end
          end
        end
      end
    end
    return v560;
  end
end
end
local function v110(v563) local v564,v565=nil,math.huge;
for v955,v956 in ipairs(CollectionService:GetTagged("ShopItem")) do
  if (v956 and v956.Parent and not tostring(v956:GetFullName()):find("CutScene",4 -3 ,true)) then
    local v1517=1587 -1587 ;
    local v1518;
    local v1519;
    while true do
      if (v1517==0) then
        v1518=string.lower(v956.Name or "" );
        v1519=string.lower(tostring(v956:GetAttribute("DisplayName") or "" ));
        v1517=847 -846 ;
      end
      if (v1517==1) then
        if ((v1518:find("pistol",1,true) and v1518:find("ammo",1 -0 ,true)) or (v1519=="pistol ammo")) then
          local v2266=0;
          local v2267;
          while true do
            if (v2266==0) then
              v2267=v28(v956);
              if v2267 then
                local v2488=0;
                local v2489;
                while true do
                  if (v2488==0) then
                    v2489=(v2267-v563).Magnitude;
                    if (v2489<v565) then
                      v565=v2489;
                      v564=v956;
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
    end
  end
end
return v564;
end
local function v111(v566) if ( not KnitServices.ShopService or not KnitServices.DragService) then
  return false;
end
local v567=v25();
local v568=(v567 and v567.Position) or Vector3.zero ;
local v569=v110(v568);
if not v569 then
  if v566 then
    local v1748=Workspace:GetAttribute("Start_Position");
    if (typeof(v1748)=="Vector3") then
      local v2060=0 -0 ;
      while true do
        if (v2060==1) then
          v29(CFrame.new(v1748 + Vector3.new(0,78 -50 ,0) ));
          v80(v1748);
          v2060=5 -3 ;
        end
        if (v2060==2) then
          task.wait(0.45);
          v567=v25();
          v2060=3;
        end
        if (v2060==3) then
          v569=v110((v567 and v567.Position) or v1748 );
          break;
        end
        if (v2060==0) then
          state.routeGlidePaused=true;
          v79(false);
          v2060=1 + 0 ;
        end
      end
    end
  end
end
if not v569 then
  state.seekingAmmo=true;
  state.underTargetPos=nil;
  state.underLookAt=nil;
  if state.wasUnderground then
    v88();
  end
  state.routeGlidePaused=false;
  v85("PirateFlintlock",4769 -3269 );
  if ((tick() -(state.lastAmmoFlyLog or 0))>=3) then
    state.lastAmmoFlyLog=tick();
    LogEvent("PIRATE_AMMO",string.format("Flying for Pistol_Ammo shop (Z=%.0f)",(v567 and v567.Position.Z) or 0 ));
  end
  state.lastStatus="Flying to find Pistol Ammo shop...";
  return true;
end
if ( not v566 and ((tick() -(state.lastAmmoBuyTry or 0))<4)) then
  return false;
end
state.lastAmmoBuyTry=tick();
local function v571(v957,v958) local v959,v960=nil,math.huge;
for v1379,v1380 in ipairs(CollectionService:GetTagged("BuyPart")) do
  if (v1380 and v1380.Parent and not tostring(v1380:GetFullName()):find("CutScene",1 -0 ,true)) then
    local v1750=0 -0 ;
    local v1751;
    while true do
      if (v1750==0) then
        v1751=v28(v1380);
        if (v1751 and v957) then
          local v2343=(v1751-v957).Magnitude;
          if ((v2343<=(v958 or math.huge)) and (v2343<v960)) then
            local v2427=0 + 0 ;
            while true do
              if (v2427==0) then
                v960=v2343;
                v959=v1380;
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
return v959,v960;
end
local v572=v28(v569);
local v573=v571(v572,364 -244 );
if ( not v573 and v572) then
  state.routeGlidePaused=true;
  state.underTargetPos=nil;
  state.underLookAt=nil;
  if state.wasUnderground then
    v88();
  end
  v29(CFrame.new(v572 + Vector3.new(0,8,0 + 0 ) ));
  v80(v572);
  task.wait(0.4500000000000455);
  v573=v571(v572,396 -276 );
end
if not v573 then
  LogEvent("PIRATE_AMMO","BuyPart not found near Pistol_Ammo -> continuing fly");
  state.routeGlidePaused=false;
  v85("PirateFlintlock",87 + 1413 );
  state.lastStatus="Flying to find Pistol Ammo shop...";
  return true;
end
local v574=v573.Parent;
local v575=v574 and (v574:FindFirstChild("Purchase_Table",true) or v573) ;
local v576=v28(v575) or v28(v573) ;
if not v576 then
  state.routeGlidePaused=false;
  return false;
end
local v577=state.routeGlidePos;
state.routeGlidePaused=true;
state.underTargetPos=nil;
state.underLookAt=nil;
if state.wasUnderground then
  v88();
end
v79(false);
v29(CFrame.new(v576 + Vector3.new(0 + 0 ,13 -9 ,591 -591 ) ));
v80(v576);
task.wait(0.25);
local v581=1761 -1761 ;
for v961=1,1839 -1829 do
  if not IsSessionActive() then
    break;
  end
  local v962=v569;
  if ( not v962 or not v962.Parent or not CollectionService:HasTag(v962,"ShopItem")) then
    v962=v110(v576);
    if not v962 then
      break;
    end
    local v1520=v28(v962);
    if ( not v1520 or ((v1520-v576).Magnitude>60)) then
      break;
    end
  end
  LogEvent("PIRATE_AMMO","Dragging Pistol_Ammo to Purchase_Table...");
  local v963,v964=v101(function() return KnitServices.DragService:Request(v962):await();
end
,547 -545 );
LogEvent("PIRATE_AMMO",string.format("DragService:Request -> ok=%s res=%s",tostring(v963),tostring(v964)));
task.wait(0.1);
for v1387=1,1350 -1347 do
  local v1388=0 + 0 ;
  while true do
    if (v1388==0) then
      pcall(function() local v2061=0 -0 ;
      local v2062;
      while true do
        if (v2061==0) then
          v2062=CFrame.new(v576 + Vector3.new(0,2.2,0) );
          if v962:IsA("Model") then
            v962:PivotTo(v2062);
            for v2459,v2460 in ipairs(v962:GetDescendants()) do
              if v2460:IsA("BasePart") then
                v2460.AssemblyLinearVelocity=Vector3.zero;
              end
            end
          elseif v962:IsA("BasePart") then
            local v2490=0;
            while true do
              if (v2490==0) then
                v962.AssemblyLinearVelocity=Vector3.zero;
                v962.CFrame=v2062;
                break;
              end
            end
          end
          break;
        end
      end
    end
    );
    task.wait(0.08);
    break;
  end
end
end
pcall(function() KnitServices.DragService:Cancel(false);
end
);
local v965=0;
for v1389=428 -427 ,1 + 9 do
  v965=tonumber(v573:GetAttribute("Cost")) or 0 ;
  if (v965>0) then
    break;
  end
  task.wait(0.1);
end
local v966,v967,v968=v101(function() local v1390,v1391,v1392=KnitServices.ShopService:Buy(v573):await();
return v1390 and v1391 ,v1392;
end
,9 -6 );
if not (v966 and (v967~=false)) then
  local v1521=512 -512 ;
  local v1522;
  while true do
    if (v1521==0) then
      v1522=v573:FindFirstChildWhichIsA("ProximityPrompt",true) or (v574 and v574:FindFirstChild("Register") and v574.Register:FindFirstChildWhichIsA("ProximityPrompt",true)) ;
      if (v1522 and (typeof(fireproximityprompt)=="function")) then
        pcall(fireproximityprompt,v1522);
      end
      break;
    end
  end
end
task.wait(0.45);
local v969=Workspace:FindFirstChild("Items");
local v970=(v962 and v962.Parent and not CollectionService:HasTag(v962,"ShopItem") and v962) or nil ;
if ( not v970 and v969) then
  for v1752,v1753 in ipairs(v969:GetChildren()) do
    local v1754=string.lower(v1753.Name or "" );
    if (v1754:find("pistol",1 + 0 ,true) and v1754:find("ammo",1 -0 ,true) and not CollectionService:HasTag(v1753,"ShopItem")) then
      local v2063=v28(v1753);
      if (v2063 and ((v2063-v576).Magnitude<=30)) then
        v970=v1753;
        break;
      end
    end
  end
end
if v970 then
  local v1523=v28(v970);
  if v1523 then
    local v1922=0 -0 ;
    while true do
      if (v1922==0) then
        v29(CFrame.new(v1523 + Vector3.new(0 + 0 ,5 -3 ,0) ));
        task.wait(0.09999999999990905);
        break;
      end
    end
  end
  if (KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup) then
    v101(function() return KnitServices.CarryInventoryService:Pickup(v970):await();
  end
  ,2 + 0 );
end
task.wait(0.1);
if (v970.Parent==v969) then
  pcall(function() local v2064=0 -0 ;
  while true do
    if (0==v2064) then
      VirtualInputManager:SendKeyEvent(true,Enum.KeyCode.F,false,game);
      task.wait(0.05);
      v2064=484 -483 ;
    end
    if (v2064==1) then
      VirtualInputManager:SendKeyEvent(false,Enum.KeyCode.F,false,game);
      break;
    end
  end
end
);
task.wait(0.15);
end
v581=v581 + 1 + 0 ;
end
LogEvent("PIRATE_AMMO",string.format("Buy Pistol_Ammo #%d (Cost=%d) -> ok=%s res=%s err=%s",v581,v965,tostring(v966),tostring(v967),tostring(v968)));
if ((v965<=0) and not v970) then
  break;
end
v569=nil;
end
state.seekingAmmo=false;
state.lastStatus=((v581>0) and string.format("Bought %d Pistol Ammo!",v581)) or "Ammo Shop Done" ;
if v577 then
  state.routeGlidePos=v577;
end
state.routeGlidePaused=false;
return v581>0 ;
end
local function v112(v584,v585) local v586=RaycastParams.new();
v586.FilterType=Enum.RaycastFilterType.Exclude;
v586.RespectCanCollide=true;
local v590={};
local v591=v24();
if v591 then
  table.insert(v590,v591);
end
if v585 then
  table.insert(v590,v585);
end
local v592=Workspace:FindFirstChild("Npc");
if v592 then
  table.insert(v590,v592);
end
local v593=Workspace:FindFirstChild("Items");
if v593 then
  table.insert(v590,v593);
end
v586.FilterDescendantsInstances=v590;
local v595=v585 and ((v585:GetAttribute("SessionDungeonId")~=nil) or (v585:GetAttribute("DungeonWaveNpc")==true)) ;
local v596=Workspace:Raycast(v584,Vector3.new(0 + 0 ,55,1190 -1190 ),v586);
local v597=state.flyHeight or 70 ;
local v598={};
if (v595 or v596) then
  local v1394=0 + 0 ;
  local v1395;
  local v1396;
  local v1397;
  while true do
    if (v1394==2) then
      for v2065,v2066 in ipairs({10 -2 ,610 -596 }) do
        for v2185=0 -0 ,7 do
          local v2186=v2185 * (math.pi/4) ;
          table.insert(v598,Vector3.new(v584.X + (math.cos(v2186) * v2066) ,v1397,v584.Z + (math.sin(v2186) * v2066) ));
        end
      end
      break;
    end
    if (v1394==1) then
      v1397=math.max(v584.Y + 3 ,math.min(v584.Y + 5 ,v1395));
      table.insert(v598,Vector3.new(v584.X,v1396,v584.Z));
      v1394=5 -3 ;
    end
    if (0==v1394) then
      v1395=(v596 and (v596.Position.Y-3)) or (v584.Y + 8) ;
      v1396=math.max(v584.Y + 1 + 2 ,math.min(v584.Y + 6 ,v1395));
      v1394=719 -718 ;
    end
  end
else
  v598={Vector3.new(v584.X,v597,v584.Z),Vector3.new(v584.X + 12 ,v597,v584.Z),Vector3.new(v584.X-12 ,v597,v584.Z),Vector3.new(v584.X,v597,v584.Z + 12 ),Vector3.new(v584.X,v597,v584.Z-12 ),Vector3.new(v584.X,math.max(v597-20 ,v584.Y + 25 ),v584.Z),Vector3.new(v584.X,math.max(v597-32 ,v584.Y + 12 + 6 ),v584.Z),Vector3.new(v584.X,v584.Y + 14 ,v584.Z)};
  for v1524,v1525 in ipairs({599 -585 ,22}) do
    local v1526=v584.Y + 9 + 7 ;
    for v1755=0 -0 ,581 -574 do
      local v1756=1501 -1501 ;
      local v1757;
      while true do
        if (v1756==0) then
          v1757=v1755 * (math.pi/4) ;
          table.insert(v598,Vector3.new(v584.X + (math.cos(v1757) * v1525) ,v1526,v584.Z + (math.sin(v1757) * v1525) ));
          break;
        end
      end
    end
  end
end
for v971,v972 in ipairs(v598) do
  local v973=0;
  local v974;
  local v975;
  local v976;
  local v977;
  while true do
    if (v973==0) then
      v974=v972 + Vector3.new(0 -0 ,1.5,875 -875 ) ;
      v975=v584-v974 ;
      v973=1 + 0 ;
    end
    if (v973==1) then
      v976=Workspace:Raycast(v974,v975,v586);
      v977=Workspace:Raycast(v584, -v975,v586);
      v973=2;
    end
    if (v973==2) then
      if ( not v976 and not v977) then
        return v972;
      end
      break;
    end
  end
end
return nil;
end
local function v113() local v599=0 + 0 ;
local v600;
local v601;
local v602;
local v603;
local v604;
local v605;
local v606;
local v607;
local v608;
local v609;
local v610;
local v611;
local v612;
while true do
  if (3==v599) then
    state.routeGlidePaused=true;
    v604=v25();
    if not v604 then
      return;
    end
    v605,v606,v607=nil,nil,nil;
    v599=6 -2 ;
  end
  if (5==v599) then
    v604.Anchored=false;
    v604.AssemblyLinearVelocity=Vector3.zero;
    v604.CFrame=CFrame.new(v607,v606.Position);
    v608=v604.Position + Vector3.new(0 -0 ,1.5 + 0 ,0) ;
    v599=3 + 3 ;
  end
  if (v599==4) then
    for v1758,v1759 in ipairs(v603) do
      LogMobDetails(v1759);
      if not v605 then
        if not v73(v1759,2.5) then
          local v2268=v1759:FindFirstChild("Head") or v1759.PrimaryPart or v1759:FindFirstChildWhichIsA("BasePart",true) ;
          if v2268 then
            local v2375=v112(v2268.Position,v1759);
            if v2375 then
              v605,v606,v607=v1759,v2268,v2375;
            else
              local v2461=0;
              while true do
                if (v2461==0) then
                  state.ignoredMobs[v1759]=tick() + 8 ;
                  LogEvent("PIRATE_SKIP","Blocked by wall, skipping -> " .. tostring(v1759.Name) );
                  break;
                end
              end
            end
          end
        end
      end
    end
    if ( not v605 or not v606 or not v607) then
      state.underTargetPos=nil;
      return;
    end
    state.underLookAt=v606.Position;
    state.underTargetPos=v607;
    v599=6 -1 ;
  end
  if (v599==6) then
    v609=v606.Position;
    v610=(v609-v608).Magnitude;
    v611,v612=pcall(function() KnitServices.ToolService.Update:Fire({"Shoot",v606,state.headshotOnly,v608,v609,v610});
  end
  );
  if not v611 then
    LogEvent("ERR","Flintlock shoot failed: " .. tostring(v612) );
  else
    local v1924=0;
    while true do
      if (0==v1924) then
        if state.autoReload then
          local v2376=v43(v600);
          if ((v2376~=nil) and (v2376<=1)) then
            v44(v600);
          end
        end
        if ((tick() -state.lastAttackLog)>=3) then
          state.lastAttackLog=tick();
          LogEvent("PIRATE_GUN",string.format("Shoot (%s) -> %s",v600.Name,v605.Name));
        end
        break;
      end
    end
  end
  v599=7;
end
if (7==v599) then
  state.lastStatus="Flintlock -> " .. tostring(v605.Name) ;
  break;
end
if (2==v599) then
  v602=v70(v601);
  v603={};
  for v1760,v1761 in ipairs(v602) do
    if ( not v33(v1761) and not (state.pirateSkipMoleMan and v34(v1761)) and not v35(v1761)) then
      table.insert(v603,v1761);
    end
  end
  if ( #v603==0) then
    state.underTargetPos=nil;
    state.underLookAt=nil;
    if state.wasUnderground then
      v88();
    end
    if state.pirateFlyHunt then
      local v2187=0 -0 ;
      while true do
        if (v2187==0) then
          state.routeGlidePaused=false;
          v85("PirateFlintlock",900);
          v2187=1550 -1549 ;
        end
        if (v2187==1) then
          if ((tick() -(state.lastPirateFlyLog or 0))>=3) then
            local v2462=0;
            local v2463;
            while true do
              if (v2462==1) then
                LogEvent("PIRATE_FLY",string.format("Gliding Z=%.0f | raw=%d | AutoBuy=%s | Ammo=%d",(v2463 and v2463.Position.Z) or 0 , #v602,tostring(state.autoBuyPistolAmmo),v109(v600)));
                break;
              end
              if (v2462==0) then
                state.lastPirateFlyLog=tick();
                v2463=v25();
                v2462=1 -0 ;
              end
            end
          end
          break;
        end
      end
    else
      local v2188=0 -0 ;
      while true do
        if (v2188==0) then
          state.routeGlidePaused=true;
          state.lastStatus="Pirate Flintlock: Waiting for enemies...";
          break;
        end
      end
    end
    return;
  end
  v599=11 -8 ;
end
if (v599==1) then
  if state.autoBuyPistolAmmo then
    local v1927=0 -0 ;
    local v1928;
    while true do
      if (v1927==0) then
        v1928=v109(v600);
        if (state.seekingAmmo or (v1928<=5)) then
          if v111(false) then
            return;
          end
        end
        break;
      end
    end
  else
    state.seekingAmmo=false;
  end
  if not v39(v600) then
    return;
  end
  if state.autoReload then
    local v1930=1947 -1947 ;
    local v1931;
    while true do
      if (v1930==0) then
        v1931=v43(v600);
        if ((v1931~=nil) and (v1931<=0)) then
          local v2381=1479 -1479 ;
          while true do
            if (v2381==1) then
              return;
            end
            if (0==v2381) then
              v44(v600);
              state.lastStatus="Reloading Flintlock...";
              v2381=1;
            end
          end
        end
        break;
      end
    end
  end
  v601=(state.pirateFlyHunt and math.huge) or state.pirateRange ;
  v599=5 -3 ;
end
if (v599==0) then
  if not KnitServices.ToolService then
    return;
  end
  if state.isReloading then
    return;
  end
  v600=v38(v106);
  if not v600 then
    if ((tick() -(state.lastPirateFlyLog or 0))>=3) then
      state.lastPirateFlyLog=tick();
      LogEvent("PIRATE_AMMO","No Flintlock tool found in Backpack/Character");
    end
    state.lastStatus="Pirate: No Flintlock found!";
    return;
  end
  v599=1 + 0 ;
end
end
end
local function v114() local v613=v25();
local v614=(v613 and v613.Position) or Vector3.zero ;
local v615,v616,v617=nil,nil,math.huge;
for v978,v979 in ipairs(Workspace:GetDescendants()) do
  if (v979:IsA("ProximityPrompt") and (v979.Name=="Station") and not tostring(v979:GetFullName()):find("CutScene",1,true)) then
    local v1538=tostring(v979:GetAttribute("Module") or "" );
    local v1539=tostring(v979:GetFullName());
    local v1540=v1539:find("TradingCampTutorial",1,true)~=nil ;
    if ( not v1540 and ((v1538=="TradingPost") or (v1538=="BountyPost") or v1539:find("TradingPost",1 + 0 ,true))) then
      local v1933=v979:FindFirstAncestorWhichIsA("BasePart");
      if v1933 then
        local v2190=0;
        local v2191;
        while true do
          if (v2190==0) then
            v2191=(v1933.Position-v614).Magnitude;
            if (v2191<v617) then
              local v2464=0 -0 ;
              while true do
                if (v2464==1) then
                  v616=v979;
                  break;
                end
                if (v2464==0) then
                  v617=v2191;
                  v615=v1933;
                  v2464=3 -2 ;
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
if (v615 and v616) then
  state.goldSellPos=v615.Position;
  state.goldSellSource=v616;
end
return v615,v616;
end
local function v115(v618) local v619=0 + 0 ;
local v620;
local v621;
local v622;
local v623;
local v624;
local v625;
while true do
  if (v619==1) then
    if (v620 and v621) then
      return false;
    end
    v622=string.lower(tostring(v618.Name or "" ));
    v623=string.lower(tostring(v618:GetAttribute("DisplayName") or "" ));
    v619=2 + 0 ;
  end
  if (3==v619) then
    if ((v618:GetAttribute("Mutation_Gold")==true) or (v618:GetAttribute("Mutation_Golden")==true)) then
      return true;
    end
    for v1762,v1763 in ipairs({"Mutations","OreType","SessionOreType","DisplayName","DisplayCategory","Category","Class"}) do
      local v1764=v618:GetAttribute(v1763);
      if ((v1764~=nil) and string.lower(tostring(v1764)):find("gold",1 + 0 ,true)) then
        return true;
      end
    end
    if (v622:find("gold",1 + 0 ,true) or v623:find("gold",1 + 0 ,true)) then
      return true;
    end
    v619=5 -1 ;
  end
  if (v619==0) then
    if ( not v618 or not v618.Parent) then
      return false;
    end
    if (state.ignoredGold and state.ignoredGold[v618]) then
      return false;
    end
    v620,v621=pcall(function() return CollectionService:HasTag(v618,"ShopItem");
  end
  );
  v619=1 -0 ;
end
if (v619==4) then
  return false;
end
if (v619==2) then
  v624=string.lower(tostring(v618:GetAttribute("Category") or v618:GetAttribute("DisplayCategory") or v618:GetAttribute("ItemType") or "" ));
  v625=string.lower(tostring(v618:GetAttribute("Class") or "" ));
  if (v624:find("sword",3 -2 ,true) or v624:find("pickaxe",1 + 0 ,true) or v624:find("armor",1 -0 ,true) or v624:find("gun",1 + 0 ,true) or v624:find("ammo",1,true) or v624:find("weapon",1,true) or v622:find("sword",1,true) or v622:find("pickaxe",1,true) or v622:find("helmet",1 + 0 ,true) or v622:find("chest",1 + 0 ,true) or v622:find("legs",3 -2 ,true) or v622:find("flintlock",1,true)) then
    return false;
  end
  v619=3;
end
end
end
local function v116(v626,v627) local v628=state.routeGlidePos;
state.shredPauseGlide=true;
state.underTargetPos=nil;
if state.wasUnderground then
  v88();
end
local v631,v632=v114();
local v633=(v631 and v631.Position) or state.goldSellPos ;
if ( not v632 or not v632.Parent) then
  v632=(state.goldSellSource and state.goldSellSource.Parent and state.goldSellSource) or nil ;
end
if ( not v633 or not v632 or not v632.Parent) then
  local v1401=0;
  local v1402;
  while true do
    if (v1401==0) then
      v1402=v633 or Workspace:GetAttribute("Start_Position") ;
      if (typeof(v1402)=="Vector3") then
        local v2192=0 + 0 ;
        while true do
          if (v2192==2) then
            v631,v632=v114();
            v633=(v631 and v631.Position) or state.goldSellPos ;
            break;
          end
          if (0==v2192) then
            state.goldHoldPos=v1402 + Vector3.new(0 + 0 ,59 -47 ,0) ;
            v29(CFrame.new(v1402 + Vector3.new(0,12,831 -831 ) ));
            v2192=1;
          end
          if (v2192==1) then
            v80(v1402);
            task.wait(0.45);
            v2192=2;
          end
        end
      end
      break;
    end
  end
end
local v634=false;
local v635=0 + 0 ;
if (v633 and v632 and v632.Parent) then
  local v1403=v25();
  if (v1403 and ((v1403.Position-v633).Magnitude>90)) then
    local v1765=Vector3.new(v1403.Position.X,math.max(v1403.Position.Y,state.flyHeight or 80 ),v1403.Position.Z);
    local v1766=Vector3.new(v633.X,math.max(v633.Y + 1 + 3 ,state.flyHeight or 80 ),v633.Z);
    local v1767=1357 -157 ;
    local v1768=false;
    local v1769=os.clock();
    local v1770=RunService.RenderStepped:Connect(function(v1934) v1934=math.min(math.max(v1934 or 0 ,0),0.05 -0 );
    local v1935=v25();
    if not v1935 then
      local v2193=0;
      while true do
        if (v2193==0) then
          v1768=true;
          return;
        end
      end
    end
    local v1936=v1766-v1765 ;
    local v1937=v1936.Magnitude;
    local v1938=v1767 * v1934 ;
    if (v1937<=math.max(v1938,18)) then
      v1765=v1766;
      v1768=true;
    else
      v1765=v1765 + ((v1936/v1937) * v1938) ;
    end
    v42(true);
    v79(true);
    v1935.Anchored=false;
    v1935.AssemblyLinearVelocity=Vector3.zero;
    v1935.AssemblyAngularVelocity=Vector3.zero;
    v1935.CFrame=CFrame.new(v1765);
  end
  );
  while not v1768 and IsSessionActive() and ((os.clock() -v1769)<8) do
    local v1944=0 + 0 ;
    while true do
      if (v1944==0) then
        v80(v1765);
        task.wait(0.08);
        break;
      end
    end
  end
  if v1770 then
    v1770:Disconnect();
  end
end
state.goldHoldPos=v633 + Vector3.new(0 -0 ,2 + 0 ,0) ;
local v1405=RunService.RenderStepped:Connect(function() local v1541=v25();
if v1541 then
  local v1945=1807 -1807 ;
  while true do
    if (v1945==2) then
      v1541.AssemblyAngularVelocity=Vector3.zero;
      v1541.CFrame=CFrame.new(v633 + Vector3.new(0 + 0 ,2,0 -0 ) );
      break;
    end
    if (v1945==0) then
      v42(true);
      v79(true);
      v1945=1 + 0 ;
    end
    if (v1945==1) then
      v1541.Anchored=false;
      v1541.AssemblyLinearVelocity=Vector3.zero;
      v1945=471 -469 ;
    end
  end
end
end
);
for v1542=1 + 0 ,163 -160 do
  v80(v633);
  task.wait(0.25);
end
if (KnitServices.ShopService and v632) then
  local v1771,v1772,v1773=false,nil,nil;
  local v1774=0;
  for v1946=1 + 0 ,1019 -1016 do
    state.sellWid=(state.sellWid or 0) + 1 + 0 ;
    v1774=state.sellWid;
    v1771,v1772,v1773=v101(function() local v2067=0 -0 ;
    local v2068;
    local v2069;
    local v2070;
    while true do
      if (v2067==0) then
        v2068,v2069,v2070=KnitServices.ShopService:GetSellQuote(v632,v1774):await();
        return (v2068 and v2069) or nil ,v2070;
      end
    end
  end
  ,1036 -1033 );
  if (v1771 and (type(v1772)=="table")) then
    break;
  end
  if (v1946<3) then
    task.wait(0.34999999999990905);
  end
end
if (v1771 and (type(v1772)=="table") and (type(v1772.Items)=="table")) then
  local function v2071(v2194) if ((type(v2194)~="table") or not v2194.Sellable or ((tonumber(v2194.Count) or 0)<=0)) then
    return false;
  end
  if ((v2194.Equipped==true) or (v2194.InHotbar==true)) then
    return false;
  end
  local v2195=string.lower(tostring(v2194.Source or v2194.Container or v2194.Storage or "" ));
  if (v2195:find("hotbar",1 -0 ,true) or v2195:find("equip",1 + 0 ,true) or v2195:find("tool",1,true)) then
    return false;
  end
  local v2196=string.lower(table.concat({tostring(v2194.Name or "" ),tostring(v2194.DisplayName or "" ),tostring(v2194.Category or "" ),tostring(v2194.DisplayCategory or "" ),tostring(v2194.ItemType or "" ),tostring(v2194.Class or "" ),tostring(v2194.Id or "" )}," "));
  for v2275,v2276 in ipairs({"sword","pickaxe","hammer","cutlass","flintlock","gun","rifle","shotgun","revolver","pistol","cannon","weapon","armor","helmet","chest","legs","boots","ammo","tool","scepter","backpack","anvil","furnace"}) do
    if v2196:find(v2276,1,true) then
      return false;
    end
  end
  return true;
end
local v2072={};
for v2197,v2198 in ipairs(v1772.Items) do
  if v2071(v2198) then
    table.insert(v2072,{Id=v2198.Id,Count=v2198.Count});
    v635=v635 + (tonumber(v2198.Count) or 0) ;
    LogEvent("PIRATE_SELL_ITEM",string.format("%s x%s (Cat=%s)",tostring(v2198.DisplayName or v2198.Name or v2198.Id ),tostring(v2198.Count),tostring(v2198.Category or v2198.ItemType or "" )));
  end
end
if ( #v2072>0) then
  local v2277=1282 -1282 ;
  local v2278;
  local v2279;
  while true do
    if (v2277==0) then
      v2278,v2279=v101(function() local v2465=0;
      local v2466;
      local v2467;
      while true do
        if (v2465==0) then
          v2466,v2467=KnitServices.ShopService:SellItems(v632,v2072,v1772.Version or 0 ):await();
          return v2466 and v2467 ;
        end
      end
    end
    ,8 -5 );
    v634=v2278 and (v2279~=false) ;
    break;
  end
end
end
else
  LogEvent("PIRATE_GOLD_DBG",string.format("Quote fail: okQ=%s res=%s err=%s",tostring(v1771),tostring(v1772),tostring(v1773)));
end
pcall(function() KnitServices.ShopService:CloseSellWindow(v1774);
end
);
end
task.wait(0.2);
if v634 then
  state.pirateGoldPickedCount=1766 -1766 ;
  state.ignoredGold=setmetatable({},{__mode="k"});
  state.lastStatus=string.format("Sold %d Gold Items!",v635);
else
  state.goldSellSource=nil;
  state.lastStatus="Retrying Sell at Trading Post...";
end
LogEvent("PIRATE_GOLD",string.format("ShopService SellItems -> %s (count=%d, usage=%s/%s)",tostring(v634),v635,tostring(v627),tostring(v626)));
if v1405 then
  v1405:Disconnect();
end
else
  local v1406=491 -491 ;
  while true do
    if (v1406==0) then
      state.goldSellSource=nil;
      LogEvent("PIRATE_GOLD_ERR","TradingPost SaleStation not found");
      break;
    end
  end
end
state.goldHoldPos=nil;
v42(false);
v79(false);
local v637=v25();
if v637 then
  local v1407=0 -0 ;
  while true do
    if (0==v1407) then
      v637.Anchored=false;
      v637.AssemblyLinearVelocity=Vector3.zero;
      break;
    end
  end
end
if v628 then
  state.routeGlidePos=v628;
end
state.shredPauseGlide=false;
return v634;
end
do
  local v638=state.GunPrep;
  v638.getCoins=function() local v980=LocalPlayer and LocalPlayer:FindFirstChild("leaderstats") ;
  local v981=v980 and v980:FindFirstChild("Coins") ;
  if (v981 and tonumber(v981.Value)) then
    return tonumber(v981.Value);
  end
  return tonumber(LocalPlayer and LocalPlayer:GetAttribute("Coins") ) or 0 ;
end
;
v638.findShotgun=function() local v982=v24();
if v982 then
  for v1780,v1781 in ipairs(v982:GetChildren()) do
    if (v1781:IsA("Tool") and string.lower(v1781.Name):find("shotgun",1,true)) then
      return v1781;
    end
  end
end
local v983=LocalPlayer and LocalPlayer:FindFirstChild("Backpack") ;
if v983 then
  for v1782,v1783 in ipairs(v983:GetChildren()) do
    if (v1783:IsA("Tool") and string.lower(v1783.Name):find("shotgun",1 -0 ,true)) then
      return v1783;
    end
  end
end
return nil;
end
;
v638.getAmmoTotal=function(v984) local v985=tonumber(LocalPlayer and LocalPlayer:GetAttribute("Shotgun_Ammo") ) or 0 ;
local v986=(v984 and tonumber(v43(v984))) or 0 ;
return v985 + v986 ;
end
;
v638.isSellable=function(v987) local v988=0 -0 ;
local v989;
local v990;
local v991;
local v992;
while true do
  if (v988==0) then
    if ( not v987 or not v987.Parent) then
      return false;
    end
    if CollectionService:HasTag(v987,"ShopItem") then
      return false;
    end
    v989=tostring(v987:GetFullName());
    if v989:find("CutScene",1,true) then
      return false;
    end
    v988=1010 -1009 ;
  end
  if (v988==2) then
    if (v991:find("ammo",1,true) or v991:find("gun",1 + 0 ,true) or v991:find("weapon",1,true) or v991:find("armor",2 -1 ,true) or v991:find("tool",1,true)) then
      return false;
    end
    if (v992:find("ammo",4 -3 ,true) or v992:find("shotgun",652 -651 ,true) or v992:find("rifle",1,true) or v992:find("pistol",2 -1 ,true)) then
      return false;
    end
    return true;
  end
  if (v988==1) then
    v990=tonumber(v987:GetAttribute("Value") or v987:GetAttribute("SellValue") ) or 0 ;
    if (v990<=0) then
      return false;
    end
    v991=string.lower(tostring(v987:GetAttribute("Category") or v987:GetAttribute("DisplayCategory") or "" ));
    v992=string.lower(tostring(v987.Name or "" ));
    v988=2 + 0 ;
  end
end
end
;
v638.findShopItem=function(v993,v994) local v995,v996=nil,math.huge;
for v1409,v1410 in ipairs(CollectionService:GetTagged("ShopItem")) do
  if (v1410 and v1410.Parent and not tostring(v1410:GetFullName()):find("CutScene",172 -171 ,true)) then
    if v994(v1410) then
      local v2073=0 -0 ;
      local v2074;
      while true do
        if (v2073==0) then
          v2074=v28(v1410);
          if v2074 then
            local v2428=(v2074-v993).Magnitude;
            if (v2428<v996) then
              v996=v2428;
              v995=v1410;
            end
          end
          break;
        end
      end
    end
  end
end
return v995;
end
;
v638.tryBuy=function(v997,v998,v999,v1000) if ( not KnitServices.ShopService or not KnitServices.DragService) then
  return false;
end
local v1001=v25();
local v1002=(v1001 and v1001.Position) or Vector3.zero ;
local v1003=v638.findShopItem(v1002,v997);
if not v1003 then
  local v1543=0 -0 ;
  local v1544;
  while true do
    if (v1543==0) then
      v1544=Workspace:GetAttribute("Start_Position");
      if (typeof(v1544)=="Vector3") then
        state.routeGlidePaused=true;
        v79(false);
        v29(CFrame.new(v1544 + Vector3.new(241 -241 ,28,0 + 0 ) ));
        v80(v1544);
        task.wait(0.5);
        v1001=v25();
        v1003=v638.findShopItem((v1001 and v1001.Position) or v1544 ,v997);
      end
      break;
    end
  end
end
if not v1003 then
  state.routeGlidePaused=false;
  if (state.activeMode=="Gun") then
    v85("Gun",2899 -1399 );
  end
  state.lastStatus="Flying to find " .. tostring(v999) .. " shop..." ;
  return true;
end
local function v1004(v1411,v1412) local v1413,v1414=nil,math.huge;
for v1547,v1548 in ipairs(CollectionService:GetTagged("BuyPart")) do
  if (v1548 and v1548.Parent and not tostring(v1548:GetFullName()):find("CutScene",1 -0 ,true)) then
    local v1952=0 -0 ;
    local v1953;
    while true do
      if (v1952==0) then
        v1953=v28(v1548);
        if (v1953 and v1411) then
          local v2384=0 + 0 ;
          local v2385;
          while true do
            if (v2384==0) then
              v2385=(v1953-v1411).Magnitude;
              if ((v2385<=(v1412 or math.huge)) and (v2385<v1414)) then
                v1414=v2385;
                v1413=v1548;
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
return v1413;
end
local v1005=v28(v1003);
local v1006=v1004(v1005,77 + 43 );
if ( not v1006 and v1005) then
  state.routeGlidePaused=true;
  if state.wasUnderground then
    v88();
  end
  v29(CFrame.new(v1005 + Vector3.new(0 + 0 ,1 + 7 ,0) ));
  v80(v1005);
  task.wait(0.45);
  v1006=v1004(v1005,19 + 101 );
end
if not v1006 then
  local v1550=0;
  while true do
    if (v1550==1) then
      return true;
    end
    if (v1550==0) then
      state.routeGlidePaused=false;
      if (state.activeMode=="Gun") then
        v85("Gun",2771 -1271 );
      end
      v1550=1235 -1234 ;
    end
  end
end
local v1007=v1006.Parent;
local v1008=v1007 and (v1007:FindFirstChild("Purchase_Table",true) or v1006) ;
local v1009=v28(v1008) or v28(v1006) ;
if not v1009 then
  return false;
end
state.routeGlidePaused=true;
state.underTargetPos=nil;
state.underLookAt=nil;
if state.wasUnderground then
  v88();
end
v79(false);
v29(CFrame.new(v1009 + Vector3.new(0 + 0 ,10 -6 ,0) ));
v80(v1009);
task.wait(0.25);
local v1013=968 -968 ;
for v1415=802 -801 ,v998 or 1 do
  if not IsSessionActive() then
    break;
  end
  if (v1000 and (v638.getCoins()<v1000)) then
    break;
  end
  local v1416=v1003;
  if ( not v1416 or not v1416.Parent or not CollectionService:HasTag(v1416,"ShopItem")) then
    v1416=v638.findShopItem(v1009,v997);
    if not v1416 then
      break;
    end
    local v1784=v28(v1416);
    if ( not v1784 or ((v1784-v1009).Magnitude>65)) then
      break;
    end
  end
  state.lastStatus=string.format("Buying %s (#%d)...",tostring(v999),v1013 + 1 );
  v101(function() return KnitServices.DragService:Request(v1416):await();
end
,330 -328 );
task.wait(0.1);
for v1551=1,850 -847 do
  pcall(function() local v1785=CFrame.new(v1009 + Vector3.new(0,2.2,0) );
  if v1416:IsA("Model") then
    local v2076=0;
    while true do
      if (v2076==0) then
        v1416:PivotTo(v1785);
        for v2386,v2387 in ipairs(v1416:GetDescendants()) do
          if v2387:IsA("BasePart") then
            v2387.AssemblyLinearVelocity=Vector3.zero;
          end
        end
        break;
      end
    end
  elseif v1416:IsA("BasePart") then
    v1416.AssemblyLinearVelocity=Vector3.zero;
    v1416.CFrame=v1785;
  end
end
);
task.wait(0.08);
end
pcall(function() KnitServices.DragService:Cancel(false);
end
);
local v1418=1686 -1686 ;
for v1552=1,1682 -1672 do
  v1418=tonumber(v1006:GetAttribute("Cost")) or 0 ;
  if (v1418>0) then
    break;
  end
  task.wait(0.1);
end
local v1419,v1420=v101(function() local v1553,v1554=KnitServices.ShopService:Buy(v1006):await();
return v1553 and v1554 ;
end
,13 -10 );
if not (v1419 and (v1420~=false)) then
  local v1786=v1006:FindFirstChildWhichIsA("ProximityPrompt",true) or (v1007 and v1007:FindFirstChild("Register") and v1007.Register:FindFirstChildWhichIsA("ProximityPrompt",true)) ;
  if (v1786 and (typeof(fireproximityprompt)=="function")) then
    pcall(fireproximityprompt,v1786);
  end
end
task.wait(0.45);
local v1421=Workspace:FindFirstChild("Items");
local v1422=(v1416 and v1416.Parent and not CollectionService:HasTag(v1416,"ShopItem") and v1416) or nil ;
if ( not v1422 and v1421) then
  for v1954,v1955 in ipairs(v1421:GetChildren()) do
    if (v997(v1955) and not CollectionService:HasTag(v1955,"ShopItem")) then
      local v2199=v28(v1955);
      if (v2199 and ((v2199-v1009).Magnitude<=35)) then
        v1422=v1955;
        break;
      end
    end
  end
end
if v1422 then
  local v1787=0;
  local v1788;
  while true do
    if (v1787==2) then
      if (v1422.Parent==v1421) then
        pcall(function() VirtualInputManager:SendKeyEvent(true,Enum.KeyCode.F,false,game);
        task.wait(0.05);
        VirtualInputManager:SendKeyEvent(false,Enum.KeyCode.F,false,game);
      end
      );
      task.wait(0.15);
    end
    v1013=v1013 + 1 ;
    break;
  end
  if (v1787==1) then
    if (KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup) then
      v101(function() return KnitServices.CarryInventoryService:Pickup(v1422):await();
    end
    ,1 + 1 );
  end
  task.wait(0.12);
  v1787=8 -6 ;
end
if (v1787==0) then
  v1788=v28(v1422);
  if v1788 then
    v29(CFrame.new(v1788 + Vector3.new(494 -494 ,2 + 0 ,363 -363 ) ));
    task.wait(0.12);
  end
  v1787=1 + 0 ;
end
end
end
LogEvent("GUN_PREP",string.format("Buy %s #%d (Cost=%d Coins=%d) -> ok=%s",tostring(v999),v1013,v1418,v638.getCoins(),tostring(v1419)));
v1003=nil;
if ((v1418<=0) and not v1422) then
  break;
end
end
state.routeGlidePaused=false;
return v1013>0 ;
end
;
v638.collectAndSell=function(v1014) local v1015=v25();
if not v1015 then
  return true;
end
local v1016=v638.getCoins();
local v1017,v1018=v102();
local v1019=v1018 or 15 ;
if (v1017 and (v1017>=v1019)) then
  local v1555=1658 -1658 ;
  while true do
    if (v1555==1) then
      return true;
    end
    if (v1555==0) then
      state.lastStatus=string.format("Bag full (%d/%d) -> Selling loot...",v1017,v1019);
      v116(v1019,v1017);
      v1555=189 -188 ;
    end
  end
end
local v1020=Workspace:FindFirstChild("Items");
local v1021={};
if v1020 then
  for v1789,v1790 in ipairs(v1020:GetChildren()) do
    if v638.isSellable(v1790) then
      local v2078=v28(v1790);
      if v2078 then
        local v2284=tonumber(v1790:GetAttribute("Value") or v1790:GetAttribute("SellValue") ) or 0 ;
        table.insert(v1021,{item=v1790,pos=v2078,val=v2284,dist=(v2078-v1015.Position).Magnitude});
      end
    end
  end
end
table.sort(v1021,function(v1423,v1424) if (v1423.val~=v1424.val) then
  return v1423.val>v1424.val ;
end
return v1423.dist<v1424.dist ;
end
);
if ( #v1021==0) then
  state.shredPauseGlide=false;
  state.routeGlidePaused=false;
  if (state.activeMode=="Gun") then
    v85("Gun",2399 -899 );
  end
  state.lastStatus=string.format("Flying & scanning for loot (Bag %d/%d | Coins %d/%d)...",v1017 or 0 ,v1019,v1016,v1014);
  return true;
end
if (state.activeMode=="Gun") then
  v85("Gun",1500);
end
state.shredPauseGlide=true;
state.routeGlidePaused=true;
local v1024=0 + 0 ;
local v1025=0 + 0 ;
local v1026=nil;
local v1027=RunService.RenderStepped:Connect(function() if not v1026 then
  return;
end
local v1425=v25();
if v1425 then
  v42(true);
  v79(true);
  v1425.Anchored=false;
  v1425.AssemblyLinearVelocity=Vector3.zero;
  v1425.AssemblyAngularVelocity=Vector3.zero;
  v1425.CFrame=CFrame.new(v1026);
end
end
);
for v1426,v1427 in ipairs(v1021) do
  if not IsSessionActive() then
    break;
  end
  local v1428,v1429=v102();
  if (v1428 and (v1428>=(v1429 or v1019))) then
    break;
  end
  if (((v1016 + v1024)>=v1014) and (v1025>=1)) then
    break;
  end
  if (v1427.item and (v1427.item.Parent==v1020)) then
    local v1796=v1427.pos + Vector3.new(1977 -1977 ,3 + 0 ,0 -0 ) ;
    state.goldHoldPos=v1796;
    v1026=v1796;
    state.lastStatus=string.format("Looting %s ($%d) | Coins: %d/%d",tostring(v1427.item.Name),v1427.val,v1016 + v1024 ,v1014);
    task.wait(0.18000000000006366);
    local v1799=false;
    for v1956=1,3 -1 do
      if (v1427.item.Parent~=v1020) then
        v1799=true;
        break;
      end
      if (KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup) then
        local v2200,v2201=v101(function() return KnitServices.CarryInventoryService:Pickup(v1427.item):await();
      end
      ,2 -0 );
      v1799=v2200 and (v2201~=false) ;
    end
    if not v1799 then
      pcall(function() VirtualInputManager:SendKeyEvent(true,Enum.KeyCode.F,false,game);
      task.wait(0.03999999999996362);
      VirtualInputManager:SendKeyEvent(false,Enum.KeyCode.F,false,game);
    end
    );
  end
  task.wait(0.09999999999990905);
end
if (v1799 or (v1427.item.Parent~=v1020)) then
  v1025=v1025 + 1 ;
  v1024=v1024 + v1427.val ;
end
end
end
v1026=nil;
if v1027 then
  v1027:Disconnect();
end
state.goldHoldPos=nil;
local v1029=v25();
if v1029 then
  v1029.Anchored=false;
  v1029.AssemblyLinearVelocity=Vector3.zero;
end
v42(false);
v79(false);
local v1030,v1031=v102();
if (((v1030 or 0)>0) and ((v1030>=(v1031 or v1019)) or ((v1016 + v1024)>=v1014))) then
  local v1562=0;
  local v1563;
  while true do
    if (v1562==0) then
      state.lastStatus=string.format("Selling loot (%d items)...",v1030 or v1025 );
      v116(v1031 or v1019 ,v1030);
      v1562=1 -0 ;
    end
    if (v1562==2) then
      v42(false);
      v79(false);
      break;
    end
    if (1==v1562) then
      v1563=v25();
      if v1563 then
        local v2285=0 + 0 ;
        while true do
          if (v2285==0) then
            v1563.Anchored=false;
            v1563.AssemblyLinearVelocity=Vector3.zero;
            break;
          end
        end
      end
      v1562=2;
    end
  end
end
state.shredPauseGlide=false;
state.routeGlidePaused=false;
if (state.activeMode=="Gun") then
  v85("Gun",2265 -765 );
end
return true;
end
;
v638.isShotgunItem=function(v1032) local v1033=1395 -1395 ;
local v1034;
local v1035;
while true do
  if (v1033==0) then
    v1034=string.lower(tostring(v1032.Name or "" ));
    v1035=string.lower(tostring(v1032:GetAttribute("DisplayName") or "" ));
    v1033=2 -1 ;
  end
  if (v1033==1) then
    return ((v1034=="shotgun") or (v1035=="shotgun")) and not v1034:find("ammo",1351 -1350 ,true) ;
  end
end
end
;
v638.isAmmoItem=function(v1036) local v1037=0;
local v1038;
local v1039;
while true do
  if (v1037==0) then
    v1038=string.lower(tostring(v1036.Name or "" ));
    v1039=string.lower(tostring(v1036:GetAttribute("DisplayName") or "" ));
    v1037=1;
  end
  if (v1037==1) then
    return (v1038:find("shotgun",1,true) and v1038:find("ammo",2 -1 ,true)) or (v1039=="shotgun ammo") ;
  end
end
end
;
v638.runLootSellStep=function() local v1040=v25();
if not v1040 then
  return;
end
v85("LootSell",1194 + 306 );
local v1041=v638.getCoins();
local v1042=math.max(703 -203 ,tonumber(state.gunPrepTargetCoins) or 740 );
local v1043=math.clamp(tonumber(state.gunPrepAmmoBoxes) or 4 ,1,12);
local v1044=v638.findShotgun();
if state.autoPrepShotgun then
  local v1564=262 -262 ;
  while true do
    if (v1564==0) then
      if ( not v1044 and (v1041>=500)) then
        local v2286=0;
        while true do
          if (0==v2286) then
            if ((tick() -(state.lastShotgunBuyTry or 0))>=2) then
              local v2493=1675 -1675 ;
              while true do
                if (v2493==0) then
                  state.lastShotgunBuyTry=tick();
                  v638.tryBuy(v638.isShotgunItem,1,"Shotgun",455 + 45 );
                  break;
                end
              end
            end
            return;
          end
        end
      end
      if v1044 then
        local v2287=v638.getAmmoTotal(v1044);
        local v2288=v1043 * 12 ;
        if ((v2287<v2288) and (v1041>=60)) then
          local v2388=0;
          while true do
            if (v2388==0) then
              if ((tick() -(state.lastShotgunBuyTry or 0))>=2) then
                state.lastShotgunBuyTry=tick();
                local v2517=math.max(1,math.ceil((v2288-v2287)/12 ));
                v638.tryBuy(v638.isAmmoItem,v2517,"Shotgun Ammo",43 + 17 );
              end
              return;
            end
          end
        elseif (v2287>=v2288) then
          local v2470=0 -0 ;
          while true do
            if (v2470==0) then
              v89(string.format("Ready! Shotgun + %d Ammo (Coins: %d)",v2287,v638.getCoins()));
              if ObsidianLibrary then
                ObsidianLibrary:Notify(string.format("Shotgun + %d Ammo ready! Start Boss Gun Quest now.",v2287),5);
              end
              v2470=763 -762 ;
            end
            if (v2470==1) then
              return;
            end
          end
        end
      end
      break;
    end
  end
end
local v1045,v1046=v102();
local v1047=v1046 or 15 ;
if (v1045 and (v1045>=v1047)) then
  state.lastStatus=string.format("Bag full (%d/%d) -> Flying to TradingPost...",v1045,v1047);
  v116(v1047,v1045);
  return;
end
local v1048=Workspace:FindFirstChild("Items");
local v1049={};
if v1048 then
  for v1800,v1801 in ipairs(v1048:GetChildren()) do
    if v638.isSellable(v1801) then
      local v2080=v28(v1801);
      if v2080 then
        local v2289=tonumber(v1801:GetAttribute("Value") or v1801:GetAttribute("SellValue") ) or 0 ;
        table.insert(v1049,{item=v1801,pos=v2080,val=v2289,dist=(v2080-v1040.Position).Magnitude});
      end
    end
  end
end
table.sort(v1049,function(v1430,v1431) if (v1430.val~=v1431.val) then
  return v1430.val>v1431.val ;
end
return v1430.dist<v1431.dist ;
end
);
if ( #v1049==0) then
  state.goldHoldPos=nil;
  state.shredPauseGlide=false;
  state.routeGlidePaused=false;
  state.lastStatus=string.format("Flying & scanning loot (Bag %d/%d | Coins %d)",v1045 or 0 ,v1047,v1041);
  return;
end
state.shredPauseGlide=true;
local v1051=0 + 0 ;
for v1432,v1433 in ipairs(v1049) do
  if ( not IsSessionActive() or (state.activeMode~="LootSell")) then
    break;
  end
  local v1434,v1435=v102();
  if (v1434 and (v1434>=(v1435 or v1047))) then
    break;
  end
  if (v1433.item and (v1433.item.Parent==v1048)) then
    local v1802=0 -0 ;
    local v1803;
    while true do
      if (v1802==1) then
        task.wait(0.16);
        v1803=false;
        v1802=2;
      end
      if (v1802==2) then
        for v2290=1,2 do
          if (v1433.item.Parent~=v1048) then
            v1803=true;
            break;
          end
          if (KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup) then
            local v2389=0 -0 ;
            local v2390;
            local v2391;
            while true do
              if (v2389==0) then
                v2390,v2391=v101(function() return KnitServices.CarryInventoryService:Pickup(v1433.item):await();
              end
              ,2 + 0 );
              v1803=v2390 and (v2391~=false) ;
              break;
            end
          end
        end
        if not v1803 then
          pcall(function() local v2432=0 + 0 ;
          while true do
            if (v2432==0) then
              VirtualInputManager:SendKeyEvent(true,Enum.KeyCode.F,false,game);
              task.wait(0.04);
              v2432=1;
            end
            if (v2432==1) then
              VirtualInputManager:SendKeyEvent(false,Enum.KeyCode.F,false,game);
              break;
            end
          end
        end
        );
      end
      task.wait(0.1);
    end
    if (v1803 or (v1433.item.Parent~=v1048)) then
      v1051=v1051 + v1433.val ;
    end
    break;
  end
  if (v1802==0) then
    state.goldHoldPos=v1433.pos + Vector3.new(0,1.5 + 1 ,181 -181 ) ;
    state.lastStatus=string.format("Looting %s ($%d) | Bag %d/%d",tostring(v1433.item.Name),v1433.val,v1434 or 0 ,v1435 or v1047 );
    v1802=2 -1 ;
  end
end
end
end
state.goldHoldPos=nil;
state.shredPauseGlide=false;
local v1053,v1054=v102();
if (((v1053 or 0)>0) and ((v1053>=(v1054 or v1047)) or ((v1041 + v1051)>=v1042))) then
  local v1570=0 -0 ;
  while true do
    if (v1570==0) then
      state.lastStatus=string.format("Flying to sell %d items...",v1053);
      v116(v1054 or v1047 ,v1053);
      break;
    end
  end
end
end
;
v638.checkMidFightAmmo=function() local v1055=0;
local v1056;
local v1057;
local v1058;
local v1059;
while true do
  if (v1055==0) then
    v1056=v638.findShotgun();
    if not v1056 then
      return false;
    end
    v1055=1084 -1083 ;
  end
  if (v1055==3) then
    if (state.gunAmmoReturnPos and (v1057>0)) then
      local v2082=230 -230 ;
      local v2083;
      while true do
        if (v2082==4) then
          return true;
        end
        if (v2082==1) then
          state.routeGlidePaused=true;
          state.lastStatus="Returning to unfinished Boss room...";
          v2082=2;
        end
        if (v2082==3) then
          v80(v2083);
          task.wait(0.35);
          v2082=4 + 0 ;
        end
        if (0==v2082) then
          v2083=state.gunAmmoReturnPos;
          state.gunAmmoReturnPos=nil;
          v2082=1037 -1036 ;
        end
        if (v2082==2) then
          LogEvent("GUN_PREP",string.format("Returning to saved room: (%.0f, %.0f, %.0f)",v2083.X,v2083.Y,v2083.Z));
          v29(CFrame.new(v2083 + Vector3.new(0,4,0 + 0 ) ));
          v2082=3;
        end
      end
    end
    return false;
  end
  if (v1055==2) then
    v1059=math.clamp(tonumber(state.gunPrepAmmoBoxes) or 4 ,4 -3 ,3 + 9 );
    if ((v1057<=0) and (v1058>=60)) then
      local v2084=589 -589 ;
      local v2085;
      while true do
        if (v2084==1) then
          state.lastShotgunBuyTry=tick();
          v2085=v638.tryBuy(v638.isAmmoItem,v1059,"Shotgun Ammo",60);
          v2084=2;
        end
        if (0==v2084) then
          if ((tick() -(state.lastShotgunBuyTry or 0))<5) then
            return false;
          end
          if not state.gunAmmoReturnPos then
            local v2433=v25();
            if (v2433 and (state.inDungeonSession or state.enteredBossRoom or state.waveStarted or ( #v70(state.gunRange)>0))) then
              local v2494=0 -0 ;
              while true do
                if (v2494==0) then
                  state.gunAmmoReturnPos=v2433.Position;
                  LogEvent("GUN_PREP",string.format("Saved room return pos: (%.0f, %.0f, %.0f)",v2433.Position.X,v2433.Position.Y,v2433.Position.Z));
                  break;
                end
              end
            end
          end
          v2084=1;
        end
        if (v2084==2) then
          if not v2085 then
            state.lastShotgunBuyTry=tick() + 4 + 4 ;
          end
          return v2085;
        end
      end
    end
    v1055=3;
  end
  if (v1055==1) then
    v1057=v638.getAmmoTotal(v1056);
    v1058=v638.getCoins();
    v1055=2;
  end
end
end
;
end
local function v117() local v650=0 + 0 ;
local v651;
local v652;
local v653;
local v654;
local v655;
local v656;
local v657;
while true do
  if (1==v650) then
    v653={};
    if v652 then
      for v2086,v2087 in ipairs(v652:GetChildren()) do
        if v115(v2087) then
          local v2291=0 -0 ;
          local v2292;
          while true do
            if (v2291==0) then
              v2292=v28(v2087);
              if v2292 then
                table.insert(v653,{item=v2087,pos=v2292,dist=(v2292-v651.Position).Magnitude});
              end
              break;
            end
          end
        end
      end
    end
    table.sort(v653,function(v1804,v1805) return v1804.dist<v1805.dist ;
  end
  );
  v654,v655=v102();
  v650=5 -3 ;
end
if (v650==3) then
  state.shredPauseGlide=true;
  for v1806,v1807 in ipairs(v653) do
    if ( not IsSessionActive() or (state.activeMode~="PirateGold")) then
      break;
    end
    local v1808,v1809=v102();
    local v1810=v1809 or v656 ;
    if ((v1808 and (v1808>=v1810)) or ((state.pirateGoldPickedCount or 0)>=v1810)) then
      break;
    end
    if (v1807.item and (v1807.item.Parent==v652)) then
      local v2088=0;
      local v2089;
      while true do
        if (v2088==2) then
          v2089=false;
          for v2392=315 -314 ,1 + 1 do
            if (v1807.item.Parent~=v652) then
              v2089=true;
              break;
            end
            if (KnitServices.CarryInventoryService and KnitServices.CarryInventoryService.Pickup) then
              local v2471=0 + 0 ;
              local v2472;
              local v2473;
              while true do
                if (v2471==0) then
                  v2472,v2473=v101(function() return KnitServices.CarryInventoryService:Pickup(v1807.item):await();
                end
                ,5.5 -3 );
                v2089=v2472 and (v2473~=false) ;
                break;
              end
            end
          end
          if not v2089 then
            pcall(function() VirtualInputManager:SendKeyEvent(true,Enum.KeyCode.F,false,game);
            task.wait(0.04);
            VirtualInputManager:SendKeyEvent(false,Enum.KeyCode.F,false,game);
          end
          );
        end
        task.wait(0.1);
        if (v1807.item.Parent~=v652) then
          v2089=true;
          break;
        end
        if (v2392==1) then
          task.wait(0.07999999999998408);
        end
      end
      v2088=3;
    end
    if (v2088==3) then
      if (v1807.item and (v1807.item.Parent==v652)) then
        if state.ignoredGold then
          state.ignoredGold[v1807.item]=true;
        end
      else
        local v2435=512 -512 ;
        while true do
          if (v2435==0) then
            state.pirateGoldPickedCount=(state.pirateGoldPickedCount or 0) + 1 ;
            state.lastStatus=string.format("Picked Gold: %s (%s/%s)",tostring(v1807.item.Name),tostring((v1808 or 0) + 1 ),tostring(v1810));
            v2435=4 -3 ;
          end
          if (v2435==1) then
            if ((tick() -state.lastAttackLog)>=3) then
              state.lastAttackLog=tick();
              LogEvent("PIRATE_PICK",string.format("CarryPickup -> %s",tostring(v1807.item.Name)));
            end
            break;
          end
        end
      end
      break;
    end
    if (v2088==1) then
      if v651 then
        local v2436=0;
        while true do
          if (v2436==2) then
            v651.CFrame=CFrame.new(state.goldHoldPos);
            break;
          end
          if (v2436==0) then
            v42(true);
            v79(true);
            v2436=1;
          end
          if (v2436==1) then
            v651.Anchored=false;
            v651.AssemblyLinearVelocity=Vector3.zero;
            v2436=1038 -1036 ;
          end
        end
      end
      task.wait(0.15);
      v2088=3 -1 ;
    end
    if (v2088==0) then
      state.goldHoldPos=v1807.pos + Vector3.new(0,1675 -1673 ,0 -0 ) ;
      v651=v25();
      v2088=1;
    end
  end
end
end
state.goldHoldPos=nil;
state.shredPauseGlide=false;
break;
end
if (2==v650) then
  v656=v655 or 15 ;
  v657=(v654 and (v654>=v656)) or ((state.pirateGoldPickedCount or 0)>=v656) ;
  if v657 then
    v116(v656,v654);
    return;
  end
  if ( #v653==0) then
    state.goldHoldPos=nil;
    state.shredPauseGlide=false;
    local v1959=tonumber(state.goldSearchLaps) or 0 ;
    if ((v1959>0) and ((state.goldLapCount or 0)>=v1959)) then
      local v2204=0 + 0 ;
      local v2205;
      while true do
        if (0==v2204) then
          v2205=v654 or 0 ;
          if ((v2205>0) or ((state.pirateGoldPickedCount or 0)>0)) then
            local v2474=0;
            while true do
              if (v2474==0) then
                state.lastStatus="No Gold left -> Selling remaining bag...";
                v116(v656,v654);
                v2474=1 -0 ;
              end
              if (v2474==1) then
                task.wait(0.3);
                break;
              end
            end
          end
          v2204=1471 -1470 ;
        end
        if (v2204==1) then
          if state.goldAutoReturnLobby then
            local v2475=58 -58 ;
            while true do
              if (v2475==0) then
                v89("Gold Laps Done -> Returning Lobby...");
                pcall(function() if (KnitServices.TeleportManagerService and KnitServices.TeleportManagerService.TeleportToLobby) then
                  KnitServices.TeleportManagerService:TeleportToLobby(true):await();
                end
              end
              );
              break;
            end
          end
        else
          v89(string.format("Gold Laps Complete (%d/%d)",state.goldLapCount or 0 ,v1959));
        end
        break;
      end
    end
  end
  return;
end
v650=3;
end
if (v650==0) then
  v651=v25();
  if not v651 then
    return;
  end
  v85("PirateGold",656 + 844 );
  v652=Workspace:FindFirstChild("Items");
  v650=1;
end
end
end
local v118={"Coal","Copper","Gold","Diamond","Ruby","Emerald","HeartGem"};
local v119={};
local v120=1589 -1589 ;
local function v121(v658) local v659=0;
local v660;
local v661;
local v662;
local v663;
local v664;
local v665;
while true do
  if (v659==2) then
    v663=string.lower(v660):gsub("^orenode_",""):gsub("^wormnode_",""):gsub("^ore_",""):gsub("%d+$",""):gsub("[^%a]","");
    v664=nil;
    v659=3;
  end
  if (v659==3) then
    v665=false;
    if v663:find("coal",755 -754 ,true) then
      v664="Coal";
    elseif (v663:find("iron",1 -0 ,true) or v663:find("copper",1,true)) then
      v664="Copper";
    elseif v663:find("gold",1,true) then
      v664="Gold";
    elseif v663:find("diamond",628 -627 ,true) then
      v664="Diamond";
      v665=true;
    elseif v663:find("ruby",1 + 0 ,true) then
      v664="Ruby";
      v665=true;
    elseif v663:find("emerald",1,true) then
      v664="Emerald";
      v665=true;
    elseif (v663:find("heartgem",1 -0 ,true) or v663:find("heart",1,true)) then
      local v2535=0 + 0 ;
      while true do
        if (v2535==0) then
          v664="HeartGem";
          v665=true;
          break;
        end
      end
    end
    v659=4 + 0 ;
  end
  if (v659==4) then
    return v664,v665,v662;
  end
  if (v659==0) then
    if ( not v658 or not v658.Parent) then
      return nil,false,false;
    end
    v660=tostring(v658:GetAttribute("SessionOreType") or v658:GetAttribute("SessionOreModel") or v658:GetAttribute("Ore_Model") or v658.Name or "" );
    v659=1 + 0 ;
  end
  if (v659==1) then
    v661=tostring(v658:GetAttribute("SessionOreModel") or v658:GetAttribute("Ore_Model") or v658.Name or "" );
    v662=(string.lower(v661):find("wormnode",1 -0 ,true)~=nil) or (string.lower(v658.Name or "" ):find("worm",1 -0 ,true)~=nil) ;
    v659=2;
  end
end
end
local function v122(v666) if ( not v666 or not v666.Parent) then
  return nil;
end
local v667=v666:FindFirstChild("Health");
if (v667 and (v667:IsA("NumberValue") or v667:IsA("IntValue"))) then
  return v667.Value;
end
local v668=v666:GetAttribute("Health");
if (typeof(v668)=="number") then
  return v668;
end
return nil;
end
local function v123(v669) local v670=1785 -1785 ;
local v671;
local v672;
while true do
  if (v670==3) then
    return v28(v669)~=nil ;
  end
  if (v670==1) then
    v671=state.skippedOres and state.skippedOres[v669] ;
    if ((typeof(v671)=="number") and (tick()<v671)) then
      return false;
    end
    v670=2;
  end
  if (v670==2) then
    v672=v122(v669);
    if ((v672~=nil) and (v672<=0)) then
      return false;
    end
    v670=3;
  end
  if (v670==0) then
    if ( not v669 or not v669.Parent) then
      return false;
    end
    if (v669:GetAttribute("OreLoaded")==false) then
      return false;
    end
    v670=1;
  end
end
end
local function v124(v673) local v674=os.clock();
if (((v674-v120)<0.4) and ( #v119>0)) then
  for v1573=4 -3 , #v119 do
    local v1574=0 + 0 ;
    local v1575;
    while true do
      if (v1574==0) then
        v1575=v119[v1573];
        if (v1575 and v1575.Parent) then
          v673(v1575);
        end
        break;
      end
    end
  end
  return;
end
table.clear(v119);
v120=v674;
local v675={};
local function v676(v1060) local v1061=0;
local v1062;
local v1063;
local v1064;
local v1065;
local v1066;
while true do
  if (v1061==0) then
    if ( not v1060 or not v1060.Parent or v675[v1060]) then
      return;
    end
    v1062=v1060:GetAttribute("SessionOreType");
    v1061=133 -132 ;
  end
  if (v1061==2) then
    v1065=string.lower(v1060.Name or "" );
    v1066=(v1065:find("orenode_",446 -445 ,true)~=nil) or (v1065:find("wormnode_",1 + 0 ,true)~=nil) ;
    v1061=2 + 1 ;
  end
  if (v1061==4) then
    table.insert(v119,v1060);
    v673(v1060);
    break;
  end
  if (v1061==3) then
    if ( not v1064 and not ((type(v1062)=="string") and (v1062~="")) and not ((type(v1063)=="string") and (v1063~="")) and not v1066) then
      return;
    end
    v675[v1060]=true;
    v1061=4 + 0 ;
  end
  if (v1061==1) then
    v1063=v1060:GetAttribute("SessionOreModel") or v1060:GetAttribute("Ore_Model") ;
    v1064=CollectionService:HasTag(v1060,"Ore");
    v1061=3 -1 ;
  end
end
end
pcall(function() for v1436,v1437 in ipairs(CollectionService:GetTagged("Ore")) do
  v676(v1437);
end
end
);
local v677=Workspace:FindFirstChild("Chunks");
if v677 then
  pcall(function() for v1812,v1813 in ipairs(v677:GetDescendants()) do
    if (v1813:IsA("Model") or v1813:IsA("BasePart")) then
      local v2091=string.lower(v1813.Name or "" );
      if (v2091:find("orenode_",1,true) or v2091:find("wormnode_",1 + 0 ,true) or v2091:find("ore_node",2 -1 ,true) or (v1813:GetAttribute("SessionOreType")~=nil)) then
        v676(v1813);
      end
    end
  end
end
);
end
pcall(function() for v1438,v1439 in ipairs(Workspace:GetChildren()) do
  if (v1439:IsA("Model") and ((v1439.Name=="Mineshaft") or (v1439.Name=="VoidMineshaft") or CollectionService:HasTag(v1439,"Mineshaft"))) then
    local v1814=v1439:FindFirstChild("Nodes") or v1439 ;
    for v1960,v1961 in ipairs(v1814:GetDescendants()) do
      if (v1961:IsA("Model") or v1961:IsA("BasePart")) then
        local v2206=0;
        local v2207;
        while true do
          if (0==v2206) then
            v2207=string.lower(v1961.Name or "" );
            if (v2207:find("orenode_",1,true) or v2207:find("wormnode_",354 -353 ,true) or v2207:find("ore_node",1 + 0 ,true) or (v1961:GetAttribute("SessionOreType")~=nil)) then
              v676(v1961);
            end
            break;
          end
        end
      end
    end
  end
end
end
);
end
local function v125(v678) local v679=v25();
if not v679 then
  return nil,nil,nil;
end
local v680=v679.Position;
local v681=true;
local v682=true;
if (state.prospectorAutoQuestFilter and v678) then
  local v1440=v678.gems.active and (v678.gems.cur>=v678.gems.req) ;
  local v1441=v678.ores.active and (v678.ores.cur>=v678.ores.req) ;
  if (v1440 and not v1441) then
    v681=false;
  end
  if (v1441 and not v1440) then
    v682=false;
  end
end
local v683=state.prospectorOreTypes or {} ;
local v684,v685,v686,v687=nil,nil,nil,math.huge;
v124(function(v1067) local v1068=0;
local v1069;
local v1070;
local v1071;
local v1072;
local v1073;
local v1074;
while true do
  if (v1068==0) then
    if not v123(v1067) then
      return;
    end
    v1069,v1070,v1071=v121(v1067);
    if not v1069 then
      return;
    end
    v1068=2 -1 ;
  end
  if (v1068==1) then
    if (state.prospectorSkipDeathWorm and v1071) then
      return;
    end
    if not v683[v1069] then
      return;
    end
    if (v1070 and not v681) then
      return;
    end
    v1068=2;
  end
  if (v1068==4) then
    if (v1074<v687) then
      local v2092=1974 -1974 ;
      while true do
        if (0==v2092) then
          v687=v1074;
          v684=v1067;
          v2092=308 -307 ;
        end
        if (v2092==1) then
          v685=v1072;
          v686=v1069;
          break;
        end
      end
    end
    break;
  end
  if (v1068==2) then
    if ( not v1070 and not v682) then
      return;
    end
    v1072=v28(v1067);
    if ( not v1072 or (v1072.Y< -6000) or (v1072.Y>5000)) then
      return;
    end
    v1068=7 -4 ;
  end
  if (v1068==3) then
    v1073=(v1072-v680).Magnitude;
    v1074=v1073;
    if (v1070 and v681) then
      v1074=v1074-120 ;
    end
    v1068=11 -7 ;
  end
end
end
);
return v684,v685,v686;
end
local function v126(v688) if ( not v688 or not v688:IsA("Model") or not v688.Parent) then
  return false;
end
if ((v688.Name=="Mineshaft") or (v688.Name=="VoidMineshaft")) then
  return true;
end
if (CollectionService:HasTag(v688,"Mineshaft") and v688:FindFirstChild("Gate_Mineshaft",true)) then
  return true;
end
return false;
end
local function v127(v689) local v690=949 -949 ;
local v691;
local v692;
while true do
  if (v690==1) then
    v692=nil;
    if v691 then
      v692=v691:FindFirstChild("EntranceHitbox") or v691:FindFirstChild("EntranceHitbox",true) ;
    end
    v690=1070 -1068 ;
  end
  if (v690==0) then
    if not v689 then
      return nil,nil;
    end
    v691=v689:FindFirstChild("Gate_Mineshaft") or v689:FindFirstChild("Gate_Cave") or v689:FindFirstChild("Gate_Mineshaft",true) or v689:FindFirstChild("Gate_Cave",true) or v689:FindFirstChild("Gate",true) ;
    v690=1791 -1790 ;
  end
  if (2==v690) then
    if not v692 then
      v692=v689:FindFirstChild("EntranceHitbox",true);
    end
    return v692,v691;
  end
end
end
local function v128(v693) local v694=v25();
if not v694 then
  return nil,nil;
end
local v695=v694.Position;
local v696=v693 or 3000 ;
local v697=tick();
local v698,v699,v700=nil,nil,math.huge;
local v701={};
local function v702(v1075) if ( not v1075 or v701[v1075] or not v126(v1075)) then
  return;
end
v701[v1075]=true;
local v1077=state.visitedMinesUntil and state.visitedMinesUntil[v1075] ;
if ((typeof(v1077)=="number") and (v697<v1077)) then
  return;
end
local v1078,v1079=v127(v1075);
local v1080=(v1078 and v28(v1078)) or (v1079 and v28(v1079)) or v28(v1075) ;
if (v1080 and (v1080.Y> -6000) and (v1080.Y<5000)) then
  local v1576=0;
  local v1577;
  while true do
    if (v1576==0) then
      v1577=Vector3.new(v1080.X-v695.X ,0 + 0 ,v1080.Z-v695.Z ).Magnitude;
      if ((v1577<=v696) and (v1577<v700)) then
        v700=v1577;
        v698=v1075;
        v699=v1080;
      end
      break;
    end
  end
end
end
pcall(function() for v1442,v1443 in ipairs(CollectionService:GetTagged("Mineshaft")) do
  v702(v1443);
end
end
);
pcall(function() local v1081=1810 -1810 ;
local v1082;
while true do
  if (v1081==1) then
    if v1082 then
      for v2208,v2209 in ipairs(v1082:GetDescendants()) do
        if (v2209:IsA("Model") and ((v2209.Name=="Mineshaft") or (v2209.Name=="VoidMineshaft"))) then
          v702(v2209);
        end
      end
    end
    break;
  end
  if (v1081==0) then
    for v1962,v1963 in ipairs(Workspace:GetChildren()) do
      if v1963:IsA("Model") then
        v702(v1963);
      end
    end
    v1082=Workspace:FindFirstChild("Chunks");
    v1081=1;
  end
end
end
);
return v698,v699;
end
local function v129(v703,v704,v705) local v706=v38(v32);
if not v706 then
  local v1444=0 + 0 ;
  while true do
    if (v1444==1) then
      return false;
    end
    if (v1444==0) then
      state.goldHoldPos=nil;
      state.lastStatus="No Pickaxe found!";
      v1444=1 -0 ;
    end
  end
end
if not v39(v706) then
  return false;
end
pcall(function() if (v706:GetAttribute("Range")~=nil) then
  v706:SetAttribute("Range",30000);
end
end
);
state.routeGlidePaused=true;
local v708=tonumber(state.prospectorUnderDepth) or 9 ;
local v709=Vector3.new(v704.X,v704.Y-v708 ,v704.Z);
state.goldHoldPos=v709;
state.lastStatus="Mining " .. tostring(v705) .. "..." ;
local v712=v25();
if v712 then
  local v1445=46 -46 ;
  while true do
    if (v1445==1) then
      v712.Anchored=false;
      v712.AssemblyLinearVelocity=Vector3.zero;
      v1445=1992 -1990 ;
    end
    if (v1445==2) then
      v712.AssemblyAngularVelocity=Vector3.zero;
      v712.CFrame=CFrame.new(v709,v704);
      break;
    end
    if (v1445==0) then
      v42(true);
      v79(true);
      v1445=1;
    end
  end
end
task.wait(0.08);
local v713=nil;
local v714=os.clock();
local v715=os.clock() + 8 + 37 ;
local v716=false;
while IsSessionActive() and (state.activeMode=="Prospector") and (os.clock()<v715) do
  if not v123(v703) then
    break;
  end
  local v1083=v38(v32);
  if v1083 then
    v39(v1083);
    pcall(function() v1083:Activate();
  end
  );
  pcall(v71);
  if (KnitServices.ToolService and KnitServices.ToolService.Update) then
    pcall(function() KnitServices.ToolService.Update:Fire({"Swing",{v703}});
  end
  );
end
end
local v1084=v122(v703);
if (v1084~=nil) then
  if (v1084<=0) then
    break;
  end
  if ((v713==nil) or (v1084<v713)) then
    v713=v1084;
    v714=os.clock();
  elseif ((os.clock() -v714)>=6) then
    state.skippedOres[v703]=tick() + 16 + 14 ;
    LogEvent("PROSPECTOR","Skipped stuck ore: " .. tostring(v705) );
    v716=true;
    break;
  end
elseif ((os.clock() -v714)>=6) then
  state.skippedOres[v703]=tick() + 14 + 16 ;
  LogEvent("PROSPECTOR","Skipped stuck ore (no HP): " .. tostring(v705) );
  v716=true;
  break;
end
task.wait(0.06999999999993634);
end
if ( not v716 and (os.clock()>=v715) and v123(v703)) then
  state.skippedOres[v703]=tick() + 30 ;
  LogEvent("PROSPECTOR","Skipped timeout ore: " .. tostring(v705) );
end
return true;
end
local function v130(v717,v718) local v719=state.routeGlidePos;
state.routeGlidePaused=true;
state.goldHoldPos=Vector3.new(v718.X,state.flyHeight or 70 ,v718.Z);
state.lastStatus="Entering Mineshaft: " .. tostring(v717.Name) ;
LogEvent("PROSPECTOR","Entering Mineshaft: " .. tostring(v717.Name) );
local v723=v25();
if v723 then
  v42(true);
  v79(true);
  v723.Anchored=false;
  v723.AssemblyLinearVelocity=Vector3.zero;
  v723.AssemblyAngularVelocity=Vector3.zero;
  v723.CFrame=CFrame.new(state.goldHoldPos);
end
v80(v718);
local v724,v725=v127(v717);
local v726=nil;
local v727=(v724 and v724:IsA("BasePart") and v724) or (v725 and v725:IsA("BasePart") and v725) ;
if v727 then
  local v1452=258 -258 ;
  local v1453;
  local v1454;
  while true do
    if (v1452==0) then
      v1453=v727.CFrame.LookVector;
      v1454=Vector3.new(v1453.X,257 -257 ,v1453.Z);
      v1452=3 -2 ;
    end
    if (v1452==1) then
      if (v1454.Magnitude>0.049999999999954525) then
        v726=v1454.Unit;
      end
      break;
    end
  end
end
if not v726 then
  v726=v78();
end
local v728=state.flyHeight or 70 ;
for v1085=0 + 0 ,1675 -1667 do
  if ( not IsSessionActive() or (state.activeMode~="Prospector")) then
    break;
  end
  local v1086=v718 + (v726 * 90 * v1085) ;
  v1086=Vector3.new(v1086.X,v728,v1086.Z);
  if (typeof(LocalPlayer.RequestStreamAroundAsync)=="function") then
    task.spawn(function() pcall(function() LocalPlayer:RequestStreamAroundAsync(v1086,0.4);
  end
  );
end
);
end
task.wait(0.060000000000002274);
end
v80(v718);
task.wait(0.2);
v120=280 -280 ;
local v729=0;
while IsSessionActive() and (state.activeMode=="Prospector") and (v729<60) do
  local v1087=v58();
  local v1088,v1089,v1090=v125(v1087);
  if ( not v1088 or not v1089) then
    break;
  end
  if ((v1089-v718).Magnitude>1500) then
    break;
  end
  if not v129(v1088,v1089,v1090) then
    break;
  end
  v729=v729 + 1 + 0 ;
  v120=0;
  task.wait(0.03);
end
if state.visitedMinesUntil then
  state.visitedMinesUntil[v717]=tick() + 46 + 44 ;
end
state.goldHoldPos=nil;
if v719 then
  state.routeGlidePos=v719;
end
state.routeGlidePaused=false;
LogEvent("PROSPECTOR",string.format("Left Mineshaft %s (mined %d ores)",tostring(v717.Name),v729));
end
local function v131() local v730=0 + 0 ;
local v731;
local v732;
local v733;
local v734;
local v735;
while true do
  if (v730==2) then
    v732=v58();
    v733,v734,v735=v125(v732);
    v730=2 + 1 ;
  end
  if (0==v730) then
    v731=v25();
    if not v731 then
      return;
    end
    v730=1 + 0 ;
  end
  if (v730==1) then
    v85("Prospector",1790 -590 );
    if state.prospectorJoinMines then
      local v1974=0;
      local v1975;
      local v1976;
      while true do
        if (v1974==0) then
          v1975,v1976=v128(3000);
          if (v1975 and v1976) then
            local v2393=1986 -1986 ;
            while true do
              if (v2393==0) then
                v130(v1975,v1976);
                return;
              end
            end
          end
          break;
        end
      end
    end
    v730=2;
  end
  if (3==v730) then
    if ( not v733 or not v734) then
      local v1977=0 + 0 ;
      local v1978;
      while true do
        if (v1977==2) then
          if (state.prospectorFlyHunt and (v1978>0) and ((state.prospectorLapCount or 0)>=v1978)) then
            if state.prospectorAutoReturnLobby then
              v89("Prospector: Laps done -> Lobby");
              LogEvent("PROSPECTOR",string.format("Completed %d/%d laps -> TeleportToLobby",state.prospectorLapCount,v1978));
              if (KnitServices.TeleportManagerService and KnitServices.TeleportManagerService.TeleportToLobby) then
                pcall(function() KnitServices.TeleportManagerService:TeleportToLobby(true):await();
              end
              );
            end
            return;
          end
        end
        if state.prospectorFlyHunt then
          state.routeGlidePaused=false;
          state.lastStatus=string.format("Prospector: Gliding (Lap %d)...",state.prospectorLapCount or 0 );
          v85("Prospector",1096 + 104 );
        else
          local v2396=0;
          while true do
            if (0==v2396) then
              state.routeGlidePaused=true;
              state.lastStatus="Prospector: Scanning for Ores/Gems...";
              break;
            end
          end
        end
        v1977=3 + 0 ;
      end
      if (v1977==0) then
        state.goldHoldPos=nil;
        state.underTargetPos=nil;
        v1977=481 -480 ;
      end
      if (v1977==1) then
        if state.wasUnderground then
          v88();
        end
        v1978=tonumber(state.prospectorLaps) or 0 ;
        v1977=1 + 1 ;
      end
      if (v1977==3) then
        return;
      end
    end
  end
  v129(v733,v734,v735);
  v730=865 -861 ;
end
if (v730==4) then
  state.goldHoldPos=nil;
  state.routeGlidePaused=false;
  break;
end
end
end
local function v132() CancelTrackedTask("mainLoop");
CancelTrackedTask("underLock");
CancelTrackedTask("routeGlide");
state.shredPauseGlide=false;
state.seekingAmmo=false;
state.routeGlidePaused=false;
state.routeGlidePos=nil;
state.routeGlideMode=nil;
if ((state.activeMode~="Melee") and (state.activeMode~="Gun")) then
  local v1457=1563 -1563 ;
  while true do
    if (v1457==0) then
      state.inDungeonSession=false;
      state.underTargetPos=nil;
      v1457=1 + 0 ;
    end
    if (v1457==1) then
      state.underLookAt=nil;
      break;
    end
  end
end
state.connections.underLock=RunService.Heartbeat:Connect(function() if ( not IsSessionActive() or (state.activeMode=="None") or IsLobby()) then
  return;
end
local v1091=v25();
if not v1091 then
  return;
end
if ((state.underAttack or (state.activeMode=="PirateFlintlock")) and state.underTargetPos) then
  local v1580=0 + 0 ;
  while true do
    if (v1580==2) then
      v1091.AssemblyLinearVelocity=Vector3.zero;
      v1091.AssemblyAngularVelocity=Vector3.zero;
      v1580=3;
    end
    if (v1580==3) then
      if state.underLookAt then
        v1091.CFrame=CFrame.new(state.underTargetPos,state.underLookAt);
      else
        v1091.CFrame=CFrame.new(state.underTargetPos);
      end
      break;
    end
    if (v1580==0) then
      state.wasUnderground=true;
      v42(true);
      v1580=1295 -1294 ;
    end
    if (v1580==1) then
      v79(true);
      v1091.Anchored=false;
      v1580=2;
    end
  end
elseif state.wasUnderground then
  v88();
end
end
);
state.connections.mainLoop=task.spawn(function() LogEvent("SYS","Quest loop started: mode=" .. tostring(state.activeMode) );
while IsSessionActive() and (state.activeMode~="None") do
  if IsLobby() then
    local v1816=0;
    while true do
      if (v1816==0) then
        state.lastStatus="In Lobby: Join a match to farm";
        task.wait(0.7999999999999545);
        break;
      end
    end
  else
    local v1817,v1818=pcall(function() if state.autoStopOnComplete then
      if ((state.activeMode=="Melee") or (state.activeMode=="Gun")) then
        local v2349=v53();
        if ((state.activeMode=="Melee") and v2349.melee.active and (v2349.melee.cur>=v2349.melee.req)) then
          local v2437=1918 -1918 ;
          while true do
            if (v2437==0) then
              v89("Melee Quest Complete!");
              if ObsidianLibrary then
                ObsidianLibrary:Notify("Melee Quest Complete!",1 + 4 );
              end
              v2437=3 -2 ;
            end
            if (v2437==1) then
              return;
            end
          end
        elseif ((state.activeMode=="Gun") and v2349.gun.active and (v2349.gun.cur>=v2349.gun.req)) then
          v89("Gun Quest Complete!");
          if ObsidianLibrary then
            ObsidianLibrary:Notify("Gun Quest Complete!",5);
          end
          return;
        end
      elseif (state.activeMode=="Samurai") then
        local v2438=0;
        local v2439;
        local v2440;
        local v2441;
        while true do
          if (v2438==1) then
            v2441= not v2439.kills.active or (v2439.kills.cur>=v2439.kills.req) ;
            if ((v2439.crits.active or v2439.kills.active) and v2440 and v2441) then
              local v2532=0;
              while true do
                if (v2532==0) then
                  v89("Samurai Quest Complete!");
                  if ObsidianLibrary then
                    ObsidianLibrary:Notify("Samurai Quest Complete!",114 -109 );
                  end
                  v2532=1922 -1921 ;
                end
                if (v2532==1) then
                  return;
                end
              end
            end
            break;
          end
          if (v2438==0) then
            v2439=v54();
            v2440= not v2439.crits.active or (v2439.crits.cur>=v2439.crits.req) ;
            v2438=1 + 0 ;
          end
        end
      elseif (state.activeMode=="BountyHunter") then
        local v2498=1351 -1351 ;
        local v2499;
        local v2500;
        local v2501;
        while true do
          if (v2498==1) then
            v2501= not v2499.crazy.active or (v2499.crazy.cur>=v2499.crazy.req) ;
            if ((v2499.bandit.active or v2499.crazy.active) and v2500 and v2501) then
              local v2540=0 -0 ;
              while true do
                if (v2540==0) then
                  v89("Bounty Hunter Quest Complete!");
                  if ObsidianLibrary then
                    ObsidianLibrary:Notify("Bounty Hunter Quest Complete!",5);
                  end
                  v2540=1 + 0 ;
                end
                if (v2540==1) then
                  return;
                end
              end
            end
            break;
          end
          if (v2498==0) then
            v2499=v55();
            v2500= not v2499.bandit.active or (v2499.bandit.cur>=v2499.bandit.req) ;
            v2498=1 + 0 ;
          end
        end
      elseif (state.activeMode=="Blacksmith") then
        local v2519=0 + 0 ;
        local v2520;
        while true do
          if (v2519==0) then
            v2520=v56();
            if (v2520.hammer.active and (v2520.hammer.cur>=v2520.hammer.req)) then
              local v2545=923 -923 ;
              while true do
                if (v2545==0) then
                  v89("Blacksmith Hammer Quest Complete!");
                  if ObsidianLibrary then
                    ObsidianLibrary:Notify("Blacksmith Hammer Quest Complete!",17 -12 );
                  end
                  v2545=1;
                end
                if (1==v2545) then
                  return;
                end
              end
            end
            break;
          end
        end
      elseif (state.activeMode=="PirateFlintlock") then
        local v2536=v57();
        if (v2536.flintlock.active and (v2536.flintlock.cur>=v2536.flintlock.req)) then
          local v2541=0 -0 ;
          while true do
            if (v2541==1) then
              return;
            end
            if (v2541==0) then
              v89("Pirate Flintlock Quest Complete!");
              if ObsidianLibrary then
                ObsidianLibrary:Notify("Pirate Flintlock Quest Complete!",5);
              end
              v2541=2 -1 ;
            end
          end
        end
      elseif (state.activeMode=="PirateCutlass") then
        local v2542=0 + 0 ;
        local v2543;
        while true do
          if (v2542==0) then
            v2543=v57();
            if (v2543.cutlass.active and (v2543.cutlass.cur>=v2543.cutlass.req)) then
              local v2558=0 + 0 ;
              while true do
                if (v2558==1) then
                  return;
                end
                if (v2558==0) then
                  v89("Pirate Cutlass Quest Complete!");
                  if ObsidianLibrary then
                    ObsidianLibrary:Notify("Pirate Cutlass Quest Complete!",1136 -1131 );
                  end
                  v2558=1 + 0 ;
                end
              end
            end
            break;
          end
        end
      elseif (state.activeMode=="PirateGold") then
        local v2548=214 -214 ;
        local v2549;
        while true do
          if (v2548==0) then
            v2549=v57();
            if (v2549.gold.active and (v2549.gold.cur>=v2549.gold.req)) then
              v89("Pirate Sell Gold Quest Complete!");
              if ObsidianLibrary then
                ObsidianLibrary:Notify("Pirate Sell Gold Quest Complete!",4 + 1 );
              end
              return;
            end
            break;
          end
        end
      elseif (state.activeMode=="Prospector") then
        local v2553=v58();
        local v2554= not v2553.gems.active or (v2553.gems.cur>=v2553.gems.req) ;
        local v2555= not v2553.ores.active or (v2553.ores.cur>=v2553.ores.req) ;
        if ((v2553.gems.active or v2553.ores.active) and v2554 and v2555) then
          local v2559=0 -0 ;
          while true do
            if (v2559==0) then
              v89("Prospector Quest Complete!");
              if ObsidianLibrary then
                ObsidianLibrary:Notify("Prospector Quest Complete!",70 -65 );
              end
              v2559=145 -144 ;
            end
            if (v2559==1) then
              return;
            end
          end
        end
      end
    end
    if (state.activeMode=="None") then
      return;
    end
    if (state.activeMode=="Samurai") then
      v90();
    elseif (state.activeMode=="BountyHunter") then
      v92();
    elseif (state.activeMode=="Blacksmith") then
      v94();
    elseif (state.activeMode=="ShredScrap") then
      v105();
    elseif (state.activeMode=="PirateFlintlock") then
      v113();
    elseif (state.activeMode=="PirateCutlass") then
      v108();
    elseif (state.activeMode=="PirateGold") then
      v117();
    elseif (state.activeMode=="LootSell") then
      state.GunPrep.runLootSellStep();
    elseif (state.activeMode=="Prospector") then
      v131();
    else
      local v2556=0;
      local v2557;
      while true do
        if (v2556==0) then
          v2557=v87();
          if ( not v68() or v2557) then
            if (state.activeMode=="Melee") then
              v75();
            elseif (state.activeMode=="Gun") then
              v77();
            end
          end
          break;
        end
      end
    end
  end
  );
  if not v1817 then
    LogEvent("ERR","Loop error: " .. tostring(v1818) );
    state.lastStatus="ERR: " .. tostring(v1818) ;
  end
  local v1819=((state.activeMode=="Gun") and state.gunInterval) or ((state.activeMode=="PirateFlintlock") and (state.pirateShootInterval or 0.12000000000000455)) or ((state.activeMode=="PirateCutlass") and (state.pirateCutlassInterval or 0.1)) or state.attackInterval ;
  task.wait(v1819);
end
end
v79(false);
end
);
end
local function v133() local v743=0;
local v744;
local v745;
local v746;
local v747;
while true do
  if (v743==1) then
    v745=v744("Library.lua");
    v746=v744("addons/ThemeManager.lua");
    v743=4 -2 ;
  end
  if (v743==2) then
    v747=v744("addons/SaveManager.lua");
    v746:SetLibrary(v745);
    v743=3;
  end
  if (v743==3) then
    v747:SetLibrary(v745);
    return v745,v746,v747;
  end
  if (v743==0) then
    v744=nil;
    function v744(v1820) local v1821=0;
    local v1822;
    local v1823;
    local v1824;
    while true do
      if (1==v1821) then
        if not v1823 then
          error(v1824);
        end
        return v1823();
      end
      if (v1821==0) then
        v1822=game:HttpGet(ObsidianBaseUrl .. v1820 ,true);
        v1823,v1824=loadstring(v1822,v1820);
        v1821=749 -748 ;
      end
    end
  end
  v743=1;
end
end
end
local function v134(v748) local v749=0;
local v750;
local v751;
while true do
  if (v749==0) then
    if (typeof(v748)~="Instance") then
      return false;
    end
    v750=tonumber(v748:GetAttribute("PlayerCount")) or 0 ;
    v749=1;
  end
  if (v749==1) then
    v751=tonumber(v748:GetAttribute("State")) or 0 ;
    return (v750<1) and (v751<=1) ;
  end
end
end
local function v135() for v1092,v1093 in ipairs(CollectionService:GetTagged("PartyZone")) do
  if v134(v1093) then
    return v1093;
  end
end
return nil;
end
local function v136(v752) local v753=0 -0 ;
while true do
  if (v753==0) then
    if (v752 and (typeof(v752)=="table") and (typeof(v752.await)=="function")) then
      local v1982=310 -310 ;
      local v1983;
      local v1984;
      while true do
        if (v1982==0) then
          v1983,v1984=pcall(function() return v752:await();
        end
        );
        return v1983 and v1984 ;
      end
    end
  end
  return v752;
end
end
end
local function v137() if state.lobbyPartyBusy then
  return false;
end
if not IsLobby() then
  state.lastStatus="Lobby Party only runs in Lobby";
  return false;
end
state.lobbyPartyBusy=true;
local v755,v756=pcall(function() local v1094=GetKnit();
if not v1094 then
  return false;
end
local v1095=KnitServices.TeleportManagerService;
if not v1095 then
  pcall(function() v1095=v1094.GetService("TeleportManagerService");
end
);
KnitServices.TeleportManagerService=v1095;
end
if not v1095 then
  local v1582=1347 -1347 ;
  while true do
    if (v1582==0) then
      state.lastStatus="TeleportManagerService not ready";
      return false;
    end
  end
end
local v1096=v135();
if not v1096 then
  local v1583=538 -538 ;
  while true do
    if (v1583==0) then
      state.lastStatus="Waiting for empty PartyZone...";
      return false;
    end
  end
end
local v1097=nil;
pcall(function() v1097=v1094.GetController("PartyCreateController");
end
);
local v1098=false;
for v1459=969 -968 ,5 do
  local v1460=v25();
  if not v1460 then
    break;
  end
  if ( not v134(v1096) and ((tonumber(v1096:GetAttribute("PlayerCount")) or 0)>1)) then
    break;
  end
  local v1461=(v1096:IsA("BasePart") and v1096.CFrame) or v1096:GetPivot() ;
  local v1462=(v1096:IsA("BasePart") and ((v1096.Size.Y * 0.5) + 2)) or 4 ;
  v1460.CFrame=v1461 + Vector3.new(0,v1462,0 + 0 ) ;
  v1460.AssemblyLinearVelocity=Vector3.zero;
  v1460.AssemblyAngularVelocity=Vector3.zero;
  task.wait(0.20000000000004547);
  pcall(function() v136(v1095:TouchedZone(v1096));
end
);
task.wait(0.35000000000002274);
local v1467=tonumber(v1096:GetAttribute("PlayerCount")) or 0 ;
if ((v1097 and (v1097.Zone==v1096)) or (v1467==1)) then
  v1098=true;
  break;
end
if (v1467>1) then
  break;
end
end
if ( not v1098 or (v1097 and v1097.Zone and (v1097.Zone~=v1096))) then
  local v1584=0 + 0 ;
  while true do
    if (v1584==0) then
      if (v1097 and v1097.Zone and (v1097.Zone~=v1096)) then
        pcall(function() v1095:ExitZone(v1097.Zone);
      end
      );
    end
    state.lastStatus="Failed to claim PartyZone";
    v1584=1;
  end
  if (v1584==1) then
    return false;
  end
end
end
if ((tonumber(v1096:GetAttribute("PlayerCount")) or 0)>1) then
  pcall(function() v1095:ExitZone(v1096);
end
);
return false;
end
local v1099=((state.lobbyMode=="Ranked") and "Ranked") or "Unranked" ;
local v1100=math.clamp(math.floor(tonumber(state.lobbyPartySize) or 1 ),1,21 -13 );
if (v1097 and (v1097.Zone==v1096) and v1097.CreateUI and v1097.CreateUI.MapSelect) then
  local v1585=0 + 0 ;
  local v1586;
  while true do
    if (0==v1585) then
      pcall(function() v1097:UpdatePlayerCount(v1100);
    end
    );
    v1586=v1097.CreateUI.MapSelect:FindFirstChild(v1099);
    v1585=474 -473 ;
  end
  if (v1585==1) then
    if v1586 then
      local v2297=0;
      while true do
        if (0==v2297) then
          v1097.SelectedMapButton=v1586;
          pcall(function() v1097:UpdateMapSelection();
        end
        );
        break;
      end
    end
  end
  pcall(function() v1097:StartParty();
end
);
break;
end
end
else
  local v1587,v1588=pcall(function() return v1095:CreatedZone(v1096,v1100,"Earth",v1099=="Ranked" );
end
);
if ( not v1587 or (v136(v1588)==false)) then
  pcall(function() v1095:ExitZone(v1096);
end
);
state.lastStatus="CreatedZone failed";
return false;
end
end
state.lastStatus=string.format("Lobby Party: %s (%d/8)",v1099,v1100);
LogEvent("LOBBY","Started party: " .. v1099 .. " size=" .. tostring(v1100) );
return true;
end
);
state.lobbyPartyBusy=false;
return v755 and (v756==true) ;
end
(function() ObsidianLibrary,ThemeManager,SaveManager=v133();
local v766=ObsidianLibrary:CreateWindow({Title="Sushi Quest",Footer="v1.1" ,Center=true,AutoShow=true,Resizable=true,ShowCustomCursor=false,NotifySide="Right",DisableSearch=false});
local v767=v766:AddTab("Lobby","users");
local v768=v767:AddLeftGroupbox("Party","users");
local v769=v767:AddRightGroupbox("Lobby Status","info");
local v770=v769:AddLabel((IsLobby() and "Place: Lobby") or "Place: In-Game" );
local v771=v769:AddLabel("Status: Idle");
v769:AddToggle("AutoSkipCutscene",{Text="Auto Skip Cutscene",Default=true,Callback=function(v1102) state.autoSkipCutscene=v1102;
end
});
v768:AddDropdown("LobbyMode",{Values={"Unranked","Ranked"},Default=4 -3 ,Multi=false,Text="Mode",Callback=function(v1104) state.lobbyMode=((v1104=="Ranked") and "Ranked") or "Unranked" ;
end
});
v768:AddSlider("LobbyPartySize",{Text="Party Size",Default=1 -0 ,Min=1 + 0 ,Max=8,Rounding=0 -0 ,Callback=function(v1106) state.lobbyPartySize=math.clamp(math.floor(tonumber(v1106) or 1 ),1,8);
end
});
v768:AddButton({Text="Join / Start Party",Func=function() task.spawn(function() local v1468=0 + 0 ;
local v1469;
while true do
  if (v1468==0) then
    v1469=v137();
    ObsidianLibrary:Notify((v1469 and ("Starting " .. state.lobbyMode .. " (" .. state.lobbyPartySize .. "/8)...")) or tostring(state.lastStatus) ,4);
    break;
  end
end
end
);
end
});
v768:AddToggle("AutoLobbyParty",{Text="Auto Join Party (Lobby)",Default=false,Callback=function(v1108) local v1109=0;
while true do
  if (v1109==0) then
    state.autoLobbyParty=v1108;
    if (v1108 and IsLobby()) then
      task.spawn(function() while IsSessionActive() and state.autoLobbyParty and IsLobby() do
        if v137() then
          break;
        end
        task.wait(2);
      end
    end
    );
  end
  break;
end
end
end
});
local v772=v766:AddTab("Executioner","skull");
local v773=v772:AddLeftGroupbox("Executioner Progress","clipboard-list");
local v774=v772:AddLeftGroupbox("Melee Farm","sword");
local v775=v772:AddRightGroupbox("Gun Farm","crosshair");
state.LootPrepBox=v772:AddRightGroupbox("Loot & Buy Shotgun","shopping-cart");
local v777=v766:AddTab("Samurai","swords");
local v778=v777:AddLeftGroupbox("Samurai Progress","clipboard-list");
local v779=v777:AddRightGroupbox("Samurai Farm","sword");
local v780=v766:AddTab("Bounty Hunter","target");
local v781=v780:AddLeftGroupbox("Bounty Hunter Progress","clipboard-list");
local v782=v780:AddRightGroupbox("Bounty Hunter Farm","sword");
local v783=v766:AddTab("Blacksmith","hammer");
local v784=v783:AddLeftGroupbox("Blacksmith Progress","clipboard-list");
local v785=v783:AddRightGroupbox("Blacksmith Farm","hammer");
local v786=v766:AddTab("Pirate","crosshair");
local v787=v786:AddLeftGroupbox("Pirate Progress","clipboard-list");
local v788=v786:AddRightGroupbox("Flintlock Farm","crosshair");
local v789=v786:AddRightGroupbox("Cutlass Farm","sword");
local v790=v786:AddLeftGroupbox("Gold Sell Farm","coins");
local v791=v766:AddTab("Prospector","gem");
local v792=v791:AddLeftGroupbox("Prospector Progress","clipboard-list");
local v793=v791:AddRightGroupbox("Ores","box");
local v794=v766:AddTab("Dungeon & Combat","door-open");
local v795=v794:AddLeftGroupbox("Dungeon Automation","door-open");
local v796=v794:AddRightGroupbox("Combat & Positioning","shield");
local v797=v766:AddTab("Settings","settings");
local v798=v797:AddRightGroupbox("Debug & Tools","terminal");
local v799=v773:AddLabel("Active Class: ...");
local v800=v773:AddLabel("Boss Melee: ...");
local v801=v773:AddLabel("Boss Gun: ...");
local v802=v773:AddLabel("Status: Idle");
local v803=v778:AddLabel("Active Class: ...");
local v804=v778:AddLabel("Melee Crits: ...");
local v805=v778:AddLabel("Melee Kills: ...");
local v806=v778:AddLabel("Status: Idle");
local v807=v781:AddLabel("Active Class: ...");
local v808=v781:AddLabel("Bandit Miners: ...");
local v809=v781:AddLabel("Crazy Miners: ...");
local v810=v781:AddLabel("Status: Idle");
local v811=v784:AddLabel("Active Class: ...");
local v812=v784:AddLabel("Hammer Kills: ...");
local v813=v784:AddLabel("Anvil Upgrades: ...");
local v814=v784:AddLabel("Cogs: ...");
local v815=v784:AddLabel("Status: Idle");
local v816=v787:AddLabel("Active Class: ...");
local v817=v787:AddLabel("Flintlock Kills: ...");
local v818=v787:AddLabel("Cutlass Kills: ...");
local v819=v787:AddLabel("Sell Gold Items: ...");
local v820=v787:AddLabel("Status: Idle");
local v821=v792:AddLabel("Active Class: ...");
local v822=v792:AddLabel("Mine Gems: ...");
local v823=v792:AddLabel("Mine Ores: ...");
local v824=v792:AddLabel("Status: Idle");
local function v825() v770:SetText((IsLobby() and "Place: Lobby") or "Place: In-Game" );
v771:SetText("Status: " .. tostring(state.lastStatus) );
local v1110=v53();
v799:SetText(string.format("Active: %s | Exec Lv %d",v1110.selected,v1110.level));
v800:SetText(string.format("Boss Melee: %d / %d",v1110.melee.cur,v1110.melee.req));
v801:SetText(string.format("Boss Gun: %d / %d",v1110.gun.cur,v1110.gun.req));
v802:SetText("Status: " .. tostring(state.lastStatus) );
local v1111=v54();
v803:SetText(string.format("Active: %s | Samurai Lv %d",v1111.selected,v1111.level));
v804:SetText(string.format("Melee Crits: %d / %d",v1111.crits.cur,v1111.crits.req));
v805:SetText(string.format("Melee Kills: %d / %d",v1111.kills.cur,v1111.kills.req));
v806:SetText("Status: " .. tostring(state.lastStatus) );
local v1112=v55();
v807:SetText(string.format("Active: %s | Bounty Lv %d",v1112.selected,v1112.level));
v808:SetText(string.format("Bandit Miners: %d / %d",v1112.bandit.cur,v1112.bandit.req));
v809:SetText(string.format("Crazy Miners: %d / %d",v1112.crazy.cur,v1112.crazy.req));
v810:SetText("Status: " .. tostring(state.lastStatus) );
local v1113=v56();
v811:SetText(string.format("Active: %s | Blacksmith Lv %d",v1113.selected,v1113.level));
v812:SetText(string.format("Hammer Kills: %d / %d",v1113.hammer.cur,v1113.hammer.req));
v813:SetText(string.format("Anvil Upgrades: %d / %d",v1113.anvil.cur,v1113.anvil.req));
v814:SetText(string.format("Cogs (Anvil): %d",tonumber(state.anvilCogs) or 0 ));
v815:SetText("Status: " .. tostring(state.lastStatus) );
local v1114=v57();
v816:SetText(string.format("Active: %s | Pirate Lv %d",v1114.selected,v1114.level));
v817:SetText(string.format("Flintlock Kills: %d / %d",v1114.flintlock.cur,v1114.flintlock.req));
v818:SetText(string.format("Cutlass Kills: %d / %d",v1114.cutlass.cur,v1114.cutlass.req));
v819:SetText(string.format("Sell Gold Items: %d / %d",v1114.gold.cur,v1114.gold.req));
v820:SetText("Status: " .. tostring(state.lastStatus) );
local v1115=v58();
v821:SetText(string.format("Active: %s | Prospector Lv %d",v1115.selected,v1115.level));
v822:SetText(string.format("Mine Gems: %d / %d",v1115.gems.cur,v1115.gems.req));
v823:SetText(string.format("Mine Ores: %d / %d",v1115.ores.cur,v1115.ores.req));
v824:SetText("Status: " .. tostring(state.lastStatus) );
end
v773:AddButton({Text="Refresh Quest Data",Func=function() v51();
v825();
end
});
v773:AddToggle("AutoStopComplete",{Text="Auto Stop When Quest Complete",Default=true,Callback=function(v1116) state.autoStopOnComplete=v1116;
end
});
local v826,v827,v828,v829,v830,v831,v832,v833,v834,v835;
local function v836(v1118) if ((v1118~="Melee") and v826 and v826.Value) then
  v826:SetValue(false);
end
if ((v1118~="Gun") and v827 and v827.Value) then
  v827:SetValue(false);
end
if ((v1118~="Samurai") and v828 and v828.Value) then
  v828:SetValue(false);
end
if ((v1118~="BountyHunter") and v829 and v829.Value) then
  v829:SetValue(false);
end
if ((v1118~="Blacksmith") and v830 and v830.Value) then
  v830:SetValue(false);
end
if ((v1118~="ShredScrap") and v831 and v831.Value) then
  v831:SetValue(false);
end
if ((v1118~="PirateFlintlock") and v832 and v832.Value) then
  v832:SetValue(false);
end
if ((v1118~="PirateCutlass") and v833 and v833.Value) then
  v833:SetValue(false);
end
if ((v1118~="PirateGold") and v834 and v834.Value) then
  v834:SetValue(false);
end
if ((v1118~="Prospector") and v835 and v835.Value) then
  v835:SetValue(false);
end
if ((v1118~="LootSell") and state.lootSellToggle and state.lootSellToggle.Value) then
  state.lootSellToggle:SetValue(false);
end
end
v826=v774:AddToggle("FarmBossMelee",{Text="Start Boss Melee Quest (Sword Only)",Default=false,Callback=function(v1119) if v1119 then
  local v1589=1939 -1939 ;
  while true do
    if (v1589==1) then
      state.lastStatus="Starting Melee Quest...";
      v132();
      break;
    end
    if (v1589==0) then
      v836("Melee");
      state.activeMode="Melee";
      v1589=1;
    end
  end
elseif (state.activeMode=="Melee") then
  v89("Idle");
end
v825();
end
});
v774:AddSlider("MeleeRange",{Text="Melee Aura Range",Default=55,Min=1532 -1517 ,Max=1135 -1015 ,Rounding=0,Callback=function(v1120) state.auraRange=v1120;
end
});
v827=v775:AddToggle("FarmBossGun",{Text="Start Boss Gun Quest (Guns Only)",Default=false,Callback=function(v1122) if v1122 then
  local v1590=0;
  while true do
    if (1==v1590) then
      state.lastStatus="Starting Gun Quest...";
      v132();
      break;
    end
    if (v1590==0) then
      v836("Gun");
      state.activeMode="Gun";
      v1590=1 + 0 ;
    end
  end
elseif (state.activeMode=="Gun") then
  v89("Idle");
end
v825();
end
});
v778:AddButton({Text="Equip Samurai Class (Lobby)",Func=function() if (KnitServices.ClassService and KnitServices.ClassService.SelectClass) then
  local v1591=pcall(function() KnitServices.ClassService:SelectClass("Samurai"):await();
end
);
v51();
v825();
ObsidianLibrary:Notify((v1591 and "Selected Samurai!") or "Select Samurai failed (must be in Lobby)" ,5 -2 );
end
end
});
v778:AddButton({Text="Refresh Samurai Data",Func=function() local v1123=0 + 0 ;
while true do
  if (v1123==0) then
    v51();
    v825();
    break;
  end
end
end
});
v828=v779:AddToggle("FarmSamurai",{Text="Start Samurai Farm (Katana Only)",Default=false,Callback=function(v1124) if v1124 then
  local v1592=0;
  while true do
    if (0==v1592) then
      v836("Samurai");
      state.activeMode="Samurai";
      v1592=1;
    end
    if (v1592==1) then
      state.lastStatus="Starting Samurai Farm...";
      v132();
      break;
    end
  end
elseif (state.activeMode=="Samurai") then
  v89("Idle");
end
v825();
end
});
v781:AddButton({Text="Equip Bounty Hunter (Lobby)",Func=function() if (KnitServices.ClassService and KnitServices.ClassService.SelectClass) then
  local v1593=pcall(function() KnitServices.ClassService:SelectClass("Bounty Hunter"):await();
end
);
v51();
v825();
ObsidianLibrary:Notify((v1593 and "Selected Bounty Hunter!") or "Select failed (must be in Lobby)" ,4 -1 );
end
end
});
v781:AddButton({Text="Refresh Bounty Data",Func=function() v51();
v825();
end
});
v829=v782:AddToggle("FarmBountyHunter",{Text="Start Bounty Hunter Farm",Default=false,Callback=function(v1125) if v1125 then
  local v1594=0 -0 ;
  while true do
    if (1==v1594) then
      state.lastStatus="Starting Bounty Hunter Farm...";
      v132();
      break;
    end
    if (0==v1594) then
      v836("BountyHunter");
      state.activeMode="BountyHunter";
      v1594=1;
    end
  end
elseif (state.activeMode=="BountyHunter") then
  v89("Idle");
end
v825();
end
});
v782:AddSlider("BountyRange",{Text="Bounty Aura Range",Default=110 -45 ,Min=9 + 6 ,Max=98 + 22 ,Rounding=1801 -1801 ,Callback=function(v1126) state.bountyRange=v1126;
end
});
v782:AddToggle("BountyFlyHunt",{Text="Fly-Hunt Along Tunnel",Default=true,Callback=function(v1128) state.bountyFlyHunt=v1128;
end
});
v784:AddButton({Text="Equip Blacksmith (Lobby)",Func=function() if (KnitServices.ClassService and KnitServices.ClassService.SelectClass) then
  local v1595=pcall(function() KnitServices.ClassService:SelectClass("Blacksmith"):await();
end
);
v51();
v825();
ObsidianLibrary:Notify((v1595 and "Selected Blacksmith!") or "Select failed (must be in Lobby)" ,3);
end
end
});
v784:AddButton({Text="Refresh Blacksmith Data",Func=function() v51();
v825();
end
});
v830=v785:AddToggle("FarmBlacksmith",{Text="Start Blacksmith Hammer Farm",Default=false,Callback=function(v1130) if v1130 then
  local v1596=0 + 0 ;
  while true do
    if (v1596==0) then
      v836("Blacksmith");
      state.activeMode="Blacksmith";
      v1596=1 + 0 ;
    end
    if (v1596==1) then
      state.lastStatus="Starting Blacksmith Farm...";
      v132();
      break;
    end
  end
elseif (state.activeMode=="Blacksmith") then
  v89("Idle");
end
v825();
end
});
v785:AddSlider("BlacksmithRange",{Text="Hammer Aura Range",Default=198 -133 ,Min=7 + 8 ,Max=424 -304 ,Rounding=0 -0 ,Callback=function(v1131) state.blacksmithRange=v1131;
end
});
v785:AddToggle("BlacksmithFlyHunt",{Text="Fly-Hunt Along Tunnel",Default=true,Callback=function(v1133) state.blacksmithFlyHunt=v1133;
end
});
v785:AddToggle("BlacksmithSkipMoleMan",{Text="Skip MoleMan / Heavy Mobs",Default=true,Callback=function(v1135) state.blacksmithSkipMoleMan=v1135;
end
});
local v837=v783:AddLeftGroupbox("Anvil & Cogs (Phase 2)","wrench");
v837:AddToggle("AutoPlaceAnvil",{Text="Auto Place Anvil",Default=false,Callback=function(v1137) local v1138=0;
while true do
  if (v1138==0) then
    state.autoPlaceAnvil=v1137;
    if (v1137 and not v95()) then
      task.spawn(v97);
    end
    break;
  end
end
end
});
v837:AddToggle("AutoUpgradeAnvil",{Text="Auto Upgrade Anvil (Cheapest First)",Default=false,Callback=function(v1139) state.autoUpgradeAnvil=v1139;
if v1139 then
  v99();
else
  CancelTrackedTask("anvilLoop");
end
end
});
v837:AddToggle("AutoReturnLobbyAnvilMax",{Text="Auto Return Lobby on Anvil Max",Default=false,Callback=function(v1141) state.autoReturnLobbyOnAnvilMax=v1141;
end
});
v831=v837:AddToggle("AutoShredScrap",{Text="Auto Collect & Shred Scrap (Get Cogs)",Default=false,Callback=function(v1143) if v1143 then
  v836("ShredScrap");
  state.activeMode="ShredScrap";
  state.lastStatus="Starting Auto Shred Scrap...";
  v132();
elseif (state.activeMode=="ShredScrap") then
  v89("Idle");
end
v825();
end
});
v787:AddButton({Text="Equip Pirate (Lobby)",Func=function() if (KnitServices.ClassService and KnitServices.ClassService.EquipClass) then
  local v1599,v1600=pcall(function() return KnitServices.ClassService:EquipClass("Pirate"):await();
end
);
ObsidianLibrary:Notify("Equip Pirate -> " .. tostring(v1599 and v1600 ) ,3);
v51();
v825();
end
end
});
v787:AddButton({Text="Refresh Pirate Data",Func=function() v51();
v825();
end
});
v832=v788:AddToggle("FarmPirateFlintlock",{Text="Auto Flintlock Kills (Flintlock Only)",Default=false,Callback=function(v1144) local v1145=0;
while true do
  if (v1145==0) then
    if v1144 then
      v836("PirateFlintlock");
      state.activeMode="PirateFlintlock";
      state.lastStatus="Starting Pirate Flintlock...";
      v132();
    elseif (state.activeMode=="PirateFlintlock") then
      v89("Idle");
    end
    v825();
    break;
  end
end
end
});
v788:AddSlider("PirateRange",{Text="Flintlock Aura Range",Default=38 + 47 ,Min=20,Max=707 -557 ,Rounding=0 + 0 ,Callback=function(v1146) state.pirateRange=v1146;
end
});
v788:AddSlider("PirateShootInterval",{Text="Flintlock Fire Interval (s)",Default=1941.12 -1941 ,Min=0.05 -0 ,Max=1148.5 -1148 ,Rounding=2 -0 ,Callback=function(v1148) state.pirateShootInterval=v1148;
end
});
v788:AddToggle("PirateFlyHunt",{Text="Fly-Hunt Along Tunnel",Default=true,Callback=function(v1150) state.pirateFlyHunt=v1150;
end
});
v788:AddToggle("HuntDungeonJails",{Text="Hunt Dungeon Corridor Mobs",Default=false,Callback=function(v1152) local v1153=0;
while true do
  if (v1153==0) then
    state.huntDungeonJails=v1152;
    if not v1152 then
      state.activeJailDetour=nil;
    end
    break;
  end
end
end
});
v788:AddToggle("PirateSkipMoleMan",{Text="Skip MoleMan / Heavy Mobs",Default=true,Callback=function(v1154) state.pirateSkipMoleMan=v1154;
end
});
v788:AddToggle("AutoBuyPistolAmmo",{Text="Auto Buy Pistol Ammo (When Low)",Default=false,Callback=function(v1156) local v1157=0;
while true do
  if (v1157==0) then
    state.autoBuyPistolAmmo=v1156;
    if not v1156 then
      state.seekingAmmo=false;
    end
    break;
  end
end
end
});
v788:AddButton({Text="Buy Pistol Ammo Now",Func=function() task.spawn(function() v111(true);
end
);
end
});
v833=v789:AddToggle("FarmPirateCutlass",{Text="Auto Cutlass Kills",Default=false,Callback=function(v1158) if v1158 then
  local v1601=0 -0 ;
  while true do
    if (v1601==2) then
      v132();
      break;
    end
    if (v1601==1) then
      state.activeMode="PirateCutlass";
      state.lastStatus="Starting Pirate Cutlass Farm...";
      v1601=2;
    end
    if (v1601==0) then
      v836("PirateCutlass");
      state.mobLapCount=0;
      v1601=1 + 0 ;
    end
  end
elseif (state.activeMode=="PirateCutlass") then
  v89("Idle");
end
v825();
end
});
v789:AddSlider("PirateCutlassRange",{Text="Cutlass Aura Range",Default=65,Min=9 + 6 ,Max=438 -318 ,Rounding=0,Callback=function(v1159) state.pirateCutlassRange=v1159;
end
});
v789:AddSlider("PirateCutlassInterval",{Text="Cutlass Swing Interval (s)",Default=1522.1 -1522 ,Min=0.05 + 0 ,Max=0.5,Rounding=5 -3 ,Callback=function(v1161) state.pirateCutlassInterval=v1161;
end
});
v789:AddToggle("PirateCutlassFlyHunt",{Text="Fly-Hunt Along Tunnel",Default=true,Callback=function(v1163) state.pirateCutlassFlyHunt=v1163;
end
});
v789:AddToggle("PirateCutlassSkipMoleMan",{Text="Skip MoleMan / Heavy Mobs",Default=true,Callback=function(v1165) state.pirateCutlassSkipMoleMan=v1165;
end
});
v789:AddSlider("MobSearchLaps",{Text="Search Laps Before Lobby (0 = Unlimited)",Default=4 -2 ,Min=0 -0 ,Max=1269 -1259 ,Rounding=0 + 0 ,Callback=function(v1167) state.mobSearchLaps=math.floor(tonumber(v1167) or 0 );
end
});
v789:AddToggle("MobAutoReturnLobby",{Text="Auto Return Lobby When No Mobs",Default=false,Callback=function(v1169) state.mobAutoReturnLobby=v1169;
end
});
v834=v790:AddToggle("FarmPirateGold",{Text="Auto Collect & Sell Gold Items",Default=false,Callback=function(v1171) if v1171 then
  v836("PirateGold");
  state.goldLapCount=0 -0 ;
  state.goldHoldPos=nil;
  state.activeMode="PirateGold";
  state.lastStatus="Starting Pirate Gold Farm...";
  v132();
elseif (state.activeMode=="PirateGold") then
  v89("Idle");
end
v825();
end
});
v790:AddSlider("GoldSearchLaps",{Text="Gold Search Laps (0 = Unlimited)",Default=1 + 1 ,Min=0,Max=10,Rounding=697 -697 ,Callback=function(v1172) state.goldSearchLaps=math.floor(tonumber(v1172) or 0 );
end
});
v790:AddToggle("GoldAutoReturnLobby",{Text="Auto Sell & Return Lobby After Laps",Default=false,Callback=function(v1174) state.goldAutoReturnLobby=v1174;
end
});
v792:AddButton({Text="Equip Prospector (Lobby)",Func=function() if (KnitServices.ClassService and KnitServices.ClassService.EquipClass) then
  local v1606=0 -0 ;
  local v1607;
  local v1608;
  while true do
    if (v1606==0) then
      v1607,v1608=pcall(function() return KnitServices.ClassService:EquipClass("Prospector"):await();
    end
    );
    ObsidianLibrary:Notify("Equip Prospector -> " .. tostring(v1607 and v1608 ) ,11 -8 );
    v1606=1;
  end
  if (v1606==1) then
    v51();
    v825();
    break;
  end
end
end
end
});
v792:AddButton({Text="Refresh Prospector Data",Func=function() local v1176=0 -0 ;
while true do
  if (v1176==0) then
    v51();
    v825();
    break;
  end
end
end
});
v835=v793:AddToggle("FarmProspector",{Text="Auto Ores",Default=false,Callback=function(v1177) local v1178=566 -566 ;
while true do
  if (v1178==0) then
    if v1177 then
      local v2120=0 -0 ;
      while true do
        if (1==v2120) then
          state.goldHoldPos=nil;
          state.activeMode="Prospector";
          v2120=2;
        end
        if (v2120==0) then
          v836("Prospector");
          state.prospectorLapCount=0 + 0 ;
          v2120=1125 -1124 ;
        end
        if (v2120==2) then
          state.lastStatus="Starting Prospector Ore Farm...";
          v132();
          break;
        end
      end
    elseif (state.activeMode=="Prospector") then
      v89("Idle");
    end
    v825();
    break;
  end
end
end
});
local v838={Coal=true,Copper=true,Gold=true,Diamond=true,Ruby=true,Emerald=true,HeartGem=true};
v793:AddDropdown("ProspectorOreTypes",{Values=v118,Default=v838,Multi=true,Text="Ore Types",Callback=function(v1179) if (type(v1179)=="table") then
  local v1609={};
  for v1829,v1830 in pairs(v1179) do
    if ((type(v1829)=="string") and (v1830==true)) then
      v1609[v1829]=true;
    elseif (type(v1830)=="string") then
      v1609[v1830]=true;
    end
  end
  state.prospectorOreTypes=v1609;
end
end
});
v793:AddSlider("ProspectorLaps",{Text="Laps (0 = Unlimited)",Default=7 -5 ,Min=0,Max=831 -821 ,Rounding=0,Callback=function(v1180) state.prospectorLaps=math.floor(tonumber(v1180) or 0 );
end
});
v793:AddToggle("ProspectorAutoReturnLobby",{Text="Auto Return Lobby After Laps",Default=false,Callback=function(v1182) state.prospectorAutoReturnLobby=v1182;
end
});
v793:AddToggle("ProspectorJoinMines",{Text="Mine in Mines (Join Mines)",Default=true,Callback=function(v1184) state.prospectorJoinMines=v1184;
end
});
v793:AddToggle("ProspectorSkipDeathWorm",{Text="Skip DeathWorm Ores",Default=true,Callback=function(v1186) state.prospectorSkipDeathWorm=v1186;
end
});
v793:AddToggle("ProspectorSmartQuest",{Text="Smart Quest Filter (Auto Gems/Ores)",Default=true,Callback=function(v1188) state.prospectorAutoQuestFilter=v1188;
end
});
v793:AddToggle("ProspectorFlyHunt",{Text="Fly-Hunt Along Tunnel",Default=true,Callback=function(v1190) state.prospectorFlyHunt=v1190;
end
});
v793:AddSlider("ProspectorUnderDepth",{Text="Mine Under Depth",Default=1770 -1761 ,Min=10 -6 ,Max=15,Rounding=0,Callback=function(v1192) state.prospectorUnderDepth=tonumber(v1192) or 9 ;
end
});
v779:AddSlider("SamuraiRange",{Text="Samurai Aura Range",Default=64 + 1 ,Min=48 -33 ,Max=185 -65 ,Rounding=0,Callback=function(v1194) state.samuraiRange=v1194;
end
});
v779:AddToggle("SamuraiFlyHunt",{Text="Fly-Hunt Enemies Along Tunnel",Default=true,Callback=function(v1196) state.samuraiFlyHunt=v1196;
end
});
v779:AddToggle("SamuraiSkipStone",{Text="Skip Stone Enemies at Lv 1",Default=true,Callback=function(v1198) state.samuraiSkipStone=v1198;
end
});
v779:AddToggle("SamuraiSkipMoleMan",{Text="Skip MoleMan / Heavy Mobs",Default=true,Callback=function(v1200) state.samuraiSkipMoleMan=v1200;
end
});
v779:AddToggle("DisableCorpseCollision",{Text="Disable Corpse Collision",Default=true,Callback=function(v1202) state.disableCorpseCollision=v1202;
end
});
v775:AddSlider("GunRange",{Text="Gun Range",Default=346 -206 ,Min=40,Max=1829 -1529 ,Rounding=0 + 0 ,Callback=function(v1204) state.gunRange=v1204;
end
});
v775:AddToggle("GunHeadshot",{Text="Headshot Only",Default=true,Callback=function(v1206) state.headshotOnly=v1206;
end
});
v775:AddToggle("GunAutoReload",{Text="Auto Reload",Default=true,Callback=function(v1208) state.autoReload=v1208;
end
});
v775:AddSlider("BossHoverHeight",{Text="Boss Room Hover Height",Default=1186 -1166 ,Min=697 -685 ,Max=48 -8 ,Rounding=0,Callback=function(v1210) state.bossHoverHeight=v1210;
end
});
state.lootSellToggle=state.LootPrepBox:AddToggle("AutoFlyLootSell",{Text="Auto Fly Loot & Sell (Farm Coins)",Default=false,Callback=function(v1212) local v1213=0 -0 ;
while true do
  if (v1213==0) then
    if v1212 then
      v836("LootSell");
      state.goldHoldPos=nil;
      state.activeMode="LootSell";
      state.lastStatus="Starting Auto Fly Loot & Sell...";
      v132();
    elseif (state.activeMode=="LootSell") then
      v89("Idle");
    end
    v825();
    break;
  end
end
end
});
state.LootPrepBox:AddToggle("AutoPrepShotgun",{Text="Auto Buy Shotgun + Ammo When Ready",Default=true,Callback=function(v1214) state.autoPrepShotgun=v1214;
end
});
state.LootPrepBox:AddSlider("GunPrepTargetCoins",{Text="Target Coins (Shotgun + Ammo)",Default=740,Min=251 + 249 ,Max=5998 -4498 ,Rounding=0,Callback=function(v1216) state.gunPrepTargetCoins=v1216;
end
});
state.LootPrepBox:AddSlider("GunPrepAmmoBoxes",{Text="Shotgun Ammo Boxes",Default=427 -423 ,Min=1,Max=12,Rounding=0 + 0 ,Callback=function(v1218) state.gunPrepAmmoBoxes=v1218;
end
});
state.LootPrepBox:AddButton({Text="Buy Shotgun + Ammo Now",Func=function() task.spawn(function() local v1470=0;
while true do
  if (v1470==0) then
    if ( not state.GunPrep.findShotgun() and (state.GunPrep.getCoins()>=500)) then
      state.GunPrep.tryBuy(state.GunPrep.isShotgunItem,979 -978 ,"Shotgun",500);
    end
    if (state.GunPrep.getCoins()>=60) then
      state.GunPrep.tryBuy(state.GunPrep.isAmmoItem,tonumber(state.gunPrepAmmoBoxes) or 4 ,"Shotgun Ammo",1830 -1770 );
    end
    break;
  end
end
end
);
end
});
v795:AddToggle("AutoDungeonLoop",{Text="Auto Dungeon Loop (Enter -> Arena -> Exit)",Default=false,Callback=function(v1220) state.autoDungeonLoop=v1220;
LogEvent("DUNGEON","Auto Dungeon Loop " .. ((v1220 and "enabled") or "disabled") );
end
});
v795:AddButton({Text="Reset Cleared Dungeons",Func=function() table.clear(state.completedDungeons);
state.currentDungeonGate=nil;
ObsidianLibrary:Notify("Cleared dungeons list reset",1906 -1904 );
end
});
v796:AddToggle("SkipStoneBoss",{Text="Skip Stone/Iron Boss (Mark & Leave)",Default=true,Callback=function(v1223) state.skipStoneBoss=v1223;
end
});
v796:AddToggle("SkipHighHpMobs",{Text="Skip High-HP Mobs",Default=true,Callback=function(v1225) state.skipHighHpMobs=v1225;
end
});
v796:AddSlider("MaxMobHp",{Text="Max Mob HP Limit",Default=565 + 35 ,Min=187 + 13 ,Max=5000,Rounding=0 + 0 ,Callback=function(v1227) state.maxMobHp=v1227;
end
});
v796:AddToggle("UndergroundAttack",{Text="Underground Attack (Safe Dodge)",Default=true,Callback=function(v1229) local v1230=0 + 0 ;
while true do
  if (v1230==0) then
    state.underAttack=v1229;
    if not v1229 then
      state.underTargetPos=nil;
      v42(false);
      v79(false);
    end
    break;
  end
end
end
});
v796:AddSlider("UndergroundDepth",{Text="Underground Depth",Default=41 -27 ,Min=4 + 0 ,Max=1994 -1970 ,Rounding=0,Callback=function(v1231) state.underDepth=v1231;
end
});
v796:AddToggle("BossPriority",{Text="Prioritize Boss Targets",Default=true,Callback=function(v1233) state.bossPriority=v1233;
end
});
v796:AddToggle("SafeHover",{Text="Hover Above Target",Default=false,Callback=function(v1235) state.safeHover=v1235;
end
});
v795:AddButton({Text="Teleport & Enter Nearest DungeonGate",Func=function() local v1237=v61();
if not v1237 then
  local v1611=0 -0 ;
  while true do
    if (v1611==0) then
      ObsidianLibrary:Notify("No DungeonGate_* found in Workspace!",1 + 3 );
      return;
    end
  end
end
local v1238=v28(v1237);
if v1238 then
  v29(CFrame.new(v1238 + Vector3.new(0,4,585 -585 ) ));
  task.wait(0.25);
  local v1612=v64(v1237);
  if v1612 then
    local v1986=0 + 0 ;
    while true do
      if (v1986==0) then
        v65(v1612);
        ObsidianLibrary:Notify("Entered " .. v1237.Name ,1 + 2 );
        break;
      end
    end
  else
    ObsidianLibrary:Notify("Teleported to " .. v1237.Name .. " (no Enter prompt)" ,892 -889 );
  end
end
end
});
v798:AddButton({Text="Inspect Nearby Npc / Portal (Copy)",Func=function() local v1239={"=== NPCs ==="};
for v1471,v1472 in ipairs(v70500) do
  local v1473=v1472:FindFirstChildOfClass("Humanoid");
  local v1474={};
  for v1613,v1614 in pairs(v1472:GetAttributes()) do
    table.insert(v1474,tostring(v1613) .. "=" .. tostring(v1614) );
  end
  table.insert(v1239,string.format("%s | Boss=%s | HP=%.0f/%.0f | %s",v1472.Name,tostring(v67(v1472)),(v1473 and v1473.Health) or 0 ,(v1473 and v1473.MaxHealth) or 0 ,table.concat(v1474,", ")));
end
table.insert(v1239,"=== Nearby Prompts / Portals (150 studs) ===");
local v1240=v25();
local v1241=v1240 and v1240.Position ;
if v1241 then
  for v1832,v1833 in ipairs(Workspace:GetDescendants()) do
    if (v1833:IsA("ProximityPrompt") and v1833.Enabled) then
      local v2126=v28(v1833.Parent);
      if (v2126 and ((v2126-v1241).Magnitude<=150)) then
        table.insert(v1239,string.format("[Prompt] %s | Action='%s' Obj='%s'",v1833:GetFullName(),tostring(v1833.ActionText),tostring(v1833.ObjectText)));
      end
    elseif v1833:IsA("BasePart") then
      local v2299=0;
      local v2300;
      while true do
        if (v2299==0) then
          v2300=string.lower(v1833.Name);
          if ((v2300:find("portal",1 -0 ,true) or v2300:find("exit",1,true) or v2300:find("tele",1,true) or v2300:find("gate",1624 -1623 ,true) or v2300:find("pad",1,true)) and ((v1833.Position-v1241).Magnitude<=150)) then
            table.insert(v1239,string.format("[Part] %s (%.1f studs)",v1833:GetFullName(),(v1833.Position-v1241).Magnitude));
          end
          break;
        end
      end
    end
  end
end
local v1242=table.concat(v1239,"\n");
print(v1242);
if (typeof(setclipboard)=="function") then
  setclipboard(v1242);
end
ObsidianLibrary:Notify("Inspect copied (" .. #v1239 .. " lines)" ,1637 -1634 );
end
});
v798:AddToggle("LiveDebugLog",{Text="Live Debug Log (File + Memory)",Default=true,Callback=function(v1243) local v1244=940 -940 ;
while true do
  if (v1244==0) then
    state.debugLog=v1243;
    LogEvent("SYS","Debug log " .. ((v1243 and "enabled") or "disabled") );
    break;
  end
end
end
});
v798:AddButton({Text="Copy Debug Log",Func=function() local v1245=(( #state.logBuffer>0) and table.concat(state.logBuffer,"\n")) or "Debug log is empty." ;
if (typeof(setclipboard)=="function") then
  setclipboard(v1245);
end
ObsidianLibrary:Notify("Copied " .. #state.logBuffer .. " log lines" ,3);
end
});
v798:AddButton({Text="Clear Debug Log",Func=function() local v1246=289 -289 ;
while true do
  if (v1246==0) then
    ClearDebugLog();
    ObsidianLibrary:Notify("Debug log cleared",2);
    break;
  end
end
end
});
v798:AddButton({Text="Unload Sushi Quest",Func=function() if (type(_GENV.KLZE_QUEST_UNLOAD)=="function") then
  pcall(_GENV.KLZE_QUEST_UNLOAD);
end
end
});
if ThemeManager then
  pcall(function() local v1615=0 + 0 ;
  while true do
    if (v1615==1) then
      ThemeManager:ApplyTheme("Mint");
      if ThemeManager.LoadDefault then
        ThemeManager:LoadDefault();
      end
      break;
    end
    if (v1615==0) then
      ThemeManager:SetFolder("SushiQuest");
      ThemeManager:ApplyToTab(v797);
      v1615=1404 -1403 ;
    end
  end
end
);
end
if SaveManager then
  pcall(function() SaveManager:SetFolder("SushiQuest");
  if SaveManager.IgnoreThemeSettings then
    SaveManager:IgnoreThemeSettings();
  end
  SaveManager:BuildConfigSection(v797);
  SaveManager:LoadAutoloadConfig();
end
);
end
local function v840() if not state.autoSkipCutscene then
  return;
end
local v1248=LocalPlayer and LocalPlayer:FindFirstChild("PlayerGui") ;
local v1249=v1248 and v1248:FindFirstChild("CutSceneUI") ;
local v1250=v1249 and v1249:FindFirstChild("Skip") ;
local v1251=v1250 and (v1250.Visible==true) ;
if ((Workspace:GetAttribute("InCutScene")~=true) and not v1251) then
  return;
end
local v1252=GetKnit();
if not v1252 then
  return;
end
local v1253,v1254;
pcall(function() v1253=v1252.GetController("CutSceneController");
end
);
pcall(function() v1254=v1252.GetService("CutSceneService");
end
);
local v1255=v1253 and v1253.CurrentCutScene ;
if not v1255 then
  if (v1253 and v1253.AbortCutScene) then
    pcall(function() v1253:AbortCutScene();
  end
  );
end
return;
end
local v1256=os.clock();
if ((state._skippedScene==v1255) and ((v1256-(state._skippedAt or 0))<0.2999999999999545)) then
  return;
end
state._skippedScene=v1255;
state._skippedAt=v1256;
local v1259=v1253 and v1253.CurrentCutSceneContext ;
if v1254 then
  if (v1259 and v1259.Private and (v1259.RuntimeId~=nil)) then
    pcall(function() v1254:VoteSkipPrivate(v1259.RuntimeId,v1255);
  end
  );
else
  pcall(function() v1254:VoteSkip(v1255);
end
);
end
end
if (v1253 and v1253.AbortCutScene) then
  pcall(function() v1253:AbortCutScene();
end
);
end
end
state.connections.cutsceneSkipper=task.spawn(function() while IsSessionActive() do
  local v1475=0 -0 ;
  while true do
    if (v1475==0) then
      pcall(v840);
      task.wait(0.25);
      break;
    end
  end
end
end
);
state.connections.uiRefresh=task.spawn(function() while IsSessionActive() do
  v825();
  task.wait(1);
end
end
);
_GENV.KLZE_QUEST_UNLOAD=function() local v1260=527 -527 ;
while true do
  if (v1260==0) then
    state.unloaded=true;
    for v1987 in pairs(state.connections) do
      CancelTrackedTask(v1987);
    end
    v1260=2 -1 ;
  end
  if (v1260==1) then
    pcall(function() if (ObsidianLibrary and (type(ObsidianLibrary.Unload)=="function")) then
      ObsidianLibrary:Unload();
    end
  end
  );
  break;
end
end
end
;
v825();
ObsidianLibrary:Notify("Sushi Quest v1.1 Loaded!",9 -5 );
print("[SushiQuest] UI Loaded | PlaceId=" .. tostring(game.PlaceId) );
task.spawn(function() LoadGameServices();
if (KnitServices.ClassService and KnitServices.ClassService.UpdateClasses and IsSessionActive()) then
  state.connections.updateClasses=KnitServices.ClassService.UpdateClasses:Connect(function() v51();
  local v1836=v53();
  local v1837=v54();
  if (v1837.selected=="Samurai") then
    LogEvent("QUEST",string.format("Samurai Lv%d | Crits=%d/%d | Kills=%d/%d",v1837.level,v1837.crits.cur,v1837.crits.req,v1837.kills.cur,v1837.kills.req));
  elseif (v1837.selected=="Bounty Hunter") then
    local v2301=v55();
    LogEvent("QUEST",string.format("Bounty Lv%d | Bandit=%d/%d | Crazy=%d/%d",v2301.level,v2301.bandit.cur,v2301.bandit.req,v2301.crazy.cur,v2301.crazy.req));
  elseif (v1837.selected=="Blacksmith") then
    local v2397=0 -0 ;
    local v2398;
    while true do
      if (v2397==0) then
        v2398=v56();
        LogEvent("QUEST",string.format("Blacksmith Lv%d | Hammer=%d/%d | Anvil=%d/%d",v2398.level,v2398.hammer.cur,v2398.hammer.req,v2398.anvil.cur,v2398.anvil.req));
        break;
      end
    end
  elseif (v1837.selected=="Pirate") then
    local v2476=v57();
    LogEvent("QUEST",string.format("Pirate Lv%d | Flintlock=%d/%d | Gold=%d/%d",v2476.level,v2476.flintlock.cur,v2476.flintlock.req,v2476.gold.cur,v2476.gold.req));
  else
    LogEvent("QUEST",string.format("%s Lv%d | Melee=%d/%d | Gun=%d/%d",v1836.selected,v1836.level,v1836.melee.cur,v1836.melee.req,v1836.gun.cur,v1836.gun.req));
  end
  v825();
end
);
end
v51();
v825();
end
);
end
)();
