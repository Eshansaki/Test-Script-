--[[
 .____                  ________ ___.    _____                           __                
 |    |    __ _______   \_____  \\_ |___/ ____\_ __  ______ ____ _____ _/  |_  ___________ 
 |    |   |  |  \__  \   /   |   \| __ \   __\  |  \/  ___// ___\\__  \\   __\/  _ \_  __ \
 |    |___|  |  // __ \_/    |    \ \_\ \  | |  |  /\___ \\  \___ / __ \|  | (  <_> )  | \/
 |_______ \____/(____  /\_______  /___  /__| |____//____  >\___  >____  /__|  \____/|__|   
         \/          \/         \/    \/                \/     \/     \/                   
          \_Welcome to LuaObfuscator.com   (Alpha 0.10.9) ~  Much Love, Ferib 

]]--
if not game:IsLoaded() then
  game.Loaded:Wait();
end
task.wait(0.5 + 0 );
if not (function() local v128=game:GetService("HttpService");
local v129=game:GetService("Players");
local v130=game:GetService("Workspace");
local v131="https://sushiquest.sushihub.workers.dev/getkey-normal";
local v132="https://discord.gg/gV73FN5aRB";
local v133="https://sushiquest.sushihub.workers.dev/verify-normal";
local v134="sushi_normal_key.txt";
local v135="https://raw.githubusercontent.com/deividcomsono/Obsidian/main/";
local function v136(v658) local v659=0 -0 ;
local v660;
local v661;
local v662;
while true do
  if ((1 + 0)==v659) then
    v662=((typeof(request)=="function") and request) or ((typeof(http_request)=="function") and http_request) or (syn and (typeof(syn.request)=="function") and syn.request) ;
    if v662 then
      local v1249,v1250=pcall(function() return v662({Url=v658,Method="GET"});
    end
    );
    if (v1249 and (type(v1250)=="table") and (type(v1250.Body)=="string")) then
      return v1250.Body;
    end
  end
  v659=3 -1 ;
end
if (v659==(0 -0)) then
  v660,v661=pcall(function() return game:HttpGet(v658);
end
);
if (v660 and (type(v661)=="string") and ( #v661>(0 + 0))) then
  return v661;
end
v659=1;
end
if (v659==(1972 -(582 + 1388))) then
  return nil;
end
end
end
local function v137(v663) return tostring(v663 or "" ):gsub("^%s+",""):gsub("%s+$","");
end
local v138=((typeof(getgenv)=="function") and getgenv()) or _G ;
local function v139(v664,v665,v666,v667,v668,v669) v138.__SUSHI_NORMAL_KEY_INFO={kind=v664,expiresEpoch=v665,expiresText=v666,lifetime=v667==true ,token=v668,remSec=v669,verifiedClock=os.clock()};
end
local function v140() local v671=nil;
if (typeof(gethwid)=="function") then
  local v925=0 -0 ;
  local v926;
  local v927;
  while true do
    if (v925==(0 + 0)) then
      v926,v927=pcall(gethwid);
      if (v926 and (type(v927)=="string") and ( #v927>=(6 + 0))) then
        v671=v927;
      end
      break;
    end
  end
end
if not v671 then
  local v928,v929=pcall(function() return game:GetService("RbxAnalyticsService"):GetClientId();
end
);
if (v928 and (type(v929)=="string") and ( #v929>=(53 -(20 + 27)))) then
  v671=v929;
end
end
if not v671 then
  return "";
end
return tostring(v671):gsub("[^%w%-_]",""):sub(288 -(50 + 237) ,189 -125 );
end
local function v141(v672) local v673=(v129.LocalPlayer and v129.LocalPlayer.UserId) or 0 ;
local v674=v140();
local v675=string.format("%s?key=%s&uid=%s&hwid=%s&t=%d",v133,v128:UrlEncode(v672),tostring(v673),v128:UrlEncode(v674),os.time());
local v676=v136(v675);
if not v676 then
  return false,"Network error while checking key.",nil,true;
end
local v677,v678=pcall(function() return v128:JSONDecode(v676);
end
);
if ( not v677 or (type(v678)~="table") or (v678.found~=true)) then
  return false,"Key is invalid or expired.";
end
local v679=v672:match("^SUSHI%-N%-")~=nil ;
local v680=(v679 and "Free") or "VIP" ;
if (v678.valid~=true) then
  return false,tostring(v678.reason or (v680 .. " key is invalid or expired.") );
end
if (v678.lifetime==true) then
  local v930=0 -0 ;
  while true do
    if (v930==(620 -(47 + 573))) then
      v139("VIP",nil,"Lifetime",true,v672,nil);
      return true,"VIP key verified! (Lifetime)",v672;
    end
  end
end
local v681=tonumber(v678.expiresEpoch);
local v682=tonumber(v678.remainingSec);
if ( not v681 and v682) then
  v681=os.time() + v682 ;
end
if ( not v682 and v681) then
  local v931=(v130 and (typeof(v130.GetServerTimeNow)=="function") and v130:GetServerTimeNow()) or os.time() ;
  v682=math.max(0,math.floor(v681-v931 ));
end
v682=v682 or (0 + 0) ;
local v683=math.floor(v682/(140260 -53860) );
local v684=math.floor((v682%(38806 + 47594))/(15220 -11620) );
local v685=math.floor((v682%(5093 -(711 + 782)))/(1724 -(1269 + 395)) );
v139(v680,v681,nil,false,v672,v682);
if (v683>(0 -0)) then
  return true,string.format("%s key verified! (%dd %dh left)",v680,v683,v684),v672;
elseif (v684>(443 -(319 + 124))) then
  return true,string.format("%s key verified! (%dh %dm left)",v680,v684,v685),v672;
else
  return true,string.format("%s key verified! (%dm left)",v680,v685),v672;
end
end
local function v142(v686) local v687=v137(v686);
if ((v687=="") or not v687:match("^[%w%-_]+$")) then
  return false,"Please enter a valid key format.";
end
return v141(v687);
end
local v143=false;
if ((typeof(isfile)=="function") and (typeof(readfile)=="function") and isfile(v134)) then
  local v839,v840=pcall(readfile,v134);
  if (v839 and (type(v840)=="string") and (v137(v840)~="")) then
    local v1046=0;
    local v1047;
    while true do
      if (v1046==(469 -(270 + 199))) then
        v1047=v142(v840);
        if v1047 then
          v143=true;
        end
        break;
      end
    end
  end
end
if not v143 then
  local v841=v136(v135 .. "Library.lua" );
  local v842=assert(loadstring(v841,"ObsidianNormalKeyGate"))();
  local v843=v136(v135 .. "addons/ThemeManager.lua" );
  local v844=v843 and loadstring(v843,"ThemeNormalKeyGate")() ;
  if v844 then
    pcall(function() v844:SetLibrary(v842);
    v844:ApplyTheme("Mint");
  end
  );
end
local v845=v842:CreateWindow({Title="Sushi Normal | Key System",Footer="Free Key or NORMAL VIP | Sushi Hub",Center=true,AutoShow=true,Resizable=false,ShowCustomCursor=false,NotifySide="Right",DisableSearch=true});
local v846=v845:AddTab("Key Gate","key-round");
local v847=v846:AddLeftGroupbox("Unlock Sushi Normal","lock");
local v848=v847:AddLabel("Status: Waiting for key...");
v847:AddLabel("1. Click 'Copy Get Key Link' (Free)\n   or buy NORMAL VIP on Discord\n2. Paste your key below & Verify",true);
local v849="";
local v850=false;
local v851=false;
v847:AddInput("SushiNormalKeyInput",{Default="",Numeric=false,Finished=false,Text="Enter Key",Placeholder="SUSHI-N-... or NORMAL-...",Callback=function(v932) v849=v932;
end
});
v847:AddButton({Text="Copy Get Key Link (Free)",Func=function() if (typeof(setclipboard)=="function") then
  local v1131=0 + 0 ;
  while true do
    if (v1131==(0 -0)) then
      setclipboard(v131);
      v842:Notify("Free Key link copied! Complete checkpoints to get key.",462 -(337 + 121) );
      break;
    end
  end
else
  v842:Notify("Link: " .. v131 ,1825 -(580 + 1239) );
end
end
});
v847:AddButton({Text="Copy Discord (Buy VIP)",Func=function() if (typeof(setclipboard)=="function") then
  local v1132=0 -0 ;
  while true do
    if (v1132==(0 -0)) then
      setclipboard(v132);
      v842:Notify("Discord link copied!",4 + 0 );
      break;
    end
  end
else
  v842:Notify("Discord: " .. v132 ,8 -2 );
end
end
});
v847:AddButton({Text="Verify Key",Func=function() v848:SetText("Status: Checking key...");
local v933,v934,v935=v142(v849);
if v933 then
  if (typeof(writefile)=="function") then
    pcall(writefile,v134,v935);
  end
  v850=true;
  v848:SetText("Status: " .. v934 );
  v842:Notify(v934 .. " Loading Sushi Normal..." ,1820 -(772 + 1045) );
  task.wait(0.4);
  v842:Unload();
else
  local v1133=0 + 0 ;
  while true do
    if ((144 -(102 + 42))==v1133) then
      v848:SetText("Status: " .. tostring(v934) );
      v842:Notify(tostring(v934),1848 -(1524 + 320) );
      break;
    end
  end
end
end
});
v842:OnUnload(function() v851=true;
end
);
while not v850 and not v851 do
  task.wait(0.2 + 0 );
end
if not v850 then
  return false;
end
end
local v144={};
v138.__SUSHI_NORMAL_WD_ID=v144;
task.spawn(function() local v688=os.clock();
while v138.__SUSHI_NORMAL_WD_ID==v144 do
  task.wait(1275 -(1049 + 221) );
  if (v138.__SUSHI_NORMAL_WD_ID~=v144) then
    break;
  end
  local v852=v138.__SUSHI_NORMAL_KEY_INFO;
  local v853=nil;
  if ((type(v852)=="table") and (v852.lifetime~=true) and tonumber(v852.remSec)) then
    if ((os.clock() -(tonumber(v852.verifiedClock) or (0 -0)))>=tonumber(v852.remSec)) then
      v853="Your Sushi Normal key has expired.";
    end
  end
  if ( not v853 and (type(v852)=="table") and (type(v852.token)=="string") and ((os.clock() -v688)>=(38 + 22))) then
    local v1048=1167 -(645 + 522) ;
    local v1049;
    local v1050;
    local v1051;
    local v1052;
    while true do
      if (v1048==(1790 -(1010 + 780))) then
        v688=os.clock();
        v1049,v1050,v1051,v1052=v141(v852.token);
        v1048=1 + 0 ;
      end
      if (v1048==(4 -3)) then
        if ( not v1049 and not v1052) then
          v853=tostring(v1050 or "Your Sushi Normal key has expired, been revoked, or HWID changed." );
        end
        break;
      end
    end
  end
  if v853 then
    if (typeof(writefile)=="function") then
      pcall(writefile,v134,"");
    end
    pcall(function() game:GetService("StarterGui"):SetCore("SendNotification",{Title="Sushi Normal",Text=v853 .. " UI closed." ,Duration=23 -15 });
  end
  );
  if (type(v138.SUSHI_NORMAL_UNLOAD)=="function") then
    pcall(v138.SUSHI_NORMAL_UNLOAD);
  end
  break;
end
end
end
);
return true;
end
)() then
  return;
end
if not game:IsLoaded() then
  game.Loaded:Wait();
end
task.wait(0.4);
local _GENV=((typeof(getgenv)=="function") and getgenv()) or _G ;
if (type(_GENV.SUSHI_NORMAL_UNLOAD)=="function") then
  pcall(_GENV.SUSHI_NORMAL_UNLOAD);
end
if (type(_GENV.KLZE_DTEC_UNLOAD)=="function") then
  pcall(_GENV.KLZE_DTEC_UNLOAD);
end
local v0={};
_GENV.__SUSHI_NORMAL_SESSION=v0;
local v1=game:GetService("Players");
local v2=game:GetService("ReplicatedStorage");
local v3=game:GetService("RunService");
local v4=game:GetService("Workspace");
local v5=game:GetService("CollectionService");
local v6=game:GetService("Lighting");
local v7=game:GetService("VirtualUser");
local v8=game:GetService("UserInputService");
local v9=v1.LocalPlayer;
local v10="https://raw.githubusercontent.com/deividcomsono/Obsidian/main/";
local v11="https://discord.gg/gV73FN5aRB";
local v12=74507545905127 -(136 + 212) ;
local v13={unloaded=false,activeMode="None",flyHeight=1906 -(1045 + 791) ,flySpeed=3543 -2143 ,instantTeleport=true,lootRange=1832 -632 ,enterDungeons=false,enterMines=false,skipTruckLoot=true,minCoinValue=0 + 0 ,blacklistCats={},dumpMode="Auto Sell (TradingPost)",dumpThreshold=12 + 0 ,startPosSaved=nil,autoFuel=false,fuelThreshold=85,fuelRange=1705 -(351 + 154) ,fuelBusy=false,lastFuelTick=1574 -(1281 + 293) ,oreTypes={Coal=true,Copper=true,Gold=true,Diamond=true,Ruby=true,Emerald=true,HeartGem=true},oreJoinMines=true,oreSkipDeathWorm=true,oreCollectDrops=true,oreAvoidMobs=true,oreUnderDepth=278 -(28 + 238) ,killAura=false,auraRange=55,auraInterval=0.35 -0 ,syncServerSwing=true,auraUnderground=false,auraUnderDepth=32 -23 ,_auraUnderActive=false,_auraTarget=nil,_auraReturnPos=nil,autoShoot=false,shootRange=1709 -(1381 + 178) ,shootInterval=0.1,headshotOnly=true,bulletWarp=true,autoReload=true,fastReload=true,ignoreIronMobs=true,wallCheck=true,zeroSpread=true,_isReloading=false,_shootBusy=false,_lastShootTick=0 + 0 ,selectedShopLabel=nil,shopList={},walkSpeedEnabled=false,walkSpeed=1095 -(331 + 724) ,antiStun=true,freeFly=false,freeFlySpeed=7 + 73 ,noclip=false,fullbright=true,autoSkipCutscenes=true,antiAfk=true,_wsHum=nil,espItems=false,espOres=false,espNpcs=false,holdPos=nil,holdLookAt=nil,routePos=nil,routePaused=false,inDungeon=false,sellWid=0 + 0 ,sellCooldownUntil=0 + 0 ,smeltCooldownUntil=0 -0 ,shredderPos=nil,sellPos=nil,sellSource=nil,furnacePos=nil,furnaceModel=nil,lastStatus="Idle",ignoredItems=setmetatable({},{__mode="k"}),visitedDungeons=setmetatable({},{__mode="k"}),visitedMines=setmetatable({},{__mode="k"}),skippedOres=setmetatable({},{__mode="k"}),espObjects={},connections={}};
local v14=nil;
local v15={};
local v16,v17,v18=nil,nil,nil;
local function v19() return not v13.unloaded and (_GENV.__SUSHI_NORMAL_SESSION==v0) ;
end
local function v20(v146) local v147=v13.connections[v146];
if v147 then
  local v854=0 + 0 ;
  while true do
    if ((0 -0)==v854) then
      if (typeof(v147)=="thread") then
        pcall(task.cancel,v147);
      else
        pcall(function() v147:Disconnect();
      end
      );
    end
    v13.connections[v146]=nil;
    break;
  end
end
end
end
local function v21(v148,v149) local v150=470 -(381 + 89) ;
local v151;
local v152;
local v153;
local v154;
local v155;
local v156;
while true do
  if (v150==(1 + 0)) then
    v155=task.spawn(function() local v1053,v1054,v1055,v1056=pcall(v148);
    if v1053 then
      v152,v153,v154=v1054,v1055,v1056;
    end
    v151=true;
  end
  );
  v156=os.clock() + (v149 or (3 + 0)) ;
  v150=2;
end
if (v150==0) then
  v151=false;
  v152,v153,v154=nil,nil,nil;
  v150=819 -(667 + 151) ;
end
if (v150==(1500 -(1410 + 87))) then
  return true,v152,v153,v154;
end
if (v150==(2 -0)) then
  while not v151 and (os.clock()<v156) and v19() do
    task.wait(1156.03 -(1074 + 82) );
  end
  if not v151 then
    local v1135=0 -0 ;
    while true do
      if (v1135==0) then
        pcall(task.cancel,v155);
        return false,nil,nil,nil;
      end
    end
  end
  v150=1787 -(214 + 1570) ;
end
end
end
local function v22() local v157=v2:WaitForChild("Packages",38 -23 );
if not v157 then
  return false;
end
local v158=v157:WaitForChild("Knit",1470 -(990 + 465) );
if not v158 then
  return false;
end
local v159,v160=pcall(require,v158);
if ( not v159 or not v160) then
  return false;
end
v14=v160;
pcall(function() v14.OnStart():await();
end
);
for v689,v690 in ipairs({"ToolService","InteractionService","TeleportManagerService","CarryInventoryService","ShopService","DragService","CutSceneService","DrillService","PlayerService","OreService","StationService","CraftingService","AnvilService","ClassService"}) do
  pcall(function() v15[v690]=v14.GetService(v690);
end
);
end
return v15.ToolService~=nil ;
end
local function v23() return v9 and v9.Character ;
end
local function v24() local v161=v23();
return v161 and (v161:FindFirstChild("HumanoidRootPart") or v161.PrimaryPart) ;
end
local function v25() local v162=v23();
return v162 and v162:FindFirstChildOfClass("Humanoid") ;
end
local function v26(v163) local v164=0 + 0 ;
local v165;
while true do
  if (v164==(0 + 0)) then
    v165=v23();
    if not v165 then
      return;
    end
    v164=1 -0 ;
  end
  if (v164==(1 + 0)) then
    v13._origCollide=v13._origCollide or setmetatable({},{__mode="k"}) ;
    if v163 then
      for v1251,v1252 in ipairs(v165:GetDescendants()) do
        if v1252:IsA("BasePart") then
          local v1371=0 + 0 ;
          while true do
            if (v1371==(0 -0)) then
              if (v13._origCollide[v1252]==nil) then
                v13._origCollide[v1252]=v1252.CanCollide;
              end
              if v1252.CanCollide then
                v1252.CanCollide=false;
              end
              break;
            end
          end
        end
      end
    else
      local v1136=1994 -(109 + 1885) ;
      while true do
        if (v1136==0) then
          for v1441,v1442 in ipairs(v165:GetDescendants()) do
            if v1442:IsA("BasePart") then
              local v1504=v13._origCollide[v1442];
              if (v1504~=nil) then
                v1442.CanCollide=v1504;
              elseif ((v1442.Name=="HumanoidRootPart") or (v1442.Name=="Torso") or (v1442.Name=="UpperTorso") or (v1442.Name=="LowerTorso") or (v1442.Name=="Head")) then
                v1442.CanCollide=true;
              end
            end
          end
          table.clear(v13._origCollide);
          break;
        end
      end
    end
    break;
  end
end
end
local function v27(v166) local v167=1469 -(1269 + 200) ;
local v168;
while true do
  if (v167==(0 -0)) then
    v168=v25();
    if v168 then
      v168.PlatformStand=v166;
    end
    break;
  end
end
end
local function v28(v169) if ((typeof(v169)=="Vector3") and v9 and (typeof(v9.RequestStreamAroundAsync)=="function")) then
  task.spawn(function() pcall(function() v9:RequestStreamAroundAsync(v169);
end
);
end
);
end
end
local function v29(v170) if ( not v170 or not v170.Parent) then
  return nil;
end
if v170:IsA("BasePart") then
  return v170.Position;
end
if v170:IsA("Attachment") then
  return v170.WorldPosition;
end
if v170:IsA("Model") then
  local v856=0 -0 ;
  local v857;
  local v858;
  local v859;
  while true do
    if (v856==(815 -(98 + 717))) then
      v857,v858=pcall(function() return v170:GetPivot();
    end
    );
    if (v857 and (typeof(v858)=="CFrame")) then
      return v858.Position;
    end
    v856=827 -(802 + 24) ;
  end
  if (v856==(1 -0)) then
    v859=v170.PrimaryPart or v170:FindFirstChildWhichIsA("BasePart",true) ;
    return (v859 and v859.Position) or nil ;
  end
end
end
local v171=v170:FindFirstChildWhichIsA("BasePart",true);
return (v171 and v171.Position) or nil ;
end
local function v30() local v172=v4:GetAttribute("Start_Position");
local v173=v4:GetAttribute("End_Position");
if ((typeof(v172)=="Vector3") and (typeof(v173)=="Vector3")) then
  local v860=0 + 0 ;
  local v861;
  while true do
    if (v860==(0 -0)) then
      v861=Vector3.new(v173.X-v172.X ,0 + 0 ,v173.Z-v172.Z );
      if (v861.Magnitude>(31 -21)) then
        return v172,v173,v861.Unit,v861.Magnitude;
      end
      break;
    end
  end
end
return Vector3.new( -(110 + 630),11 + 3 , -(127 + 644)),Vector3.new(7156 + 26016 ,7 + 7 , -(2144 -1373)),Vector3.new(3 -2 ,0 -0 ,0),12130 + 21782 ;
end
local function v31(v174,v175,v176) local v177=0 + 0 ;
local v178;
local v179;
local v180;
local v181;
local v182;
local v183;
local v184;
local v185;
local v186;
local v187;
local v188;
while true do
  if (v177==(3 + 0)) then
    v185=v176 or math.clamp((v179/v182) + 1.5 + 0 ,2.5 -1 ,5 + 5 ) ;
    v186=v3.RenderStepped:Connect(function(v1057) if ( not v19() or (v13.activeMode=="None")) then
      local v1253=1433 -(797 + 636) ;
      while true do
        if (v1253==(0 -0)) then
          v183=true;
          return;
        end
      end
    end
    v1057=math.min(math.max(v1057 or (1619 -(1427 + 192)) ,0 + 0 ),0.05 -0 );
    local v1058=v24();
    if not v1058 then
      v183=true;
      return;
    end
    local v1059=v174-v181 ;
    local v1060=v1059.Magnitude;
    local v1061=v182 * v1057 ;
    if (v1060<=math.max(v1061,13 + 1 )) then
      v181=v174;
      v183=true;
    else
      v181=v181 + ((v1059/v1060) * v1061) ;
    end
    v26(true);
    v27(true);
    v1058.Anchored=false;
    v1058.AssemblyLinearVelocity=Vector3.zero;
    v1058.AssemblyAngularVelocity=Vector3.zero;
    v1058.CFrame=CFrame.new(v181);
  end
  );
  v187=0 + 0 ;
  v177=4;
end
if (v177==(326 -(192 + 134))) then
  v178=v24();
  if ( not v178 or (typeof(v174)~="Vector3")) then
    return false;
  end
  v179=(v178.Position-v174).Magnitude;
  v177=1277 -(316 + 960) ;
end
if ((4 + 2)==v177) then
  return true;
end
if (v177==(1 + 0)) then
  if (v13.instantTeleport or (v179<=(12 + 0))) then
    local v1138=0 -0 ;
    while true do
      if (v1138==(555 -(83 + 468))) then
        return true;
      end
      if (v1138==(1806 -(1202 + 604))) then
        v13.holdPos=v174;
        v26(true);
        v1138=4 -3 ;
      end
      if (v1138==(1 -0)) then
        v27(true);
        v178.Anchored=false;
        v1138=2 -0 ;
      end
      if ((10 -7)==v1138) then
        v178.CFrame=CFrame.new(v174);
        if (v179>(221 -141)) then
          v28(v174);
          task.wait(325.15 -(45 + 280) );
        end
        v1138=4 + 0 ;
      end
      if (v1138==2) then
        v178.AssemblyLinearVelocity=Vector3.zero;
        v178.AssemblyAngularVelocity=Vector3.zero;
        v1138=3 + 0 ;
      end
    end
  end
  v180=v13.holdPos;
  v181=v178.Position;
  v177=1 + 1 ;
end
if (v177==(2 + 0)) then
  v182=math.max(tonumber(v175) or v13.flySpeed or (775 + 625) ,36 + 164 );
  v183=false;
  v184=os.clock();
  v177=5 -2 ;
end
if ((1916 -(340 + 1571))==v177) then
  v188=v24();
  if v188 then
    local v1139=0;
    while true do
      if ((0 + 0)==v1139) then
        v188.Anchored=false;
        v188.AssemblyLinearVelocity=Vector3.zero;
        v1139=1773 -(1733 + 39) ;
      end
      if (v1139==(2 -1)) then
        v188.AssemblyAngularVelocity=Vector3.zero;
        v188.CFrame=CFrame.new(v174);
        break;
      end
    end
  end
  if (v180==nil) then
  end
  v177=1040 -(125 + 909) ;
end
if ((1952 -(1096 + 852))==v177) then
  while not v183 and v19() and (v13.activeMode~="None") and ((os.clock() -v184)<v185) do
    if ((os.clock() -v187)>(0.25 -0)) then
      local v1254=0 + 0 ;
      while true do
        if (v1254==(0 -0)) then
          v187=os.clock();
          v28(v181);
          break;
        end
      end
    end
    task.wait(0.03 + 0 );
  end
  if v186 then
    v186:Disconnect();
  end
  v13.holdPos=v174;
  v177=5 + 0 ;
end
end
end
local function v32() local v189=512 -(409 + 103) ;
local v190;
local v191;
while true do
  if (v189==(2 -1)) then
    if ((typeof(v190)=="number") and (typeof(v191)=="number") and (v191>0)) then
      return v190,v191;
    end
    if (v15.CarryInventoryService and v15.CarryInventoryService.GetInventory) then
      local v1140=236 -(46 + 190) ;
      local v1141;
      local v1142;
      local v1143;
      local v1144;
      while true do
        if (v1140==(95 -(51 + 44))) then
          v1141,v1142,v1143=v21(function() return v15.CarryInventoryService:GetInventory():await();
        end
        ,1.5 + 1 );
        v1144=((typeof(v1142)=="table") and v1142) or ((v1142==true) and (typeof(v1143)=="table") and v1143) or nil ;
        v1140=503 -(444 + 58) ;
      end
      if (v1140==(1318 -(1114 + 203))) then
        if v1144 then
          return tonumber(v1144.Usage) or (726 -(228 + 498)) ,tonumber(v1144.Capacity) or (4 + 11) ;
        end
        break;
      end
    end
  end
  v189=2 + 0 ;
end
if (v189==(665 -(174 + 489))) then
  return 0 -0 ,38 -23 ;
end
if (v189==(1905 -(830 + 1075))) then
  v190=v9 and v9:GetAttribute("CarryUsage") ;
  v191=v9 and v9:GetAttribute("CarryCapacity") ;
  v189=525 -(303 + 221) ;
end
end
end
local function v33() local v192,v193=v32();
return (v193>(0 -0)) and (v192>=v193) ;
end
local function v34() local v194=1269 -(231 + 1038) ;
local v195;
local v196;
local v197;
while true do
  if (v194==(0 + 0)) then
    if (v13.dumpMode=="None") then
      return false;
    end
    if ((v13.dumpMode=="Auto Sell (TradingPost)") and (tick()<(v13.sellCooldownUntil or (1162 -(171 + 991))))) then
      return false;
    end
    v194=492 -(142 + 349) ;
  end
  if (v194==(4 -3)) then
    if ((v13.dumpMode=="Smelt at Furnace Only") and (tick()<(v13.smeltCooldownUntil or (0 -0)))) then
      return false;
    end
    if ((v13.dumpMode=="Smelt at Furnace & Sell") and (tick()<(v13.sellCooldownUntil or (0 + 0))) and (tick()<(v13.smeltCooldownUntil or (0 + 0)))) then
      return false;
    end
    v194=4 -2 ;
  end
  if (3==v194) then
    v197=math.min(math.max(math.floor(tonumber(v13.dumpThreshold) or 12 ),1 + 0 ),v196);
    return (v195>=v197) or (v195>=v196) ;
  end
  if (v194==(6 -4)) then
    v195,v196=v32();
    if (v195<=(0 -0)) then
      return false;
    end
    v194=4 -1 ;
  end
end
end
local function v35(v198,v199) if (typeof(v198)~="Vector3") then
  return false;
end
local v200=v4:FindFirstChild("Npc");
if not v200 then
  return false;
end
local v201=v199 or (108 -73) ;
for v691,v692 in ipairs(v200:GetChildren()) do
  local v693=1248 -(111 + 1137) ;
  local v694;
  while true do
    if (v693==(158 -(91 + 67))) then
      v694=v692:FindFirstChildOfClass("Humanoid");
      if (v694 and (v694.Health>(0 -0))) then
        local v1255=v29(v692);
        if (v1255 and ((v1255-v198).Magnitude<=v201)) then
          return true;
        end
      end
      break;
    end
  end
end
return false;
end
local function v36(v202) local v203=0 + 0 ;
local v204;
local v205;
local v206;
local v207;
local v208;
local v209;
while true do
  if ((523 -(423 + 100))==v203) then
    if ( not v202 or not v202.Parent) then
      return false;
    end
    v204=v4:FindFirstChild("Items");
    if (v204 and not v202:IsDescendantOf(v204)) then
      return false;
    end
    v205=v29(v202);
    v203=1 + 0 ;
  end
  if (v203==(2 + 1)) then
    for v1067=1 + 0 ,5 -3 do
      if ( not v202.Parent or (v204 and not v202:IsDescendantOf(v204))) then
        v209=true;
        break;
      end
      if (v15.CarryInventoryService and v15.CarryInventoryService.Pickup) then
        local v1256=0;
        local v1257;
        local v1258;
        while true do
          if (v1256==(0 + 0)) then
            v1257,v1258=v21(function() return v15.CarryInventoryService:Pickup(v202):await();
          end
          ,773 -(326 + 445) );
          v209=v1257 and (v1258~=false) ;
          break;
        end
      end
    end
    task.wait(0.06 -0 );
    if ( not v202.Parent or (v204 and not v202:IsDescendantOf(v204))) then
      v209=true;
      break;
    end
    if (v1067==(2 -1)) then
      task.wait(0.06);
    end
  end
  if ( not v209 and v202.Parent and ( not v204 or v202:IsDescendantOf(v204))) then
    v13.ignoredItems[v202]=tick();
    return false;
  end
  return true;
end
if (v203==(2 -1)) then
  if not v205 then
    return false;
  end
  if (v13.oreAvoidMobs and (v13.activeMode=="OreFarm") and v35(v205,733 -(530 + 181) )) then
    v13.ignoredItems[v202]=tick();
    return false;
  end
  v206=v205 + Vector3.new(881 -(614 + 267) ,34 -(19 + 13) ,0 -0 ) ;
  v207=v24();
  v203=1666 -(674 + 990) ;
end
if (v203==(4 -2)) then
  v208=(v207 and (v207.Position-v205).Magnitude) or 999 ;
  if (v208>(41 + 99)) then
    v31(v206,v13.flySpeed,8.5 -5 );
  else
    v13.holdPos=v206;
    if v207 then
      v26(true);
      v27(true);
      v207.Anchored=false;
      v207.AssemblyLinearVelocity=Vector3.zero;
      v207.AssemblyAngularVelocity=Vector3.zero;
      v207.CFrame=CFrame.new(v206);
    end
  end
  task.wait(((v208<=(8 + 20)) and (0.08 -0)) or (0.13 -0) );
  v209=false;
  v203=6 -3 ;
end
end
end
local function v37() local v210=v24();
local v211=(v210 and v210.Position) or Vector3.zero ;
local v212,v213,v214=nil,nil,math.huge;
for v695,v696 in ipairs(v4:GetDescendants()) do
  if (v696:IsA("ProximityPrompt") and (v696.Name=="Station") and not tostring(v696:GetFullName()):find("CutScene",838 -(289 + 548) ,true)) then
    local v941=1812 -(1293 + 519) ;
    local v942;
    local v943;
    local v944;
    while true do
      if (v941==(0 -0)) then
        v942=tostring(v696:GetAttribute("Module") or "" );
        v943=tostring(v696:GetFullName());
        v941=2 -1 ;
      end
      if (v941==(1 -0)) then
        v944=v943:find("TradingCampTutorial",1502 -(251 + 1250) ,true)~=nil ;
        if ( not v944 and ((v942=="TradingPost") or (v942=="BountyPost") or v943:find("TradingPost",4 -3 ,true))) then
          local v1384=v696:FindFirstAncestorWhichIsA("BasePart");
          if v1384 then
            local v1481=(v1384.Position-v211).Magnitude;
            if (v1481<v214) then
              v214=v1481;
              v212=v1384;
              v213=v696;
            end
          end
        end
        break;
      end
    end
  end
end
if (v212 and v213) then
  local v862=0 -0 ;
  while true do
    if (v862==(0 + 0)) then
      v13.sellPos=v212.Position;
      v13.sellSource=v213;
      break;
    end
  end
end
return v212,v213;
end
local function v38() local function v215(v697) if ( not v697 or not v697.Parent) then
  return false;
end
local v698=v697;
while v698 and (v698~=v4) do
  local v863=tostring(v698.Name or "" );
  if (v863:find("^CutScene") or (v863=="SellSpot") or (v863=="SellPart") or (v863=="Sell_Table") or (v863=="TradeSell") or (v863=="BountySell")) then
    return false;
  end
  v698=v698.Parent;
end
return true;
end
local function v216(v699) local v700=0 + 0 ;
while true do
  if ((0 -0)==v700) then
    if not v699 then
      return nil;
    end
    return (v699:IsA("BasePart") and v699) or v699:FindFirstChildWhichIsA("BasePart",true) ;
  end
end
end
local v217=v4:FindFirstChild("Chunks");
local v218=v217 and v217:FindFirstChild("Fortresses") ;
local v219=v218 and v218:FindFirstChild("Start") ;
local v220=v219 and v219:FindFirstChild("Fortress") ;
local v221=v220 and v220:FindFirstChild("CraftingShack") ;
local v222=v221 and v221:FindFirstChild("Rotators") ;
if v222 then
  local v865=0 + 0 ;
  local v866;
  local v867;
  while true do
    if (v865==(0 -0)) then
      v866=v222:FindFirstChild("ScrapCollect") or v222:FindFirstChild("ScrapShredder") ;
      v867=v216(v866);
      v865=1 + 0 ;
    end
    if ((1 + 0)==v865) then
      if v867 then
        local v1325=1096 -(709 + 387) ;
        while true do
          if ((1858 -(673 + 1185))==v1325) then
            v13.shredderPos=v867.Position;
            return v867;
          end
        end
      end
      break;
    end
  end
end
for v701,v702 in ipairs(v5:GetTagged("ScrapCollector")) do
  if v215(v702) then
    local v945=v216(v702);
    if v945 then
      v13.shredderPos=v945.Position;
      return v945;
    end
  end
end
for v703,v704 in ipairs(v4:GetDescendants()) do
  if (((v704.Name=="ScrapCollect") or (v704.Name=="ScrapShredder")) and v215(v704)) then
    local v946=v216(v704);
    if v946 then
      local v1153=0 -0 ;
      while true do
        if (v1153==(0 -0)) then
          v13.shredderPos=v946.Position;
          return v946;
        end
      end
    end
  end
end
return nil;
end
local function v39() if ( not v15.ShopService or not v15.ShopService.GetSellQuote) then
  return false,0 -0 ;
end
local v223,v224=v37();
local v225=(v223 and v223.Position) or v13.sellPos ;
if ( not v224 or not v224.Parent) then
  v224=(v13.sellSource and v13.sellSource.Parent and v13.sellSource) or nil ;
end
if ( not v225 or not v224) then
  local v868=v4:GetAttribute("Start_Position");
  if (typeof(v868)=="Vector3") then
    v31(v868 + Vector3.new(0 + 0 ,9 + 3 ,0 -0 ) ,v13.flySpeed,2 + 4 );
    v28(v868);
    task.wait(0.45);
    v223,v224=v37();
    v225=(v223 and v223.Position) or v13.sellPos ;
  end
end
if ( not v225 or not v224 or not v224.Parent) then
  local v869=0 -0 ;
  while true do
    if (v869==(0 -0)) then
      v13.lastStatus="TradingPost not found";
      return false,1880 -(446 + 1434) ;
    end
  end
end
v13.lastStatus="Flying to TradingPost...";
v31(v225 + Vector3.new(1283 -(1040 + 243) ,5.5 -3 ,0) ,v13.flySpeed,1855 -(559 + 1288) );
v13.holdPos=v225 + Vector3.new(1931 -(609 + 1322) ,456.5 -(13 + 441) ,0 -0 ) ;
for v705=2 -1 ,9 -7 do
  local v706=0;
  while true do
    if (v706==(0 + 0)) then
      v28(v225);
      task.wait(0.2 + 0 );
      break;
    end
  end
end
local v228=nil;
for v707=3 -2 ,10 -7 do
  v13.sellWid+=(1 + 0) local v708,v709=v21(function() local v870,v871=v15.ShopService:GetSellQuote(v224,v13.sellWid):await();
  return (v870 and v871) or nil ;
end
,2 + 1 );
if (v708 and (type(v709)=="table") and (type(v709.Items)=="table")) then
  v228=v709;
  break;
end
if (v707<(3 + 0)) then
  task.wait(0.3);
end
end
local v229,v230=false,0 -0 ;
if not v228 then
  v13.sellCooldownUntil=tick() + 5 + 3 ;
  v13.lastStatus="Sell Quote failed (no response)";
  return false,0 + 0 ;
end
if (type(v228.Items)=="table") then
  local function v874(v947) local v948=0;
  local v949;
  while true do
    if (v948==2) then
      return true;
    end
    if (v948==(0 -0)) then
      if ((type(v947)~="table") or not v947.Sellable or ((tonumber(v947.Count) or (0 + 0))<=(1604 -(1032 + 572)))) then
        return false;
      end
      if (v947.Equipped==true) then
        return false;
      end
      v948=1;
    end
    if (v948==(1 + 0)) then
      v949=string.lower(table.concat({tostring(v947.Name or "" ),tostring(v947.DisplayName or "" ),tostring(v947.Category or "" ),tostring(v947.DisplayCategory or "" ),tostring(v947.ItemType or "" ),tostring(v947.Class or "" ),tostring(v947.Id or "" )}," "));
      for v1326,v1327 in ipairs({"pickaxe","hammer","sword","cutlass","flintlock","gun","rifle","shotgun","revolver","pistol","cannon","weapon","armor","helmet","chest","legs","boots","scepter","staff","sack","backpack","key","anvil","furnace"}) do
        if v949:find(v1327,560 -(432 + 127) ,true) then
          return false;
        end
      end
      v948=2;
    end
  end
end
local v875={};
for v950,v951 in ipairs(v228.Items) do
  if v874(v951) then
    local v1155=86 -(84 + 2) ;
    while true do
      if ((0 -0)==v1155) then
        table.insert(v875,{Id=v951.Id,Count=v951.Count});
        v230+=(tonumber(v951.Count) or (0 + 0)) break;
      end
    end
  end
end
if ( #v875>(0 + 0)) then
  local v1068,v1069=v21(function() local v1156,v1157=v15.ShopService:SellItems(v224,v875,v228.Version or (842 -(497 + 345)) ):await();
  return v1156 and v1157 ;
end
,1 + 2 );
v229=v1068 and (v1069~=false) ;
end
end
if (v229 and (v230>0)) then
  local v876=0 + 0 ;
  while true do
    if (v876==1) then
      if v16 then
        v16:Notify("Sold " .. tostring(v230) .. " items (TradingPost)" ,3);
      end
      break;
    end
    if (v876==(0 + 0)) then
      v13.sellCooldownUntil=1333 -(605 + 728) ;
      v13.lastStatus="Sold " .. tostring(v230) .. " items!" ;
      v876=1 + 0 ;
    end
  end
else
  v13.sellCooldownUntil=tick() + 8 + 2 ;
  v13.lastStatus=string.format("Sell 0/%d items (qItems=%d)",select(1,v32()),((type(v228.Items)=="table") and #v228.Items) or -(1 -0) );
end
return v229,v230;
end
local function v40(v231) if ( not v231 or not v231:IsA("Tool")) then
  return true;
end
if (v231:GetAttribute("Ammo")~=nil) then
  return true;
end
local v232=tonumber(v231:GetAttribute("Damage")) or (0 -0) ;
if (v232>(0 + 0)) then
  return true;
end
local v233=string.lower(tostring(v231:GetAttribute("Class") or "" ));
local v234=string.lower(tostring(v231:GetAttribute("Category") or "" ));
local v235=string.lower(tostring(v231.Name or "" ));
local v236=v233 .. " " .. v234 .. " " .. v235 ;
for v710,v711 in ipairs({"pickaxe","hammer","sword","knife","blade","melee","gun","rifle","shotgun","revolver","pistol","rpg","blackhole","cannon","armor","helmet","chest","legs","boots","medkit","bandage","potion","sack","bag","backpack","watch","wrench","teleporter","dynamite","nuke","grenade","landmine","sentry","flamethrower","frosthrower","furnace","anvil","compass","lantern","key"}) do
  if v236:find(v711,2 -1 ,true) then
    return true;
  end
end
return false;
end
local function v41(v237) local v238=254 -(79 + 175) ;
while true do
  if (1==v238) then
    if v15.ToolService.Drop then
      local v1160=0;
      local v1161;
      local v1162;
      local v1163;
      local v1164;
      while true do
        if (v1160==(1 -0)) then
          if (v1162 and (v237.Parent~=v1161)) then
            pcall(function() v1162:EquipTool(v237);
          end
          );
          task.wait(0.08 + 0 );
        end
        v1163,v1164=v21(function() local v1443,v1444=v15.ToolService:Drop():await();
        return v1443 and (v1444~=false) ;
      end
      ,278 -(259 + 17) );
      v1160=5 -3 ;
    end
    if ((1 + 1)==v1160) then
      if (v1163 and v1164) then
        return true;
      end
      break;
    end
    if (v1160==(0 -0)) then
      v1161=v23();
      v1162=v25();
      v1160=900 -(503 + 396) ;
    end
  end
end
return false;
end
if (v238==(181 -(92 + 89))) then
  if ( not v237 or not v237.Parent or not v15.ToolService) then
    return false;
  end
  if v15.ToolService.DropSpecificItem then
    local v1165=0 -0 ;
    local v1166;
    local v1167;
    while true do
      if (v1165==(591 -(396 + 195))) then
        v1166,v1167=v21(function() local v1445=0 -0 ;
        local v1446;
        local v1447;
        while true do
          if (v1445==(0 -0)) then
            v1446,v1447=v15.ToolService:DropSpecificItem(v237):await();
            return v1446 and (v1447~=false) ;
          end
        end
      end
      ,2 + 0 );
      if (v1166 and v1167) then
        return true;
      end
      break;
    end
  end
end
v238=1762 -(440 + 1321) ;
end
end
end
local function v42() local v239=0 + 0 ;
for v712=3 -2 ,5 + 30 do
  if not v19() then
    break;
  end
  local v713=nil;
  local v714=v23();
  local v715=v9 and v9:FindFirstChildOfClass("Backpack") ;
  for v879,v880 in ipairs({v714,v715}) do
    if v880 then
      for v1168,v1169 in ipairs(v880:GetChildren()) do
        if (v1169:IsA("Tool") and not v40(v1169)) then
          v713=v1169;
          break;
        end
      end
    end
    if v713 then
      break;
    end
  end
  if not v713 then
    break;
  end
  if v41(v713) then
    v239+=(1 + 0) task.wait(440.08 -(249 + 191) );
  else
    break;
  end
end
return v239;
end
local function v43() local v240=v38();
local v241=(v240 and v240.Position) or v13.shredderPos ;
if not v241 then
  local v881=v4:GetAttribute("Start_Position");
  if (typeof(v881)=="Vector3") then
    v31(v881 + Vector3.new(0 -0 ,15,0 + 0 ) ,v13.flySpeed,17 -11 );
    v28(v881);
    task.wait(0.45 + 0 );
    v240=v38();
    v241=(v240 and v240.Position) or v13.shredderPos ;
  end
end
if not v241 then
  v13.lastStatus="ScrapCollect not found";
  return false;
end
v13.lastStatus="Flying to ScrapCollect...";
v31(v241 + Vector3.new(0 -0 ,1248 -(485 + 759) ,0 -0 ) ,v13.flySpeed,1197 -(442 + 747) );
v13.holdPos=v241 + Vector3.new(512 -(169 + 343) ,4,1135 -(832 + 303) ) ;
v28(v241);
task.wait(946.3 -(88 + 858) );
local v244=false;
if (v15.CarryInventoryService and v15.CarryInventoryService.DropInventory) then
  local v883=0 + 0 ;
  local v884;
  local v885;
  while true do
    if ((0 -0)==v883) then
      v884,v885=v21(function() return v15.CarryInventoryService:DropInventory():await();
    end
    ,3 + 0 );
    v244=v884 and (v885~=false) ;
    break;
  end
end
end
local v245=v42();
if (v245>(0 + 0)) then
  v244=true;
end
task.wait(789.2 -(766 + 23) );
v13.lastStatus=(v244 and string.format("Dumped to Shredder! (+%d hotbar)",v245)) or "Shredder drop failed" ;
if (v244 and v16) then
  v16:Notify("Dumped bag & hotbar items to ScrapCollect!",14 -11 );
end
return v244;
end
local function v44() local v246=v13.startPosSaved or v4:GetAttribute("Start_Position") ;
if (typeof(v246)~="Vector3") then
  return false;
end
v13.lastStatus="Flying to Start Pos...";
v31(v246 + Vector3.new(0 -0 ,10 -6 ,0 + 0 ) ,v13.flySpeed,8);
v13.holdPos=v246 + Vector3.new(0 -0 ,1077 -(1036 + 37) ,483 -(397 + 86) ) ;
task.wait(0.2 + 0 );
if (v15.CarryInventoryService and v15.CarryInventoryService.DropInventory) then
  v21(function() return v15.CarryInventoryService:DropInventory():await();
end
,5 -2 );
end
local v249=v42();
task.wait(0.2 + 0 );
v13.lastStatus=string.format("Dropped at Start Pos! (+%d hotbar)",v249);
return true;
end
local function v45() local v250=v24();
local v251=(v250 and v250.Position) or Vector3.zero ;
local v252,v253,v254=nil,nil,math.huge;
for v716,v717 in ipairs(v4:GetDescendants()) do
  if (v717:IsA("ProximityPrompt") and (v717.Name=="Station") and not tostring(v717:GetFullName()):find("CutScene",1 + 0 ,true)) then
    local v952=tostring(v717:GetAttribute("Module") or "" );
    local v953=tostring(v717.ObjectText or "" );
    if ((v952=="Furnace") or (v953=="Furnace")) then
      local v1170=v717:FindFirstAncestorOfClass("Model");
      local v1171=(v1170 and v29(v1170)) or v29(v717.Parent) ;
      if (v1170 and v1171) then
        local v1328=1480 -(641 + 839) ;
        local v1329;
        while true do
          if (v1328==(913 -(910 + 3))) then
            v1329=(v1171-v251).Magnitude;
            if (v1329<v254) then
              v254=v1329;
              v252=v1170;
              v253=v1171;
            end
            break;
          end
        end
      end
    end
  end
end
if not v252 then
  for v954,v955 in ipairs(v4:GetChildren()) do
    if ((v955.Name=="FurnaceCampsite") or (v955.Name=="FurnacePost")) then
      local v1172=0 + 0 ;
      local v1173;
      while true do
        if (v1172==0) then
          v1173=v29(v955);
          if v1173 then
            local v1485=(v1173-v251).Magnitude;
            if (v1485<v254) then
              v254=v1485;
              v253=v1173;
              v252=v955:FindFirstChild("Furnace",true) or v955 ;
            end
          end
          break;
        end
      end
    end
  end
end
if (v252 and v253) then
  local v886=0 -0 ;
  while true do
    if (v886==(1684 -(1466 + 218))) then
      v13.furnaceModel=v252;
      v13.furnacePos=v253;
      break;
    end
  end
end
return v252,v253;
end
local function v46() if ( not v15.StationService or not v15.StationService.GetState) then
  local v887=0;
  while true do
    if (v887==(1190 -(50 + 1140))) then
      v13.lastStatus="StationService unavailable";
      return false,0 + 0 ;
    end
  end
end
local v255,v256=v45();
if (( not v255 or not v256) and v13.furnacePos) then
  local v888=1148 -(556 + 592) ;
  while true do
    if ((0 + 0)==v888) then
      v256=v13.furnacePos;
      v13.lastStatus="Warping to cached Furnace...";
      v888=1 + 0 ;
    end
    if (v888==(810 -(329 + 479))) then
      v28(v256);
      task.wait(0.4 + 0 );
      v888=857 -(174 + 680) ;
    end
    if (v888==(3 + 0)) then
      v255,v256=v45();
      break;
    end
    if (v888==(3 -2)) then
      v31(v256 + Vector3.new(596 -(157 + 439) ,5 -2 ,0 + 0 ) ,v13.flySpeed,747 -(396 + 343) );
      v13.holdPos=v256 + Vector3.new(0 + 0 ,1480 -(29 + 1448) ,1389 -(135 + 1254) ) ;
      v888=2;
    end
  end
end
if ( not v255 or not v255.Parent or not v256) then
  local v889=0 -0 ;
  while true do
    if (v889==(4 -3)) then
      return false,0 + 0 ;
    end
    if (v889==(1527 -(389 + 1138))) then
      v13.lastStatus="Furnace not found";
      if v16 then
        v16:Notify("Furnace not found in Workspace yet",577 -(102 + 472) );
      end
      v889=719 -(493 + 225) ;
    end
  end
end
v13.lastStatus="Warping to Furnace...";
v31(v256 + Vector3.new(0 -0 ,3 + 0 ,0 -0 ) ,v13.flySpeed,5 + 3 );
v13.holdPos=v256 + Vector3.new(0 + 0 ,3,0 -0 ) ;
v28(v256);
task.wait(0.25 + 0 );
local v259=v45();
if (v259 and v259.Parent) then
  v255=v259;
end
local function v260() local v718=1545 -(320 + 1225) ;
local v719;
local v720;
while true do
  if ((0 -0)==v718) then
    v719,v720=v21(function() local v1181=0 -0 ;
    local v1182;
    local v1183;
    while true do
      if (v1181==0) then
        v1182,v1183=v15.StationService:GetState(v255):await();
        return (v1182 and v1183) or nil ;
      end
    end
  end
  ,1692 -(1201 + 488) );
  return (v719 and (type(v720)=="table") and v720) or nil ;
end
end
end
local function v261(v721) local v722=0 + 0 ;
local v723;
while true do
  if (v722==(1465 -(157 + 1307))) then
    for v1184,v1185 in pairs(v721) do
      if (type(v1185)=="table") then
        v723+=math.max(tonumber(v1185.Count) or (1860 -(821 + 1038)) ,1)
      end
    end
    return v723;
  end
  if (v722==(0 -0)) then
    if (type(v721)~="table") then
      return 0 -0 ;
    end
    v723=0 -0 ;
    v722=1;
  end
end
end
local function v262(v724) local v725=0;
local v726;
while true do
  if (v725==1) then
    for v1186,v1187 in pairs(v724.Ready) do
      if ((type(v1187)=="table") and v1187.Id) then
        local v1330=0 + 0 ;
        local v1331;
        local v1332;
        local v1333;
        local v1334;
        local v1335;
        local v1336;
        while true do
          if (v1330==(0 -0)) then
            v1331=math.max(tonumber(v1187.Count) or (1 + 0) ,2 -1 );
            v1332,v1333,v1334=v21(function() return v15.StationService:CollectOutput(v255,v1187.Id,v1331):await();
          end
          ,2.5);
          v1330=2 -1 ;
        end
        if ((575 -(489 + 85))==v1330) then
          v1335=(v1332 and v1333 and tonumber(v1334)) or 0 ;
          if (v1335>(1026 -(834 + 192))) then
            v726+=v1335 v1331-=v1335
          else
            local v1524,v1525,v1526=v21(function() return v15.StationService:CollectOutput(v255,v1187.Id):await();
          end
          ,1.5 + 1 );
          local v1527=(v1524 and v1525 and tonumber(v1526)) or (0 + 0) ;
          if (v1527>(0 + 0)) then
            local v1557=0 + 0 ;
            while true do
              if (v1557==(0 -0)) then
                v726+=v1527 v1331-=v1527 break;
              end
            end
          end
        end
        v1330=306 -(300 + 4) ;
      end
      if (v1330==(1 + 1)) then
        v1336=0 -0 ;
        while (v1331>(362 -(112 + 250))) and (v1336<(10 + 15)) and v19() do
          v1336+=(2 -1) task.wait(0.06 + 0 );
          local v1505,v1506,v1507=v21(function() return v15.StationService:CollectOutput(v255,v1187.Id):await();
        end
        ,2.5 + 0 );
        local v1508=(v1505 and v1506 and tonumber(v1507)) or (0 + 0) ;
        if (v1508<=0) then
          break;
        end
        v726+=v1508 v1331-=v1508
      end
      break;
    end
  end
end
end
return v726;
end
if (v725==(0 + 0)) then
  if ((type(v724)~="table") or (type(v724.Ready)~="table")) then
    return 0 + 0 ;
  end
  v726=0 -0 ;
  v725=1 + 0 ;
end
end
end
local v263=v260();
if not v263 then
  local v890=0 + 0 ;
  while true do
    if (v890==0) then
      v13.lastStatus="Furnace GetState failed";
      return false,1414 -(1001 + 413) ;
    end
  end
end
local v264=0 -0 ;
local v265=0 + 0 ;
while (v265<(15 -11)) and v19() do
  v265+=(883 -(244 + 638)) local v727=693 -(627 + 66) ;
  if (type(v263.Inventory)=="table") then
    for v1070,v1071 in ipairs(v263.Inventory) do
      if ((type(v1071)=="table") and (v1071.Applicable==true) and v1071.Id) then
        local v1259=math.max(tonumber(v1071.Count) or (2 -1) ,603 -(512 + 90) );
        local v1260,v1261,v1262=v21(function() return v15.StationService:Add(v255,v1071.Id,v1259):await();
      end
      ,1908.5 -(1665 + 241) );
      local v1263=(v1260 and v1261 and tonumber(v1262)) or (717 -(373 + 344)) ;
      if ((v1263<=(0 + 0)) and tonumber(v263.WindowVersion) and (v263.WindowVersion~=v1259)) then
        local v1387=0 + 0 ;
        local v1388;
        local v1389;
        local v1390;
        while true do
          if (0==v1387) then
            v1388,v1389,v1390=v21(function() return v15.StationService:Add(v255,v1071.Id,v263.WindowVersion):await();
          end
          ,2.5);
          v1263=(v1388 and v1389 and tonumber(v1390)) or (0 -0) ;
          break;
        end
      end
    end
    if (v1263>(0 -0)) then
      v264+=v1263 v727+=v1263
    end
    task.wait(1099.06 -(35 + 1064) );
  end
end
end
if (v727<=(233 -(85 + 148))) then
  break;
end
v263=v260();
if not v263 then
  break;
end
end
local v266=0;
v263=v260() or v263 ;
local v267=tonumber(v263 and v263.Duration ) or (2 + 0) ;
local v268=v264 + v261(v263 and v263.Waiting ) + ((v263 and (v263.Active~=nil) and (2 -1)) or (0 + 0)) + v261(v263 and v263.Ready ) ;
local v269=os.clock() + math.clamp((v268 * (v267 + 0.8)) + (1244 -(298 + 938)) ,21 -13 ,1319 -(233 + 1026) ) ;
local v270=1666 -(636 + 1030) ;
while v19() and (os.clock()<v269) do
  v263=v260();
  if not v263 then
    break;
  end
  local v728=v261(v263.Waiting);
  local v729=((type(v263.Active)=="table") and (1 + 0)) or (0 + 0) ;
  local v730=v261(v263.Ready);
  if ((v730>(1947 -(414 + 1533))) or (v263.CanCollect==true)) then
    v270=0 + 0 ;
    v13.lastStatus=string.format("Collecting smelted bars (%d ready)...",v730);
    local v957=v262(v263);
    v266+=v957 if ((v957<=0) and (v728<=(555 -(443 + 112))) and (v729<=(0 + 0))) then
      v270+=(2 -1) if (v270>=(1 + 3)) then
        break;
      end
    end
    task.wait(221.15 -(55 + 166) );
  elseif ((v728>(0 + 0)) or (v729>(0 + 0))) then
    v270=0 -0 ;
    v13.lastStatus=string.format("Smelting %d ores (active=%d)...",v728 + v729 ,v729);
    task.wait(297.45 -(36 + 261) );
  else
    v270+=(1 -0) if (v270>=(1371 -(34 + 1334))) then
      break;
    end
    task.wait(0.35 -0 );
  end
end
pcall(function() if v15.StationService.Close then
  v15.StationService:Close(v255);
end
end
);
if ((v264>0) or (v266>(0 + 0))) then
  local v891=0 + 0 ;
  while true do
    if (v891==(1283 -(1035 + 248))) then
      v13.smeltCooldownUntil=0 -0 ;
      v13.lastStatus=string.format("Smelted %d / Collected %d bars!",v264,v266);
      v891=22 -(20 + 1) ;
    end
    if (v891==1) then
      if v16 then
        v16:Notify(string.format("Furnace: Smelted %d, Collected %d bars!",v264,v266),2 + 1 );
      end
      break;
    end
  end
else
  local v892=319 -(134 + 185) ;
  while true do
    if (v892==(0 -0)) then
      v13.smeltCooldownUntil=tick() + 8 + 2 ;
      v13.lastStatus="No smeltable ores — resuming";
      break;
    end
  end
end
return (v264>(1133 -(549 + 584))) or (v266>(685 -(314 + 371))) ,v266;
end
local function v47(v271) local v272=0 -0 ;
local v273;
local v274;
while true do
  if (v272==(1 -0)) then
    v13.routePaused=true;
    v274=false;
    v272=6 -4 ;
  end
  if (v272==(968 -(478 + 490))) then
    if ( not v271 and not v34()) then
      return false;
    end
    v273=v13.routePos;
    v272=1 + 0 ;
  end
  if (v272==(3 + 1)) then
    return v274;
  end
  if ((1 + 1)==v272) then
    if (v13.dumpMode=="Auto Sell (TradingPost)") then
      v274=select(1173 -(786 + 386) ,v39());
    elseif (v13.dumpMode=="Smelt at Furnace & Sell") then
      local v1337=0 -0 ;
      while true do
        if (v1337==(0 -0)) then
          v46();
          task.wait(1379.25 -(1055 + 324) );
          v1337=1;
        end
        if (v1337==(1341 -(1093 + 247))) then
          v274=select(3 -2 ,v39());
          break;
        end
      end
    elseif (v13.dumpMode=="Smelt at Furnace Only") then
      v274=select(1 + 0 ,v46());
    elseif (v13.dumpMode=="Dump on Shredder") then
      v274=v43();
    elseif (v13.dumpMode=="Drop at Start Pos") then
      v274=v44();
    end
    v13.holdPos=nil;
    v272=1 + 2 ;
  end
  if (v272==(2 + 1)) then
    if v273 then
      v13.routePos=v273;
    end
    v13.routePaused=false;
    v272=15 -11 ;
  end
end
end
local function v48(v275) local v276=0 -0 ;
local v277;
local v278;
local v279;
while true do
  if (v276==(5 -3)) then
    v279=v29(v277);
    if ( not v278 or not v279) then
      return false;
    end
    v276=7 -4 ;
  end
  if (v276==(1 -0)) then
    if not v277 then
      return false;
    end
    v278=v29(v275);
    v276=1 + 1 ;
  end
  if ((0 + 0)==v276) then
    if not v13.skipTruckLoot then
      return false;
    end
    v277=v4:FindFirstChild("Drill");
    v276=3 -2 ;
  end
  if (v276==(10 -7)) then
    return (v278-v279).Magnitude<=(25 + 7) ;
  end
end
end
local function v49(v280,v281) if ( not v280 or not v280.Parent) then
  return false;
end
local v282=v13.ignoredItems[v280];
if (v282 and ((tick() -v282)<(115 -70))) then
  return false;
end
local v283,v284=pcall(function() return v5:HasTag(v280,"ShopItem");
end
);
if (v283 and v284) then
  return false;
end
if v48(v280) then
  return false;
end
if ((v280:GetAttribute("Corpse")~=nil) or (v280:GetAttribute("IsCorpse")==true) or v280:FindFirstChildOfClass("Humanoid")) then
  return false;
end
local v285=tostring(v280:GetAttribute("Category") or v280:GetAttribute("DisplayCategory") or "" );
local v286=tostring(v280:GetAttribute("Class") or "" );
local v287=string.lower(v285 .. " " .. v286 );
if v281 then
  local v893=688 -(364 + 324) ;
  local v894;
  local v895;
  while true do
    if (v893==(2 -1)) then
      return (v287:find("scrap",2 -1 ,true)~=nil) or (v894:find("scrap",1 + 0 ,true)~=nil) or (v895:find("scrap",4 -3 ,true)~=nil) ;
    end
    if (v893==0) then
      v894=string.lower(v280.Name or "" );
      v895=string.lower(tostring(v280:GetAttribute("DisplayName") or "" ));
      v893=1 -0 ;
    end
  end
end
local v288=string.lower(v280.Name or "" );
if (v287:find("corpse",2 -1 ,true) or v287:find("pickaxe",1,true) or v287:find("sword",1269 -(1249 + 19) ,true) or v287:find("armor",1,true) or v287:find("ammo",1 + 0 ,true) or v287:find("gun",3 -2 ,true) or v287:find("rifle",1087 -(686 + 400) ,true) or v287:find("shotgun",1 + 0 ,true) or v287:find("revolver",230 -(73 + 156) ,true) or v288:find("key",1 + 0 ,true)) then
  return false;
end
if (v13.blacklistCats and v13.blacklistCats[v285]) then
  return false;
end
if ((tonumber(v13.minCoinValue) or (811 -(721 + 90)))>(0 + 0)) then
  local v896=tonumber(v280:GetAttribute("Value")) or (0 -0) ;
  if (v896<v13.minCoinValue) then
    return false;
  end
end
return true;
end
local function v50(v289,v290,v291) local v292=v4:FindFirstChild("Items");
if not v292 then
  return {};
end
local v293={};
for v731,v732 in ipairs(v292:GetChildren()) do
  if v49(v732,v291) then
    local v962=v29(v732);
    if v962 then
      local v1195=0 + 0 ;
      local v1196;
      while true do
        if ((0 -0)==v1195) then
          v1196=(v962-v289).Magnitude;
          if (v1196<=v290) then
            table.insert(v293,{item=v732,pos=v962,dist=v1196});
          end
          break;
        end
      end
    end
  end
end
table.sort(v293,function(v733,v734) return v733.dist<v734.dist ;
end
);
return v293;
end
local function v51(v294,v295,v296) local v297=v24();
if not v297 then
  return 470 -(224 + 246) ;
end
local v298=v50(v297.Position,v294,v295);
if ( #v298==(0 + 0)) then
  return 1807 -(518 + 1289) ;
end
v13.routePaused=true;
local v300=0 -0 ;
local v301=v296 or (4 + 26) ;
while ( #v298>(0 -0)) and (v300<v301) and v19() and (v13.activeMode~="None") do
  if (v33() or v34()) then
    break;
  end
  local v735=v24();
  if not v735 then
    break;
  end
  local v736=v735.Position;
  local v737,v738=nil,math.huge;
  for v897= #v298,1 + 0 , -(1 + 0) do
    local v898=469 -(304 + 165) ;
    local v899;
    while true do
      if (v898==(0 + 0)) then
        v899=v298[v897];
        if ( not v899.item or not v899.item.Parent or not v49(v899.item,v295)) then
          table.remove(v298,v897);
        else
          local v1338=v29(v899.item);
          if not v1338 then
            table.remove(v298,v897);
          else
            local v1448=0 + 0 ;
            local v1449;
            while true do
              if ((0 -0)==v1448) then
                v1449=(v1338-v736).Magnitude;
                if (v1449<v738) then
                  v738=v1449;
                  v737=v897;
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
  if not v737 then
    break;
  end
  local v739=table.remove(v298,v737);
  v13.lastStatus="Looting: " .. tostring(v739.item.Name) ;
  if v36(v739.item) then
    v300+=(3 -2)
  end
end
v13.holdPos=nil;
v13.routePaused=false;
return v300;
end
local function v52(v303) local v304=0;
local v305;
while true do
  if (v304==(514 -(203 + 310))) then
    if v305:find("Tutorial",1994 -(1238 + 755) ,true) then
      return false;
    end
    return (v305:find("^DungeonGate_")~=nil) or (v305=="VampireMansion") or (v305=="SoulPrison") ;
  end
  if (v304==(0 + 0)) then
    if ( not v303 or not v303:IsA("Model")) then
      return false;
    end
    v305=v303.Name or "" ;
    v304=1 + 0 ;
  end
end
end
local function v53(v306,v307) local v308=0 + 0 ;
local v309;
local v310;
local v311;
while true do
  if ((0 -0)==v308) then
    v309,v310,v311=nil,nil,v307 or (1933 -(912 + 121)) ;
    for v1072,v1073 in ipairs(v4:GetChildren()) do
      if (v52(v1073) and not v13.visitedDungeons[v1073]) then
        local v1264=0 + 0 ;
        local v1265;
        local v1266;
        while true do
          if (v1264==(1534 -(709 + 825))) then
            v1265=v1073:FindFirstChild("Gate",true) or v1073:FindFirstChild("QueueSpot",true) or v1073 ;
            v1266=v29(v1265) or v29(v1073) ;
            v1264=1 + 0 ;
          end
          if (v1264==(1 -0)) then
            if v1266 then
              local v1509=(Vector3.new(v1266.X,0 -0 ,v1266.Z) -Vector3.new(v306.X,0 -0 ,v306.Z)).Magnitude;
              if (v1509<v311) then
                v311=v1509;
                v309=v1073;
                v310=v1266;
              end
            end
            break;
          end
        end
      end
    end
    v308=865 -(196 + 668) ;
  end
  if (v308==(1 -0)) then
    return v309,v310;
  end
end
end
local function v54(v312,v313) for v741,v742 in ipairs(v312:GetDescendants()) do
  if (v742:IsA("ProximityPrompt") and v742.Enabled) then
    local v963=string.lower(tostring(v742.ActionText or "" ));
    local v964=string.lower(tostring(v742.ObjectText or "" ));
    if v313 then
      if (v963:find("exit",1 + 0 ,true) or (v963=="sair")) then
        return v742;
      end
    elseif (v963:find("enter",3 -2 ,true) or v964:find("dungeon",1 -0 ,true)) then
      return v742;
    end
  end
end
return nil;
end
local function v55(v314,v315) local v316=0;
local v317;
local v318;
local v319;
while true do
  if (v316==(836 -(171 + 662))) then
    v319=v54(v4,true);
    if v319 then
      local v1198=v29(v319.Parent);
      local v1199=v24();
      if (v1198 and v1199 and ((v1198-v1199.Position).Magnitude<=(693 -(4 + 89)))) then
        v31(v1198 + Vector3.new(0 -0 ,1 + 1 ,0 -0 ) ,v13.flySpeed,2 + 2 );
        v13.holdPos=v1198 + Vector3.new(1486 -(35 + 1451) ,1462 -(1295 + 165) ,0) ;
        task.wait(1453.15 -(28 + 1425) );
        if (typeof(fireproximityprompt)=="function") then
          pcall(fireproximityprompt,v319);
        end
        task.wait(0.45 + 0 );
      end
    end
    v13.inDungeon=false;
    v13.holdPos=nil;
    v316=1997 -(941 + 1052) ;
  end
  if (v316==(1 + 0)) then
    v13.lastStatus="Entering " .. tostring(v314.Name) ;
    v31(v315 + Vector3.new(0,1517 -(822 + 692) ,743 -(588 + 155) ) ,v13.flySpeed,7 -1 );
    v13.holdPos=v315 + Vector3.new(0,2 + 1 ,297 -(45 + 252) ) ;
    v28(v315);
    v316=2 + 0 ;
  end
  if ((1768 -(1536 + 230))==v316) then
    task.wait(0.3 + 0 );
    v318=v54(v314,false);
    if v318 then
      local v1200=0 + 0 ;
      local v1201;
      while true do
        if (v1200==(2 -1)) then
          task.wait(433.15 -(114 + 319) );
          if (typeof(fireproximityprompt)=="function") then
            pcall(fireproximityprompt,v318);
          end
          v1200=2 -0 ;
        end
        if (v1200==(5 -3)) then
          task.wait(0.6 -0 );
          break;
        end
        if ((0 -0)==v1200) then
          v1201=v29(v318.Parent) or v315 ;
          v13.holdPos=v1201 + Vector3.new(0 + 0 ,2 -0 ,0 + 0 ) ;
          v1200=1 -0 ;
        end
      end
    end
    for v1074=1964 -(556 + 1407) ,3 do
      if ( not v19() or (v13.activeMode=="None")) then
        break;
      end
      if (v33() or v34()) then
        v47(true);
        break;
      end
      local v1075=v51(4082 -3182 ,v13.activeMode=="ScrapFarm" ,1246 -(741 + 465) );
      if (v1075<=(0 -0)) then
        break;
      end
      task.wait(465.15 -(170 + 295) );
    end
    v316=3 + 0 ;
  end
  if ((3 + 1)==v316) then
    if v317 then
      v13.routePos=v317;
    end
    v13.routePaused=false;
    break;
  end
  if (v316==(0 + 0)) then
    v13.visitedDungeons[v314]=tick();
    v13.routePaused=true;
    v13.inDungeon=true;
    v317=v13.routePos;
    v316=2 -1 ;
  end
end
end
local function v56() local v320=0 + 0 ;
local v321;
local v322;
local v323;
local v324;
while true do
  if (v320==2) then
    if (type(v323.Swing)~="function") then
      return false;
    end
    v324=false;
    v320=2 + 1 ;
  end
  if (v320==(1 + 0)) then
    if ( not v321 or not v322 or not v322.ActiveTool) then
      return false;
    end
    v323=v322.ActiveTool;
    v320=243 -(123 + 118) ;
  end
  if (v320==(1230 -(957 + 273))) then
    if ( not v14 or not v14.GetController) then
      return false;
    end
    v321,v322=pcall(function() return v14.GetController("ToolController");
  end
  );
  v320=1;
end
if (v320==(1 + 2)) then
  pcall(function() if (typeof(v323)=="table") then
    local v1267=0 + 0 ;
    while true do
      if (v1267==(1399 -(653 + 746))) then
        if (v323.Debounce~=nil) then
          v323.Debounce=false;
        end
        if (v323.debounce~=nil) then
          v323.debounce=false;
        end
        v1267=1;
      end
      if (v1267==(1 + 0)) then
        if (v323.CanSwing~=nil) then
          v323.CanSwing=true;
        end
        if (v323.canSwing~=nil) then
          v323.canSwing=true;
        end
        break;
      end
    end
  end
  v323:Swing();
  v324=true;
end
);
return v324;
end
end
end
local function v57() local v325=v23();
local v326=v9 and v9:FindFirstChildOfClass("Backpack") ;
local v327,v328=nil, -(3 -2);
for v743,v744 in ipairs({v325,v326}) do
  if v744 then
    for v1076,v1077 in ipairs(v744:GetChildren()) do
      if v1077:IsA("Tool") then
        local v1268=0 -0 ;
        local v1269;
        while true do
          if (v1268==(0 + 0)) then
            v1269=tostring(v1077:GetAttribute("Class") or "" );
            if ((v1269=="Pickaxe") or v1077.Name:lower():find("pickaxe",2 -1 ,true)) then
              local v1514=0 -0 ;
              local v1515;
              while true do
                if (v1514==(1780 -(389 + 1391))) then
                  v1515=tonumber(v1077:GetAttribute("Pickaxe_Damage")) or tonumber(v1077:GetAttribute("Damage")) or (1 + 0) ;
                  if (v1515>v328) then
                    local v1570=0 -0 ;
                    while true do
                      if (v1570==(0 + 0)) then
                        v328=v1515;
                        v327=v1077;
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
if v327 then
  pcall(function() if (v327:GetAttribute("Range")~=nil) then
    v327:SetAttribute("Range",3123 + 26877 );
  end
end
);
local v900=(v325 and v325:FindFirstChildOfClass("Tool")) or nil ;
if ((v900~=v327) and v15.ToolService) then
  local v1078=0;
  while true do
    if (v1078==0) then
      if (v900 and v15.ToolService.UnequipTool) then
        local v1450=0 -0 ;
        while true do
          if (v1450==(0 + 0)) then
            pcall(function() v15.ToolService:UnequipTool();
          end
          );
          task.wait(951.05 -(783 + 168) );
          break;
        end
      end
    end
    if v15.ToolService.EquipTool then
      pcall(function() v15.ToolService:EquipTool(v327);
    end
    );
    task.wait(0.08);
  end
  break;
end
end
end
end
return v327;
end
local function v58(v329) local v330=0 -0 ;
local v331;
local v332;
local v333;
local v334;
local v335;
local v336;
while true do
  if (v330==(3 + 0)) then
    if v334:find("coal",969 -(915 + 53) ,true) then
      v335="Coal";
    elseif (v334:find("iron",312 -(309 + 2) ,true) or v334:find("copper",2 -1 ,true)) then
      v335="Copper";
    elseif v334:find("gold",1213 -(1090 + 122) ,true) then
      v335="Gold";
    elseif v334:find("diamond",1 + 0 ,true) then
      local v1516=0 -0 ;
      while true do
        if (v1516==(847 -(638 + 209))) then
          v335="Diamond";
          v336=true;
          break;
        end
      end
    elseif v334:find("ruby",1 + 0 ,true) then
      local v1549=1118 -(628 + 490) ;
      while true do
        if (v1549==(0 + 0)) then
          v335="Ruby";
          v336=true;
          break;
        end
      end
    elseif v334:find("emerald",2 -1 ,true) then
      v335="Emerald";
      v336=true;
    elseif (v334:find("heartgem",4 -3 ,true) or v334:find("heart",775 -(431 + 343) ,true)) then
      local v1572=0 -0 ;
      while true do
        if (v1572==(0 -0)) then
          v335="HeartGem";
          v336=true;
          break;
        end
      end
    end
    return v335,v336,v333;
  end
  if (v330==(5 -3)) then
    v334=string.lower(v331):gsub("^orenode_",""):gsub("^wormnode_",""):gsub("^ore_",""):gsub("%d+$",""):gsub("[^%a]","");
    v335,v336=nil,false;
    v330=3 + 0 ;
  end
  if (v330==(1 + 0)) then
    v332=tostring(v329:GetAttribute("SessionOreModel") or v329:GetAttribute("Ore_Model") or v329.Name or "" );
    v333=(string.lower(v332):find("wormnode",1696 -(556 + 1139) ,true)~=nil) or (string.lower(v329.Name or "" ):find("worm",16 -(6 + 9) ,true)~=nil) ;
    v330=1 + 1 ;
  end
  if (v330==0) then
    if ( not v329 or not v329.Parent) then
      return nil,false,false;
    end
    v331=tostring(v329:GetAttribute("SessionOreType") or v329:GetAttribute("SessionOreModel") or v329:GetAttribute("Ore_Model") or v329.Name or "" );
    v330=3 -2 ;
  end
end
end
local function v59(v337) if ( not v337 or not v337.Parent) then
  return nil;
end
local v338=v337:FindFirstChild("Health");
if (v338 and (v338:IsA("NumberValue") or v338:IsA("IntValue"))) then
  return v338.Value;
end
local v339=v337:GetAttribute("Health");
if (typeof(v339)=="number") then
  return v339;
end
return nil;
end
local function v60(v340) if ( not v340 or not v340.Parent) then
  return false;
end
if (v340:GetAttribute("OreLoaded")==false) then
  return false;
end
local v341=v13.skippedOres[v340];
if ((typeof(v341)=="number") and (tick()<v341)) then
  return false;
end
local v342=v59(v340);
if ((v342~=nil) and (v342<=(0 + 0))) then
  return false;
end
return v29(v340)~=nil ;
end
local function v61(v343,v344) local v345=0 + 0 ;
local v346;
local v347;
local v348;
local v349;
local v350;
local v351;
local v352;
local v353;
while true do
  if (v345==(172 -(28 + 141))) then
    v352=v4:FindFirstChild("Chunks");
    v353=v352 and v352:FindFirstChild("Layers") ;
    v345=4;
  end
  if ((0 + 0)==v345) then
    v346,v347,v348,v349=nil,nil,nil,v344 or 1500 ;
    v350={};
    v345=1 -0 ;
  end
  if (v345==(2 + 0)) then
    for v1079,v1080 in ipairs(v5:GetTagged("Ore")) do
      v351(v1080);
    end
    if v13.oreJoinMines then
      for v1270,v1271 in ipairs(v5:GetTagged("Mineshaft")) do
        local v1272=v1271:FindFirstChild("Nodes");
        if v1272 then
          for v1451,v1452 in ipairs(v1272:GetChildren()) do
            v351(v1452);
          end
        end
      end
    end
    v345=3 + 0 ;
  end
  if (v345==4) then
    if v353 then
      for v1273,v1274 in ipairs(v353:GetChildren()) do
        local v1275=v1274:FindFirstChild("Nodes");
        if v1275 then
          for v1453,v1454 in ipairs(v1275:GetChildren()) do
            v351(v1454);
          end
        end
      end
    end
    return v346,v347,v348;
  end
  if (v345==(1318 -(486 + 831))) then
    v351=nil;
    function v351(v1081) local v1082=0 -0 ;
    local v1083;
    local v1084;
    local v1085;
    local v1086;
    local v1087;
    while true do
      if ((10 -7)==v1082) then
        v1086=v29(v1081);
        if not v1086 then
          return;
        end
        v1082=725 -(496 + 225) ;
      end
      if ((1 + 1)==v1082) then
        if ( not v1083 or not v13.oreTypes[v1083]) then
          return;
        end
        if (v1085 and v13.oreSkipDeathWorm) then
          return;
        end
        v1082=9 -6 ;
      end
      if (v1082==(1264 -(668 + 595))) then
        if not v60(v1081) then
          return;
        end
        v1083,v1084,v1085=v58(v1081);
        v1082=2 + 0 ;
      end
      if (v1082==(1369 -(213 + 1156))) then
        if ( not v1081 or v350[v1081] or not v1081.Parent) then
          return;
        end
        v350[v1081]=true;
        v1082=1 + 0 ;
      end
      if (v1082==(10 -6)) then
        v1087=(v1086-v343).Magnitude;
        if (v1087<v349) then
          local v1455=290 -(23 + 267) ;
          while true do
            if (v1455==(899 -(142 + 757))) then
              v349=v1087;
              v346=v1081;
              v1455=1945 -(1129 + 815) ;
            end
            if (v1455==(1 + 0)) then
              v347=v1086;
              v348=v1083;
              break;
            end
          end
        end
        break;
      end
    end
  end
  v345=389 -(371 + 16) ;
end
end
end
local function v62(v354,v355) local v356,v357,v358=nil,nil,v355 or (2650 -(1326 + 424)) ;
for v745,v746 in ipairs(v5:GetTagged("Mineshaft")) do
  local v747=v13.visitedMines[v746];
  if ( not v747 or (tick()>=v747)) then
    local v975=v29(v746);
    if v975 then
      local v1203=0 -0 ;
      local v1204;
      while true do
        if (v1203==(1977 -(1053 + 924))) then
          v1204=(Vector3.new(v975.X,0,v975.Z) -Vector3.new(v354.X,0,v354.Z)).Magnitude;
          if (v1204<v358) then
            v358=v1204;
            v356=v746;
            v357=v975;
          end
          break;
        end
      end
    end
  end
end
return v356,v357;
end
local function v63(v359,v360,v361) if (v13.oreAvoidMobs and v35(v360,127 -92 )) then
  local v901=118 -(88 + 30) ;
  while true do
    if (v901==(771 -(720 + 51))) then
      v13.skippedOres[v359]=tick() + (55 -30) ;
      v13.lastStatus="Skipped ore (mob nearby)";
      v901=1777 -(421 + 1355) ;
    end
    if (v901==(1 -0)) then
      return false;
    end
  end
end
local v362=v57();
if not v362 then
  local v902=0 + 0 ;
  while true do
    if (v902==(1083 -(286 + 797))) then
      v13.lastStatus="No Pickaxe found!";
      return false;
    end
  end
end
v13.routePaused=true;
local v364=tonumber(v13.oreUnderDepth) or (1609 -(645 + 952)) ;
local v365=math.max(v360.Y-v364 , -(43 -31));
local v366=Vector3.new(v360.X,v365,v360.Z);
v13.lastStatus="Mining " .. tostring(v361 or v359.Name ) .. "..." ;
v31(v366,v13.flySpeed,844 -(669 + 169) );
v13.holdPos=v366;
v13.holdLookAt=v360;
local v370=v24();
if v370 then
  local v903=0;
  while true do
    if (v903==(0 -0)) then
      v26(true);
      v27(true);
      v903=1;
    end
    if (v903==(441 -(397 + 42))) then
      v370.AssemblyAngularVelocity=Vector3.zero;
      v370.CFrame=CFrame.new(v366,v360);
      break;
    end
    if (v903==(1 + 0)) then
      v370.Anchored=false;
      v370.AssemblyLinearVelocity=Vector3.zero;
      v903=802 -(24 + 776) ;
    end
  end
end
task.wait(0.08 -0 );
local v371=nil;
local v372=os.clock();
local v373=os.clock() + (830 -(222 + 563)) ;
local v374=false;
while v19() and (v13.activeMode=="OreFarm") and (os.clock()<v373) do
  if not v60(v359) then
    break;
  end
  local v748=v25();
  if (v748 and (v748.MaxHealth>(0 -0)) and ((v748.Health/v748.MaxHealth)<(0.55 + 0))) then
    v13.skippedOres[v359]=tick() + (220 -(23 + 167)) ;
    v13.holdLookAt=nil;
    v13.holdPos=Vector3.new(v360.X,v13.flyHeight or (1868 -(690 + 1108)) ,v360.Z);
    v13.lastStatus="Low HP! Retreating to safe height...";
    task.wait(8 -5 );
    v374=true;
    break;
  end
  if (v13.oreAvoidMobs and v35(v360,56 -28 )) then
    v13.skippedOres[v359]=tick() + 10 + 15 ;
    v13.lastStatus="Mob approached! Skipping ore...";
    v374=true;
    break;
  end
  v13.holdPos=v366;
  local v750=v57();
  if v750 then
    pcall(function() v750:Activate();
  end
  );
  v56();
  if (v15.ToolService and v15.ToolService.Update) then
    pcall(function() v15.ToolService.Update:Fire({"Swing",{v359}});
  end
  );
end
end
local v751=v59(v359);
if (v751~=nil) then
  if (v751<=0) then
    break;
  end
  if ((v371==nil) or (v751<v371)) then
    local v1214=0 -0 ;
    while true do
      if (v1214==(0 + 0)) then
        v371=v751;
        v372=os.clock();
        break;
      end
    end
  elseif ((os.clock() -v372)>=(16 -10)) then
    v13.skippedOres[v359]=tick() + 16 + 14 ;
    v374=true;
    break;
  end
elseif ((os.clock() -v372)>=(4 + 2)) then
  v13.skippedOres[v359]=tick() + (601 -(47 + 524)) ;
  v374=true;
  break;
end
task.wait(1772.07 -(843 + 929) );
end
if ( not v374 and (os.clock()>=v373) and v60(v359)) then
  v13.skippedOres[v359]=tick() + 30 ;
end
v13.holdLookAt=nil;
if (v13.oreCollectDrops and not v374 and not v33()) then
  local v905=0 + 0 ;
  while true do
    if (v905==(262 -(30 + 232))) then
      task.wait(0.18 -0 );
      v51(97 -32 ,false,8);
      break;
    end
  end
end
v13.holdPos=nil;
v13.routePaused=false;
return true;
end
local function v64(v375,v376) local v377=0 -0 ;
local v378;
local v379;
local v380;
local v381;
local v382;
local v383;
while true do
  if (v377==(782 -(55 + 722))) then
    if v378 then
      v13.routePos=v378;
    end
    v13.routePaused=false;
    break;
  end
  if (v377==(1729 -(1165 + 561))) then
    for v1088=1675 -(78 + 1597) ,1 + 7 do
      if ( not v19() or (v13.activeMode~="OreFarm")) then
        break;
      end
      v28(Vector3.new(v376.X + (v382.X * (82 + 8) * v1088) ,v379,v376.Z + (v382.Z * 90 * v1088) ));
      task.wait(0.06);
    end
    task.wait(0.2 -0 );
    v383=0 + 0 ;
    v377=483 -(341 + 138) ;
  end
  if ((1 + 0)==v377) then
    v380=Vector3.new(v376.X,v379,v376.Z);
    v13.lastStatus="Entering Mineshaft: " .. tostring(v375.Name) ;
    v31(v380,v13.flySpeed,111 -(95 + 10) );
    v377=2 + 0 ;
  end
  if (v377==(0 -0)) then
    v378=v13.routePos;
    v13.routePaused=true;
    v379=v13.flyHeight or (221 -151) ;
    v377=327 -(89 + 237) ;
  end
  if (v377==(6 -4)) then
    v13.holdPos=v380;
    v28(v376);
    v381,v381,v382=v30();
    v377=6 -3 ;
  end
  if (v377==(885 -(581 + 300))) then
    while v19() and (v13.activeMode=="OreFarm") and (v383<(1280 -(855 + 365))) do
      if (v13.oreCollectDrops and v34()) then
        v47(false);
      end
      local v1089,v1090,v1091=v61(v376,3767 -2267 );
      if ( not v1089 or not v1090) then
        break;
      end
      if not v63(v1089,v1090,v1091) then
        break;
      end
      v383+=(2 -1) task.wait(0.03 + 0 );
    end
    v13.visitedMines[v375]=tick() + (1325 -(1030 + 205)) ;
    v13.holdPos=nil;
    v377=5;
  end
end
end
local function v65(v384) v20("routeGlide");
local v385,v386,v387,v388=v30();
local v389=v24();
if v389 then
  v13.routePos=Vector3.new(v389.Position.X,v13.flyHeight,v389.Position.Z);
else
  v13.routePos=Vector3.new(v385.X,v13.flyHeight,v385.Z);
end
local v390=0 + 0 ;
v13.connections.routeGlide=v3.RenderStepped:Connect(function(v752) if ( not v19() or (v13.activeMode~=v384)) then
  v20("routeGlide");
  return;
end
local v753=v24();
if not v753 then
  return;
end
if v13.holdPos then
  local v989=0 + 0 ;
  while true do
    if ((1 + 1)==v989) then
      v753.AssemblyAngularVelocity=Vector3.zero;
      if (v13.holdLookAt and ((v13.holdLookAt-v13.holdPos).Magnitude>(286.1 -(156 + 130)))) then
        v753.CFrame=CFrame.new(v13.holdPos,v13.holdLookAt);
      else
        v753.CFrame=CFrame.new(v13.holdPos);
      end
      v989=6 -3 ;
    end
    if (v989==(1 -0)) then
      v753.Anchored=false;
      v753.AssemblyLinearVelocity=Vector3.zero;
      v989=3 -1 ;
    end
    if (v989==(0 + 0)) then
      v26(true);
      v27(true);
      v989=1 + 0 ;
    end
    if (v989==(2 + 1)) then
      return;
    end
  end
end
if v13.routePaused then
  return;
end
v752=math.min(math.max(v752 or (0 + 0) ,69 -(10 + 59) ),0.05 + 0 );
local v754=math.max(tonumber(v13.flySpeed) or (6894 -5494) ,1363 -(671 + 492) );
local v755=v13.routePos or Vector3.new(v753.Position.X,v13.flyHeight,v753.Position.Z) ;
local v756=Vector3.new(v755.X + (v387.X * v754 * v752) ,v13.flyHeight,v755.Z + (v387.Z * v754 * v752) );
local v757=(Vector3.new(v756.X-v385.X ,0 + 0 ,v756.Z-v385.Z )):Dot(v387);
if (v757>=v388) then
  v756=Vector3.new(v385.X,v13.flyHeight,v385.Z);
  v13.visitedDungeons=setmetatable({},{__mode="k"});
  v13.ignoredItems=setmetatable({},{__mode="k"});
end
v13.routePos=v756;
v26(true);
v27(true);
v753.Anchored=false;
v753.AssemblyLinearVelocity=Vector3.zero;
v753.AssemblyAngularVelocity=Vector3.zero;
v753.CFrame=CFrame.new(v756,v756 + v387 );
if ((os.clock() -v390)>=(1215.3 -(369 + 846))) then
  local v992=0 + 0 ;
  while true do
    if (v992==(0 + 0)) then
      v390=os.clock();
      v28(v756);
      break;
    end
  end
end
end
);
end
local function v66() local v392=v4:FindFirstChild("Drill");
if not v392 then
  return nil;
end
local v393=v392:FindFirstChild("FuelTouchPart",true);
if (v393 and v393:IsA("BasePart")) then
  return v393;
end
local v394=v392:FindFirstChild("Furnace",true);
if (v394 and v394:IsA("BasePart")) then
  return v394;
end
local v395=v392:FindFirstChild("FuelGauge",true) or v392.PrimaryPart ;
local v396,v397=nil,math.huge;
if v395 then
  for v993,v994 in ipairs(v392:GetDescendants()) do
    if (v994:IsA("BasePart") and v5:HasTag(v994,"WeldPart")) then
      local v1217=(v994.Position-v395.Position).Magnitude;
      if (v1217<v397) then
        local v1343=0 -0 ;
        while true do
          if (v1343==(0 + 0)) then
            v397=v1217;
            v396=v994;
            break;
          end
        end
      end
    end
  end
end
return v396 or v392:FindFirstChildWhichIsA("BasePart",true) ;
end
local function v67(v398) local v399=1945 -(1036 + 909) ;
while true do
  if (v399==(380 -(262 + 118))) then
    if (v398.Name=="FuelTouchPart") then
      return v398.CFrame * CFrame.new(1083 -(1038 + 45) ,0.4 + 0 ,0) ;
    elseif (v398.Name=="Furnace") then
      return v398.CFrame * CFrame.new(0 -0 ,231 -(19 + 211) ,0 -0 ) ;
    end
    return v398.CFrame * CFrame.new(203 -(11 + 192) ,1.2 + 0 ,0) ;
  end
end
end
local function v68(v400,v401) if ( not v400 or not v400.Parent) then
  return false;
end
return pcall(function() if v400:IsA("Model") then
  local v995=175 -(135 + 40) ;
  while true do
    if (0==v995) then
      v400:PivotTo(v401);
      for v1344,v1345 in ipairs(v400:GetDescendants()) do
        if v1345:IsA("BasePart") then
          local v1456=0 -0 ;
          while true do
            if (v1456==0) then
              v1345.AssemblyLinearVelocity=Vector3.zero;
              v1345.AssemblyAngularVelocity=Vector3.zero;
              break;
            end
          end
        end
      end
      break;
    end
  end
elseif v400:IsA("BasePart") then
  local v1218=0 + 0 ;
  while true do
    if (v1218==(0 -0)) then
      v400.CFrame=v401;
      v400.AssemblyLinearVelocity=Vector3.zero;
      v1218=1 -0 ;
    end
    if (v1218==(177 -(50 + 126))) then
      v400.AssemblyAngularVelocity=Vector3.zero;
      break;
    end
  end
end
end
);
end
local function v69(v402) if ( not v402 or not v402.Parent) then
  return false;
end
if v5:HasTag(v402,"ShopItem") then
  return false;
end
if v402:IsA("Tool") then
  return false;
end
local v403=string.lower(tostring(v402:GetAttribute("Class") or "" ));
if ((v403=="pickaxe") or (v403=="sword") or (v403=="gun") or (v403=="armor")) then
  return false;
end
local v404=v402:GetAttribute("Fuel");
if ((typeof(v404)=="number") and (v404>(0 -0))) then
  return true;
end
local v405=tostring(v402:GetAttribute("Category") or "" );
if ((v405=="Corpse") or (v405=="Fuel")) then
  return true;
end
local v406=v402.Name;
if ((v406=="GasCan") or (v406=="Ore_Coal") or (v406=="Ore_VoidCoal") or (v406=="PropaneTank")) then
  return true;
end
return false;
end
local function v70(v407) local v408=v66();
if ( not v408 or not v407 or not v407.Parent) then
  return false;
end
local v409=v67(v408);
v68(v407,v409);
task.wait(0.08 + 0 );
v68(v407,v408.CFrame);
task.wait(0.08 + 0 );
local v410=false;
if v15.DragService then
  v410=pcall(function() v15.DragService:Request(v407);
  task.wait(0.12 -0 );
  v68(v407,v408.CFrame);
  task.wait(0.1);
  v15.DragService:Cancel();
end
) or v410 ;
end
if v15.InteractionService then
  v410=pcall(function() v15.InteractionService:Interact(v407);
end
) or v410 ;
end
return v410;
end
local function v71(v411) if ( not v411 or not v411:IsA("Tool") or v40(v411)) then
  return false;
end
local v412=v411:GetAttribute("Fuel");
if ((typeof(v412)=="number") and (v412>(1413 -(1233 + 180)))) then
  return true;
end
local v413=tostring(v411:GetAttribute("Category") or "" );
if ((v413=="Fuel") or (v413=="Corpse")) then
  return true;
end
local v414=v411.Name;
if ((v414=="GasCan") or (v414=="Ore_Coal") or (v414=="Ore_VoidCoal") or (v414=="PropaneTank") or (v414=="Stool")) then
  return true;
end
return false;
end
local function v72(v415) local v416=v4:FindFirstChild("Drill");
if ( not v416 or not v15.DragService) then
  return 0 -0 ;
end
local v417=tonumber(v416:GetAttribute("Fuel")) or 0 ;
local v418=math.max(tonumber(v416:GetAttribute("MaxFuel")) or (1069 -(522 + 447)) ,1422 -(107 + 1314) );
local v419=math.clamp((tonumber(v13.fuelThreshold) or (40 + 45))/(304 -204) ,0.1 + 0 ,0.99 -0 );
if ( not v415 and (v417>=(v418 * v419))) then
  return 0;
end
local v420=v4:FindFirstChild("Items");
if not v420 then
  return 0 -0 ;
end
local v421=v24();
local v422=v66();
local v423=(v421 and v421.Position) or (v422 and v422.Position) or Vector3.zero ;
local v424=math.clamp(tonumber(v13.fuelRange) or (3110 -(716 + 1194)) ,503 -(342 + 61) ,52 + 2948 );
local v425={};
for v764,v765 in ipairs(v420:GetChildren()) do
  if v69(v765) then
    local v996=v29(v765);
    if v996 then
      local v1219=(v996-v423).Magnitude;
      if (v1219<=v424) then
        table.insert(v425,{item=v765,dist=v1219});
      end
    end
  end
end
table.sort(v425,function(v766,v767) return v766.dist<v767.dist ;
end
);
local v426=0 + 0 ;
for v768,v769 in ipairs(v425) do
  if not v19() then
    break;
  end
  v417=tonumber(v416:GetAttribute("Fuel")) or (503 -(74 + 429)) ;
  if (v417>=(v418 * (0.98 + 0))) then
    break;
  end
  if (v769.item and v769.item.Parent) then
    if v70(v769.item) then
      v426+=(3 -2)
    end
    task.wait(0.18 -0 );
  end
end
v417=tonumber(v416:GetAttribute("Fuel")) or (0 -0) ;
if ((v417<(v418 * (0.98 + 0))) and v422) then
  for v997=2 -1 ,20 do
    if not v19() then
      break;
    end
    v417=tonumber(v416:GetAttribute("Fuel")) or (0 + 0) ;
    if (v417>=(v418 * (0.98 -0))) then
      break;
    end
    local v998=nil;
    local v999=v23();
    local v1000=v9 and v9:FindFirstChildOfClass("Backpack") ;
    for v1092,v1093 in ipairs({v999,v1000}) do
      if v1093 then
        for v1346,v1347 in ipairs(v1093:GetChildren()) do
          if v71(v1347) then
            v998=v1347;
            break;
          end
        end
      end
      if v998 then
        break;
      end
    end
    if not v998 then
      break;
    end
    local v1001={};
    for v1094,v1095 in ipairs(v420:GetChildren()) do
      v1001[v1095]=true;
    end
    if not v41(v998) then
      break;
    end
    task.wait(778.15 -(454 + 324) );
    local v1002=nil;
    for v1097,v1098 in ipairs(v420:GetChildren()) do
      if ( not v1001[v1098] and v69(v1098)) then
        v1002=v1098;
        break;
      end
    end
    if (v1002 and v1002.Parent) then
      if v70(v1002) then
        v426+=(1 + 0)
      end
    end
    task.wait(0.18 + 0 );
  end
end
return v426;
end
local function v73() local v427=0 -0 ;
while true do
  if (v427==(17 -(12 + 5))) then
    v20("autoFuel");
    if not v13.autoFuel then
      return;
    end
    v427=1 + 0 ;
  end
  if (v427==(385 -(328 + 56))) then
    v13.connections.autoFuel=v3.Heartbeat:Connect(function() local v1099=0 + 0 ;
    while true do
      if (v1099==(513 -(433 + 79))) then
        v13.lastFuelTick=tick();
        v13.fuelBusy=true;
        v1099=1 + 1 ;
      end
      if (v1099==(4 -2)) then
        task.spawn(function() local v1401=0 -0 ;
        while true do
          if (v1401==(0 + 0)) then
            pcall(v72,false);
            v13.fuelBusy=false;
            break;
          end
        end
      end
      );
      break;
    end
    if (v1099==(1093 -(277 + 816))) then
      if ( not v19() or not v13.autoFuel) then
        v20("autoFuel");
        return;
      end
      if (v13.fuelBusy or ((tick() -(v13.lastFuelTick or (0 + 0)))<(4.2 -3))) then
        return;
      end
      v1099=1184 -(1058 + 125) ;
    end
  end
end
);
break;
end
end
end
local function v74() v13.activeMode="None";
v13.routePaused=false;
v13.holdPos=nil;
v13.holdLookAt=nil;
v13.inDungeon=false;
v20("routeGlide");
v20("farmWorker");
v27(false);
if not v13.noclip then
  v26(false);
end
v13.lastStatus="Idle";
end
local function v75(v434) v74();
if (game.PlaceId~=v12) then
  local v908=0 -0 ;
  while true do
    if (v908==0) then
      if v16 then
        v16:Notify("Please enter the mining map first!",1 + 3 );
      end
      return;
    end
  end
end
local v435=v24();
if v435 then
  v13.startPosSaved=v435.Position;
end
v13.activeMode=v434;
v13.lastStatus="Running: " .. v434 ;
v65(v434);
v13.connections.farmWorker=task.spawn(function() while v19() and (v13.activeMode==v434) do
  local v911,v912=pcall(function() local v1004=975 -(815 + 160) ;
  local v1005;
  while true do
    if (v1004==(906 -(76 + 829))) then
      if not v1005 then
        return;
      end
      if (v434=="LootFarm") then
        local v1402=0;
        local v1403;
        while true do
          if (v1402==(4 -3)) then
            if (v13.enterDungeons and not v33()) then
              local v1550,v1551=v53(v1005.Position,1690 -790 );
              if (v1550 and v1551 and v54(v1550,false)) then
                v55(v1550,v1551);
                return;
              end
            end
            break;
          end
          if (v1402==(0 -0)) then
            v1403=v51(v13.lootRange,false,18 + 12 );
            if ((v1403>(0 + 0)) and v34()) then
              local v1552=0 + 0 ;
              while true do
                if (v1552==(0 -0)) then
                  v47(false);
                  return;
                end
              end
            end
            v1402=2 -1 ;
          end
        end
      elseif (v434=="ScrapFarm") then
        local v1486=v51(v13.lootRange,true,1928 -(41 + 1857) );
        if ((v1486>(0 + 0)) and v33()) then
          local v1532=1893 -(1222 + 671) ;
          local v1533;
          while true do
            if (v1532==(2 -1)) then
              v47(true);
              v13.dumpMode=v1533;
              break;
            end
            if (v1532==(1470 -(1219 + 251))) then
              v1533=v13.dumpMode;
              v13.dumpMode="Dump on Shredder";
              v1532=1 -0 ;
            end
          end
        end
      elseif (v434=="OreFarm") then
        local v1534=1182 -(229 + 953) ;
        local v1535;
        local v1536;
        local v1537;
        while true do
          if (v1534==(1671 -(1231 + 440))) then
            if v13.oreJoinMines then
              local v1573,v1574=v62(v1005.Position,2674 -(1111 + 663) );
              if (v1573 and v1574) then
                local v1588=0;
                while true do
                  if (v1588==(1579 -(874 + 705))) then
                    v64(v1573,v1574);
                    return;
                  end
                end
              end
            end
            v1535,v1536,v1537=v61(v1005.Position,210 + 1290 );
            v1534=1 + 0 ;
          end
          if (v1534==(2 -1)) then
            if (v1535 and v1536) then
              v63(v1535,v1536,v1537);
              if (v13.oreCollectDrops and v34()) then
                v47(false);
              end
            end
            break;
          end
        end
      end
      break;
    end
    if (v1004==(0 + 0)) then
      if v34() then
        v47(false);
        return;
      end
      v1005=v24();
      v1004=3 -2 ;
    end
  end
end
);
if not v911 then
  v13.routePaused=false;
  v13.holdPos=nil;
  v13.holdLookAt=nil;
  v13.lastStatus="Err: " .. tostring(v912):sub(1 -0 ,2 + 58 ) ;
end
task.wait(679.15 -(642 + 37) );
end
end
);
end
local function v76(v439) local v440=math.max(tonumber(v13.auraInterval) or (0.35 + 0) ,0.15 -0 );
if not v13.syncServerSwing then
  return v440;
end
local v441=(v439 and tonumber(v439:GetAttribute("AttackSpeed"))) or nil ;
if (v441 and (v441>(0.2 + 0)) and (v441<=(25 -15))) then
  return math.clamp(((1 + 0)/v441) * (454.85 -(233 + 221)) ,0.18 -0 ,0.65 + 0 );
end
return v440;
end
local function v77() if not v13._auraUnderActive then
  return;
end
v13._auraUnderActive=false;
v13._auraTarget=nil;
local v444=v24();
if v444 then
  local v913=1541 -(718 + 823) ;
  local v914;
  while true do
    if (v913==(1 + 0)) then
      v444.AssemblyLinearVelocity=Vector3.zero;
      break;
    end
    if (v913==(805 -(266 + 539))) then
      v914=v13._auraReturnPos;
      if v914 then
        v444.CFrame=CFrame.new(v444.Position.X,math.max(v914.Y + (5 -3) ,v444.Position.Y + (tonumber(v13.auraUnderDepth) or (1234 -(636 + 589))) + (6 -3) ),v444.Position.Z);
      else
        v444.CFrame=CFrame.new(v444.Position + Vector3.new(0 -0 ,(tonumber(v13.auraUnderDepth) or (8 + 1)) + 2 + 1 ,1015 -(657 + 358) ) );
      end
      v913=2 -1 ;
    end
  end
end
v13._auraReturnPos=nil;
if not v13.noclip then
  v26(false);
end
end
local function v78() v20("killAura");
v20("killAuraUnder");
if not v13.killAura then
  local v915=0 + 0 ;
  while true do
    if (v915==(0 -0)) then
      v77();
      return;
    end
  end
end
v13.connections.killAuraUnder=v3.RenderStepped:Connect(function() if ( not v19() or not v13.killAura) then
  v20("killAuraUnder");
  v77();
  return;
end
if ( not v13.auraUnderground or (v13.activeMode~="None") or v13.holdPos) then
  local v1006=1187 -(1151 + 36) ;
  while true do
    if (v1006==0) then
      if v13._auraUnderActive then
        v77();
      end
      return;
    end
  end
end
local v770=v13._auraTarget;
local v771=v770 and v770.Parent and v770:FindFirstChildOfClass("Humanoid") ;
local v772=v770 and v770.Parent and (v770:FindFirstChild("HumanoidRootPart") or v770:FindFirstChild("Head") or v770.PrimaryPart or v770:FindFirstChildWhichIsA("BasePart")) ;
local v773=v24();
if ( not v773 or not v770 or not v771 or (v771.Health<=(0 + 0)) or not v772) then
  local v1007=0 + 0 ;
  while true do
    if (v1007==(0 -0)) then
      if v13._auraUnderActive then
        v77();
      end
      return;
    end
  end
end
if not v13._auraUnderActive then
  v13._auraReturnPos=v773.Position;
  v13._auraUnderActive=true;
end
v26(true);
local v774=math.clamp(tonumber(v13.auraUnderDepth) or (1841 -(1552 + 280)) ,839 -(64 + 770) ,13 + 5 );
local v775=Vector3.new(v772.Position.X,v772.Position.Y-v774 ,v772.Position.Z);
v773.AssemblyLinearVelocity=Vector3.zero;
v773.AssemblyAngularVelocity=Vector3.zero;
v773.CFrame=CFrame.lookAt(v775,v772.Position);
end
);
v13.connections.killAura=task.spawn(function() while v19() and v13.killAura do
  local v916=0 + 0 ;
  while true do
    if (v916==(0 -0)) then
      pcall(function() local v1281=v24();
      if not v1281 then
        return;
      end
      local v1282=v13._auraReturnPos or v1281.Position ;
      local v1283,v1284=nil,v13.auraRange;
      local v1285={};
      local v1286={};
      local function v1287(v1352) local v1353=93 -(86 + 7) ;
      local v1354;
      local v1355;
      while true do
        if (v1353==(6 -3)) then
          if (v1355 and (v1355.Health>(0 + 0))) then
            local v1538=1243 -(157 + 1086) ;
            local v1539;
            while true do
              if (v1538==(0 -0)) then
                v1539=v1352:FindFirstChild("HumanoidRootPart") or v1352:FindFirstChild("Head") or v1352:FindFirstChildWhichIsA("BasePart") ;
                if v1539 then
                  local v1575=0 -0 ;
                  local v1576;
                  while true do
                    if ((0 -0)==v1575) then
                      v1576=(v1539.Position-v1282).Magnitude;
                      if (v1576<=v13.auraRange) then
                        table.insert(v1285,v1352);
                        if (v1576<v1284) then
                          v1284=v1576;
                          v1283=v1352;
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
        if (v1353==(1 -0)) then
          if v1:GetPlayerFromCharacter(v1352) then
            return;
          end
          v1354=string.lower(tostring(v1352:GetAttribute("RealName") or v1352.Name or "" ));
          v1353=2 + 0 ;
        end
        if (v1353==(0 + 0)) then
          if ( not v1352 or not v1352:IsA("Model") or v1286[v1352]) then
            return;
          end
          v1286[v1352]=true;
          v1353=820 -(599 + 220) ;
        end
        if (v1353==(3 -1)) then
          if (v1354:find("companion",1 + 0 ,true) or v1354:find("merchant",1 -0 ,true) or v1354:find("trader",1 + 0 ,true)) then
            return;
          end
          v1355=v1352:FindFirstChildOfClass("Humanoid");
          v1353=1934 -(1813 + 118) ;
        end
      end
    end
    local v1288=v4:FindFirstChild("Npc");
    if v1288 then
      for v1457,v1458 in ipairs(v1288:GetChildren()) do
        v1287(v1458);
      end
    end
    for v1356,v1357 in ipairs(v5:GetTagged("NpcManager")) do
      local v1358=(v1357:IsA("Model") and v1357) or v1357:FindFirstAncestorOfClass("Model") ;
      if v1358 then
        v1287(v1358);
      end
    end
    v13._auraTarget=v1283;
    if not v1283 then
      if v13._auraUnderActive then
        v77();
      end
      return;
    end
    local v1290=nil;
    if (v15.ToolService and v15.ToolService.Update) then
      local v1404=v23();
      local v1405=v1404 and v1404:FindFirstChildOfClass("Tool") ;
      v1290=v1405;
      if v1405 then
        local v1488=0 + 0 ;
        while true do
          if (v1488==0) then
            pcall(function() if (v1405:GetAttribute("Range")~=nil) then
              v1405:SetAttribute("Range",31217 -(841 + 376) );
            end
          end
          );
          pcall(function() v1405:Activate();
        end
        );
        break;
      end
    end
  end
  v56();
  local v1406=(( #v1285>(0 -0)) and v1285) or {v1283} ;
  v15.ToolService.Update:Fire({"Swing",v1406});
end
v13._lastAuraWait=v76(v1290);
end
);
task.wait(v13._lastAuraWait or math.max(tonumber(v13.auraInterval) or (859.35 -(464 + 395)) ,0.15 -0 ) );
break;
end
end
end
v77();
end
);
end
local function v79(v448) local v449=0 + 0 ;
local v450;
local v451;
while true do
  if (v449==(0 + 0)) then
    if ( not v448 or not v448:IsA("Tool")) then
      return false;
    end
    v450=string.lower(tostring(v448:GetAttribute("Class") or "" ));
    v449=3 -2 ;
  end
  if (v449==(838 -(467 + 370))) then
    v451=string.lower(v448.Name);
    return (v448:GetAttribute("Ammo")~=nil) or (v450=="gun") or (v451:find("rifle",2 -1 ,true)~=nil) or (v451:find("shotgun",1 -0 ,true)~=nil) or (v451:find("revolver",1,true)~=nil) or (v451:find("pistol",1 + 0 ,true)~=nil) or (v451:find("rpg",2 -1 ,true)~=nil) or (v451:find("blackhole",950 -(438 + 511) ,true)~=nil) ;
  end
end
end
local function v80(v452) local v453=0 -0 ;
local v454;
local v455;
while true do
  if (v453==(1070 -(728 + 340))) then
    if (v455 and v455:IsA("ValueBase") and (typeof(v455.Value)=="number")) then
      return v455.Value;
    end
    return nil;
  end
  if (v453==(0 + 0)) then
    if not v452 then
      return nil;
    end
    v454=v452:GetAttribute("Ammo");
    v453=1791 -(816 + 974) ;
  end
  if (v453==(2 -1)) then
    if (typeof(v454)=="number") then
      return v454;
    end
    v455=v452:FindFirstChild("Ammo");
    v453=7 -5 ;
  end
end
end
local function v81(v456) if (v13._isReloading or not v456) then
  return false;
end
v13._isReloading=true;
task.spawn(function() local v780=339 -(163 + 176) ;
local v781;
local v782;
while true do
  if (v780==(522 -(150 + 370))) then
    v782=os.clock();
    while v19() and ((os.clock() -v782)<v781) do
      local v1223=v80(v456);
      if ((v1223~=nil) and (v1223>0)) then
        break;
      end
      task.wait(1282.03 -(74 + 1208) );
    end
    v780=7 -4 ;
  end
  if (v780==3) then
    v13._isReloading=false;
    break;
  end
  if (v780==(1811 -(1564 + 246))) then
    if not v13.fastReload then
      pcall(function() local v1359=game:GetService("VirtualInputManager");
      if v1359 then
        local v1459=345 -(124 + 221) ;
        while true do
          if (v1459==1) then
            v1359:SendKeyEvent(false,Enum.KeyCode.R,false,game);
            break;
          end
          if (0==v1459) then
            v1359:SendKeyEvent(true,Enum.KeyCode.R,false,game);
            task.wait(0.05 -0 );
            v1459=1 + 0 ;
          end
        end
      end
    end
    );
  end
  v781=(v13.fastReload and (390.18 -(14 + 376))) or (1.5 -0) ;
  v780=2 + 0 ;
end
if (v780==(46 -(45 + 1))) then
  pcall(function() if (v15.ToolService and v15.ToolService.Update) then
    local v1360=0 + 0 ;
    while true do
      if (v1360==(1990 -(1282 + 708))) then
        v15.ToolService.Update:Fire({"Reload",v456});
        v15.ToolService.Update:Fire({"Reload"});
        break;
      end
    end
  end
end
);
pcall(function() if v14 then
  local v1361=78 -(23 + 55) ;
  local v1362;
  while true do
    if (v1361==(1170 -(943 + 227))) then
      v1362=v14.GetController("ToolController");
      if (v1362 and v1362.ActiveTool) then
        local v1540=0 -0 ;
        local v1541;
        while true do
          if ((1632 -(1539 + 92))==v1540) then
            if (type(v1541.Reload)=="function") then
              v1541:Reload();
            elseif (type(v1541.reload)=="function") then
              v1541:reload();
            end
            break;
          end
          if (v1540==(0 + 0)) then
            v1541=v1362.ActiveTool;
            if v13.fastReload then
              local v1577=0 + 0 ;
              while true do
                if (v1577==(0 -0)) then
                  if (v1541.ReloadTime~=nil) then
                    v1541.ReloadTime=0 + 0 ;
                  end
                  if (v1541.ReloadDuration~=nil) then
                    v1541.ReloadDuration=901 -(652 + 249) ;
                  end
                  v1577=258 -(212 + 45) ;
                end
                if ((2 -1)==v1577) then
                  if (v1541.Reloading~=nil) then
                    v1541.Reloading=false;
                  end
                  if (v1541._reloading~=nil) then
                    v1541._reloading=false;
                  end
                  break;
                end
              end
            end
            v1540=1;
          end
        end
      end
      break;
    end
  end
end
end
);
v780=1869 -(708 + 1160) ;
end
end
end
);
return true;
end
local function v82(v458) if ( not v458 or not v79(v458)) then
  return;
end
local v459=v13.zeroSpread==true ;
local v460=v13.fastReload==true ;
if ( not v459 and not v460) then
  return;
end
pcall(function() if v459 then
  local v1011=0 -0 ;
  while true do
    if (v1011==(3 -1)) then
      if (v458:GetAttribute("MaxSpread")~=nil) then
        v458:SetAttribute("MaxSpread",1667 -(586 + 1081) );
      end
      break;
    end
    if (v1011==(27 -(10 + 17))) then
      if (v458:GetAttribute("Spread")~=nil) then
        v458:SetAttribute("Spread",0 + 0 );
      end
      if (v458:GetAttribute("Inaccuracy")~=nil) then
        v458:SetAttribute("Inaccuracy",0);
      end
      v1011=1733 -(1400 + 332) ;
    end
    if (v1011==(1 -0)) then
      if (v458:GetAttribute("Recoil")~=nil) then
        v458:SetAttribute("Recoil",1908 -(242 + 1666) );
      end
      if (v458:GetAttribute("MinSpread")~=nil) then
        v458:SetAttribute("MinSpread",0 + 0 );
      end
      v1011=1 + 1 ;
    end
  end
end
if v460 then
  local v1012=0 + 0 ;
  while true do
    if (v1012==(942 -(850 + 90))) then
      if (v458:GetAttribute("BulletSpeed")~=nil) then
        v458:SetAttribute("BulletSpeed",17512 -7513 );
      end
      break;
    end
    if (v1012==(1390 -(360 + 1030))) then
      if (v458:GetAttribute("ReloadTime")~=nil) then
        v458:SetAttribute("ReloadTime",0 + 0 );
      end
      if (v458:GetAttribute("ReloadDuration")~=nil) then
        v458:SetAttribute("ReloadDuration",0 + 0 );
      end
      v1012=1 + 0 ;
    end
    if (v1012==(2 -1)) then
      if (v458:GetAttribute("ReloadSpeed")~=nil) then
        v458:SetAttribute("ReloadSpeed",0 -0 );
      end
      if (v458:GetAttribute("ReloadCooldown")~=nil) then
        v458:SetAttribute("ReloadCooldown",0);
      end
      v1012=592 -(563 + 27) ;
    end
  end
end
end
);
pcall(function() for v917,v918 in ipairs(v458:GetDescendants()) do
  if (v918:IsA("NumberValue") or v918:IsA("IntValue")) then
    local v1105=string.lower(v918.Name);
    if (v459 and (v1105:find("spread",1,true) or v1105:find("inaccuracy",3 -2 ,true) or v1105:find("recoil",1662 -(909 + 752) ,true))) then
      v918.Value=1223 -(109 + 1114) ;
    elseif (v460 and (v1105:find("reload",1,true))) then
      v918.Value=0 -0 ;
    end
  end
end
end
);
pcall(function() if v14 then
  local v1013=v14.GetController("ToolController");
  if (v1013 and v1013.ActiveTool and (typeof(v1013.ActiveTool)=="table")) then
    local v1224=v1013.ActiveTool;
    if v459 then
      if (v1224.Spread~=nil) then
        v1224.Spread=0 + 0 ;
      end
      if (v1224.MinSpread~=nil) then
        v1224.MinSpread=242 -(6 + 236) ;
      end
      if (v1224.MaxSpread~=nil) then
        v1224.MaxSpread=0 + 0 ;
      end
      if (v1224.Inaccuracy~=nil) then
        v1224.Inaccuracy=0 + 0 ;
      end
      if (v1224.CurrentSpread~=nil) then
        v1224.CurrentSpread=0 -0 ;
      end
      if (v1224.SpreadAngle~=nil) then
        v1224.SpreadAngle=Vector2.new(0 -0 ,0 -0 );
      end
      if (v1224.Recoil~=nil) then
        v1224.Recoil=1133 -(1076 + 57) ;
      end
    end
    if v460 then
      if (v1224.ReloadTime~=nil) then
        v1224.ReloadTime=0 + 0 ;
      end
      if (v1224.ReloadDuration~=nil) then
        v1224.ReloadDuration=0 + 0 ;
      end
      if (v1224.ReloadSpeed~=nil) then
        v1224.ReloadSpeed=0 -0 ;
      end
      if (v1224.BulletSpeed~=nil) then
        v1224.BulletSpeed=9677 + 322 ;
      end
    end
    for v1293,v1294 in ipairs({"Config","_config"}) do
      local v1295=0 + 0 ;
      local v1296;
      while true do
        if (v1295==(0 + 0)) then
          v1296=v1224[v1294];
          if (typeof(v1296)=="table") then
            if v459 then
              if (v1296.Spread~=nil) then
                v1296.Spread=0 + 0 ;
              end
              if (v1296.MinSpread~=nil) then
                v1296.MinSpread=407 -(174 + 233) ;
              end
              if (v1296.MaxSpread~=nil) then
                v1296.MaxSpread=0 -0 ;
              end
              if (v1296.Inaccuracy~=nil) then
                v1296.Inaccuracy=297 -(90 + 207) ;
              end
              if (v1296.SpreadAngle~=nil) then
                v1296.SpreadAngle=0;
              end
            end
            if v460 then
              local v1553=0 -0 ;
              while true do
                if (v1553==(0 + 0)) then
                  if (v1296.ReloadTime~=nil) then
                    v1296.ReloadTime=1174 -(663 + 511) ;
                  end
                  if (v1296.ReloadDuration~=nil) then
                    v1296.ReloadDuration=0 + 0 ;
                  end
                  v1553=1 + 0 ;
                end
                if (v1553==(1 + 0)) then
                  if (v1296.ReloadSpeed~=nil) then
                    v1296.ReloadSpeed=0 -0 ;
                  end
                  if (v1296.BulletSpeed~=nil) then
                    v1296.BulletSpeed=6055 + 3944 ;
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
local function v83(v461) local v462=0 -0 ;
local v463;
while true do
  if (v462==(2 -1)) then
    if (v463:find("iron",1 + 0 ,true) or v463:find("stone",1 -0 ,true) or v463:find("golem",1 + 0 ,true) or v463:find("rock",1 + 0 ,true) or v463:find("metal",723 -(478 + 244) ,true) or v463:find("armor",1919 -(1177 + 741) ,true)) then
      return true;
    end
    for v1106,v1107 in ipairs(v461:GetDescendants()) do
      if v1107:IsA("BasePart") then
        local v1297=517 -(440 + 77) ;
        local v1298;
        while true do
          if (v1297==(0 -0)) then
            v1298=v1107.Material;
            if ((v1298==Enum.Material.Metal) or (v1298==Enum.Material.CorrodedMetal) or (v1298==Enum.Material.DiamondPlate) or (v1298==Enum.Material.Rock) or (v1298==Enum.Material.Slate) or (v1298==Enum.Material.Granite)) then
              return true;
            end
            break;
          end
        end
      end
    end
    v462=1 + 1 ;
  end
  if (v462==(7 -5)) then
    return false;
  end
  if (v462==(0 -0)) then
    if not v461 then
      return false;
    end
    v463=string.lower(tostring(v461:GetAttribute("RealName") or "" ) .. " " .. tostring(v461.Name or "" ) );
    v462=1557 -(655 + 901) ;
  end
end
end
local function v84(v464) local v465=0;
local v466;
while true do
  if ((109 -(96 + 13))==v465) then
    if not v464 then
      return nil;
    end
    if v464:IsA("BasePart") then
      return v464;
    end
    v465=1922 -(962 + 959) ;
  end
  if (v465==(2 -1)) then
    v466=v464:FindFirstChild("Head") or v464:FindFirstChild("head") or v464:FindFirstChild("Face") ;
    if (v466 and v466:IsA("BasePart")) then
      return v466;
    end
    v465=1 + 1 ;
  end
  if (v465==(2 + 0)) then
    return v464.PrimaryPart or v464:FindFirstChild("HumanoidRootPart") or v464:FindFirstChildWhichIsA("BasePart",true) ;
  end
end
end
local function v85(v467,v468) if ( not v467 or not v467.Parent) then
  return true;
end
local v469=v24();
if not v469 then
  return true;
end
v468=v468 or (v469.Position + Vector3.new(0 + 0 ,3.5 -2 ,0 -0 )) ;
local v470=v467.Position;
local v471=v470-v468 ;
local v472=v471.Magnitude;
if (v472<(1446.5 -(695 + 750))) then
  return false;
end
local v473=RaycastParams.new();
v473.FilterType=Enum.RaycastFilterType.Exclude;
local v476={};
local v477=v23();
if v477 then
  table.insert(v476,v477);
end
local v478=v467:FindFirstAncestorOfClass("Model");
if v478 then
  table.insert(v476,v478);
end
local v479=v4:FindFirstChild("Items");
if v479 then
  table.insert(v476,v479);
end
v473.FilterDescendantsInstances=v476;
v473.IgnoreWater=true;
local v482=v468;
local v483=v471;
for v783=3 -2 ,2 + 2 do
  local v784=v4:Raycast(v482,v483,v473);
  if ( not v784 or not v784.Instance) then
    return false;
  end
  local v785=v784.Instance;
  if ((v478 and v785:IsDescendantOf(v478)) or (v477 and v785:IsDescendantOf(v477))) then
    return false;
  end
  if (v785.CanCollide and (v785.Transparency<(0.8 -0)) and not v785:IsA("Accessory")) then
    return true;
  end
  table.insert(v476,v785);
  v473.FilterDescendantsInstances=v476;
  if ((v784.Position-v468).Magnitude>=(v472-(0.5 -0))) then
    return false;
  end
  v482=v784.Position + (v471.Unit * (351.1 -(285 + 66))) ;
  v483=v470-v482 ;
end
return false;
end
local function v86(v484) local v485=v24();
if not v485 then
  return {};
end
local v486=v485.Position;
local v487,v488={},{};
local function v489(v787) if ( not v787 or not v787:IsA("Model") or v488[v787]) then
  return;
end
v488[v787]=true;
if v1:GetPlayerFromCharacter(v787) then
  return;
end
local v789=string.lower(tostring(v787:GetAttribute("RealName") or v787.Name or "" ));
if (v789:find("companion",924 -(826 + 97) ,true) or v789:find("merchant",2 -1 ,true) or v789:find("trader",1311 -(682 + 628) ,true)) then
  return;
end
local v790=v787:FindFirstChildOfClass("Humanoid");
if ( not v790 or (v790.Health<=(0 + 0))) then
  return;
end
local v791=v84(v787);
if not v791 then
  return;
end
local v792=(v791.Position-v486).Magnitude;
if (v792<=v484) then
  table.insert(v487,{mob=v787,dist=v792});
end
end
local v490=v4:FindFirstChild("Npc");
if v490 then
  for v1014,v1015 in ipairs(v490:GetChildren()) do
    v489(v1015);
  end
end
for v793,v794 in ipairs(v5:GetTagged("NpcManager")) do
  local v795=(v794:IsA("Model") and v794) or v794:FindFirstAncestorOfClass("Model") ;
  if v795 then
    v489(v795);
  end
end
table.sort(v487,function(v796,v797) return v796.dist<v797.dist ;
end
);
local v491={};
for v798,v799 in ipairs(v487) do
  table.insert(v491,v799.mob);
end
return v491;
end
local function v87(v492,v493) local v494=0 -0 ;
local v495;
local v496;
local v497;
local v498;
local v499;
local v500;
local v501;
local v502;
local v503;
local v504;
local v505;
local v506;
while true do
  if (v494==(305 -(176 + 123))) then
    if string.lower(v492.Name):find("shotgun",1 + 0 ,true) then
      local v1225=0 + 0 ;
      local v1226;
      local v1227;
      while true do
        if ((270 -(239 + 30))==v1225) then
          v1227={};
          for v1473=1 + 0 ,v1226 do
            table.insert(v1227,{Start=v505,EndPos=v501,HeadShot=v499});
          end
          v1225=2 + 0 ;
        end
        if (v1225==(0 + 0)) then
          v1226=v492:GetAttribute("Pellets") or v492:GetAttribute("PelletCount") or v492:GetAttribute("Bullets") or v492:GetAttribute("Count") or (13 -5) ;
          v1226=math.clamp(tonumber(v1226) or (24 -16) ,319 -(306 + 9) ,55 -39 );
          v1225=1 + 0 ;
        end
        if (v1225==(2 + 0)) then
          pcall(function() v15.ToolService.Update:Fire({"Shoot",v1227});
        end
        );
        return #v1227;
      end
    end
  end
  pcall(function() v15.ToolService.Update:Fire({"Shoot",v500,v499,v505,v501,v506});
end
);
return 1 + 0 ;
end
if (v494==(0 + 0)) then
  v495=v24();
  if ( not v495 or ( #v493==(0 + 0)) or not (v15.ToolService and v15.ToolService.Update)) then
    return 52 -(33 + 19) ;
  end
  v496=v495.Position + Vector3.new(0,1.5 + 0 ,0) ;
  v494=2 -1 ;
end
if (v494==(2 + 1)) then
  v499=v13.headshotOnly~=false ;
  v500=(v499 and v84(v498)) or v498:FindFirstChild("HumanoidRootPart") or v84(v498) ;
  if not v500 then
    return 0;
  end
  v494=4;
end
if (v494==(9 -4)) then
  v504=((v503>(0.01 + 0)) and (v502/v503)) or Vector3.new(689 -(586 + 103) ,0 + 0 , -(2 -1)) ;
  v505=(v13.bulletWarp and (v501-(v504 * (1488.5 -(1309 + 179))))) or v496 ;
  v506=(v13.bulletWarp and 0.5) or v503 ;
  v494=5 + 1 ;
end
if (v494==(1 -0)) then
  v497={};
  for v1108,v1109 in ipairs(v493) do
    if not (v13.ignoreIronMobs and v83(v1109)) then
      local v1299=v84(v1109);
      if (v1299 and not (v13.wallCheck and v85(v1299,v496))) then
        table.insert(v497,v1109);
      end
    end
  end
  if ( #v497==(0 + 0)) then
    return 0 -0 ;
  end
  v494=2 + 0 ;
end
if (v494==(312 -(189 + 121))) then
  if (v13.autoReload and not v13._isReloading) then
    local v1228=v80(v492);
    if ((v1228~=nil) and (v1228<=(0 + 0))) then
      local v1363=1347 -(634 + 713) ;
      while true do
        if (v1363==(538 -(493 + 45))) then
          v81(v492);
          return 0;
        end
      end
    end
  end
  if (v13.zeroSpread or v13.fastReload) then
    v82(v492);
  end
  v498=v497[1 -0 ];
  v494=5 -2 ;
end
if (v494==(613 -(295 + 314))) then
  v501=v500.Position;
  v502=v501-v496 ;
  v503=v502.Magnitude;
  v494=12 -7 ;
end
end
end
local function v88() v20("autoShoot");
if not v13.autoShoot then
  return;
end
v13.connections.autoShoot=v3.Heartbeat:Connect(function() local v800=1962 -(1300 + 662) ;
local v801;
local v802;
local v803;
local v804;
local v805;
local v806;
while true do
  if ((9 -6)==v800) then
    if ( #v806==(1755 -(1178 + 577))) then
      return;
    end
    v13._lastShootTick=tick();
    v13._shootBusy=true;
    task.spawn(function() local v1229=0 + 0 ;
    while true do
      if (v1229==0) then
        pcall(function() v87(v804,v806);
      end
      );
      v13._shootBusy=false;
      break;
    end
  end
end
);
break;
end
if (v800==(2 -1)) then
  if not v802 then
    return;
  end
  v803=v23();
  v804=v803 and v803:FindFirstChildOfClass("Tool") ;
  if ( not v804 or not v79(v804)) then
    return;
  end
  v800=1407 -(851 + 554) ;
end
if (v800==(0 + 0)) then
  if ( not v19() or not v13.autoShoot) then
    v20("autoShoot");
    return;
  end
  v801=math.max(tonumber(v13.shootInterval) or (0.1 -0) ,0.05 + 0 );
  if (v13._shootBusy or v13._isReloading or ((tick() -(v13._lastShootTick or (0 -0)))<v801)) then
    return;
  end
  v802=v24();
  v800=960 -(114 + 845) ;
end
if (v800==(304 -(115 + 187))) then
  if (v13.zeroSpread or v13.fastReload) then
    v82(v804);
  end
  if (v13.autoReload and not v13._isReloading) then
    local v1300=0;
    local v1301;
    while true do
      if ((0 + 0)==v1300) then
        v1301=v80(v804);
        if ((v1301~=nil) and (v1301<=(0 + 0))) then
          v81(v804);
          return;
        end
        break;
      end
    end
  end
  v805=math.clamp(tonumber(v13.shootRange) or (1199 -(179 + 870)) ,118 -88 ,1461 -(160 + 1001) );
  v806=v86(v805);
  v800=7 -4 ;
end
end
end
);
end
local function v89(v508) local v509=0 + 0 ;
while true do
  if ((0 + 0)==v509) then
    if not v13._origLighting then
      v13._origLighting={Brightness=v6.Brightness,ClockTime=v6.ClockTime,FogEnd=v6.FogEnd,FogStart=v6.FogStart,GlobalShadows=v6.GlobalShadows,Ambient=v6.Ambient,OutdoorAmbient=v6.OutdoorAmbient,ExposureCompensation=v6.ExposureCompensation};
    end
    v13._origAtmosphere=v13._origAtmosphere or setmetatable({},{__mode="k"}) ;
    v509=1 -0 ;
  end
  if (v509==1) then
    if v508 then
      if (v6.Brightness~=(360.5 -(237 + 121))) then
        v6.Brightness=1.5 + 1 ;
      end
      if (v6.ClockTime~=(911 -(525 + 372))) then
        v6.ClockTime=26 -12 ;
      end
      if (v6.FogEnd~=(87828 + 12172)) then
        v6.FogEnd=328564 -228564 ;
      end
      if (v6.FogStart~=(142 -(96 + 46))) then
        v6.FogStart=777 -(643 + 134) ;
      end
      if (v6.GlobalShadows~=false) then
        v6.GlobalShadows=false;
      end
      v6.Ambient=Color3.fromRGB(65 + 115 ,180,431 -251 );
      v6.OutdoorAmbient=Color3.fromRGB(786 -606 ,668 -488 ,173 + 7 );
      if (v6.ExposureCompensation~=(0.2 -0)) then
        v6.ExposureCompensation=0.2 -0 ;
      end
      for v1302,v1303 in ipairs(v6:GetChildren()) do
        if v1303:IsA("Atmosphere") then
          if (v13._origAtmosphere[v1303]==nil) then
            v13._origAtmosphere[v1303]=v1303.Density;
          end
          if (v1303.Density~=(0 -0)) then
            v1303.Density=1420 -(1004 + 416) ;
          end
        end
      end
    else
      local v1233=v13._origLighting;
      if v1233 then
        pcall(function() v6.Brightness=v1233.Brightness;
        v6.ClockTime=v1233.ClockTime;
        v6.FogEnd=v1233.FogEnd;
        v6.FogStart=v1233.FogStart;
        v6.GlobalShadows=v1233.GlobalShadows;
        v6.Ambient=v1233.Ambient;
        v6.OutdoorAmbient=v1233.OutdoorAmbient;
        v6.ExposureCompensation=v1233.ExposureCompensation;
      end
      );
    end
    for v1304,v1305 in ipairs(v6:GetChildren()) do
      if (v1305:IsA("Atmosphere") and (v13._origAtmosphere[v1305]~=nil)) then
        v1305.Density=v13._origAtmosphere[v1305];
      end
    end
  end
  break;
end
end
end
local function v90() local v510=719 -(316 + 403) ;
while true do
  if (v510==(0 + 0)) then
    v20("freeFly");
    if not v13.freeFly then
      local v1234=v25();
      if v1234 then
        pcall(function() v1234.PlatformStand=false;
        local v1428=v1234:GetState();
        if ((v1428==Enum.HumanoidStateType.PlatformStanding) or (v1428==Enum.HumanoidStateType.Physics)) then
          v1234:ChangeState(Enum.HumanoidStateType.GettingUp);
        end
      end
      );
    end
    return;
  end
  v510=1940 -(337 + 1602) ;
end
if ((1518 -(1014 + 503))==v510) then
  v13.connections.freeFly=v3.RenderStepped:Connect(function(v1112) if ( not v19() or not v13.freeFly) then
    v20("freeFly");
    local v1306=v25();
    if v1306 then
      pcall(function() v1306.PlatformStand=false;
      local v1475=v1306:GetState();
      if ((v1475==Enum.HumanoidStateType.PlatformStanding) or (v1475==Enum.HumanoidStateType.Physics)) then
        v1306:ChangeState(Enum.HumanoidStateType.GettingUp);
      end
    end
    );
  end
  return;
end
if (v13.holdPos or ((v13.activeMode~="None") and not v13.routePaused)) then
  return;
end
local v1113=v24();
local v1114=v25();
local v1115=v4.CurrentCamera;
if ( not v1113 or not v1114 or not v1115) then
  return;
end
if v1113.Anchored then
  v1113.Anchored=false;
end
if not v1114.PlatformStand then
  v1114.PlatformStand=true;
end
local v1116=Vector3.zero;
if not v8:GetFocusedTextBox() then
  if v8:IsKeyDown(Enum.KeyCode.W) then
    v1116+=v1115.CFrame.LookVector
  end
  if v8:IsKeyDown(Enum.KeyCode.S) then
    v1116-=v1115.CFrame.LookVector
  end
  if v8:IsKeyDown(Enum.KeyCode.D) then
    v1116+=v1115.CFrame.RightVector
  end
  if v8:IsKeyDown(Enum.KeyCode.A) then
    v1116-=v1115.CFrame.RightVector
  end
  if v8:IsKeyDown(Enum.KeyCode.Space) then
    v1116+=Vector3.new(0,2 -1 ,0)
  end
  if (v8:IsKeyDown(Enum.KeyCode.LeftControl) or v8:IsKeyDown(Enum.KeyCode.LeftShift)) then
    v1116-=Vector3.new(0 + 0 ,1 + 0 ,0 -0 )
  end
end
local v1117=math.clamp(tonumber(v13.freeFlySpeed) or (57 + 23) ,7 + 13 ,1039 -739 );
v1113.AssemblyLinearVelocity=Vector3.zero;
v1113.AssemblyAngularVelocity=Vector3.zero;
if (v1116.Magnitude>(0.01 -0)) then
  local v1309=v1116.Unit * v1117 * math.min(v1112,0.05) ;
  local v1310=Vector3.new(v1115.CFrame.LookVector.X,0,v1115.CFrame.LookVector.Z);
  if (v1310.Magnitude>(0.01 -0)) then
    v1113.CFrame=CFrame.lookAt(v1113.Position + v1309 ,v1113.Position + v1309 + v1310.Unit );
  else
    v1113.CFrame=v1113.CFrame + v1309 ;
  end
end
end
);
break;
end
end
end
local function v91() v20("utility");
v20("walkSpeedLock");
v20("walkSpeedProp");
v20("noclipStepped");
local function v511(v807) local v808=v23();
local v809=v808 and v808:FindFirstChildOfClass("Humanoid") ;
local v810=v808 and v808:FindFirstChild("HumanoidRootPart") ;
if not v809 then
  return;
end
if v13.walkSpeedEnabled then
  local v1021=math.clamp(tonumber(v13.walkSpeed) or (3 + 37) ,31 -15 ,8 + 142 );
  if (v809.WalkSpeed~=v1021) then
    v809.WalkSpeed=v1021;
  end
  if (v13._wsHum~=v809) then
    local v1236=0 -0 ;
    while true do
      if (v1236==(1 -0)) then
        v13.connections.walkSpeedProp=v809:GetPropertyChangedSignal("WalkSpeed"):Connect(function() if (v19() and v13.walkSpeedEnabled) then
          local v1518=0 -0 ;
          local v1519;
          while true do
            if ((17 -(12 + 5))==v1518) then
              v1519=math.clamp(tonumber(v13.walkSpeed) or (155 -115) ,33 -17 ,318 -168 );
              if (v809.WalkSpeed~=v1519) then
                v809.WalkSpeed=v1519;
              end
              break;
            end
          end
        end
      end
      );
      break;
    end
    if (v1236==(1801 -(1070 + 731))) then
      v13._wsHum=v809;
      v20("walkSpeedProp");
      v1236=1;
    end
  end
end
end
if (v13.antiStun or v13.walkSpeedEnabled) then
  local v1022=(v13.holdPos~=nil) or ((v13.activeMode~="None") and not v13.routePaused) ;
  if ( not v1022 and not v13.freeFly and not v13._auraUnderActive) then
    local v1237=0 -0 ;
    local v1238;
    while true do
      if ((1 + 1)==v1237) then
        if ((v1238==Enum.HumanoidStateType.Ragdoll) or (v1238==Enum.HumanoidStateType.FallingDown) or (v1238==Enum.HumanoidStateType.Physics)) then
          v809:ChangeState(Enum.HumanoidStateType.Running);
        end
        for v1476,v1477 in ipairs({"Stunned","Stun","Slowed","Rooted","Frozen","HitStun","AttackSlow"}) do
          if (v808:GetAttribute(v1477)==true) then
            v808:SetAttribute(v1477,false);
          end
          if (v809:GetAttribute(v1477)==true) then
            v809:SetAttribute(v1477,false);
          end
        end
        v1237=14 -11 ;
      end
      if ((357 -(5 + 349))==v1237) then
        if (v13.walkSpeedEnabled and v810 and v807 and (v809.MoveDirection.Magnitude>(0.05 -0))) then
          local v1492=0;
          local v1493;
          local v1494;
          local v1495;
          while true do
            if (v1492==(0 -0)) then
              v1493=math.clamp(tonumber(v13.walkSpeed) or (1311 -(266 + 1005)) ,11 + 5 ,511 -361 );
              v1494=v810.AssemblyLinearVelocity;
              v1492=1 + 0 ;
            end
            if (v1492==(1 -0)) then
              v1495=Vector3.new(v1494.X,0,v1494.Z).Magnitude;
              if (v1495<(v1493 * (1696.65 -(561 + 1135)))) then
                local v1567=0 -0 ;
                local v1568;
                while true do
                  if (v1567==(0 -0)) then
                    v1568=v809.MoveDirection.Unit;
                    v810.AssemblyLinearVelocity=Vector3.new(v1568.X * v1493 ,v1494.Y,v1568.Z * v1493 );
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
      if (v1237==(1067 -(507 + 559))) then
        if (v810 and v810.Anchored) then
          v810.Anchored=false;
        end
        v1238=v809:GetState();
        v1237=4 -2 ;
      end
      if (v1237==(0 -0)) then
        if v809.PlatformStand then
          v809.PlatformStand=false;
        end
        if v809.Sit then
          v809.Sit=false;
        end
        v1237=389 -(212 + 176) ;
      end
    end
  end
end
end
v13.connections.walkSpeedLock=v3.RenderStepped:Connect(function(v811) if not v19() then
  local v1023=905 -(250 + 655) ;
  while true do
    if (v1023==(0 -0)) then
      v20("walkSpeedLock");
      return;
    end
  end
end
if (v13.walkSpeedEnabled or v13.antiStun) then
  pcall(v511,v811);
end
end
);
v13.connections.noclipStepped=v3.Stepped:Connect(function() local v812=0 -0 ;
while true do
  if (v812==(0 -0)) then
    if not v19() then
      v20("noclipStepped");
      return;
    end
    if v13.noclip then
      v26(true);
    end
    break;
  end
end
end
);
v13.connections.utility=v3.Heartbeat:Connect(function(v813) local v814=1341 -(391 + 950) ;
while true do
  if (v814==(1 -0)) then
    if v13.noclip then
      v26(true);
    end
    if (v13.fullbright and ((tick() -(v13._lastFbCheck or (1956 -(1869 + 87))))>=0.25)) then
      v13._lastFbCheck=tick();
      pcall(v89,true);
    end
    v814=2;
  end
  if (v814==2) then
    if (v13.autoSkipCutscenes and (v4:GetAttribute("InCutScene")==true)) then
      if (v15.CutSceneService and v15.CutSceneService.VoteSkip) then
        pcall(function() v15.CutSceneService:VoteSkip();
      end
      );
    end
  end
  if (v13.fastReload or v13.zeroSpread) then
    local v1312=0 -0 ;
    local v1313;
    local v1314;
    while true do
      if (v1312==(2 -1)) then
        if (v1314 and v79(v1314)) then
          v82(v1314);
          if (v13.fastReload and v13.autoReload and not v13._isReloading) then
            local v1556=v80(v1314);
            if ((v1556~=nil) and (v1556<=(0 -0))) then
              v81(v1314);
            end
          end
        end
        break;
      end
      if (v1312==(1901 -(484 + 1417))) then
        v1313=v23();
        v1314=v1313 and v1313:FindFirstChildOfClass("Tool") ;
        v1312=2 -1 ;
      end
    end
  end
  break;
end
if (v814==(0 -0)) then
  if not v19() then
    v20("utility");
    return;
  end
  if (v13.walkSpeedEnabled or v13.antiStun) then
    pcall(v511,v813);
  end
  v814=774 -(48 + 725) ;
end
end
end
);
v20("antiAfk");
v13.connections.antiAfk=v9.Idled:Connect(function() if (v13.antiAfk and v19()) then
  pcall(function() local v1121=0 -0 ;
  while true do
    if (v1121==(0 -0)) then
      v7:CaptureController();
      v7:ClickButton2(Vector2.new());
      break;
    end
  end
end
);
end
end
);
end
local function v92() local v516=0 -0 ;
while true do
  if (v516==(1259 -(1147 + 112))) then
    for v1122,v1123 in pairs(v13.espObjects) do
      pcall(function() v1123:Destroy();
    end
    );
  end
  table.clear(v13.espObjects);
  break;
end
end
end
local function v93(v517,v518) local v519=0 + 0 ;
local v520;
while true do
  if (v519==(4 -2)) then
    v520.FillTransparency=0.6 + 0 ;
    v520.Adornee=v517;
    v519=1 + 2 ;
  end
  if (v519==(854 -(152 + 701))) then
    v520.FillColor=v518;
    v520.OutlineColor=Color3.new(1312 -(430 + 881) ,1 + 0 ,698 -(335 + 362) );
    v519=897 -(557 + 338) ;
  end
  if (v519==0) then
    if ( not v517 or not v517.Parent or v13.espObjects[v517]) then
      return;
    end
    v520=Instance.new("Highlight");
    v519=1;
  end
  if ((3 + 0)==v519) then
    v520.Parent=v517;
    v13.espObjects[v517]=v520;
    break;
  end
end
end
local function v94() v20("esp");
if not (v13.espItems or v13.espOres or v13.espNpcs) then
  local v919=0 + 0 ;
  while true do
    if (v919==(0 -0)) then
      v92();
      return;
    end
  end
end
v13.connections.esp=task.spawn(function() local v815=0 -0 ;
while true do
  if (v815==(0 -0)) then
    while v19() and (v13.espItems or v13.espOres or v13.espNpcs) do
      pcall(function() local v1315=0;
      while true do
        if ((0 -0)==v1315) then
          for v1499,v1500 in pairs(v13.espObjects) do
            if ( not v1499 or not v1499.Parent) then
              local v1542=566 -(237 + 329) ;
              while true do
                if (v1542==(0 -0)) then
                  pcall(function() v1500:Destroy();
                end
                );
                v13.espObjects[v1499]=nil;
                break;
              end
            end
          end
        end
        if v13.espItems then
          local v1520=0 -0 ;
          local v1521;
          while true do
            if (v1520==(0 + 0)) then
              v1521=v4:FindFirstChild("Items");
              if v1521 then
                for v1578,v1579 in ipairs(v1521:GetChildren()) do
                  if not v5:HasTag(v1579,"ShopItem") then
                    v93(v1579,Color3.fromRGB(0 + 0 ,1021 -(499 + 302) ,1006 -(39 + 827) ));
                  end
                end
              end
              break;
            end
          end
        end
        v1315=2 -1 ;
      end
      if (v1315==(2 -1)) then
        if v13.espOres then
          for v1543,v1544 in ipairs(v5:GetTagged("Ore")) do
            v93(v1544,Color3.fromRGB(1012 -757 ,307 -107 ,5 + 45 ));
          end
        end
        if v13.espNpcs then
          local v1522=0 -0 ;
          local v1523;
          while true do
            if (v1522==0) then
              v1523=v4:FindFirstChild("Npc");
              if v1523 then
                for v1580,v1581 in ipairs(v1523:GetChildren()) do
                  v93(v1581,Color3.fromRGB(41 + 214 ,110 -40 ,70));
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
  task.wait(3 -2 );
end
v92();
break;
end
end
end
);
end
local function v95(v522) local v523=104 -(103 + 1) ;
local v524;
local v525;
while true do
  if (v523==(556 -(475 + 79))) then
    return v29(v522);
  end
  if (v523==(2 -1)) then
    v525=v524:FindFirstChild("Shop") or v522:FindFirstChild("Shop",true) ;
    if v525 then
      local v1239=0 -0 ;
      local v1240;
      while true do
        if (0==v1239) then
          v1240=v29(v525);
          if v1240 then
            return v1240;
          end
          break;
        end
      end
    end
    v523=1 + 1 ;
  end
  if ((0 + 0)==v523) then
    if ( not v522 or not v522.Parent) then
      return nil;
    end
    v524=v522:FindFirstChild("Fortress") or v522 ;
    v523=1504 -(1395 + 108) ;
  end
end
end
local function v96() local v526=v4:GetAttribute("Start_Position");
local v527=((typeof(v526)=="Vector3") and v526) or Vector3.zero ;
local v528={};
local v529=v4:FindFirstChild("Chunks");
local v530=v529 and v529:FindFirstChild("Fortresses") ;
if v530 then
  for v1030,v1031 in ipairs(v530:GetChildren()) do
    if (v1031:IsA("Model") or v1031:IsA("Folder")) then
      local v1241=685 -(332 + 353) ;
      local v1242;
      while true do
        if (v1241==0) then
          v1242=v95(v1031);
          if v1242 then
            local v1501=math.floor((v1242-v527).Magnitude + (0.5 -0) );
            table.insert(v528,{name=v1031.Name,kind="Shop",depth=v1501,pos=v1242,inst=v1031});
          end
          break;
        end
      end
    end
  end
end
for v816,v817 in ipairs(v4:GetChildren()) do
  if v817:IsA("Model") then
    local v1032=0;
    local v1033;
    while true do
      if ((0 -0)==v1032) then
        v1033=v817.Name;
        if ((v1033=="TradingPost") or (v1033=="TradingPostInfinite") or (v1033=="FurnacePost") or (v1033=="FurnaceCampsite") or (v1033=="BountyCamp")) then
          local v1433=v29(v817);
          if v1433 then
            local v1502=0 -0 ;
            local v1503;
            while true do
              if (v1502==(0 + 0)) then
                v1503=math.floor((v1433-v527).Magnitude + (1204.5 -(7 + 1197)) );
                table.insert(v528,{name=v1033,kind="Post",depth=v1503,pos=v1433,inst=v817});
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
table.sort(v528,function(v818,v819) local v820=0 + 0 ;
while true do
  if (v820==(0 + 0)) then
    if (v818.kind~=v819.kind) then
      return v818.kind=="Shop" ;
    end
    return v818.depth<v819.depth ;
  end
end
end
);
local v531={};
local v532={};
local v533=423 -(18 + 405) ;
local v534=0 + 0 ;
for v821,v822 in ipairs(v528) do
  local v823=0 + 0 ;
  local v824;
  while true do
    if (v823==(320 -(27 + 292))) then
      v822.label=v824;
      table.insert(v531,v824);
      v823=5 -3 ;
    end
    if (v823==(0 -0)) then
      v824=nil;
      if (v822.kind=="Shop") then
        v533+=(4 -3) v824=string.format("Shop #%d - %s (%dm)",v533,v822.name,v822.depth);
      else
        local v1317=1770 -(694 + 1076) ;
        while true do
          if ((1904 -(122 + 1782))==v1317) then
            v534+=(1 -0) v824=string.format("%s #%d (%dm)",v822.name,v534,v822.depth);
            break;
          end
        end
      end
      v823=1 -0 ;
    end
    if (v823==(141 -(43 + 96))) then
      v532[v824]=v822;
      break;
    end
  end
end
v13.shopList=v532;
if ( #v531==(0 -0)) then
  v531={"No Shops Found (Click Refresh)"};
end
return v531,v528;
end
local function v97(v536) local v537=0 + 0 ;
local v538;
local v539;
while true do
  if (v537==(1 + 0)) then
    v28(v536.pos);
    v539=v536.pos;
    if (v536.inst and v536.inst.Parent) then
      local v1243=v95(v536.inst);
      if v1243 then
        v539=v1243;
      end
    end
    v538.CFrame=CFrame.new(v539 + Vector3.new(0 + 0 ,9 -4 ,0 + 0 ) );
    v537=1 + 1 ;
  end
  if (v537==(0 -0)) then
    if ( not v536 or not v536.pos) then
      if v16 then
        v16:Notify("Shop not found — click Refresh Shop List",1 + 2 );
      end
      return;
    end
    v538=v24();
    if not v538 then
      return;
    end
    v13.holdPos=nil;
    v537=1;
  end
  if (v537==(1 + 1)) then
    task.wait(0.25);
    v28(v539);
    if (v536.inst and v536.inst.Parent) then
      local v1244=v95(v536.inst);
      if v1244 then
        local v1370=v24();
        if v1370 then
          v1370.CFrame=CFrame.new(v1244 + Vector3.new(0 + 0 ,1756 -(1414 + 337) ,0) );
        end
      end
    end
    if v16 then
      v16:Notify("Warped to " .. tostring(v536.label) ,8 -5 );
    end
    break;
  end
end
end
_GENV.SUSHI_NORMAL_UNLOAD=function() v13.unloaded=true;
v74();
v77();
v92();
pcall(function() v26(false);
end
);
pcall(function() v89(false);
end
);
pcall(function() local v825=1940 -(1642 + 298) ;
local v826;
while true do
  if (v825==(0 -0)) then
    v826=v25();
    if v826 then
      local v1318=0 -0 ;
      while true do
        if ((0 -0)==v1318) then
          v826.WalkSpeed=16;
          v826.PlatformStand=false;
          break;
        end
      end
    end
    break;
  end
end
end
);
for v827 in pairs(v13.connections) do
  v20(v827);
end
if (v16 and v16.Unload) then
  pcall(function() v16:Unload();
end
);
end
end
;
local function v98() local v541=loadstring(game:HttpGet(v10 .. "Library.lua" ))();
local v542=loadstring(game:HttpGet(v10 .. "addons/ThemeManager.lua" ))();
local v543=loadstring(game:HttpGet(v10 .. "addons/SaveManager.lua" ))();
return v541,v542,v543;
end
v22();
v89(v13.fullbright);
v91();
v16,v17,v18=v98();
local v99=v16:CreateWindow({Title="Sushi Hub",Footer="v2.0 · Normal Edition",Center=true,AutoShow=true,Resizable=true,ShowCustomCursor=false,NotifySide="Right",DisableSearch=false});
local v100=v99:AddTab("Farm","zap");
local v101=v100:AddLeftGroupbox("Auto Loot Farm","package");
local v102=v100:AddRightGroupbox("Sell / Shred / Drop","coins");
local v103=v101:AddLabel("Status: Idle",true);
v101:AddToggle("RunLootFarm",{Text="Run Auto Loot Farm",Default=false,Callback=function(v544) if v544 then
  if v16.Toggles.RunOreFarm then
    v16.Toggles.RunOreFarm:SetValue(false);
  end
  if v16.Toggles.RunScrapFarm then
    v16.Toggles.RunScrapFarm:SetValue(false);
  end
  v75("LootFarm");
elseif (v13.activeMode=="LootFarm") then
  v74();
end
end
});
v101:AddSlider("FlyHeight",{Text="Hover Height",Default=24 + 46 ,Min= -(12 + 3),Max=1072 -(357 + 615) ,Rounding=0 + 0 ,Callback=function(v545) v13.flyHeight=v545;
end
});
v101:AddSlider("FlySpeed",{Text="Move Speed",Default=3435 -2035 ,Min=258 + 42 ,Max=6429 -3429 ,Rounding=0 + 0 ,Callback=function(v547) v13.flySpeed=v547;
end
});
v101:AddToggle("InstantTeleport",{Text="Instant Teleport (Fast)",Default=true,Callback=function(v549) v13.instantTeleport=v549;
end
});
v101:AddToggle("EnterDungeons",{Text="Enter Dungeons (Optional)",Default=false,Callback=function(v551) v13.enterDungeons=v551;
end
});
v101:AddToggle("SkipTruckLoot",{Text="Skip Loot On Truck",Default=true,Callback=function(v553) v13.skipTruckLoot=v553;
end
});
v101:AddInput("MinCoinVal",{Default="0",Numeric=true,Text="Min Coin Value",Placeholder="0 = collect all",Callback=function(v555) v13.minCoinValue=tonumber(v555) or (0 -0) ;
end
});
v102:AddDropdown("DumpMode",{Values={"Auto Sell (TradingPost)","Smelt at Furnace & Sell","Smelt at Furnace Only","Dump on Shredder","Drop at Start Pos","None"},Default=1544 -(1407 + 136) ,Text="Dump Mode",Callback=function(v557) v13.dumpMode=v557;
end
});
v102:AddSlider("DumpThreshold",{Text="Dump At (items)",Default=1646 -(497 + 1137) ,Min=941 -(9 + 931) ,Max=1937 -(687 + 1200) ,Rounding=1710 -(556 + 1154) ,Callback=function(v559) v13.dumpThreshold=v559;
end
});
v102:AddButton({Text="Smelt Now (Furnace)",Func=function() task.spawn(function() local v828=0 -0 ;
local v829;
while true do
  if (v828==(2 -1)) then
    v13.holdPos=v829;
    break;
  end
  if (v828==(0 -0)) then
    v829=v13.holdPos;
    v46();
    v828=96 -(9 + 86) ;
  end
end
end
);
end
});
v102:AddButton({Text="Sell Now (TradingPost)",Func=function() task.spawn(v39);
end
});
v102:AddButton({Text="Shred Bag Now (ScrapCollect)",Func=function() task.spawn(v43);
end
});
v102:AddButton({Text="Drop Bag & Hotbar Junk Now",Func=function() task.spawn(function() local v830=421 -(275 + 146) ;
local v831;
while true do
  if (v830==(0 + 0)) then
    if (v15.CarryInventoryService and v15.CarryInventoryService.DropInventory) then
      pcall(function() v15.CarryInventoryService:DropInventory():await();
    end
    );
  end
  v831=v42();
  v830=1;
end
if (v830==1) then
  v16:Notify(string.format("Dropped Bag + %d loose hotbar items!",v831),67 -(29 + 35) );
  break;
end
end
end
);
end
});
local v104=v100:AddRightGroupbox("Auto Fuel Drill (เติมฟืนอัตโนมัติ)","flame");
v104:AddToggle("AutoFuelDrill",{Text="Auto Fuel Drill (เติมฟืนรถเจาะออโต้)",Default=false,Tooltip="ดูดถ่าน/น้ำมัน/ศพมอนรอบๆ เข้าเตาฟืนของรถเจาะอัตโนมัติเมื่อเชื้อเพลิงต่ำกว่าที่ตั้งไว้",Callback=function(v561) local v562=1265 -(1037 + 228) ;
while true do
  if ((0 -0)==v562) then
    v13.autoFuel=v561;
    v73();
    break;
  end
end
end
});
v104:AddSlider("FuelThreshold",{Text="Refuel Below (%)",Default=253 -168 ,Min=16 -6 ,Max=432 -334 ,Rounding=0 + 0 ,Callback=function(v563) v13.fuelThreshold=v563;
end
});
v104:AddSlider("FuelRange",{Text="Fuel Scan Range (studs)",Default=2212 -(53 + 959) ,Min=508 -(312 + 96) ,Max=4339 -1839 ,Rounding=0 -0 ,Callback=function(v565) v13.fuelRange=v565;
end
});
v104:AddButton({Text="Refuel Drill Now (เติมฟืนทันที)",Func=function() task.spawn(function() local v832=v72(true);
v16:Notify(string.format("Auto Fuel: fed %d fuel items into Drill!",v832),288 -(147 + 138) );
end
);
end
});
local v105=v99:AddTab("Ores & Scrap","gem");
local v106=v105:AddLeftGroupbox("Auto Ores","gem");
local v107=v105:AddRightGroupbox("Scrap Shred Farm","recycle");
v106:AddToggle("RunOreFarm",{Text="Run Auto Ores",Default=false,Callback=function(v567) if v567 then
  if v16.Toggles.RunLootFarm then
    v16.Toggles.RunLootFarm:SetValue(false);
  end
  if v16.Toggles.RunScrapFarm then
    v16.Toggles.RunScrapFarm:SetValue(false);
  end
  v75("OreFarm");
elseif (v13.activeMode=="OreFarm") then
  v74();
end
end
});
v106:AddDropdown("OreTypes",{Values={"Coal","Copper","Gold","Diamond","Ruby","Emerald","HeartGem"},Default={"Coal","Copper","Gold","Diamond","Ruby","Emerald","HeartGem"},Multi=true,Text="Ore Types",Callback=function(v568) v13.oreTypes={};
for v833,v834 in pairs(v568) do
  if v834 then
    v13.oreTypes[v833]=true;
  end
end
end
});
v106:AddToggle("OreCollectDrops",{Text="Collect Ores Into Bag",Default=true,Callback=function(v570) v13.oreCollectDrops=v570;
end
});
v106:AddToggle("OreJoinMines",{Text="Mine in Mineshafts",Default=true,Callback=function(v572) v13.oreJoinMines=v572;
end
});
v106:AddToggle("OreSkipWorm",{Text="Skip DeathWorm Ores",Default=true,Callback=function(v574) v13.oreSkipDeathWorm=v574;
end
});
v106:AddToggle("OreAvoidMobs",{Text="Avoid Mobs & Low-HP Retreat",Default=true,Callback=function(v576) v13.oreAvoidMobs=v576;
end
});
v106:AddSlider("OreDepth",{Text="Underground Depth",Default=4 + 8 ,Min=1978 -(49 + 1921) ,Max=41 -23 ,Rounding=890 -(223 + 667) ,Callback=function(v578) v13.oreUnderDepth=v578;
end
});
v106:AddButton({Text="Smelt Now (Furnace)",Func=function() task.spawn(function() local v835=52 -(51 + 1) ;
local v836;
while true do
  if ((0 -0)==v835) then
    v836=v13.holdPos;
    v46();
    v835=1 -0 ;
  end
  if (v835==1) then
    v13.holdPos=v836;
    break;
  end
end
end
);
end
});
v107:AddToggle("RunScrapFarm",{Text="Run Scrap Farm (Collect & Shred)",Default=false,Callback=function(v580) if v580 then
  if v16.Toggles.RunLootFarm then
    v16.Toggles.RunLootFarm:SetValue(false);
  end
  if v16.Toggles.RunOreFarm then
    v16.Toggles.RunOreFarm:SetValue(false);
  end
  v75("ScrapFarm");
elseif (v13.activeMode=="ScrapFarm") then
  v74();
end
end
});
local v108=v99:AddTab("Combat & ESP","swords");
local v109=v108:AddLeftGroupbox("Combat","swords");
local v110=v108:AddRightGroupbox("ESP","eye");
v109:AddToggle("KillAura",{Text="Kill Aura (Melee)",Default=false,Callback=function(v581) v13.killAura=v581;
v78();
end
});
v109:AddSlider("AuraRange",{Text="Aura Range",Default=1180 -(146 + 979) ,Min=5 + 10 ,Max=725 -(311 + 294) ,Rounding=0 -0 ,Callback=function(v583) v13.auraRange=v583;
end
});
v109:AddSlider("AuraInterval",{Text="Attack Interval (s)",Default=0.35 + 0 ,Min=1443.15 -(496 + 947) ,Max=1359 -(1233 + 125) ,Rounding=2 + 0 ,Callback=function(v585) v13.auraInterval=v585;
end
});
v109:AddToggle("SyncServerSwing",{Text="Sync Server Limit (ปรับจังหวะฟันตามลิมิตเซิร์ฟ)",Default=true,Tooltip="อ่านค่า AttackSpeed จริงของดาบ/อีเต้อแล้วฟันให้ตรงลิมิตเซิร์ฟเวอร์อัตโนมัติ (ไม่ยิงคำสั่งทิ้ง)",Callback=function(v587) v13.syncServerSwing=v587;
end
});
v109:AddDivider();
v109:AddToggle("AuraUnderground",{Text="Underground Attack (มุดดินตีมอน)",Default=false,Tooltip="มุดลงใต้เท้ามอนสเตอร์แล้วฟันจากใต้ดิน (มอนตีไม่โดน พอหมดมอนจะเด้งกลับขึ้นมาเอง)",Callback=function(v589) v13.auraUnderground=v589;
if not v589 then
  v77();
end
end
});
v109:AddSlider("AuraUnderDepth",{Text="Underground Depth (ความลึก)",Default=4 + 5 ,Min=5,Max=17 + 1 ,Rounding=0 + 0 ,Callback=function(v591) v13.auraUnderDepth=v591;
end
});
local v111=v108:AddLeftGroupbox("Auto Gun (ปืน)","crosshair");
v111:AddToggle("AutoShootGuns",{Text="Auto Shoot Guns (ยิงออโต้)",Default=false,Tooltip="ถือปืนไว้ในมือแล้วระบบจะยิงมอนสเตอร์ในระยะให้อัตโนมัติ",Callback=function(v593) local v594=1645 -(963 + 682) ;
while true do
  if ((0 + 0)==v594) then
    v13.autoShoot=v593;
    v88();
    break;
  end
end
end
});
v111:AddSlider("ShootRange",{Text="Shoot Range (studs)",Default=150,Min=954 -(837 + 87) ,Max=1804 -(504 + 1000) ,Rounding=0 + 0 ,Callback=function(v595) v13.shootRange=math.clamp(tonumber(v595) or (137 + 13) ,7 + 23 ,29 + 271 );
end
});
v111:AddSlider("ShootInterval",{Text="Shoot Interval (s)",Default=0.1 -0 ,Min=1646.05 -(73 + 1573) ,Max=0.6 + 0 ,Rounding=236 -(7 + 227) ,Callback=function(v597) v13.shootInterval=v597;
end
});
v111:AddToggle("HeadshotOnly",{Text="Always Headshot (เข้าหัวทุกนัด)",Default=true,Callback=function(v599) v13.headshotOnly=v599;
end
});
v111:AddToggle("BulletWarp",{Text="Bullet Warp Headshot (กระสุนวาปเข้าหัวไว)",Default=true,Tooltip="เสกจุดยิงห่างหัวมอน 0.5 studs ให้กระสุนเข้าหัวทันทีแม่น 100%",Callback=function(v601) v13.bulletWarp=v601;
end
});
v111:AddToggle("AutoReload",{Text="Auto Reload (รีโหลดออโต้)",Default=true,Callback=function(v603) v13.autoReload=v603;
end
});
v111:AddToggle("FastReload",{Text="Fast / Instant Reload (รีโหลดไวไม่ต้องรอชักแม็ก)",Default=true,Tooltip="ตั้งค่า ReloadTime = 0 และยิงรีโหลดตรงผ่าน Server ทันที",Callback=function(v605) v13.fastReload=v605;
end
});
v111:AddToggle("IgnoreIronMobs",{Text="Ignore Iron/Armored Mobs (ไม่ยิงตัวเหล็ก)",Default=true,Callback=function(v607) v13.ignoreIronMobs=v607;
end
});
v111:AddToggle("GunWallCheck",{Text="Wall Check (ไม่ยิงทะลุกำแพง)",Default=true,Callback=function(v609) v13.wallCheck=v609;
end
});
v111:AddToggle("ShotgunZeroSpread",{Text="Shotgun Zero Spread (ลูกซองไม่กระจาย)",Default=true,Callback=function(v611) v13.zeroSpread=v611;
end
});
v110:AddToggle("EspItems",{Text="Item ESP",Default=false,Callback=function(v613) local v614=0 + 0 ;
while true do
  if (v614==(182 -(156 + 26))) then
    v13.espItems=v613;
    v94();
    break;
  end
end
end
});
v110:AddToggle("EspOres",{Text="Ore ESP",Default=false,Callback=function(v615) local v616=0 + 0 ;
while true do
  if (v616==(0 -0)) then
    v13.espOres=v615;
    v94();
    break;
  end
end
end
});
v110:AddToggle("EspNpcs",{Text="NPC / Enemy ESP",Default=false,Callback=function(v617) local v618=164 -(149 + 15) ;
while true do
  if (v618==(960 -(890 + 70))) then
    v13.espNpcs=v617;
    v94();
    break;
  end
end
end
});
local v112=v99:AddTab("Player","user");
local v113=v112:AddLeftGroupbox("Movement & Visuals","user");
local v114=v112:AddRightGroupbox("Teleport","map-pin");
local v115=v113:AddToggle("WalkSpeedOn",{Text="WalkSpeed",Default=false,Callback=function(v619) v13.walkSpeedEnabled=v619;
local v621=v25();
if v621 then
  v621.WalkSpeed=(v619 and math.clamp(tonumber(v13.walkSpeed) or 40 ,14 + 2 ,267 -(39 + 78) )) or 16 ;
end
end
});
v115:AddKeyPicker("WalkSpeedKey",{Default="Z",SyncToggleState=true,Mode="Toggle",Text="WalkSpeed"});
v113:AddSlider("WalkSpeedVal",{Text="Speed",Default=522 -(14 + 468) ,Min=35 -19 ,Max=419 -269 ,Rounding=0 + 0 ,Callback=function(v622) v13.walkSpeed=v622;
if v13.walkSpeedEnabled then
  local v921=v25();
  if v921 then
    v921.WalkSpeed=math.clamp(tonumber(v622) or (25 + 15) ,4 + 12 ,150);
  end
end
end
});
v113:AddToggle("AntiStunOn",{Text="Anti-Stun & No Swing Slow (กันสตั้น/ฟันไม่หน่วง)",Default=true,Tooltip="ล็อกความเร็วไม่ให้ตกตอนฟันดาบ และกันสตั้น/ล้มเดินต่อได้ตลอด",Callback=function(v624) v13.antiStun=v624;
end
});
local v116=v113:AddToggle("FreeFlyOn",{Text="Free Fly (บินอิสระ WASD + Space/Ctrl)",Default=false,Callback=function(v626) v13.freeFly=v626;
v90();
end
});
v116:AddKeyPicker("FreeFlyKey",{Default="X",SyncToggleState=true,Mode="Toggle",Text="Free Fly"});
v113:AddSlider("FreeFlySpeedVal",{Text="Fly Speed",Default=37 + 43 ,Min=6 + 14 ,Max=574 -274 ,Rounding=0 + 0 ,Callback=function(v628) v13.freeFlySpeed=v628;
end
});
local v117=v113:AddToggle("NoclipOn",{Text="Noclip",Default=false,Callback=function(v630) local v631=0;
while true do
  if (v631==(0 + 0)) then
    v13.noclip=v630;
    v26(v630);
    break;
  end
end
end
});
v117:AddKeyPicker("NoclipKey",{Default="C",SyncToggleState=true,Mode="Toggle",Text="Noclip"});
local v118=v113:AddToggle("FullbrightOn",{Text="Fullbright",Default=true,Callback=function(v632) v13.fullbright=v632;
v89(v632);
end
});
v118:AddKeyPicker("FullbrightKey",{Default="V",SyncToggleState=true,Mode="Toggle",Text="Fullbright"});
v113:AddToggle("AutoSkipCS",{Text="Auto Skip Cutscenes",Default=true,Callback=function(v634) v13.autoSkipCutscenes=v634;
end
});
v113:AddToggle("AntiAfkOn",{Text="Anti-AFK",Default=true,Callback=function(v636) v13.antiAfk=v636;
end
});
v114:AddButton({Text="Teleport to Drill",Func=function() local v638=0 -0 ;
local v639;
local v640;
local v641;
while true do
  if (v638==(0 + 0)) then
    v639=v4:FindFirstChild("Drill");
    v640=v639 and v29(v639) ;
    v638=1 + 0 ;
  end
  if (1==v638) then
    v641=v24();
    if (v640 and v641) then
      v641.CFrame=CFrame.new(v640 + Vector3.new(1910 -(206 + 1704) ,57 -(12 + 39) ,0 + 0 ) );
    end
    break;
  end
end
end
});
v114:AddButton({Text="Teleport to Start",Func=function() local v642=0 -0 ;
local v643;
local v644;
while true do
  if (v642==(3 -2)) then
    if ((typeof(v643)=="Vector3") and v644) then
      v644.CFrame=CFrame.new(v643 + Vector3.new(0 + 0 ,1281 -(155 + 1120) ,1506 -(396 + 1110) ) );
    end
    break;
  end
  if (v642==(0 + 0)) then
    v643=v4:GetAttribute("Start_Position");
    v644=v24();
    v642=2 -1 ;
  end
end
end
});
v114:AddButton({Text="Return to Lobby",Func=function() if (v15.TeleportManagerService and v15.TeleportManagerService.TeleportToLobby) then
  pcall(function() v15.TeleportManagerService:TeleportToLobby();
end
);
end
end
});
local v119=v112:AddRightGroupbox("Shop Warp (วาปร้านค้าทุกร้าน)","shopping-bag");
local v120=v96();
v13.selectedShopLabel=v120[1 + 0 ];
local v123=v119:AddDropdown("ShopWarpSelect",{Values=v120,Default=4 -3 ,Text="Select Shop / Post",Callback=function(v645) v13.selectedShopLabel=v645;
end
});
v119:AddButton({Text="Warp to Selected Shop",Func=function() local v647=1710 -(1596 + 114) ;
local v648;
while true do
  if ((977 -(230 + 746))==v647) then
    v97(v648);
    break;
  end
  if (v647==(601 -(473 + 128))) then
    v648=v13.selectedShopLabel and v13.shopList[v13.selectedShopLabel] ;
    if not v648 then
      local v1247=48 -(39 + 9) ;
      local v1248;
      while true do
        if (v1247==(267 -(38 + 228))) then
          v648=(v13.selectedShopLabel and v13.shopList[v13.selectedShopLabel]) or v13.shopList[v1248[2 -1 ]] ;
          break;
        end
        if ((713 -(164 + 549))==v1247) then
          v1248=v96();
          if (v123 and v123.SetValues) then
            v123:SetValues(v1248);
          end
          v1247=1439 -(1059 + 379) ;
        end
      end
    end
    v647=1 -0 ;
  end
end
end
});
v119:AddButton({Text="Warp to Nearest Shop",Func=function() local v649,v650=v96();
local v651=v24();
if not v651 then
  return;
end
local v652,v653=nil,math.huge;
for v837,v838 in ipairs(v650) do
  if (v838.kind=="Shop") then
    local v1044=0 + 0 ;
    local v1045;
    while true do
      if (v1044==(0 + 0)) then
        v1045=(v838.pos-v651.Position).Magnitude;
        if (v1045<v653) then
          local v1434=392 -(145 + 247) ;
          while true do
            if ((1862 -(354 + 1508))==v1434) then
              v653=v1045;
              v652=v838;
              break;
            end
          end
        end
        break;
      end
    end
  end
end
v97(v652 or v650[3 -2 ] );
end
});
v119:AddButton({Text="Refresh Shop List (สแกนร้านทั้งหมด)",Func=function() local v654,v655=v96();
if (v123 and v123.SetValues) then
  v123:SetValues(v654);
  if (v123.SetValue and v654[1 + 0 ]) then
    v123:SetValue(v654[1 + 0 ]);
  end
end
v13.selectedShopLabel=v654[2 -1 ];
v16:Notify(string.format("Found %d Shops / Posts!", #v655),1247 -(334 + 910) );
end
});
local v124=v99:AddTab("Settings","settings");
v17:SetLibrary(v16);
v18:SetLibrary(v16);
v18:IgnoreThemeSettings();
v18:SetFolder("SushiHub/NormalVIP");
v17:SetFolder("SushiHub");
v17:ApplyToTab(v124);
v18:BuildConfigSection(v124);
local v125=v124:AddRightGroupbox("Sushi Hub","info");
local v126=v125:AddLabel("Key: Checking...",true);
v125:AddButton({Text="Copy Discord Invite",Func=function() if (typeof(setclipboard)=="function") then
  setclipboard(v11);
  v16:Notify("Copied Discord: " .. v11 ,1 + 3 );
end
end
});
v125:AddButton({Text="Unload Script",Func=function() if _GENV.SUSHI_NORMAL_UNLOAD then
  _GENV.SUSHI_NORMAL_UNLOAD();
end
end
});
v13.connections.statusUi=task.spawn(function() while v19() do
  pcall(function() local v922,v923=v32();
  v103:SetText(string.format("Status: %s | Bag: %d/%d",tostring(v13.lastStatus),v922,v923));
  local v924=_GENV.__SUSHI_NORMAL_KEY_INFO;
  if (type(v924)=="table") then
    if v924.lifetime then
      v126:SetText("Key: VIP (Lifetime)");
    elseif tonumber(v924.remSec) then
      local v1435=0 + 0 ;
      local v1436;
      local v1437;
      local v1438;
      local v1439;
      local v1440;
      while true do
        if (v1435==(897 -(92 + 803))) then
          v1440=v1436%(97 -37) ;
          v126:SetText(string.format("Key: %s (%dd %02dh %02dm %02ds)",tostring(v924.kind or "Key" ),v1437,v1438,v1439,v1440));
          break;
        end
        if ((720 -(254 + 466))==v1435) then
          v1436=math.max(560 -(544 + 16) ,math.floor(tonumber(v924.remSec) -(os.clock() -(tonumber(v924.verifiedClock) or (616 -(230 + 386)))) ));
          v1437=math.floor(v1436/(274586 -188186) );
          v1435=629 -(294 + 334) ;
        end
        if ((1511 -(353 + 1157))==v1435) then
          v1438=math.floor((v1436%(86653 -(236 + 17)))/(1552 + 2048) );
          v1439=math.floor((v1436%(2803 + 797))/(225 -165) );
          v1435=9 -7 ;
        end
      end
    end
  end
end
);
task.wait(0.5 + 0 );
end
end
);
v16:Notify("Sushi Hub Normal loaded!",4 + 0 );