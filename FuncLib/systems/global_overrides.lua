if package and package.path then local a=GetScriptDirectory()if not string.find(package.path,a,1,true)then package.path=package.path..";"..a.."/?.lua"package.path=package.path..";"..a.."/?/init.lua"end end;local b=require(GetScriptDirectory()..'/FuncLib/systems/utils')require(GetScriptDirectory()..'/FuncLib/systems/log')local c=type(debug)=="table"and type(debug.getinfo)=="function"local d=type(debug)=="table"and type(debug.traceback)=="function"local function e(f)f=f or 2;if d then return tostring(debug.traceback("",1+f))end;if c then local g={}local h=1+f;for i=h,h+8 do local j=debug.getinfo(i,"Sl")if not j then break end;g[#g+1]=string.format("  %s:%d",tostring(j.short_src or j.source),j.currentline or-1)end;if#g==0 then return"<no frames>"end;return"\n"..table.concat(g,"\n")end;local k,l=pcall(error,"@",2+f)return tostring(l or"<no trace>")end;function ShouldSkipBotThink(m)return m:IsInvulnerable()or not m:IsHero()or not m:IsAlive()or m:IsIllusion()end;function HandleIdleBotState(m)local n,o=pcall(function()return _HandleIdleBotStateInner(m)end)if n then return o end;return false end;function _HandleIdleBotStateInner(m)if not m:IsHero()or not m:IsAlive()or m:IsIllusion()then return false end;if m._idleCheck==nil then m._idleCheck={lastTime=DotaTime(),lastPos=m:GetLocation(),idleSince=0}end;local p=m._idleCheck;local q=DotaTime()if q-p.lastTime<1.0 then return false end;p.lastTime=q;local r=m:GetLocation()if not r then return false end;local s=GetUnitToLocationDistance(m,p.lastPos)p.lastPos=r;if s<50 and m:GetCurrentActionType()==BOT_ACTION_TYPE_IDLE then if p.idleSince==0 then p.idleSince=q end;local t=q-p.idleSince;if m:IsInvulnerable()and m:DistanceFromFountain()<500 and t>3 then local u=m:GetAssignedLane()or LANE_MID;local v=GetLaneFrontLocation(GetTeam(),u,0)m:Action_MoveToLocation(v)p.idleSince=0;return true end;if t>5 and not m:IsInvulnerable()then local u=m:GetAssignedLane()or LANE_MID;local v=GetLaneFrontLocation(GetTeam(),u,0)m:Action_MoveToLocation(v)p.idleSince=0;return true end else p.idleSince=0 end;return false end;if BOT_MODE_WATCHER==nil then BOT_MODE_WATCHER=28 end;if BOT_MODE_WISDOM_SHRINE==nil then BOT_MODE_WISDOM_SHRINE=29 end;if BOT_MODE_LOTUS_POOL==nil then BOT_MODE_LOTUS_POOL=30 end;BOT_MODE_DESIRE_NONE=0;BOT_MODE_DESIRE_VERYLOW=0.05;BOT_MODE_DESIRE_LOW=0.175;BOT_MODE_DESIRE_MODERATE=0.35;BOT_MODE_DESIRE_HIGH=0.525;BOT_MODE_DESIRE_VERYHIGH=0.6;BOT_MODE_DESIRE_ABSOLUTE=0.7;BOT_DESIRE_OVERRIDE=1.0;function GetAdjustedDesireValue(w)if w<1 then return RemapValClamped(w,0,1,0,BOT_MODE_DESIRE_ABSOLUTE)end;return w end;_G.NIL_ABILITY={}setmetatable(_G.NIL_ABILITY,{__index=function(k,x)local y={IsFullyCastable=true,IsTrained=true,IsHidden=true,IsActivated=true,IsStealable=true,IsInAbilityPhase=true,IsChanneling=true,IsUltimate=true}if y[x]then return function()return false end end;local z={GetLevel=true,GetCastRange=true,GetCastPoint=true,GetManaCost=true,GetCooldown=true,GetCooldownTimeRemaining=true,GetDuration=true,GetAbilityDamage=true,GetSpecialValueInt=true,GetSpecialValueFloat=true,GetCurrentCharges=true,GetToggleState=true,GetAutoCastState=true}if z[x]then return function()return 0 end end;return function()return nil end end})function SafeAbility(A,B,C)if A==nil then if B then log('[WARN] %s ability "%s" is nil (removed/renamed/innate?) — using safe proxy',C or'unknown',B)end;return _G.NIL_ABILITY end;return A end;local D=GetTeamPlayers;local E=nil;function GetTeamPlayers(F,G)if G then return D(F)end;local H=D(F)if F==TEAM_DIRE then if E~=nil then return E end;local I={}for J,K in pairs(H)do if not IsPlayerBot(K)then table.insert(I,K)end end;if#I>0 then local L={5,6,7,8,9}H={}for i=1,#L do table.insert(H,L[i])end;for i=1,#I do for M=1,5 do if I[i]+5==L[M]then H[M]=I[i]end end end;for i=#H,1,-1 do local N=0;if H[i]>4 then for M=1,#H do if H[M+i]~=nil and H[M+i]<5 then N=N+1 end end;H[i]=H[i]+N end end end;E=H end;return H end;IsDebug=b.DebugMode;function SafeCall(O,P,Q)return function(...)local n,R,S,T=pcall(O,...)if n then return R,S,T end;local U=''pcall(function()U=GetBot():GetUnitName()..' 'end)log('[ERROR] %s%s: %s',U,Q or'unknown',tostring(R))return P end end;local V=nil;function IsLanMode()if V~=nil then return V end;local n,W=pcall(function()return Convars:GetInt('sv_lan')end)if n and W~=nil then V=W==1 else V=false end;return V end;local X=GetUnitToUnitDistance;function GetUnitToUnitDistance(Y,Z)if not Y then return 1000 end;if Z==nil or pcall(function()return Z:GetLocation()end)==false then return 1000 end;return X(Y,Z)end;local _=GetUnitToLocationDistance;function GetUnitToLocationDistance(a0,a1)if a0==nil then log("[OVERRIDE] GetUnitToLocationDistance nil unit\n%s",e(2))return 1000 end;if a1==nil or type(a1)~="userdata"then log("[OVERRIDE] GetUnitToLocationDistance bad location (type=%s) for %s\n%s",type(a1),tostring(a0 and a0.GetUnitName and a0:GetUnitName()),e(2))return 1000 end;return _(a0,a1)end;local a2=CDOTA_Bot_Script.WasRecentlyDamagedByAnyHero;function CDOTA_Bot_Script:WasRecentlyDamagedByAnyHero(a3)if not self:IsHero()then return nil end;return a2(self,a3)end;local a4=CDOTA_Bot_Script.GetNearbyTowers;function CDOTA_Bot_Script:GetNearbyTowers(a5,a6)if not self:IsHero()then return nil end;return a4(self,math.min(a5,1600),a6)end;local a7=CDOTA_Bot_Script.IsIllusion;function CDOTA_Bot_Script:IsIllusion()if not self:IsHero()then return nil end;if not self:CanBeSeen()then return nil end;return a7(self)end;local a8=CDOTA_Bot_Script.HasModifier;function CDOTA_Bot_Script:HasModifier(a9)if not self:CanBeSeen()then return false end;return a8(self,a9)end;local aa=CDOTA_Bot_Script.GetLocation;function CDOTA_Bot_Script:GetLocation()if self==nil or not self:IsBuilding()and not self:CanBeSeen()then return nil end;return aa(self)end;local ab=CDOTA_Bot_Script.GetMagicResist;function CDOTA_Bot_Script:GetMagicResist()if self==nil or not self:CanBeSeen()then return 1 end;return ab(self)end;local ac=CDOTA_Bot_Script.IsInvulnerable;function CDOTA_Bot_Script:IsInvulnerable()if not self:CanBeSeen()then return false end;if self:HasModifier('modifier_dazzle_nothl_projection_soul_debuff')then return false end;return ac(self)end;local ad=CDOTA_Bot_Script.IsAttackImmune;function CDOTA_Bot_Script:IsAttackImmune()if not self:CanBeSeen()then return false end;return ad(self)end;local ae=CDOTA_Bot_Script.IsUsingAbility;function CDOTA_Bot_Script:IsUsingAbility()if not self:CanBeSeen()or not self:IsHero()then return false end;return ae(self)end;local af=CDOTA_Bot_Script.IsChanneling;function CDOTA_Bot_Script:IsChanneling()if not self:CanBeSeen()then return false end;return af(self)end;local ag=CDOTA_Bot_Script.GetAttackTarget;function CDOTA_Bot_Script:GetAttackTarget()if not self:CanBeSeen()then return nil end;return ag(self)end;local ah=CDOTA_Bot_Script.GetNearbyHeroes;function CDOTA_Bot_Script:GetNearbyHeroes(a5,a6,ai)if not self:CanBeSeen()then return nil end;return ah(self,math.min(a5,1600),a6,ai)end;local aj=CDOTA_Bot_Script.IsMagicImmune;function CDOTA_Bot_Script:IsMagicImmune()if not self then return false end;if self:CanBeSeen()then if aj(self)or self:HasModifier('modifier_magic_immune')or self:HasModifier('modifier_juggernaut_blade_fury')or self:HasModifier('modifier_life_stealer_rage')or self:HasModifier('modifier_black_king_bar_immune')or self:HasModifier('modifier_huskar_life_break_charge')or self:HasModifier('modifier_grimstroke_scepter_buff')or self:HasModifier('modifier_pangolier_rollup')or self:HasModifier('modifier_lion_mana_drain_immunity')or self:HasModifier('modifier_dawnbreaker_fire_wreath_magic_immunity_tooltip')or self:HasModifier('modifier_rattletrap_cog_immune')or self:HasModifier('modifier_legion_commander_press_the_attack_immunity')then return true end end;return false end;local ak=RandomFloat;local al=0.00000001;function RandomFloat(am,an)return am+math.random()*(an-am+al)end;local ao=CDOTA_Bot_Script.GetNearbyNeutralCreeps;function CDOTA_Bot_Script:GetNearbyNeutralCreeps(a5)return ao(self,math.min(a5,1600))end;local ap=CDOTA_Bot_Script.GetNearbyLaneCreeps;function CDOTA_Bot_Script:GetNearbyLaneCreeps(a5,a6)return ap(self,math.min(a5,1600),a6)end;local aq=CDOTA_Bot_Script.GetNearbyCreeps;function CDOTA_Bot_Script:GetNearbyCreeps(a5,a6)return aq(self,math.min(a5,1600),a6)end;local ar=CDOTA_Bot_Script.GetUnitName;function CDOTA_Bot_Script:GetUnitName()local as=ar(self)if string.find(as,"lone_druid_bear")then as='npc_dota_hero_lone_druid_bear'end;return as end;local at=CDOTABaseAbility_BotScript.GetCastRange;function CDOTABaseAbility_BotScript:GetCastRange()local m=GetBot()if self then local au=self:GetSpecialValueInt('AbilityCastRange')if au==0 then au=at(self)end;if m then for i=0,7 do local av=m:GetAbilityInSlot(i)if av and av:IsTrained()then local aw=av:GetName()if aw=='keeper_of_the_light_spirit_form'then if m:HasModifier('modifier_keeper_of_the_light_spirit_form')then au=au+av:GetSpecialValueInt('cast_range')end elseif aw=='rubick_arcane_supremacy'then au=au+av:GetSpecialValueInt('cast_range')end end end;local ax={0,1,2,3,4,5,16,17}for i=1,#ax do local ay=m:GetItemInSlot(ax[i])if ay then local az=ay:GetName()if az=='item_aether_lens'then au=au+ay:GetSpecialValueInt('cast_range_bonus')elseif az=='item_ethereal_blade'then au=au+ay:GetSpecialValueInt('bonus_cast_range')elseif az=='item_magnifying_monocle'then au=au+ay:GetSpecialValueInt('bonus_cast_range')elseif az=='item_enhancement_keen_eyed'then au=au+ay:GetSpecialValueInt('cast_range_bonus')elseif az=='item_enhancement_mystical'then au=au+ay:GetSpecialValueInt('bonus_cast_range')elseif az=='item_enhancement_boundless'then au=au+ay:GetSpecialValueInt('bonus_cast_range')elseif string.find(az,'item_dagon')then local aA=false;for M=0,5 do local aB=m:GetItemInSlot(M)if aB and aB~=ay and string.find(aB:GetName(),'item_aether_lens')then aA=true;break end end;if not aA then au=au+ay:GetSpecialValueInt('cast_range_bonus')end end end end end;return au end;return at(self)end;local aC=CDOTA_Bot_Script.GetAbilityByName;function CDOTA_Bot_Script:GetAbilityByName(aw)if aw==nil or aw==''then return nil end;return aC(self,aw)end;local aD=FindAbilityByName;if aD then function FindAbilityByName(aw)if aw==nil or aw==''then return nil end;return aD(aw)end end;local aE=CDOTA_Bot_Script.Action_UseAbility;function CDOTA_Bot_Script:Action_UseAbility(av)if av==nil or av:IsHidden()then log("[WARN] Action_UseAbility called on nil/hidden ability for %s",self:GetUnitName())return nil end;return aE(self,av)end;local aF=CDOTA_Bot_Script.ActionPush_UseAbility;function CDOTA_Bot_Script:ActionPush_UseAbility(av)if av==nil or av:IsHidden()then log("[WARN] ActionPush_UseAbility called on nil/hidden ability for %s",self:GetUnitName())return nil end;return aF(self,av)end;local aG=CDOTA_Bot_Script.Action_AttackUnit;
local _roleMod=nil
local function _getRoleMod()
    if _roleMod==nil then
        local ok,mod=pcall(require,GetScriptDirectory()..'/FuncLib/systems/role')
        if ok and mod then _roleMod=mod else _roleMod=false end
    end
    return _roleMod or nil
end
local function _isSupportBot(unit)
    if unit==nil or not unit:IsHero() or not unit:IsBot() or unit:IsIllusion() then return false end
    local role=_getRoleMod()
    if not role or not role.GetPosition then return false end
    local ok,pos=pcall(role.GetPosition,unit)
    return ok and pos~=nil and pos>=4
end
local function _isNearOwnBase(unit)
    local ancient=GetAncient(unit:GetTeam())
    if ancient~=nil and ancient:IsAlive() then
        local loc=ancient:GetLocation()
        if loc~=nil and GetUnitToLocationDistance(unit,loc)<=2600 then return true end
    end
    return false
end
local function _isAllyCoreNearLoc(bot,loc,radius)
    if loc==nil then return false end
    local role=_getRoleMod()
    if not role or not role.GetPosition then return false end
    local r2=radius*radius
    for i=1,5 do
        local ally=GetTeamMember(i)
        if ally~=nil and ally~=bot and ally:IsAlive() and not ally:IsIllusion() then
            local ok,pos=pcall(role.GetPosition,ally)
            if ok and pos~=nil and pos<=3 then
                local hpOk=(ally:GetMaxHealth()>0 and (ally:GetHealth()/ally:GetMaxHealth())>0.25)
                local notRetreating=(not ally:IsBot()) or (ally:GetActiveMode()~=BOT_MODE_RETREAT)
                if hpOk and notRetreating then
                    local aLoc=ally:GetLocation()
                    if aLoc~=nil then
                        local dx=aLoc.x-loc.x
                        local dy=aLoc.y-loc.y
                        if dx*dx+dy*dy<=r2 then return true end
                    end
                end
            end
        end
    end
    return false
end
local function _isEnemyHeroNearLoc(bot,loc,radius)
    if loc==nil then return false end
    local enemies=bot:GetNearbyHeroes(1600,true,BOT_MODE_NONE)
    if enemies==nil then return false end
    local r2=radius*radius
    for _,enemy in ipairs(enemies) do
        if enemy~=nil and enemy:IsAlive() and enemy:CanBeSeen() then
            local eLoc=enemy:GetLocation()
            if eLoc~=nil then
                local dx=eLoc.x-loc.x
                local dy=eLoc.y-loc.y
                if dx*dx+dy*dy<=r2 then return true end
            end
        end
    end
    return false
end
local function _isEnemyLaneCreep(unit)
    if unit==nil or not unit:CanBeSeen() or not unit:IsAlive() then return false end
    if unit:GetTeam()~=GetOpposingTeam() then return false end
    if not unit:IsCreep() then return false end
    local uname=unit:GetUnitName()
    return uname~=nil and string.find(uname,'npc_dota_creep_',1,true)~=nil
end
local _allowedSupportAbilities={
    lion_mana_drain=true,furion_teleportation=true,tinker_keen_teleport=true,
    antimage_blink=true,queenofpain_blink=true,wisp_relocate=true,
    juggernaut_healing_ward=true,undying_tombstone=true,phoenix_icarus_dive=true,
    earth_spirit_rolling_boulder=true,dawnbreaker_solar_guardian=true,
    pugna_nether_ward=true,venomancer_plague_ward=true,marci_rebound=true,
}
local function _isNearEnemyBase(unit)
    local ancient=GetAncient(GetOpposingTeam())
    if ancient~=nil and ancient:IsAlive() then
        local loc=ancient:GetLocation()
        if loc~=nil and GetUnitToLocationDistance(unit,loc)<=2800 then return true end
    end
    return false
end
local function _isStealableCreep(bot,unit)
    if unit==nil or not unit:CanBeSeen() or not unit:IsAlive() then return false end
    if unit:GetTeam()==bot:GetTeam() then return false end
    if unit:IsHero() or unit:IsBuilding() then return false end
    if not unit:IsCreep() then return false end
    local uname=unit:GetUnitName()
    if uname==nil then return false end
    if string.find(uname,'npc_dota_creep_',1,true)~=nil then return true end
    if string.find(uname,'npc_dota_neutral_',1,true)~=nil then return true end
    return unit:GetTeam()==TEAM_NEUTRAL
end
local function _shouldBlockSupportAttackCreep(bot,target)
    if DotaTime()>=28*60 then return false end
    if target==nil or not _isSupportBot(bot) then return false end
    if _isNearOwnBase(bot) or _isNearEnemyBase(bot) then return false end
    if not _isStealableCreep(bot,target) then return false end
    local tLoc=target:GetLocation()
    if tLoc==nil then return false end
    local rad=(DotaTime()<15*60)and 1050 or 850
    return _isAllyCoreNearLoc(bot,tLoc,rad)
end
local function _shouldBlockSupportSpellOnEntity(bot,ability,target)
    if DotaTime()>=25*60 then return false end
    if ability==nil or target==nil then return false end
    if not _isSupportBot(bot) or _isNearOwnBase(bot) or _isNearEnemyBase(bot) then return false end
    local abName=ability:GetName()
    if abName==nil or string.sub(abName,1,5)=='item_' or _allowedSupportAbilities[abName] then return false end
    if not _isStealableCreep(bot,target) then return false end
    local tLoc=target:GetLocation()
    if tLoc==nil then return false end
    if _isEnemyHeroNearLoc(bot,tLoc,550) then return false end
    local rad=(DotaTime()<15*60)and 1050 or 900
    return _isAllyCoreNearLoc(bot,tLoc,rad)
end
local function _shouldBlockSupportSpellOnLocation(bot,ability,loc)
    if DotaTime()>=25*60 then return false end
    if ability==nil or loc==nil then return false end
    if not _isSupportBot(bot) or _isNearOwnBase(bot) or _isNearEnemyBase(bot) then return false end
    local abName=ability:GetName()
    if abName==nil or string.sub(abName,1,5)=='item_' or _allowedSupportAbilities[abName] then return false end
    if bot:GetActiveMode()==BOT_MODE_RETREAT then return false end
    if _isEnemyHeroNearLoc(bot,loc,650) then return false end
    local rad=(DotaTime()<15*60)and 1050 or 900
    if not _isAllyCoreNearLoc(bot,loc,rad) then return false end
    local creeps=bot:GetNearbyCreeps(1600,true)
    if creeps==nil or #creeps==0 then return false end
    for _,cr in ipairs(creeps) do
        if _isStealableCreep(bot,cr) then
            local cLoc=cr:GetLocation()
            if cLoc~=nil then
                local dx=cLoc.x-loc.x
                local dy=cLoc.y-loc.y
                if dx*dx+dy*dy<=480*480 then return true end
            end
        end
    end
    return false
end
function CDOTA_Bot_Script:Action_AttackUnit(aH,aI)if aH==nil then log("[OVERRIDE] Action_AttackUnit nil target for %s\n%s",tostring(self and self:GetUnitName()),e(2))return end;local ok,blk=pcall(_shouldBlockSupportAttackCreep,self,aH)if ok and blk then return end;return aG(self,aH,aI)end;
if CDOTA_Bot_Script.Action_UseAbilityOnEntity then local _origUE=CDOTA_Bot_Script.Action_UseAbilityOnEntity;function CDOTA_Bot_Script:Action_UseAbilityOnEntity(av,aH)if av==nil or av:IsHidden() then return nil end;local ok,blk=pcall(_shouldBlockSupportSpellOnEntity,self,av,aH)if ok and blk then return nil end;return _origUE(self,av,aH)end end;
if CDOTA_Bot_Script.ActionQueue_UseAbilityOnEntity then local _origQUE=CDOTA_Bot_Script.ActionQueue_UseAbilityOnEntity;function CDOTA_Bot_Script:ActionQueue_UseAbilityOnEntity(av,aH)if av==nil or av:IsHidden() then return nil end;local ok,blk=pcall(_shouldBlockSupportSpellOnEntity,self,av,aH)if ok and blk then return nil end;return _origQUE(self,av,aH)end end;
if CDOTA_Bot_Script.ActionPush_UseAbilityOnEntity then local _origPUE=CDOTA_Bot_Script.ActionPush_UseAbilityOnEntity;function CDOTA_Bot_Script:ActionPush_UseAbilityOnEntity(av,aH)if av==nil or av:IsHidden() then return nil end;local ok,blk=pcall(_shouldBlockSupportSpellOnEntity,self,av,aH)if ok and blk then return nil end;return _origPUE(self,av,aH)end end;
if CDOTA_Bot_Script.Action_UseAbilityOnLocation then local _origUL=CDOTA_Bot_Script.Action_UseAbilityOnLocation;function CDOTA_Bot_Script:Action_UseAbilityOnLocation(av,loc)if av==nil or av:IsHidden() then return nil end;local ok,blk=pcall(_shouldBlockSupportSpellOnLocation,self,av,loc)if ok and blk then return nil end;return _origUL(self,av,loc)end end;
if CDOTA_Bot_Script.ActionQueue_UseAbilityOnLocation then local _origQUL=CDOTA_Bot_Script.ActionQueue_UseAbilityOnLocation;function CDOTA_Bot_Script:ActionQueue_UseAbilityOnLocation(av,loc)if av==nil or av:IsHidden() then return nil end;local ok,blk=pcall(_shouldBlockSupportSpellOnLocation,self,av,loc)if ok and blk then return nil end;return _origQUL(self,av,loc)end end;
if CDOTA_Bot_Script.ActionPush_UseAbilityOnLocation then local _origPUL=CDOTA_Bot_Script.ActionPush_UseAbilityOnLocation;function CDOTA_Bot_Script:ActionPush_UseAbilityOnLocation(av,loc)if av==nil or av:IsHidden() then return nil end;local ok,blk=pcall(_shouldBlockSupportSpellOnLocation,self,av,loc)if ok and blk then return nil end;return _origPUL(self,av,loc)end end;local aJ=CDOTA_Bot_Script.GetAssignedLane;function CDOTA_Bot_Script:GetAssignedLane()if not self or self:GetTeam()~=GetTeam()then log("[OVERRIDE] GetAssignedLane on non-teammate: unit=%s unitTeam=%s runningTeam=%s\n%s",tostring(self and self:GetUnitName()),tostring(self and self:GetTeam()),tostring(GetTeam()),e(2))return LANE_NONE end;return aJ(self)end;local aK=CDOTA_Bot_Script.GetTarget;function CDOTA_Bot_Script:GetTarget()if not self or not self:IsBot()then return nil end;return aK(self)end;local aL=CDOTA_Bot_Script.GetAttackRange;function CDOTA_Bot_Script:GetAttackRange()if not self:CanBeSeen()then return 200 end;return aL(self)end;local aM=CDOTA_Bot_Script.ActionImmediate_SwapItems;local aN=6+5;function CDOTA_Bot_Script:ActionImmediate_SwapItems(aO,aP)local aQ=self:GetUnitName()if self.itemSwapTime==nil then self.itemSwapTime=0 end;if#(self:GetNearbyHeroes(1000,true,BOT_MODE_NONE)or{})==0 and DotaTime()-self.itemSwapTime>aN then self.itemSwapTime=DotaTime()return aM(self,aO,aP)else end;return nil end;local aR=CDOTA_Bot_Script.GetUnitToLocationDistance;function CDOTA_Bot_Script:GetUnitToLocationDistance(a0,a1)if a1==nil then log("[WARN] GetUnitToLocationDistance nil location for %s",self:GetUnitName())return 200 end;return aR(self,a0,a1)end;local aS=CDOTA_Bot_Script.GetHealth;function CDOTA_Bot_Script:GetHealth()if self==nil or not self:CanBeSeen()then return 666 end;local aT=aS(self)if self~=nil and self:GetUnitName()=='npc_dota_hero_medusa'and aT>0 then local aU=self:GetMana()local aV=0.95;if self:GetLevel()<12 then aV=0.5 end;local aW=2.6;local aX=aU*aW*aV;return aT+aX end;return aT end;local aY=CDOTA_Bot_Script.GetMaxHealth;function CDOTA_Bot_Script:GetMaxHealth()if self~=nil and self:GetUnitName()=='npc_dota_hero_medusa'then local aV=0.95;if self:GetLevel()<12 then aV=0.5 end;local aW=2.6;local aZ=self:GetMaxMana()*aW*aV;return aY(self)+aZ end;return aY(self)end;function CDOTA_Bot_Script:OriginalGetHealth()return aS(self)end;function CDOTA_Bot_Script:OriginalGetMaxHealth()return aY(self)end;local a_=CDOTA_Bot_Script.GetMana;function CDOTA_Bot_Script:GetMana()if self~=nil and self:GetUnitName()=='npc_dota_hero_huskar'then return 0 end;return a_(self)end;local b0=CDOTA_Bot_Script.GetMaxMana;function CDOTA_Bot_Script:GetMaxMana()if self~=nil and self:GetUnitName()=='npc_dota_hero_huskar'then return 0 end;return b0(self)end;local b1={orig_GetTeamPlayers=D,GetTeamPlayers=GetTeamPlayers}return b1