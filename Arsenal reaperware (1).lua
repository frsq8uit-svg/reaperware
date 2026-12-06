-- REAPERWARE v8 | Monolith UI
local RunService       = game:GetService("RunService")
local Players          = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local HttpService      = game:GetService("HttpService")
local workspace; pcall(function() workspace = cloneref(game:GetService("Workspace")) end)
if not workspace then workspace = game:GetService("Workspace") end
local lp               = Players.LocalPlayer
local camera           = workspace.CurrentCamera
local IS_ARSENAL       = true  -- works on all Arsenal copies / versions
local function getHum() local c=lp.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c=lp.Character; return c and c:FindFirstChild("HumanoidRootPart") end

local function RWerr() end

local _btnCol = Color3.fromRGB(255,255,255)

-- ── LIBRARY ──────────────────────────────────────────────────
local Library = loadstring(game:HttpGet(
    "https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/Library.lua"
))()

-- ── ADDONS (loaded right after library so they're ready when Settings tab builds) ──
local SaveManager, ThemeManager, InterfaceManager
pcall(function() SaveManager      = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/addons/SaveManager.lua"))() end)
pcall(function() ThemeManager     = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/addons/ThemeManager.lua"))() end)
pcall(function() InterfaceManager = loadstring(game:HttpGet("https://raw.githubusercontent.com/deividcomsono/Obsidian/refs/heads/main/addons/InterfaceManager.lua"))() end)
if SaveManager  then pcall(function() SaveManager:SetLibrary(Library)      end) end
if ThemeManager then pcall(function() ThemeManager:SetLibrary(Library)     end) end
if InterfaceManager then pcall(function() InterfaceManager:SetLibrary(Library) end) end
if SaveManager  then pcall(function() SaveManager:IgnoreThemeSettings()    end) end
if SaveManager  then pcall(function() SaveManager:SetFolder("REAPERWARE")  end) end
if SaveManager  then pcall(function() SaveManager:SetSubFolder("Arsenal")  end) end
if ThemeManager then pcall(function() ThemeManager:SetFolder("REAPERWARE") end) end

-- ── FONT ─────────────────────────────────────────────────────
-- Font.fromEnum not supported on all Delta versions; use Enum.Font fallback

-- ── FLAGS ─────────────────────────────────────────────────────
local A = { on=false,
            ragebot=false, rage_projspeed=1,
            fov=150,smooth=0,part="Head",
            team=false,vis=false,pred=false,pred_amt=0.1,
            aim360=false,
            aim_dist=200,
            target_mode="View",
            sticky=false, aim_walls=false, aim_snap=false,
            aim_speed=15, aim_method="Camera",
            _stickyTarget=nil, _stickyPlayer=nil,
            fov_circle=false,fov_fill=false,fov_col=Color3.fromRGB(255,255,255),
            fov_col2=Color3.fromRGB(255,255,255),
            fov_fill_col=Color3.fromRGB(160,160,160), fov_fill_col2=Color3.fromRGB(80,80,80),
            fov_fill_alpha=0.4, fov_outline_alpha=0.2, fov_thickness=2,
            fov_fill_grad_angle=45,
            fov_rot_speed=90, fov_follow_target=false, fov_follow_gun=false, fov_circle_deco=false,
            fov_rainbow=false,
            killall_team=true,
            killall_dist=500,
            gk_max_dist=500,
            killtgt_team=true,
            killtgt_dist=500 }

-- watermark flag
local C = { watermark=false }
local E = { speed=false,speed_val=60, fly=false,fly_speed=60, fly_mode="Camera (Look Dir)",
            noclip=false,
            shiftlock=false,
            autojump=false, jumpboost=false, jumpboost_pow=100,
            spin=false,spin_spd=10,
            hitbox=false,hitbox_sz=5,hitbox_vis=false,hitbox_rainbow=false,
            nospread=false,noreload=false,rapidfire=false,instabull=false,
            forceauto=false, norecoil=false,
            infiammo_stored=false, infiammo_stored_amt=200,
            infiammo_curse=false, infiammo_override=false,
            thirdperson=false, thirdperson_dist=0,
            -- third person lock
            -- rainbow gun
            rbow_wave=false, rbow_wave_spread=0.125, rbow_speed=0.0001, rbow_gun_glow=0,
            -- gun static skin + material (shared by static skin and rainbow gun)
            gun_skin=false, gun_col=Color3.fromRGB(255,0,0), gun_mat="Solid",
            -- arm skin
            arm_skin=false, arm_col=Color3.fromRGB(255,255,255), arm_mat="Plastic",
            -- rainbow arm
            rbow_arm=false, rbow_arm_speed=0.0001, rbow_arm_spread=0.125, rbow_arm_mat="Plastic", rbow_arm_glow=0,
            -- bullet redirection
}

-- ── VISUALS FLAGS ─────────────────────────────────────────────
local V = {
    esp_box=false, esp_tool=false, esp_skel=false,
    box_type="Normal",    -- "Normal" | "Corner"
    esp_names=false,
    esp_health=false,
    esp_fill=false, esp_fill_alpha=0.75,
    esp_fill_col=Color3.fromRGB(255,255,255), esp_fill_col2=Color3.fromRGB(180,180,255),
    esp_fill_grad_angle=45,
    esp_img_fill=false, esp_img_fill_id="rbxthumb://type=Asset&id=11176073582&w=420&h=420",
    esp_dist=false,
    esp_chams=false,
    esp_rainbow=false,
    esp_highlight=false, esp_hl_alpha=0.5,
    esp_col=Color3.fromRGB(255,255,255),
    -- hitsounds
    hitsound_en=false, hitsound_sel="csgo", hitsound_vol=0.7, hitsound_pitch=1.0,
    hitsound_disable_default=false, hitsound_randpitch=false,
    hitsound_pitch_min=0.7, hitsound_pitch_max=1.4,
    -- esp gradient
    esp_grad=false, esp_grad_col1=Color3.fromRGB(120,81,166), esp_grad_col2=Color3.fromRGB(255,255,255),
    esp_grad_flow=false, esp_grad_flow_speed=1,
    -- tracers
    tracer_en=false, tracer_col=Color3.fromRGB(255,255,255), tracer_teamcheck=false,
    tracer_origin="Bottom",  -- "Bottom" | "Middle" | "Upper"
    tracer_thick=1,
    esp_teamcheck=false,
    esp_max_dist_en=false, esp_max_dist=500,
    tracer_outline_thick=0.5,
    -- bullet tracers
    bt_en=false,
    bt_col=Color3.fromRGB(255,255,255), bt_col2=Color3.fromRGB(255,255,255),
    bt_dur=0, bt_tex="Default (solid)",
    bt_width0=0.08, bt_width1=0.08,
    bt_glow=1, bt_speed=1,
    bt_spring=false, bt_spring_spd=12, bt_spring_damp=0.6,
    bt_curve=false, bt_curve_h=14,
    bt_travel=0, bt_shrinkfade=false,
    bt_fadetime=0.08,
    -- self esp
    self_esp_en=false,
}

-- ── RAINBOW ──────────────────────────────────────────────────
local _rbHue = 0
-- One shared rainbow clock: everything rainbow reads this, so it all stays in sync
-- (time-based, so it doesn't matter which loop reads it first in a frame)
local RB_SPEED = 0.5   -- full colour cycles per second
local function rbHue() return (os.clock() * RB_SPEED) % 1 end
local function rbColor() return Color3.fromHSV(rbHue(), 1, 1) end
local _rbHue2 = 0
local function zz(x) return math.acos(math.cos(x * math.pi)) / math.pi end
local zigzag = zz  -- alias
local _rbGunHue = 1  -- independent accumulator for rainbow gun (starts at 1 like AdvanceTech c)
local _rbGunMat  = nil  -- last applied material, so we only write it when it changes
local _rbGunArms = nil  -- last seen Arms reference; if it changes (gun swap), force mat reapply
local _rbArmHue  = 1   -- independent accumulator for rainbow arm
local _rbArmMat  = nil
local _rbArmArms = nil
local _castTarget = nil  -- unused, kept for compat

local function getArms()
    return game.Workspace.Camera:FindFirstChild("Arms")
end

-- Shared muzzle position: MuzzleFlash attachment → furthest-forward BasePart → head fallback
local function getMuzzlePos()
    local char = lp.Character
    local head = char and char:FindFirstChild("Head")
    local arms = getArms()
    if arms then
        for _, desc in pairs(arms:GetDescendants()) do
            if desc:IsA("Attachment") and desc.Name == "MuzzleFlash" then
                return desc.WorldPosition
            end
        end
        local camCF = camera.CFrame; local bestDot = -math.huge; local best = nil
        for _, desc in pairs(arms:GetDescendants()) do
            if desc:IsA("BasePart") then
                local dot = camCF.LookVector:Dot((desc.Position - camCF.Position).Unit)
                if dot > bestDot then bestDot = dot; best = desc.Position end
            end
        end
        if best then return best end
    end
    return head and head.Position or camera.CFrame.Position
end

-- Material name → Enum.Material mapping for gun/viewmodel
local MAT_MAP = {
    ["Solid"]     = Enum.Material.SmoothPlastic,
    ["Neon"]      = Enum.Material.Neon,
    ["ForceField"]= Enum.Material.ForceField,
    ["Glass"]     = Enum.Material.Glass,
    ["Chrome"]    = Enum.Material.SmoothPlastic,  -- closest; tint via color
    ["Ice"]       = Enum.Material.Glass,
    ["Diamond"]   = Enum.Material.Glass,
    ["Hologram"]  = Enum.Material.ForceField,
    ["Ghost"]     = Enum.Material.Glass,
    ["Obsidian"]  = Enum.Material.SmoothPlastic,
    ["Gold Foil"] = Enum.Material.SmoothPlastic,
    ["Frostbite"] = Enum.Material.Glass,
    ["Plasma"]    = Enum.Material.Neon,
    ["Molten"]    = Enum.Material.Neon,
    ["Prism"]     = Enum.Material.ForceField,
    ["Wireframe"] = Enum.Material.ForceField,  -- no true wireframe material; FF grid is closest
}
local MAT_VALS = {"Solid","Neon","ForceField","Wireframe","Glass","Chrome","Ice","Diamond","Hologram","Ghost","Obsidian","Gold Foil","Frostbite","Plasma","Molten","Prism"}

-- Arm skin material map (BasePart materials supported on viewmodel arms)
local ARM_MAT_MAP = {
    ["Plastic"]    = Enum.Material.SmoothPlastic,
    ["ForceField"] = Enum.Material.ForceField,
    ["Wood"]       = Enum.Material.Wood,
    ["Grass"]      = Enum.Material.Grass,
    ["Neon"]       = Enum.Material.Neon,
    ["Glass"]      = Enum.Material.Glass,
    ["Ice"]        = Enum.Material.Ice,
    ["Wireframe"]  = Enum.Material.ForceField,  -- no true wireframe material; FF grid is closest
}
local ARM_MAT_VALS = {"Plastic","ForceField","Wireframe","Wood","Grass","Neon","Glass","Ice","SmoothPlastic","Fabric","Metal","Marble"}

-- Arms MeshPart cache — rebuilt only when Arms changes, not every frame
local _rbArmsRef = nil
local _rbMeshCache = {}

-- ── OPTIMIZATIONS FLAGS ───────────────────────────────────────
local OPT = { no_particles=false, no_shadows=false, low_quality=false,
              no_postfx=false, no_textures=false, no_atmosphere=false,
              fps_cap_en=false, fps_cap=60 }
local _optSaved = { particle={}, texture={}, post={}, shadows=false, quality=false, atmo=false }
local _origShadow, _origQuality, _origAtmoDensity

local function _optApplyParticle(inst, on)
    local pc = {"ParticleEmitter","Trail","Smoke","Fire","Sparkles","Explosion"}
    local is=false; for _,cn in ipairs(pc) do if inst:IsA(cn) then is=true; break end end
    if not is then return end
    if on then
        if _optSaved.particle[inst]==nil then _optSaved.particle[inst]=inst.Enabled end
        pcall(function() inst.Enabled=false end)
    elseif _optSaved.particle[inst]~=nil then
        pcall(function() inst.Enabled=_optSaved.particle[inst] end)
        _optSaved.particle[inst]=nil
    end
end
local function _optApplyTexture(inst, on)
    if not (inst:IsA("Decal") or inst:IsA("Texture")) then return end
    if on then
        if _optSaved.texture[inst]==nil then _optSaved.texture[inst]=inst.Transparency end
        pcall(function() inst.Transparency=1 end)
    elseif _optSaved.texture[inst]~=nil then
        pcall(function() inst.Transparency=_optSaved.texture[inst] end)
        _optSaved.texture[inst]=nil
    end
end
local function _optApplyPost(inst, on)
    local pc2={"BloomEffect","BlurEffect","ColorCorrectionEffect","DepthOfFieldEffect","SunRaysEffect"}
    local is2=false; for _,cn in ipairs(pc2) do if inst:IsA(cn) then is2=true; break end end
    if not is2 then return end
    if on then
        if _optSaved.post[inst]==nil then _optSaved.post[inst]=inst.Enabled end
        pcall(function() inst.Enabled=false end)
    elseif _optSaved.post[inst]~=nil then
        pcall(function() inst.Enabled=_optSaved.post[inst] end)
        _optSaved.post[inst]=nil
    end
end
local function _optScanWorkspace()
    task.spawn(function()
        local list=workspace:GetDescendants()
        for i=1,#list do
            _optApplyParticle(list[i], OPT.no_particles)
            _optApplyTexture(list[i], OPT.no_textures)
            if i%500==0 then task.wait() end
        end
    end)
end
local function _optScanLighting()
    local Lighting=game:GetService("Lighting")
    for _,inst in ipairs(Lighting:GetDescendants()) do _optApplyPost(inst, OPT.no_postfx) end
end
local function _optApplyShadows()
    local Lighting=game:GetService("Lighting")
    if OPT.no_shadows then
        if not _origShadow then _origShadow=Lighting.GlobalShadows end
        pcall(function() Lighting.GlobalShadows=false end)
    elseif _origShadow~=nil then
        pcall(function() Lighting.GlobalShadows=_origShadow end); _origShadow=nil
    end
end
local function _optApplyQuality()
    pcall(function()
        local r=settings().Rendering
        if OPT.low_quality then
            if not _origQuality then _origQuality=r.QualityLevel end
            r.QualityLevel=Enum.QualityLevel.Level01
        elseif _origQuality~=nil then
            r.QualityLevel=_origQuality; _origQuality=nil
        end
    end)
end
local function _optApplyAtmosphere()
    local Lighting=game:GetService("Lighting")
    local atmo=Lighting:FindFirstChildOfClass("Atmosphere")
    if OPT.no_atmosphere then
        if atmo then
            if not _origAtmoDensity then _origAtmoDensity=atmo.Density end
            pcall(function() atmo.Density=0 end)
        end
        local clouds=workspace:FindFirstChild("Terrain") and workspace.Terrain:FindFirstChildOfClass("Clouds")
        if clouds then pcall(function() clouds.Enabled=false end) end
    else
        if atmo and _origAtmoDensity then pcall(function() atmo.Density=_origAtmoDensity end); _origAtmoDensity=nil end
        local clouds=workspace:FindFirstChild("Terrain") and workspace.Terrain:FindFirstChildOfClass("Clouds")
        if clouds then pcall(function() clouds.Enabled=true end) end
    end
end
local function _optApplyFpsCap()
    if not setfpscap then return end
    if OPT.fps_cap_en then pcall(setfpscap, OPT.fps_cap) else pcall(setfpscap, 1000) end
end
-- Hook DescendantAdded for live application
workspace.DescendantAdded:Connect(function(inst)
    if OPT.no_particles then _optApplyParticle(inst, true) end
    if OPT.no_textures  then _optApplyTexture(inst, true) end
end)
pcall(function()
    game:GetService("Lighting").DescendantAdded:Connect(function(inst)
        if OPT.no_postfx then _optApplyPost(inst, true) end
    end)
end)

-- ── FFLAG INJECTOR ────────────────────────────────────────────
local _FFLAG_PRESET = [==[
{
  "FFlagDebugGraphicsPreferVulkan": "True",
  "FFlagDebugGraphicsDisableDirect3D11": "True",
  "FFlagDisablePostFx": "True",
  "FIntDebugForceMSAASamples": "1",
  "DFIntDebugFRMQualityLevelOverride": "1",
  "DFFlagTextureQualityOverrideEnabled": "True",
  "DFIntTextureQualityOverride": "0",
  "FIntRenderShadowIntensity": "0",
  "FIntRenderShadowmapBias": "0",
  "FFlagRenderShadowSkipHugeCulling": "True",
  "FIntRenderLocalLightUpdatesMax": "1",
  "FIntRenderLocalLightUpdatesMin": "1",
  "FIntRenderLocalLightFadeInMs": "0",
  "FFlagGlobalWindActivated": "False",
  "FFlagGlobalWindRendering": "False",
  "FIntFRMMinGrassDistance": "0",
  "FIntFRMMaxGrassDistance": "0",
  "FIntRenderGrassDetailStrands": "0",
  "FIntRenderGrassHeightScaler": "0",
  "FIntGrassMovementReducedMotionFactor": "0",
  "FIntTerrainArraySliceSize": "0",
  "FIntSSAOMipLevels": "1",
  "FFlagDebugSSAOForce": "False",
  "FIntRobloxGuiBlurIntensity": "0",
  "FIntBloomFrmCutoff": "-1",
  "FFlagRenderNoLowFrmBloom": "False",
  "DFIntMaxFrameBufferSize": "4",
  "FFlagFastGPULightCulling3": "True",
  "FFlagDebugForceFSMCPULightCulling": "True",
  "FFlagRenderEnableGlobalInstancingD3D11": "True",
  "FFlagCommitToGraphicsQualityFix": "True",
  "DFIntTaskSchedulerTargetFps": "10000",
  "FFlagTaskSchedulerLimitTargetFpsTo2402": "False",
  "FFlagHandleAltEnterFullscreenManually": "False",
  "FIntTargetRefreshRate": "144",
  "FIntRefreshRateLowerBound": "120",
  "DFIntTextureCompositorActiveJobs": "0",
  "FIntTextureCompositorLowResFactor": "4",
  "DFIntDebugLimitMinTextureResolutionWhenSkipMips": "0",
  "FIntTextureCompositorMaxTextureSize": "256",
  "FIntDebugTextureManagerSkipMips": "-1",
  "DFIntDebugAdditionalNumberOfMipsToSkipForNonAlbedoTextures": "0",
  "FFlagDontRerenderForBadTexture": "True",
  "FFlagDontRenderInGameAds": "True",
  "FIntCameraMaxZoomDistance": "999999",
  "FFlagRenderTestEnableDistanceCulling": "True",
  "FFlagOcclusionCullingBetaFeature": "True",
  "FIntOcclusionCullingBetaFeatureRolloutPercent": "100",
  "FFlagEnableCullableScene2OptimizeStep": "True",
  "FIntEnableCullableScene2HundredthPercent3": "100"
}
]==]

local function _injectFFlags()
    local http = game:GetService("HttpService")
    local ok, decoded = pcall(function() return http:JSONDecode(_FFLAG_PRESET) end)
    if not ok or type(decoded) ~= "table" then
        warn("[reaperware] FFlag JSON parse failed")
        return
    end
    -- find setter (Delta / syn / generic)
    local setter = (getgenv and getgenv().setfflag)
        or (typeof(setfflag)=="function" and setfflag)
        or (typeof(set_fflag)=="function" and set_fflag)
        or (syn and syn.set_fflag)
    local applied, total = 0, 0
    if setter then
        for name, value in pairs(decoded) do
            total = total + 1
            if pcall(setter, name, tostring(value)) then applied = applied + 1 end
        end
    else
        total = 0
    end
    -- save JSON for executor import
    local saved = false
    pcall(function()
        if makefolder and not (isfolder and isfolder("reaperware")) then
            pcall(makefolder, "reaperware")
        end
        if writefile then
            writefile("reaperware/fflags.json", _FFLAG_PRESET)
            saved = true
        end
    end)
    -- notify result
    local msg
    if setter then
        msg = string.format("FFlags: %d/%d applied live. Rejoin for full effect!", applied, total)
    else
        msg = "Executor has no setfflag — JSON saved to reaperware/fflags.json. Import via executor then rejoin."
    end
    if saved and setter then
        msg = msg .. " (also saved to reaperware/fflags.json)"
    end
    -- try to show via obsidian notification, fallback warn
    pcall(function()
        Library:Notify(msg, 6)
    end)
    warn("[reaperware] " .. msg)
end

-- ── HITSOUND TABLE ────────────────────────────────────────────
local _hitsoundDir = {
    ["windows xp"]              = "rbxassetid://108009100115241",
    ["minecraft bow"]           = "rbxassetid://3442683707",
    ["neverlose"]               = "rbxassetid://97643101798871",
    ["steve"]                   = "rbxassetid://132883456216684",
    ["among us"]                = "rbxassetid://93866204681438",
    ["bonk"]                    = "rbxassetid://5766898159",
    ["rust"]                    = "rbxassetid://1255040462",
    ["fatality"]                = "rbxassetid://6534947869",
    ["hitmarker"]               = "rbxassetid://133749572213659",
    ["csgo"]                    = "rbxassetid://5764885315",
    ["minecraft success"]       = "rbxassetid://131197435969853",
}
-- parent sounds to SoundService so they always play at full volume regardless of position
local _sndService = game:GetService("SoundService")
-- persistent sound object — reuse it, just swap SoundId and replay
local _hsSound = Instance.new("Sound")
_hsSound.Name = "RW_Hitsound"
_hsSound.Volume = 0.7
_hsSound.PlaybackSpeed = 1.0
_hsSound.RollOffMaxDistance = 999999
pcall(function() _hsSound.Parent = _sndService end)
if not _hsSound.Parent then _hsSound.Parent = workspace end

-- _playHitsound(force) — force=true bypasses enable check (test button)
local function _playHitsound(force)
    if not force and not V.hitsound_en then return end
    local assetId = _hitsoundDir[V.hitsound_sel] or _hitsoundDir["csgo"]
    if not assetId or assetId == "" then return end
    pcall(function()
        _hsSound.SoundId = assetId
        _hsSound.Volume = V.hitsound_vol
        if V.hitsound_randpitch then
            local lo = V.hitsound_pitch_min or 0.7
            local hi = V.hitsound_pitch_max or 1.4
            _hsSound.PlaybackSpeed = lo + math.random() * (hi - lo)
        else
            _hsSound.PlaybackSpeed = V.hitsound_pitch
        end
        _hsSound:Stop()
        _hsSound:Play()
    end)
end

-- Hitsound method 1: Damage.Changed (moehack approach — Arsenal sets lp.Damage IntValue when you deal damage)
task.defer(function()
    pcall(function()
        local dmgVal = lp:WaitForChild("Damage", 5)
        if dmgVal then
            dmgVal.Changed:Connect(function(v)
                if v > 0 and V.hitsound_en then
                    _playHitsound(true)
                end
            end)
        end
    end)
end)

-- Hitsound method 2: MyHitPart RemoteEvent fallback
task.defer(function()
    pcall(function()
        local myHitPart = game:GetService("ReplicatedStorage"):WaitForChild("Events",5)
        if myHitPart then
            myHitPart = myHitPart:WaitForChild("MyHitPart", 5)
            if myHitPart then
                myHitPart.OnClientEvent:Connect(function()
                    _playHitsound(false)  -- respects enable toggle
                end)
            end
        end
    end)
end)

-- disable Arsenal's default hitmarker sound
local _origHMSound = {}
local _hmMuteConn = nil

local function _muteSound(s)
    if not s:IsA("Sound") then return end
    local n = s.Name:lower()
    if n:find("hit") or n:find("marker") or n:find("ding") or n:find("damage") then
        if _origHMSound[s] == nil then _origHMSound[s] = s.Volume end
        pcall(function() s.Volume = 0 end)
    end
end

local function _applyDisableDefault(en)
    if en then
        -- Scan all containers Arsenal uses for hitmarker sounds
        local containers = {workspace, lp.PlayerGui, game:GetService("SoundService")}
        for _, container in ipairs(containers) do
            pcall(function()
                for _, s in ipairs(container:GetDescendants()) do _muteSound(s) end
            end)
        end
        -- Watch for sounds added dynamically (Arsenal creates them on hit)
        if not _hmMuteConn then
            _hmMuteConn = game.DescendantAdded:Connect(function(s)
                if V.hitsound_disable_default then
                    pcall(function() _muteSound(s) end)
                end
            end)
        end
        -- Also hook PlaybackSpeed trick: mute via RollOffMaxDistance=0 as fallback
        pcall(function()
            for _, s in ipairs(game:GetService("SoundService"):GetDescendants()) do
                if s:IsA("Sound") then _muteSound(s) end
            end
        end)
    else
        -- Restore all saved volumes
        for s, v in pairs(_origHMSound) do
            pcall(function() if s and s.Parent then s.Volume = v end end)
        end
        _origHMSound = {}
        if _hmMuteConn then _hmMuteConn:Disconnect(); _hmMuteConn = nil end
    end
end


local espObjects = {}
-- pre-cached ColorSequences so we don't allocate garbage every frame
local _hpGradCS = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,255,0)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(255,0,0)),
})

-- ── BOX SOLVE (torso-based, tight fit) ───────────────────────
local function box_solve(torso)
    if not torso then return nil end
    local vp = camera.ViewportSize
    local lp3 = camera.CFrame:PointToObjectSpace(torso.Position)
    if -lp3.Z <= 0 then return nil end
    local top_w = torso.Position + torso.CFrame.UpVector*1.8 + camera.CFrame.UpVector
    local bot_w = torso.Position - torso.CFrame.UpVector*2.5 - camera.CFrame.UpVector
    local function toScreen(w)
        local lc = camera.CFrame:PointToObjectSpace(w)
        local hh2 = -lc.Z * math.tan(math.rad(camera.FieldOfView/2))
        local hw2 = (vp.X/vp.Y)*hh2
        local fc = Vector3.new(-hw2,hh2,lc.Z)
        local rel = lc - fc
        local sx = rel.X/(hw2*2)*vp.X
        local sy = -rel.Y/(hh2*2)*vp.Y
        local onScreen = -lc.Z>0 and sx>=0 and sx<=vp.X and sy>=0 and sy<=vp.Y
        return Vector2.new(sx,sy), onScreen
    end
    local topS,topOn = toScreen(top_w)
    local botS,botOn = toScreen(bot_w)
    local dist = (torso.Position - camera.CFrame.Position).Magnitude
    local H = math.max(math.abs(botS.Y - topS.Y), 3)
    local W = math.max(H/1.5, 3)
    local bx = math.floor((topS.X+botS.X)/2 - W/2)
    local by = math.floor(math.min(topS.Y,botS.Y))
    return Vector2.new(math.floor(W),math.floor(H)), Vector2.new(bx,by), topOn or botOn, dist
end

-- ── ESP GUI ───────────────────────────────────────────────────
local espGui = Instance.new("ScreenGui")
espGui.Name = "RW_ESP"; espGui.IgnoreGuiInset = true; espGui.ResetOnSpawn = false
pcall(function() espGui.Parent = gethui() end)
if not espGui.Parent then espGui.Parent = lp.PlayerGui end

-- ── BUILD ESP (staggered one-per-tick, outlined box + gradient healthbar) ──
local function buildESP(p)
    local o = {}

    -- root holder
    local holder = Instance.new("Frame")
    holder.BackgroundTransparency=1; holder.BorderSizePixel=0
    holder.ZIndex=10; holder.ClipsDescendants=false
    holder.Visible=false; holder.Parent=espGui
    o.holder=holder

    -- outer black outline
    local fOuter=Instance.new("Frame")
    fOuter.Size=UDim2.new(1,4,1,4); fOuter.Position=UDim2.fromOffset(-2,-2)
    fOuter.BackgroundTransparency=1; fOuter.BorderSizePixel=0; fOuter.ZIndex=8; fOuter.Parent=holder
    local sOuter=Instance.new("UIStroke"); sOuter.Color=Color3.fromRGB(0,0,0)
    sOuter.Thickness=1; sOuter.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; sOuter.Parent=fOuter
    o.fOuter=fOuter

    -- middle colored box
    local fMid=Instance.new("Frame")
    fMid.Size=UDim2.new(1,2,1,2); fMid.Position=UDim2.fromOffset(-1,-1)
    fMid.BackgroundTransparency=1; fMid.BorderSizePixel=0; fMid.ZIndex=9; fMid.Parent=holder
    local sMid=Instance.new("UIStroke"); sMid.Color=Color3.fromRGB(255,255,255)
    sMid.Thickness=1; sMid.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; sMid.Parent=fMid
    o.fMid=fMid; o.midStroke=sMid

    -- inner black outline
    local fInner=Instance.new("Frame")
    fInner.Size=UDim2.fromScale(1,1); fInner.Position=UDim2.fromOffset(0,0)
    fInner.BackgroundTransparency=1; fInner.BorderSizePixel=0; fInner.ZIndex=10; fInner.Parent=holder
    local sInner=Instance.new("UIStroke"); sInner.Color=Color3.fromRGB(0,0,0)
    sInner.Thickness=1; sInner.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; sInner.Parent=fInner
    o.fInner=fInner

    -- health bar: black bg frame
    local hbg=Instance.new("Frame")
    hbg.AnchorPoint=Vector2.new(1,0); hbg.Position=UDim2.new(0,-2,0,-1)
    hbg.Size=UDim2.new(0,4,1,2); hbg.BackgroundColor3=Color3.fromRGB(0,0,0)
    hbg.BorderSizePixel=0; hbg.ZIndex=11; hbg.Visible=false; hbg.Parent=holder
    local hbgStroke=Instance.new("UIStroke"); hbgStroke.Color=Color3.fromRGB(0,0,0)
    hbgStroke.Thickness=1; hbgStroke.ApplyStrokeMode=Enum.ApplyStrokeMode.Border; hbgStroke.Parent=hbg
    o.hbg=hbg

    -- gradient fill frame (green top → red bottom)
    local hfull=Instance.new("Frame")
    hfull.Size=UDim2.fromScale(1,1); hfull.BackgroundColor3=Color3.fromRGB(255,255,255)
    hfull.BorderSizePixel=0; hfull.ZIndex=12; hfull.Parent=hbg
    local hgrad=Instance.new("UIGradient"); hgrad.Rotation=90
    hgrad.Color=ColorSequence.new({
        ColorSequenceKeypoint.new(0,Color3.fromRGB(0,255,0)),
        ColorSequenceKeypoint.new(1,Color3.fromRGB(255,0,0))
    }); hgrad.Parent=hfull
    o.hfull=hfull; o.hgrad=hgrad

    -- black cover slides down from top to mask health loss
    local cover=Instance.new("Frame")
    cover.AnchorPoint=Vector2.new(0,0); cover.Position=UDim2.fromScale(0,0)
    cover.Size=UDim2.fromScale(1,0); cover.BackgroundColor3=Color3.fromRGB(0,0,0)
    cover.BorderSizePixel=0; cover.ZIndex=13; cover.Parent=hbg
    o.cover=cover

    -- name label
    local nameL=Instance.new("TextLabel")
    nameL.Size=UDim2.new(1,0,0,0); nameL.AnchorPoint=Vector2.new(0,1)
    nameL.Position=UDim2.new(0,0,0,-4); nameL.BackgroundTransparency=1
    nameL.TextColor3=Color3.fromRGB(255,255,255); nameL.TextSize=9
    nameL.Font=Enum.Font.Code; nameL.TextXAlignment=Enum.TextXAlignment.Center
    nameL.TextStrokeTransparency=0; nameL.TextStrokeColor3=Color3.fromRGB(0,0,0)
    nameL.AutomaticSize=Enum.AutomaticSize.Y; nameL.ZIndex=14
    nameL.Text=p.Name; nameL.Visible=false; nameL.Parent=holder
    o.nameL=nameL

    -- distance label
    local distL=Instance.new("TextLabel")
    distL.Size=UDim2.new(1,0,0,0); distL.AnchorPoint=Vector2.new(0,0)
    distL.Position=UDim2.new(0,0,1,4); distL.BackgroundTransparency=1
    distL.TextColor3=Color3.fromRGB(255,255,255); distL.TextSize=9
    distL.Font=Enum.Font.Code; distL.TextXAlignment=Enum.TextXAlignment.Center
    distL.TextStrokeTransparency=0; distL.TextStrokeColor3=Color3.fromRGB(0,0,0)
    distL.AutomaticSize=Enum.AutomaticSize.Y; distL.ZIndex=14
    distL.Text="0m"; distL.Visible=false; distL.Parent=holder
    o.distL=distL

    espObjects[p]=o
    return o
end

local function hideESP(o)
    if not o or not o.holder then return end
    o.holder.Visible=false
end

local function removeESP(p)
    local o=espObjects[p]; if not o then return end
    pcall(function() if o.holder then o.holder:Destroy() end end)
    espObjects[p]=nil
end

Players.PlayerRemoving:Connect(removeESP)

-- ── CHAMS (Highlight AlwaysOnTop = see through walls) ─────────
local function applyChams(p, col)
    pcall(function()
        local c=p.Character; if not c then return end
        if c:FindFirstChild("RW_Cham") then return end
        local hl=Instance.new("Highlight"); hl.Name="RW_Cham"
        hl.DepthMode=Enum.HighlightDepthMode.AlwaysOnTop
        hl.FillColor=col; hl.FillTransparency=0.3
        hl.OutlineColor=col; hl.OutlineTransparency=0
        hl.Parent=c
    end)
end

local function removeChams(p)
    pcall(function()
        local c=p.Character; if not c then return end
        local hl=c:FindFirstChild("RW_Cham"); if hl then hl:Destroy() end
    end)
end

-- Height limiter: skip players whose HRP Y is below the barrier threshold.
-- Arsenal lobby/menu players sit far below the map (typically Y < -100).

-- ── TRACERS + BULLET TRACERS (Frame-based 2D lines) ──────────
do
    local tracerGui = Instance.new("ScreenGui")
    tracerGui.Name = "RW_Tracers"
    tracerGui.IgnoreGuiInset = true
    tracerGui.ResetOnSpawn = false
    tracerGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() tracerGui.Parent = gethui() end)
    if not tracerGui.Parent then tracerGui.Parent = lp.PlayerGui end

    local _tracerStrokes = {}
    local function makeLine()
        local f = Instance.new("Frame")
        f.BorderSizePixel = 0
        -- AnchorPoint (0, 0.5): origin is left-centre of the frame.
        -- Position is set to point A, so the line extends exactly from A to B.
        f.AnchorPoint = Vector2.new(0.5, 0.5)
        f.ZIndex = 25; f.Visible = false
        f.Parent = tracerGui
        local s = Instance.new("UIStroke")
        s.Color = Color3.new(0, 0, 0)
        s.Thickness = 0.5
        s.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        s.Parent = f
        _tracerStrokes[f] = s
        return f
    end

    local function drawLine(f, ax, ay, bx, by, col, thickness)
        local dx, dy = bx-ax, by-ay
        local len = math.sqrt(dx*dx + dy*dy)
        if len < 1 then f.Visible = false; return end
        f.Position  = UDim2.fromOffset((ax+bx)/2, (ay+by)/2)
        f.Size      = UDim2.fromOffset(len, thickness or 1)
        f.Rotation  = math.deg(math.atan2(dy, dx))
        f.BackgroundColor3 = col
        local s = _tracerStrokes[f]
        if s then s.Thickness = V.tracer_outline_thick or 0.5 end
        f.Visible   = true
    end

    -- FROM point based on origin mode
    local function getFrom(tcam, mode)
        local vp = tcam.ViewportSize
        local cx = vp.X / 2
        if mode == "Upper"  then return cx, 0           -- off-screen top edge
        elseif mode == "Middle" then return cx, vp.Y * 0.50
        else return cx, vp.Y end  -- off-screen bottom edge
    end

    -- ── PERSISTENT TRACERS ──
    local tracerLines = {}

    Players.PlayerRemoving:Connect(function(plr)
        local f = tracerLines[plr]
        if f then pcall(function() f:Destroy() end); tracerLines[plr] = nil end
    end)

    RunService.RenderStepped:Connect(function()
        local tcam = workspace.CurrentCamera
        local vp = tcam.ViewportSize
        local cx = vp.X * 0.5

        for _, plr in ipairs(Players:GetPlayers()) do
            if plr == lp then continue end
            if not tracerLines[plr] then tracerLines[plr] = makeLine() end
            local f = tracerLines[plr]

            if not V.tracer_en then f.Visible = false; continue end

            local char = plr.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local hum  = char and char:FindFirstChildOfClass("Humanoid")
            if not root or not hum or hum.Health <= 0 then
                f.Visible = false; continue
            end

            if V.esp_teamcheck or V.tracer_teamcheck then
                local same = false
                pcall(function()
                    if plr.Team and lp.Team and plr.Team == lp.Team then same = true end
                end)
                if same then f.Visible = false; continue end
            end

            -- max distance check (same as ESP box)
            if V.esp_max_dist_en then
                local myRoot = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
                if myRoot and (myRoot.Position - root.Position).Magnitude > (V.esp_max_dist or 500) then
                    f.Visible = false; continue
                end
            end

            -- TO point: always project world position directly — works with or without ESP box enabled.
            -- Upper → head top,  Middle → torso centre,  Bottom → feet level (torso - 3 studs).
            local mode = V.tracer_origin
            local toX, toY
            if mode == "Upper" then
                local head = char:FindFirstChild("Head")
                local wp = head and (head.Position + Vector3.new(0, head.Size.Y * 0.5 + 0.1, 0))
                            or root.Position + Vector3.new(0, 2.5, 0)
                local sp = tcam:WorldToViewportPoint(wp)
                if sp.Z <= 0 then f.Visible = false; continue end
                toX, toY = sp.X, sp.Y
            elseif mode == "Middle" then
                local torso = char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or root
                local sp = tcam:WorldToViewportPoint(torso.Position)
                if sp.Z <= 0 then f.Visible = false; continue end
                toX, toY = sp.X, sp.Y
            else -- Bottom — feet level
                local torso = char:FindFirstChild("LowerTorso") or char:FindFirstChild("Torso") or root
                local sp = tcam:WorldToViewportPoint(torso.Position - Vector3.new(0, 3, 0))
                if sp.Z <= 0 then f.Visible = false; continue end
                toX, toY = sp.X, sp.Y
            end
            if not toX then f.Visible = false; continue end

            -- FROM: edge of screen matching origin side
            local fromX = cx
            local fromY
            if mode == "Upper" then fromY = 0
            elseif mode == "Middle" then fromY = vp.Y * 0.5
            else fromY = vp.Y end

            local col = V.esp_rainbow and rbColor() or V.tracer_col
            drawLine(f, fromX, fromY, toX, toY, col, V.tracer_thick or 1)
        end

        -- clean up lines for players who left
        for plr, f in pairs(tracerLines) do
            if f.Visible then
                local found = false
                for _, p in ipairs(Players:GetPlayers()) do
                    if p == plr then found = true; break end
                end
                if not found then f.Visible = false end
            end
        end
    end)

    -- ── BULLET TRACERS ── (3D Beam, Head → hit position, fades over bt_dur via Debris)
    -- Beam from Head attachment avoids the camera-origin invisibility issue entirely.
    local TweenService = game:GetService("TweenService")

    local function getHitPos(hit)
        if typeof(hit) == "Vector3" then return hit
        elseif typeof(hit) == "CFrame" then return hit.Position
        elseif typeof(hit) == "Instance" then
            if hit:IsA("BasePart") then return hit.Position
            elseif hit:IsA("Attachment") then return hit.WorldPosition
            elseif hit:IsA("Model") then return hit:GetPivot().Position end
        elseif typeof(hit) == "table" and typeof(hit.Position) == "Vector3" then
            return hit.Position
        end
        return nil
    end

    local BT_TEXTURES = {
        ["Default (solid)"] = "",
        ["Lightning"]       = "rbxassetid://446111271",
        ["Beam"]            = "rbxassetid://12781852245",
        ["Heartrate"]       = "rbxassetid://5830549480",
        ["Chain"]           = "rbxassetid://9632168658",
        ["Glitch"]          = "rbxassetid://8089467613",
        ["Swirl"]           = "rbxassetid://5638168605",
        ["Neon"]            = "rbxassetid://6361963422",
        ["Arrow"]           = "rbxassetid://17476697388",
        ["Bullets"]         = "rbxassetid://9841273413",
        ["Laser"]           = "rbxassetid://6091329339",
        ["Line"]            = "rbxassetid://16726866463",
        ["DNA"]             = "rbxassetid://15881443696",
        ["Ray"]             = "rbxassetid://14715282464",
    }

    -- shared tracer loop (moehack-style: one Heartbeat for all active tracers)
    local _btTracers = {}
    local _btCount   = 0
    local _btConn    = nil

    local function _btUpdate(dt)
        for i = _btCount, 1, -1 do
            local t = _btTracers[i]
            t.elapsed = t.elapsed + dt

            -- travel phase: lerp End attachment from origin → hitPos
            if t.travelTime > 0 and t.elapsed < t.travelTime then
                t.endAtt.WorldPosition = t.origin:Lerp(t.hitPos, t.elapsed / t.travelTime)
            else
                if not t.arrived then
                    t.arrived = true
                    t.endAtt.WorldPosition = t.hitPos
                end

                -- spring expand (runs during/after travel)
                if t.spring then
                    local accel = (1 - t.springPos) * t.springSpd * t.springSpd
                                 - 2 * t.springDamp * t.springSpd * t.springVel
                    t.springVel = t.springVel + accel * dt
                    t.springPos = t.springPos + t.springVel * dt
                    t.beam.Width0 = t.w0 * t.springPos
                    t.beam.Width1 = t.w1 * t.springPos
                end

                local sinceArrival = t.travelTime > 0 and t.elapsed - t.travelTime or t.elapsed

                if sinceArrival > t.lifeTime then
                    local alpha = t.fadeTime > 0
                        and math.clamp((sinceArrival - t.lifeTime) / t.fadeTime, 0, 1)
                        or 1

                    if alpha >= 1 then
                        pcall(function() t.beam:Destroy() end)
                        pcall(function() t.startAtt:Destroy() end)
                        pcall(function() t.endAtt:Destroy() end)
                        _btTracers[i] = _btTracers[_btCount]
                        _btTracers[_btCount] = nil
                        _btCount = _btCount - 1
                        continue
                    end

                    if t.shrinkFade then
                        local scale = 1 - alpha
                        t.beam.Width0 = t.w0 * scale
                        t.beam.Width1 = t.w1 * scale
                    else
                        t.beam.Transparency = NumberSequence.new(alpha)
                    end
                end
            end
        end

        if _btCount <= 0 and _btConn then
            _btConn:Disconnect()
            _btConn = nil
        end
    end

    local function fireBT(hitWorldPos)
        if not V.bt_en then return end
        local char = lp.Character
        local head = char and char:FindFirstChild("Head")
        if not head then return end

        local origin = getMuzzlePos()
        local terrain = workspace.Terrain

        -- ── SOLID BEAM STYLE (moehack-inspired default) ──────────────
        local col1 = V.esp_rainbow and rbColor() or V.bt_col
        local col2 = V.bt_col2

        local startAtt = Instance.new("Attachment")
        startAtt.WorldPosition = origin
        startAtt.Parent = terrain

        local endAtt = Instance.new("Attachment")
        endAtt.WorldPosition = origin  -- starts at origin, travels to hitPos
        endAtt.Parent = terrain

        local travelTime = V.bt_travel or 0
        local lifeTime   = V.bt_dur or 0
        local fadeTime   = V.bt_fadetime or 0.08
        local w0 = V.bt_width0; local w1 = V.bt_width1

        local beam = Instance.new("Beam")
        beam.Attachment0  = startAtt
        beam.Attachment1  = endAtt
        beam.Color        = ColorSequence.new(col1, col2)
        beam.Width0       = V.bt_spring and 0 or w0
        beam.Width1       = V.bt_spring and 0 or w1
        beam.FaceCamera   = true
        beam.Segments     = 1
        beam.LightEmission = V.bt_glow
        beam.LightInfluence = 0
        beam.Brightness   = V.bt_glow
        beam.TextureSpeed = V.bt_speed
        beam.TextureLength = 1
        beam.TextureMode  = Enum.TextureMode.Stretch
        local texId = BT_TEXTURES[V.bt_tex] or ""
        if texId ~= "" then beam.Texture = texId end
        beam.Transparency = NumberSequence.new(0)
        beam.Parent       = terrain

        -- curve around walls
        pcall(function()
            if not V.bt_curve then return end
            local dir = hitWorldPos - origin
            local params = RaycastParams.new()
            params.FilterType = Enum.RaycastFilterType.Exclude
            params.FilterDescendantsInstances = {char}
            local blocked = workspace:Raycast(origin, dir, params)
            if not (blocked and (blocked.Position - origin).Magnitude < (dir.Magnitude - 2)) then return end
            local unit = dir.Unit
            local right = unit:Cross(Vector3.yAxis)
            right = right.Magnitude > 0.01 and right.Unit or Vector3.xAxis
            local upv = right:Cross(unit).Unit
            if upv.Y < 0 then upv = -upv end
            local ref = math.abs(upv.Y) < 0.99 and Vector3.yAxis or Vector3.xAxis
            local u0 = upv:Cross(ref).Unit
            local u1 = (-upv):Cross(ref).Unit
            startAtt.CFrame = CFrame.fromMatrix(Vector3.zero, upv, u0)
            endAtt.CFrame   = CFrame.fromMatrix(Vector3.zero, -upv, u1)
            local maxH = V.bt_curve_h
            beam.CurveSize0 = maxH; beam.CurveSize1 = maxH
        end)

        _btCount = _btCount + 1
        _btTracers[_btCount] = {
            origin     = origin,
            hitPos     = hitWorldPos,
            startAtt   = startAtt,
            endAtt     = endAtt,
            beam       = beam,
            travelTime = travelTime,
            lifeTime   = lifeTime,
            fadeTime   = fadeTime,
            w0         = w0,
            w1         = w1,
            shrinkFade = V.bt_shrinkfade,
            spring     = V.bt_spring,
            springPos  = V.bt_spring and 0 or 1,
            springVel  = 0,
            springSpd  = V.bt_spring_spd,
            springDamp = V.bt_spring_damp,
            elapsed    = 0,
            arrived    = false,
        }

        if not _btConn then
            _btConn = RunService.Heartbeat:Connect(_btUpdate)
        end
    end

    -- BT trigger: same Damage.Changed that hitsounds use — fires whenever lp deals damage in Arsenal
    task.defer(function()
        pcall(function()
            local dmgVal = lp:WaitForChild("Damage", 5)
            if not dmgVal then return end
            dmgVal.Changed:Connect(function(v)
                if not V.bt_en or v <= 0 then return end
                -- find the closest enemy in crosshair direction
                local tcam = workspace.CurrentCamera
                local best, bestDot = nil, -math.huge
                local look = tcam.CFrame.LookVector
                local origin = tcam.CFrame.Position
                for _, plr in ipairs(Players:GetPlayers()) do
                    if plr == lp then continue end
                    local r = plr.Character and plr.Character:FindFirstChild("HumanoidRootPart")
                    if not r then continue end
                    local dir = (r.Position - origin)
                    local dot = look:Dot(dir.Unit)
                    if dot > bestDot then bestDot = dot; best = r end
                end
                if best then fireBT(best.Position) end
            end)
        end)
    end)

    _G.RW_fireBT = fireBT
end

-- ── ESP v9 (user-supplied) | always on, no toggle ─────────────
do
    local cam = workspace.CurrentCamera

    local sg = Instance.new("ScreenGui")
    sg.IgnoreGuiInset = true
    sg.ResetOnSpawn = false
    sg.Name = "RW_ESP9"
    pcall(function() sg.Parent = gethui() end)
    if not sg.Parent then sg.Parent = lp.PlayerGui end

    local Corners8 = {
        {1,1,1},{-1,1,1},{1,1,-1},{-1,1,-1},
        {1,-1,1},{-1,-1,1},{1,-1,-1},{-1,-1,-1}
    }

    -- Box geometry from the user's ESP lib (root-part based, fixed proportions)
    local function getScreenPos(world_position)
        local viewport_size = cam.ViewportSize
        local local_position = cam.CFrame:PointToObjectSpace(world_position)
        local aspect_ratio = viewport_size.X / viewport_size.Y
        local half_height = -local_position.Z * math.tan(math.rad(cam.FieldOfView / 2))
        local half_width = aspect_ratio * half_height
        local far_plane_corner = Vector3.new(-half_width, half_height, local_position.Z)
        local relative_position = local_position - far_plane_corner
        local screen_x = relative_position.X / (half_width * 2)
        local screen_y = -relative_position.Y / (half_height * 2)
        local is_on_screen = -local_position.Z > 0 and screen_x >= 0 and screen_x <= 1 and screen_y >= 0 and screen_y <= 1
        return Vector3.new(screen_x * viewport_size.X, screen_y * viewport_size.Y, -local_position.Z), is_on_screen
    end

    local function boxSolve(torso)
        local top    = torso.Position + (torso.CFrame.UpVector * 1.8) + cam.CFrame.UpVector
        local bottom = torso.Position - (torso.CFrame.UpVector * 2.5) - cam.CFrame.UpVector
        local Top, topOn       = getScreenPos(top)
        local Bottom, _        = getScreenPos(bottom)
        if Top.Z <= 0 then return nil end
        local Height = math.max(math.floor(math.abs(Bottom.Y - Top.Y)), 3)
        -- width: derive from height ratio clamped with a distance-based minimum
        -- so the box never collapses to a corner at far distances
        local dist = (torso.Position - cam.CFrame.Position).Magnitude
        local minW = math.max(math.floor(60 / (dist * 0.08 + 1)), 3)
        local Width = math.max(math.floor(Height / 1.5), minW)
        local size = Vector2.new(Width, Height)
        local cx = math.floor(Top.X * 0.5 + Bottom.X * 0.5)
        local pos  = Vector2.new(cx - math.floor(Width * 0.5), math.floor(math.min(Top.Y, Bottom.Y)))
        return size, pos, topOn
    end

    local function getHP(char)
        local h = char:FindFirstChildOfClass("Humanoid")
        if not h then return 100,100 end
        return h.Health, math.max(h.MaxHealth,1)
    end

    -- Arsenal keeps the held gun in Player.NRPBS.EquippedTool (from weapon dump)
    local function getToolName(plr, char)
        local name
        pcall(function()
            local nr = plr:FindFirstChild("NRPBS")
            local et = nr and nr:FindFirstChild("EquippedTool")
            if et and et.Value ~= "" then name = et.Value end
        end)
        if name then return name end
        -- other games: a normal Tool in the character
        for _,v in ipairs(char:GetChildren()) do
            if v:IsA("Tool") then return v.Name end
        end
        return "none"
    end

    local cache = {}

    local function buildBox(plr)
        local holder = Instance.new("Frame")
        holder.BackgroundTransparency = 1
        holder.BorderSizePixel = 0
        holder.ZIndex = 10
        holder.ClipsDescendants = false
        holder.Parent = sg

        local function mk(cls, props)
            local i = Instance.new(cls)
            for k, v in pairs(props) do i[k] = v end
            return i
        end

                -- Normal box (user's lib): black stroke / colour stroke / black stroke
        local normal = mk("Frame", { Name="normal", BackgroundTransparency=1, BorderSizePixel=0,
            Size=UDim2.fromScale(1,1), Parent=holder })
        mk("UIStroke", { Color=Color3.new(0,0,0), LineJoinMode=Enum.LineJoinMode.Miter, Thickness=1, Parent=normal })
        local box_handler = mk("Frame", { BackgroundTransparency=1, BorderSizePixel=0,
            Position=UDim2.new(0,1,0,1), Size=UDim2.new(1,-2,1,-2), Parent=normal })
        local box_color = mk("UIStroke", { Color=Color3.fromRGB(255,255,255), LineJoinMode=Enum.LineJoinMode.Miter, Thickness=1, ZIndex=2, Parent=box_handler })
        local inner = mk("Frame", { BackgroundTransparency=1, BorderSizePixel=0,
            Position=UDim2.new(0,1,0,1), Size=UDim2.new(1,-2,1,-2), Parent=box_handler })
        mk("UIStroke", { Color=Color3.new(0,0,0), LineJoinMode=Enum.LineJoinMode.Miter, Parent=inner })

        -- Corner box (user's lib): 8 black lines each with a coloured core
        local corners = mk("Frame", { Name="corners", BackgroundTransparency=1, BorderSizePixel=0,
            Position=UDim2.new(0,-1,0,2), Size=UDim2.fromScale(1,1), Parent=holder })
        local cornerCores = {}
        local function line(props, coreProps)
            props.Name="line"; props.BorderSizePixel=0; props.BackgroundColor3=Color3.new(0,0,0); props.Parent=corners
            local l = mk("Frame", props)
            coreProps.BorderSizePixel=0; coreProps.BackgroundColor3=Color3.fromRGB(255,255,255); coreProps.Parent=l
            cornerCores[#cornerCores+1] = mk("Frame", coreProps)
        end
        local H_CORE = { Position=UDim2.new(0,1,0,1),  Size=UDim2.new(1,-2,1,-2) }
        local V_CORE = { Position=UDim2.new(0,1,0,-2), Size=UDim2.new(1,-2,1,1) }
        local function c(t) local o={} for k,v in pairs(t) do o[k]=v end return o end
        line({ Position=UDim2.new(0,0,0,-2), Size=UDim2.new(0.4,0,0,3) }, c(H_CORE))
        line({ Position=UDim2.new(0,0,0,1),  Size=UDim2.new(0,3,0.25,0) }, c(V_CORE))
        line({ AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,-2), Size=UDim2.new(0.4,0,0,3) }, c(H_CORE))
        line({ AnchorPoint=Vector2.new(1,0), Position=UDim2.new(1,0,0,1),  Size=UDim2.new(0,3,0.25,0) }, c(V_CORE))
        line({ AnchorPoint=Vector2.new(0,1), Position=UDim2.new(0,0,1,-2), Size=UDim2.new(0.4,0,0,3) }, c(H_CORE))
        line({ AnchorPoint=Vector2.new(0,1), Rotation=180, Position=UDim2.new(0,0,1,-5), Size=UDim2.new(0,3,0.25,0) }, c(V_CORE))
        line({ AnchorPoint=Vector2.new(1,1), Position=UDim2.new(1,0,1,-2), Size=UDim2.new(0.4,0,0,3) }, c(H_CORE))
        line({ AnchorPoint=Vector2.new(1,1), Rotation=180, Position=UDim2.new(1,0,1,-5), Size=UDim2.new(0,3,0.25,0) }, c(V_CORE))

        -- White transparent fill inside box (1px inset from inner outline)
        local fill = Instance.new("Frame")
        fill.Size = UDim2.new(1, -2, 1, -2)
        fill.Position = UDim2.fromOffset(1, 1)
        fill.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        fill.BackgroundTransparency = 0.75
        fill.BorderSizePixel = 0
        fill.ZIndex = 11
        fill.Visible = false
        fill.Parent = holder

        -- Image fill (stretched image inside box, 1px inset from inner outline)
        local imgfill = Instance.new("ImageLabel")
        imgfill.Size = UDim2.new(1, -2, 1, -2)
        imgfill.Position = UDim2.fromOffset(1, 1)
        imgfill.BackgroundTransparency = 1
        imgfill.ScaleType = Enum.ScaleType.Stretch
        imgfill.Image = "rbxthumb://type=Asset&id=11176073582&w=420&h=420"
        imgfill.ImageTransparency = 0.75
        imgfill.BorderSizePixel = 0
        imgfill.ZIndex = 15
        imgfill.Visible = false
        imgfill.Parent = holder

        -- Health bar (from uploaded file, verbatim)
        local hbg = Instance.new("Frame")
        hbg.AnchorPoint = Vector2.new(1, 0)
        hbg.Position = UDim2.new(0, -3, 0, 1)
        hbg.Size = UDim2.new(0, 3, 1, -3)
        hbg.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        hbg.BorderSizePixel = 0
        hbg.ZIndex = 11
        hbg.Visible = false
        hbg.Parent = holder
        local hbgStroke = Instance.new("UIStroke")
        hbgStroke.Color = Color3.fromRGB(0, 0, 0)
        hbgStroke.Thickness = 1
        hbgStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
        hbgStroke.Parent = hbg

        -- gradient fill — always full height, sits behind the cover
        local hfull = Instance.new("Frame")
        hfull.Size = UDim2.fromScale(1, 1)
        hfull.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        hfull.BorderSizePixel = 0
        hfull.ZIndex = 12
        hfull.Parent = hbg

        local grad = Instance.new("UIGradient")
        grad.Rotation = 90
        grad.Color = ColorSequence.new({
            ColorSequenceKeypoint.new(0, Color3.fromRGB(0, 255, 0)),
            ColorSequenceKeypoint.new(1, Color3.fromRGB(255, 0, 0))
        })
        grad.Parent = hfull

        -- moehack cover: black frame anchored top-left, grows down to mask health loss
        local cover = Instance.new("Frame")
        cover.AnchorPoint = Vector2.new(0, 0)
        cover.Position = UDim2.fromScale(0, 0)
        cover.Size = UDim2.fromScale(1, 0)
        cover.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
        cover.BorderSizePixel = 0
        cover.ZIndex = 13
        cover.Parent = hbg

        local name = Instance.new("TextLabel")
        name.Size = UDim2.fromOffset(200, 0)
        name.AutomaticSize = Enum.AutomaticSize.Y
        name.AnchorPoint = Vector2.new(0.5, 1)
        name.Position = UDim2.new(0.5, 0, 0, -4)
        name.BackgroundTransparency = 1
        name.TextColor3 = Color3.fromRGB(255, 255, 255)
        name.TextSize = 9
        name.Font = Enum.Font.Code
        name.TextXAlignment = Enum.TextXAlignment.Center
        name.ZIndex = 14
        name.Text = plr.DisplayName
        name.Parent = holder
        Instance.new("UIStroke", name).Color = Color3.new(0,0,0)

        local dist = Instance.new("TextLabel")
        dist.Size = UDim2.fromOffset(200, 0)
        dist.AutomaticSize = Enum.AutomaticSize.Y
        dist.AnchorPoint = Vector2.new(0.5, 0)
        dist.Position = UDim2.new(0.5, 0, 1, 4)
        dist.BackgroundTransparency = 1
        dist.TextColor3 = Color3.fromRGB(255, 255, 255)
        dist.TextSize = 9
        dist.Font = Enum.Font.Code
        dist.TextXAlignment = Enum.TextXAlignment.Center
        dist.ZIndex = 14
        dist.Parent = holder
        Instance.new("UIStroke", dist).Color = Color3.new(0,0,0)

        local tool = Instance.new("TextLabel")
        tool.Size = UDim2.fromOffset(200, 0)
        tool.AutomaticSize = Enum.AutomaticSize.Y
        tool.AnchorPoint = Vector2.new(0.5, 0)
        tool.Position = UDim2.new(0.5, 0, 1, 4)
        tool.BackgroundTransparency = 1
        tool.TextColor3 = Color3.fromRGB(255, 255, 255)
        tool.TextSize = 9
        tool.Font = Enum.Font.Code
        tool.TextXAlignment = Enum.TextXAlignment.Center
        tool.ZIndex = 14
        tool.Parent = holder
        Instance.new("UIStroke", tool).Color = Color3.new(0,0,0)

        return { holder=holder, hbg=hbg, cover=cover, name=name, dist=dist, tool=tool,
                 normal=normal, box_color=box_color, corners=corners, cornerCores=cornerCores,
                 fill=fill, hfull=hfull, grad=grad, imgfill=imgfill }
    end

    -- Skeleton: Frame-based lines (no Drawing API — Delta doesn't support it)
    -- Each bone entry: {partA, partB} where each can be a list of fallback names (R15/R6/Arsenal variants)
    local BONES = {
        {"Head",         "UpperTorso"},
        {"UpperTorso",   "LowerTorso"},
        {"UpperTorso",   "LeftUpperArm"},
        {"UpperTorso",   "RightUpperArm"},
        {"LeftUpperArm", "LeftLowerArm"},
        {"RightUpperArm","RightLowerArm"},
        {"LeftLowerArm", "LeftHand"},
        {"RightLowerArm","RightHand"},
        {"LowerTorso",   "LeftUpperLeg"},
        {"LowerTorso",   "RightUpperLeg"},
        {"LeftUpperLeg", "LeftLowerLeg"},
        {"RightUpperLeg","RightLowerLeg"},
        {"LeftLowerLeg", "LeftFoot"},
        {"RightLowerLeg","RightFoot"},
    }

    local skelGui = Instance.new("ScreenGui")
    skelGui.Name = "RW_Skel"; skelGui.IgnoreGuiInset = true
    skelGui.ResetOnSpawn = false; skelGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    pcall(function() skelGui.Parent = gethui() end)
    if not skelGui.Parent then skelGui.Parent = lp.PlayerGui end

    local skel = {}   -- [plr] = { frame, ... }
    local function _makeSkelLine()
        local f = Instance.new("Frame")
        f.BorderSizePixel = 0; f.BackgroundColor3 = Color3.new(1,1,1)
        f.AnchorPoint = Vector2.new(0.5, 0.5); f.ZIndex = 20
        f.Visible = false; f.Parent = skelGui
        Instance.new("UIStroke", f).Color = Color3.new(0,0,0)
        return f
    end
    local function skelGet(plr)
        if skel[plr] then return skel[plr] end
        local lines = {}
        for i = 1, #BONES do lines[i] = _makeSkelLine() end
        skel[plr] = lines; return lines
    end
    local function skelHide(plr)
        local lines = skel[plr]; if not lines then return end
        for _, l in pairs(lines) do l.Visible = false end
    end
    local function skelHideAll() for p in pairs(skel) do skelHide(p) end end
    local function skelRemove(plr)
        local lines = skel[plr]; if not lines then return end
        for _, l in pairs(lines) do pcall(function() l:Destroy() end) end
        skel[plr] = nil
    end
    local function _drawLine(frame, ax, ay, bx, by, col, thickness)
        local dx, dy = bx-ax, by-ay
        local length = math.sqrt(dx*dx + dy*dy)
        if length < 0.5 then frame.Visible = false; return end
        frame.Position = UDim2.fromOffset((ax+bx)/2, (ay+by)/2)
        frame.Size = UDim2.fromOffset(length, thickness or 1)
        frame.Rotation = math.deg(math.atan2(dy, dx))
        frame.BackgroundColor3 = col; frame.Visible = true
    end
    local function skelDraw(plr, char, col)
        local lines = skelGet(plr); if not lines then return end
        local gsp = _G.RW_getScreenPos
        if not gsp then return end
        for i, b in ipairs(BONES) do
            local l = lines[i]; if not l then continue end
            -- non-recursive search: R15 parts are direct children of character
            local a = char:FindFirstChild(b[1])
            local z = char:FindFirstChild(b[2])
            if not (a and a:IsA("BasePart")) then
                -- fallback: recursive (handles weird rigs)
                for _, v in ipairs(char:GetDescendants()) do
                    if v.Name == b[1] and v:IsA("BasePart") then a = v; break end
                end
            end
            if not (z and z:IsA("BasePart")) then
                for _, v in ipairs(char:GetDescendants()) do
                    if v.Name == b[2] and v:IsA("BasePart") then z = v; break end
                end
            end
            if a and z then
                local pa, paOn = gsp(a.Position)
                local pz, pzOn = gsp(z.Position)
                if pa.Z > 0 and pz.Z > 0 then
                    _drawLine(l, pa.X, pa.Y, pz.X, pz.Y, col, 1)
                else l.Visible = false end
            else l.Visible = false end
        end
    end

    -- Chams (see through walls) + Highlight (visible parts only), rainbow-aware
    local function setHL(char, name, on, col, depth, fillT)
        local hl = char:FindFirstChild(name)
        if not on then
            if hl then hl:Destroy() end
            return
        end
        if not hl then
            hl = Instance.new("Highlight")
            hl.Name = name
            hl.Parent = char
        end
        hl.DepthMode = depth
        hl.FillColor = col
        hl.OutlineColor = col
        hl.FillTransparency = fillT
        hl.OutlineTransparency = 0
    end

    local function rem(plr)
        local c = cache[plr]
        skelRemove(plr)
        if not c then return end
        pcall(function() c.holder:Destroy() end)
        cache[plr] = nil
        if _G.RW_boxBottom then _G.RW_boxBottom[plr] = nil end
        if _G.RW_boxTop    then _G.RW_boxTop[plr]    = nil end
    end

    Players.PlayerRemoving:Connect(rem)

    local function hideAll()
        for k,c in pairs(cache) do
            if k ~= "__self" then c.holder.Visible = false end
        end
    end

    -- expose getScreenPos for tracers (same projection as ESP boxes)
    _G.RW_getScreenPos = getScreenPos
    -- shared box screen positions written by ESP loop, read by tracers
    _G.RW_boxBottom = {}   -- [plr] = {x, y}  screen coords of box bottom centre
    _G.RW_boxTop    = {}   -- [plr] = {x, y}  screen coords of box top centre

-- called by the Chams / Highlight toggles when switched off
    _G.RW_ClearHighlights = function(name)
        for _, p in ipairs(Players:GetPlayers()) do
            pcall(function()
                local h = p.Character and p.Character:FindFirstChild(name)
                if h then h:Destroy() end
            end)
        end
    end

    RunService.RenderStepped:Connect(function()
        local anyBox = V.esp_box or V.esp_names or V.esp_health or V.esp_dist or V.esp_tool or V.esp_fill
        -- nothing selected → skip all work
        if not (anyBox or V.esp_skel or V.esp_chams or V.esp_highlight or V.self_esp_en) then
            hideAll(); skelHideAll(); return
        end
        if not anyBox then hideAll() end
        if not V.esp_skel then skelHideAll() end
        cam = workspace.CurrentCamera
        local col = V.esp_rainbow and rbColor() or (V.esp_col or Color3.fromRGB(255,255,255))
        local myRoot = lp.Character and lp.Character:FindFirstChild("HumanoidRootPart")
        local builtThisFrame = false

        for _,plr in ipairs(Players:GetPlayers()) do
            if plr == lp then continue end
            -- ESP team check
            if V.esp_teamcheck then
                local same = false
                pcall(function()
                    if plr.Team and lp.Team and plr.Team == lp.Team then same = true end
                end)
                if same then
                    local c = cache[plr]
                    if c then c.holder.Visible = false end
                    skelHide(plr)
                    continue
                end
            end
            local c = cache[plr]
            local ok = pcall(function()
                local char = plr.Character
                local root = char and char:FindFirstChild("HumanoidRootPart")
                local hum  = char and char:FindFirstChildOfClass("Humanoid")
                local function clearBoxCache()
                    if _G.RW_boxBottom then _G.RW_boxBottom[plr] = nil end
                    if _G.RW_boxTop    then _G.RW_boxTop[plr]    = nil end
                end
                if not root or not hum or hum.Health <= 0 then
                    if c then c.holder.Visible = false end
                    skelHide(plr); clearBoxCache()
                    return
                end

                -- max distance check
                if V.esp_max_dist_en and myRoot then
                    local d = (myRoot.Position - root.Position).Magnitude
                    if d > (V.esp_max_dist or 500) then
                        if c then c.holder.Visible = false end
                        skelHide(plr); clearBoxCache()
                        return
                    end
                end

                -- chams / highlight work even off-screen
                if V.esp_chams or V.esp_highlight then
                    pcall(setHL, char, "RW_Cham", V.esp_chams, col, Enum.HighlightDepthMode.AlwaysOnTop, 0.3)
                    pcall(setHL, char, "RW_HL", V.esp_highlight, col, Enum.HighlightDepthMode.Occluded, V.esp_hl_alpha or 0.5)
                end

                if V.esp_skel then skelDraw(plr, char, col) end
                if not anyBox then return end

                local bsize, bpos = boxSolve(root)
                if not bsize then
                    if c then c.holder.Visible = false end
                    if _G.RW_boxBottom then _G.RW_boxBottom[plr] = nil end
                    if _G.RW_boxTop    then _G.RW_boxTop[plr]    = nil end
                    return
                end
                local vp = cam.ViewportSize
                if bpos.X > vp.X or bpos.Y > vp.Y or bpos.X + bsize.X < 0 or bpos.Y + bsize.Y < 0 then
                    if c then c.holder.Visible = false end
                    clearBoxCache()
                    return
                end

                if not c then
                    if builtThisFrame then return end   -- one new box per frame
                    builtThisFrame = true
                    c = buildBox(plr); cache[plr] = c
                end

                local W, H = bsize.X, bsize.Y
                c.holder.Position = UDim2.fromOffset(bpos.X, bpos.Y)
                c.holder.Size = UDim2.fromOffset(W, H)
                c.holder.Visible = true
                -- store box edges for tracer TO point
                if _G.RW_boxBottom then
                    _G.RW_boxBottom[plr] = {bpos.X + W * 0.5, bpos.Y + H}
                end
                if _G.RW_boxTop then
                    _G.RW_boxTop[plr] = {bpos.X + W * 0.5, bpos.Y}
                end

                -- box (Normal / Corner, from user's ESP lib)
                local isCorner = (V.box_type == "Corner")
                c.normal.Visible  = V.esp_box and not isCorner
                c.corners.Visible = V.esp_box and isCorner
                if V.esp_box then
                    if isCorner then
                        for _, core in ipairs(c.cornerCores) do core.BackgroundColor3 = col end
                    else
                        c.box_color.Color = col
                    end
                end
                -- fill / imgfill
                if V.esp_img_fill then
                    c.fill.Visible = false
                    if c.imgfill then
                        c.imgfill.Visible = true
                        c.imgfill.ImageTransparency = V.esp_fill_alpha or 0.75
                        c.imgfill.Image = V.esp_img_fill_id or "rbxthumb://type=Asset&id=11176073582&w=420&h=420"
                    end
                elseif V.esp_fill then
                    c.fill.Visible = true
                    c.fill.BackgroundColor3 = col
                    c.fill.BackgroundTransparency = V.esp_fill_alpha or 0.75
                    if c.imgfill then c.imgfill.Visible = false end
                else
                    c.fill.Visible = false
                    if c.imgfill then c.imgfill.Visible = false end
                end

                -- health bar
                if V.esp_health then
                    c.hbg.Visible = true
                    local hp, maxhp = getHP(char)
                    local pct = math.clamp(hp / maxhp, 0, 1)
                    -- moehack cover: full bar always visible, cover masks top (1-pct) portion
                    c.hfull.Size = UDim2.fromScale(1, 1)
                    c.cover.Size = UDim2.new(1, 0, 1 - pct, 0)
                    -- rainbow on: solid synced rainbow colour; off: green→red gradient
                    if V.esp_rainbow then
                        c.grad.Enabled = false
                        c.hfull.BackgroundColor3 = col
                    else
                        c.grad.Enabled = true
                        c.hfull.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                    end
                else
                    c.hbg.Visible = false
                end

                -- name
                if V.esp_names then
                    c.name.Visible = true
                    c.name.Text = plr.DisplayName
                    c.name.TextColor3 = col
                else c.name.Visible = false end

                -- distance
                if V.esp_dist then
                    c.dist.Visible = true
                    c.dist.Text = (myRoot and math.floor((root.Position - myRoot.Position).Magnitude) or 0).."m"
                    c.dist.TextColor3 = col
                else c.dist.Visible = false end

                -- weapon
                if V.esp_tool then
                    c.tool.Visible = true
                    c.tool.Text = "["..getToolName(plr, char).."]"
                    c.tool.TextColor3 = col
                    -- sit right under the box if distance is hidden
                    c.tool.Position = V.esp_dist and UDim2.new(0.5, 0, 1, 15) or UDim2.new(0.5, 0, 1, 4)
                else c.tool.Visible = false end
            end)
            if not ok and c then pcall(function() c.holder.Visible = false end) end
        end

        -- ── SELF ESP (box + name + health + skeleton) ────────────────
        do
            local myChar = lp.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            local selfC = cache["__self"]
            if V.self_esp_en and myRoot then
                local bsize, bpos = boxSolve(myRoot)
                if bsize and bpos then
                    if not selfC then
                        selfC = buildBox(lp); cache["__self"] = selfC
                    end
                    local selfCol = V.esp_rainbow and rbColor() or V.esp_col
                    local W, H = bsize.X, bsize.Y
                    selfC.holder.Position = UDim2.fromOffset(bpos.X, bpos.Y)
                    selfC.holder.Size     = UDim2.fromOffset(W, H)
                    selfC.holder.Visible  = true
                    -- box
                    local isCorner = (V.box_type == "Corner")
                    selfC.normal.Visible  = V.esp_box and not isCorner
                    selfC.corners.Visible = V.esp_box and isCorner
                    if V.esp_box then
                        if isCorner then
                            for _, core in ipairs(selfC.cornerCores) do core.BackgroundColor3 = selfCol end
                        else
                            selfC.box_color.Color = selfCol
                        end
                    end
                    -- fill / imgfill
                    if V.esp_img_fill then
                        selfC.fill.Visible = false
                        if selfC.imgfill then
                            selfC.imgfill.Visible = true
                            selfC.imgfill.ImageTransparency = V.esp_fill_alpha or 0.75
                            selfC.imgfill.Image = V.esp_img_fill_id or "rbxthumb://type=Asset&id=11176073582&w=420&h=420"
                        end
                    elseif V.esp_fill then
                        selfC.fill.Visible = true
                        selfC.fill.BackgroundColor3 = selfCol
                        selfC.fill.BackgroundTransparency = V.esp_fill_alpha or 0.75
                        if selfC.imgfill then selfC.imgfill.Visible = false end
                    else
                        selfC.fill.Visible = false
                        if selfC.imgfill then selfC.imgfill.Visible = false end
                    end
                    -- health bar
                    if V.esp_health then
                        selfC.hbg.Visible = true
                        local hp, maxhp = getHP(myChar)
                        local pct = math.clamp(hp / maxhp, 0, 1)
                        selfC.hfull.Size = UDim2.fromScale(1, 1)
                        selfC.cover.Size = UDim2.new(1, 0, 1 - pct, 0)
                        if V.esp_rainbow then
                            selfC.grad.Enabled = false
                            selfC.hfull.BackgroundColor3 = selfCol
                        else
                            selfC.grad.Enabled = true
                            selfC.hfull.BackgroundColor3 = Color3.new(1,1,1)
                        end
                    else selfC.hbg.Visible = false end
                    -- name
                    if V.esp_names then
                        selfC.name.Visible = true
                        selfC.name.Text = lp.DisplayName
                        selfC.name.TextColor3 = selfCol
                    else selfC.name.Visible = false end
                    -- skeleton
                    if V.esp_skel then skelDraw(lp, myChar, selfCol) end
                    selfC.dist.Visible = false
                    selfC.tool.Visible = false
                else
                    if selfC then selfC.holder.Visible = false end
                    skelHide(lp)
                end
            else
                if selfC then selfC.holder.Visible = false end
                skelHide(lp)
            end
        end
    end)
end

local _hooksApplied = {}
local _st   = nil

local function isSameTeam(p)
    local same = false
    pcall(function()
        local pt, lt
        pcall(function() pt = p.Team end)
        pcall(function() lt = lp.Team end)
        if pt ~= nil and lt ~= nil and pt == lt then same = true end
    end)
    return same
end

-- ── PLAYERS CACHE ─────────────────────────────────────────────
local PlayersCache = {}
for _, p in ipairs(Players:GetPlayers()) do
    if p ~= lp then PlayersCache[p] = true end
end
Players.PlayerAdded:Connect(function(p)
    PlayersCache[p] = true
end)
Players.PlayerRemoving:Connect(function(p)
    PlayersCache[p] = nil
end)

-- Cloned workspace.Raycast for safer Delta usage
local WRaycast = clonefunction and clonefunction(workspace.Raycast) or workspace.Raycast
local function SafeRaycast(origin, direction, params)
    local ok, res = pcall(WRaycast, workspace, origin, direction, params)
    if ok then return res end
    local ok2, res2 = pcall(workspace.Raycast, workspace, origin, direction, params)
    if ok2 then return res2 end
    return nil
end

-- Target limb used by everything in Combat (aimbot, silent aim, kill all, golden knife)
A.part_label = A.part_label or "Head"
local LIMB_CANDIDATES = {
    ["Head"]        = {"Head"},
    ["Torso"]       = {"UpperTorso","Torso"},
    ["Lower Torso"] = {"LowerTorso","Torso"},
    ["Left Arm"]    = {"LeftUpperArm","Left Arm"},
    ["Right Arm"]   = {"RightUpperArm","Right Arm"},
    ["Left Leg"]    = {"LeftUpperLeg","Left Leg"},
    ["Right Leg"]   = {"RightUpperLeg","Right Leg"},
    ["HRP"]         = {"HumanoidRootPart"},
}
local function getLimb(c)
    if not c then return nil end
    for _, n in ipairs(LIMB_CANDIDATES[A.part_label] or {"Head"}) do
        local part = c:FindFirstChild(n)
        if part and part:IsA("BasePart") then return part end
    end
    return c:FindFirstChild("Head") or c:FindFirstChild("HumanoidRootPart")
end


local LIMB_MAP = {
    ["Head"]="Head", ["Torso"]="UpperTorso", ["Lower Torso"]="LowerTorso",
    ["Left Arm"]="LeftUpperArm", ["Right Arm"]="RightUpperArm",
    ["Left Leg"]="LeftUpperLeg", ["Right Leg"]="RightUpperLeg",
    ["HRP"]="HumanoidRootPart",
}


-- ── AIMBOT ────────────────────────────────────────────────────
local function isVisible(limb)
    local ok, result = pcall(function()
        local lc = lp.Character; if not lc then return true end
        local targetModel = limb:FindFirstAncestorOfClass("Model")
        local rp = RaycastParams.new()
        rp.FilterType = Enum.RaycastFilterType.Exclude
        -- Exclude local character only; keep target model in so its own parts can block (they won't — ray ends at limb)
        rp.FilterDescendantsInstances = {lc}
        local origin = camera.CFrame.Position
        local dir = limb.Position - origin
        local dist = dir.Magnitude
        if dist < 0.1 then return true end
        -- Cast exactly to the limb, not past it
        local res = workspace:Raycast(origin, dir.Unit * (dist - 0.3), rp)
        -- Nothing between camera and limb → visible
        if not res then return true end
        -- If we hit a part that belongs to the target player's character → still visible
        local hitModel = res.Instance and res.Instance:FindFirstAncestorOfClass("Model")
        if hitModel and hitModel == targetModel then return true end
        -- Anything else (wall, terrain, prop) → blocked
        return false
    end)
    if not ok then return true end
    return result
end

local function getTarget()
    local best, bestD = nil, math.huge
    local center = camera.ViewportSize / 2
    local camPos = camera.CFrame.Position
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp then
            local skip = false
            if A.team and isSameTeam(p) then skip = true end
            if not skip then
                local c = p.Character
                if c then
                    local h = c:FindFirstChildOfClass("Humanoid")
                    if h and h.Health > 0 then
                        local limb = getLimb(c)
                        if limb then
                            local worldD = (limb.Position - camPos).Magnitude
                            local distOk = A.aim360 or (worldD <= A.aim_dist)
                            if distOk then
                                local visOk = not A.vis or isVisible(limb)
                                if visOk then
                                    if A.aim360 then
                                        -- 360: closest by world distance from camera, no screen check
                                        if worldD < bestD then bestD = worldD; best = limb end
                                    elseif A.target_mode == "World" then
                                        if worldD < bestD then bestD = worldD; best = limb end
                                    else
                                        local sp, onS = camera:WorldToViewportPoint(limb.Position)
                                        if onS then
                                            local screenD = (Vector2.new(sp.X, sp.Y) - center).Magnitude
                                            if screenD <= A.fov and screenD < bestD then bestD = screenD; best = limb end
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
    return best
end

-- ── SILENT AIM / RAGEBOT (moehack — forges Arsenal HitPart packets) ──
-- Exact moehack ragebot hit logic. Auto-fires at the closest visible enemy
-- head while Silent Aim is on (same trigger model as the moehack file).
-- Team check uses the aimbot's A.team toggle. moehack glue (Options/Toggles/
-- Library/Utility) swapped for reaperware; sub-options (multi/rapid/origin
-- scan/knife) hardcoded off so it's one button. Lazy + pcall-wrapped so a
-- missing Arsenal module can't block load. Obfuscator-safe.
local Ragebot    = nil
local _rageSetup = false
local function setupRagebot()
    if _rageSetup then return end
    _rageSetup = true
    pcall(function()
        local RS = game:GetService("ReplicatedStorage")
        local RF = game:GetService("ReplicatedFirst")
        local NetClient = require(RF.Client.Utility.NetClient)
        local Events    = require(RS.Modules.Events)
        local State     = require(RF.Client.Utility.State)
        local Bridge    = require(RF.Client.Utility.Bridge)
        local Particles = require(RF.Client.Game.Particles)
        local HIW       = require(RS.Modules.HumanoidInstanceWrapper)
        local General   = require(RF.Client.Utility.General)
        local GF        = require(RS.Modules.GeneralFunctions)
        local Wkspc     = RS:WaitForChild("wkspc")
        local StatusPreparation = Wkspc:WaitForChild("Status").Preparation

        local NewCFrame = CFrame.new
        local Insert    = table.insert
        local Tick      = tick

        local VisibilityParams = RaycastParams.new()
        VisibilityParams.FilterType = Enum.RaycastFilterType.Exclude
        VisibilityParams.IgnoreWater = true

        local LastRootPos  = nil
        local LastRootTick = 0
        local CanHitFX     = false
        local CachedNow      = 0
        local CachedCamCF    = camera.CFrame
        local CachedCamPos   = CachedCamCF.Position
        local CachedOrigin   = CachedCamPos
        local CachedHitList  = {}
        local CachedChar     = nil
        local CachedRoot     = nil

        local RB = { LastTimeFired = 0 }

        function RB:UpdateFrameCache()
            local prep = false
            pcall(function() prep = StatusPreparation.Value end)
            if prep then return end
            CachedNow    = Tick()
            CachedCamCF  = camera.CFrame
            CachedCamPos = CachedCamCF.Position
            CachedChar   = lp.Character
            CachedRoot   = (CachedChar and CachedChar.PrimaryPart) or nil
            local hl = nil
            pcall(function() hl = GF.gethitlist() end)
            CachedHitList = hl or { CachedChar }
            VisibilityParams.FilterDescendantsInstances = CachedHitList
        end

        function RB:ComputeOrigin()
            local Root = CachedRoot or (CachedChar and CachedChar:FindFirstChild("HumanoidRootPart"))
            local Origin = CachedCamPos
            if Root then
                local Now = CachedNow
                local Delta = Now - LastRootTick
                local Vel = Root.AssemblyLinearVelocity
                if LastRootPos and Delta > 0 and Delta < 1 then
                    local RootPos = Root.Position
                    local Measured = (RootPos - LastRootPos) / Delta
                    if Measured.Magnitude > Vel.Magnitude then Vel = Measured end
                    LastRootPos = RootPos
                else
                    LastRootPos = Root.Position
                end
                LastRootTick = Now
                if Vel.Magnitude > 50 then
                    local Ping = 0
                    pcall(function() Ping = lp:GetNetworkPing() or 0 end)
                    local Comp = Ping + 0.03
                    if Comp < 0.03 then Comp = 0.03 end
                    if Comp > 0.25 then Comp = 0.25 end
                    Origin = CachedCamPos + Vel * Comp
                end
            end
            CachedOrigin = Origin
            return Origin
        end

        function RB:IsVisible(Target, Origin)
            if not Target or not Target.Parent then return false end
            Origin = Origin or CachedCamPos
            local Character = Target:FindFirstAncestorOfClass("Model")
            if not Character then return false end
            local Result = workspace:Raycast(Origin, Target.Position - Origin, VisibilityParams)
            if not Result then return true end
            return Result.Instance:IsDescendantOf(Character)
        end

        function RB:HitFX(Head, Origin, HeadBits)
            if not CanHitFX then return end
            if not Head or not Origin then return end
            local Gun = State.gun
            if not Gun then return end
            local HeadPos = Head.Position
            local Normal = (HeadPos - Origin).Unit
            pcall(function()
                Bridge.HitObject:Fire(Head, HeadPos, Normal, Gun, HeadBits or 1, false, false, false)
            end)
            pcall(function()
                local Override = GF.getTrailColorOverride(lp, Gun)
                Particles.CreateTrail(Origin, HeadPos, Override)
            end)
            CanHitFX = false
        end

        function RB:GetOrigin(Character, Head)
            return CachedOrigin
        end

        function RB:Hit(Character, PenIndex, SharedCFrame, ForcedOrigin)
            if not Character then return end
            local Self = self
            local Head = Character:FindFirstChild("HeadHB") or Character:FindFirstChild("Head")
            if not Head then return end
            local Gun = State.gun
            if not Gun then return end
            if Gun:FindFirstChild("Melee") ~= nil then return end
            if Gun:FindFirstChild("DK") ~= nil then return end
            if Gun:FindFirstChild("Lunchbox") ~= nil then return end
            if State.ammocount ~= nil and State.ammocount <= 0 then return end
            if State.DISABLED == true then return end
            if State.equipping == true then return end
            local GunName = Gun.Name
            local ProjectileHolder = Gun:FindFirstChild("Projectile")
            if ProjectileHolder then
                local ProjectileName
                if ProjectileHolder:FindFirstChild("Arrow") then ProjectileName = "Arrow"
                elseif ProjectileHolder:FindFirstChild("Rocket") then ProjectileName = "Rocket"
                elseif ProjectileHolder:FindFirstChild("Grenade") then ProjectileName = "Grenade"
                elseif ProjectileHolder:FindFirstChild("Baseball") then ProjectileName = "Baseball"
                elseif #ProjectileHolder:GetChildren() > 0 then ProjectileName = ProjectileHolder:GetChildren()[1].Name end
                if not ProjectileName then return end
                if ProjectileHolder:FindFirstChild("Rocket") and lp:FindFirstChild("RocketDebounce") then return end
                local GunId = Gun:GetAttribute("Id") or 4
                local Speed = (Gun:FindFirstChild("Speed") and Gun.Speed.Value * 0.07) or 100
                if Speed == 0 then Speed = 0.01 end
                Speed = Speed * (A.rage_projspeed or 1)
                local Origin = ForcedOrigin or self:GetOrigin(Character, Head)
                local HeadPos = Head.Position
                local Aim = HeadPos
                local LegitTarget = CachedCamPos + CachedCamCF.LookVector * 1000
                local Muzzle = (CachedCamCF * NewCFrame(1.5, -0.65, 0)).Position
                NetClient.lock()
                NetClient.u16(Events.ReplicateProjectile)
                NetClient.str(ProjectileName)
                NetClient.f32(Speed)
                NetClient.f32(LegitTarget.X)
                NetClient.f32(LegitTarget.Y)
                NetClient.f32(LegitTarget.Z)
                NetClient.f32(Muzzle.X)
                NetClient.f32(Muzzle.Y)
                NetClient.f32(Muzzle.Z)
                NetClient.str(GunName)
                NetClient.f32(0)
                NetClient.u8(State.currentSpell or 1)
                NetClient.u8(bit32.bor(State.jumping and 1 or 0, State.ads and 2 or 0))
                NetClient.unlock()
                local Travel = (Aim - Origin).Magnitude / Speed
                local FireAds = State.ads
                local FireJump = State.jumping
                local FireSpell = State.currentSpell or 1
                task.delay(Travel, function()
                    if Head.Parent == nil then return end
                    local HeadPos2 = Head.Position
                    local Spoofed = NewCFrame(Origin, HeadPos2)
                    local Cx, Cy, Cz, R00, R01, R02, R10, R11, R12, R20, R21, R22 = Spoofed:GetComponents()
                    local HeadBits = ProjectileName == "Arrow" and 2 or 0
                    local Flags = bit32.replace(bit32.replace(bit32.bor(0, FireAds and 2 or 0, FireJump and 4 or 0), FireSpell, 3, 3), HeadBits, 6, 2)
                    local N = (HeadPos2 - Origin).Unit
                    NetClient.lock()
                    NetClient.u16(Events.HitPart)
                    NetClient.inst(Head)
                    NetClient.u8(GunId)
                    NetClient.u8(Flags)
                    NetClient.u8(0)
                    NetClient.f32(Cx)
                    NetClient.f32(Cy)
                    NetClient.f32(Cz)
                    NetClient.f32(R00)
                    NetClient.f32(R01)
                    NetClient.f32(R02)
                    NetClient.f32(R10)
                    NetClient.f32(R11)
                    NetClient.f32(R12)
                    NetClient.f32(R20)
                    NetClient.f32(R21)
                    NetClient.f32(R22)
                    NetClient.f32(HeadPos2.X)
                    NetClient.f32(HeadPos2.Y)
                    NetClient.f32(HeadPos2.Z)
                    NetClient.f32(0)
                    NetClient.unlock()
                    NetClient.lock()
                    NetClient.u16(Events.ImpactParticleBounce)
                    NetClient.u8(GunId)
                    NetClient.inst(Head)
                    NetClient.f32(HeadPos2.X)
                    NetClient.f32(HeadPos2.Y)
                    NetClient.f32(HeadPos2.Z)
                    NetClient.f32(N.X)
                    NetClient.f32(N.Y)
                    NetClient.f32(N.Z)
                    NetClient.unlock()
                    Self:HitFX(Head, Origin, HeadBits)
                end)
                return
            end
            local GunId = Gun:GetAttribute("Id") or 4
            local Origin = ForcedOrigin or self:GetOrigin(Character, Head)
            local HeadPos = Head.Position
            local Spoofed = SharedCFrame or NewCFrame(Origin, HeadPos)
            local Cx, Cy, Cz, R00, R01, R02, R10, R11, R12, R20, R21, R22 = Spoofed:GetComponents()
            local IsCrit = Gun:FindFirstChild("Scoped") or Gun:FindFirstChild("Crit")
            local HeadBits = IsCrit and 2 or 1
            local Flags = bit32.replace(bit32.replace(bit32.bor(0, State.ads and 2 or 0, State.jumping and 4 or 0), State.currentSpell or 1, 3, 3), HeadBits, 6, 2)
            local DeltaTime = State.btick == 0 and 0 or CachedNow - State.btick
            local Bullets = (Gun:FindFirstChild("Bullets") and Gun.Bullets.Value) or 1
            if Bullets < 1 then Bullets = 1 elseif Bullets > 10 then Bullets = 10 end
            local Pen = PenIndex or 1
            if Pen < 1 then Pen = 1 elseif Pen > 3 then Pen = 3 end
            for _ = 1, Bullets do
                NetClient.lock()
                NetClient.u16(Events.HitPart)
                NetClient.inst(Head)
                NetClient.u8(GunId)
                NetClient.u8(Flags)
                NetClient.u8(Pen)
                NetClient.f32(Cx)
                NetClient.f32(Cy)
                NetClient.f32(Cz)
                NetClient.f32(R00)
                NetClient.f32(R01)
                NetClient.f32(R02)
                NetClient.f32(R10)
                NetClient.f32(R11)
                NetClient.f32(R12)
                NetClient.f32(R20)
                NetClient.f32(R21)
                NetClient.f32(R22)
                NetClient.f32(HeadPos.X)
                NetClient.f32(HeadPos.Y)
                NetClient.f32(HeadPos.Z)
                NetClient.f32(DeltaTime)
                NetClient.unlock()
                self:HitFX(Head, Origin, HeadBits)
            end
            if Gun:FindFirstChild("ThrowWeapon") then
                local TSpeed = (Gun:FindFirstChild("Speed") and Gun.Speed.Value * 0.07) or 100
                if TSpeed == 0 then TSpeed = 0.01 end
                local LegitTarget = CachedCamPos + CachedCamCF.LookVector * 1000
                local Muzzle = (CachedCamCF * NewCFrame(1.5, -0.65, 0)).Position
                NetClient.lock()
                NetClient.u16(Events.ReplicateProjectile)
                NetClient.str("Baseball")
                NetClient.f32(TSpeed)
                NetClient.f32(LegitTarget.X)
                NetClient.f32(LegitTarget.Y)
                NetClient.f32(LegitTarget.Z)
                NetClient.f32(Muzzle.X)
                NetClient.f32(Muzzle.Y)
                NetClient.f32(Muzzle.Z)
                NetClient.str(GunName)
                NetClient.f32(0)
                NetClient.u8(State.currentSpell or 1)
                NetClient.u8(bit32.bor(State.jumping and 1 or 0, State.ads and 2 or 0))
                NetClient.unlock()
            end
        end

        function RB:ReplicateShoot()
            local Character = CachedChar
            if Character == nil then return end
            local Gun = nil
            pcall(function() Gun = HIW.Get(Character, "Gun") end)
            if Gun == nil then return end
            local Anims = State.anims
            if Anims then
                local FireTrack = Anims.fireani or Anims.afireani or Anims.gfireani or Anims.efireani or Anims.cfireani or Anims.fire2ani or Anims.fire
                if FireTrack ~= nil then pcall(function() FireTrack:Play() end) end
            end
            local Arms = camera:FindFirstChild("Arms")
            if Arms ~= nil then
                local Flash = Arms:FindFirstChild("Flash")
                if Flash ~= nil then pcall(function() Particles.CreateMuzzleFlash(Flash) end) end
                local SecondFlash = Arms:FindFirstChild("2Flash")
                if SecondFlash ~= nil then pcall(function() Particles.CreateMuzzleFlash(SecondFlash) end) end
            end
            local ViewGun = State.gun
            if ViewGun then
                local Model = ViewGun:FindFirstChild("Model")
                local ShootVal = (Model and Model:FindFirstChild("Shoot")) or ViewGun:FindFirstChild("Shoot")
                if ShootVal then pcall(function() General.PlayLocalSound(ShootVal) end) end
            end
        end

        function RB:Scan()
            local prep = false
            pcall(function() prep = StatusPreparation.Value end)
            if prep then return end
            if not A.ragebot then return end
            local Gun = State.gun
            if not Gun then return end
            local IsMelee = Gun:FindFirstChild("Melee") ~= nil
            local FireRateObj = Gun:FindFirstChild("FireRate")
            local FireRate = FireRateObj and FireRateObj.Value or 0
            if IsMelee then return end
            if State.ammocount ~= nil and State.ammocount <= 0 then return end
            if State.DISABLED == true then return end
            local HasPen = Gun:FindFirstChild("Penetration") ~= nil
            local Now = CachedNow
            self:ComputeOrigin()
            local Sorted = {}
            local function consider(Player)
                if Player == lp then return end
                local Character = Player.Character
                if not Character then return end
                if A.team and isSameTeam(Player) then return end
                local hum = Character:FindFirstChildOfClass("Humanoid")
                local Health = hum and hum.Health or 0
                if Health <= 0 then return end
                if Character:FindFirstChildOfClass("ForceField") then return end
                local Head = Character:FindFirstChild("HeadHB") or Character:FindFirstChild("Head")
                if not Head then return end
                local CheckOrigin = self:GetOrigin(Character, Head)
                if self:IsVisible(Head, CheckOrigin) then
                    local HeadPos = Head.Position
                    local Dx = HeadPos.X - CheckOrigin.X
                    local Dy = HeadPos.Y - CheckOrigin.Y
                    local Dz = HeadPos.Z - CheckOrigin.Z
                    Insert(Sorted, { Character = Character, Head = Head, HeadPos = HeadPos, DistSq = Dx*Dx + Dy*Dy + Dz*Dz, Origin = CheckOrigin })
                end
            end
            for _, Player in ipairs(Players:GetPlayers()) do consider(Player) end
            table.sort(Sorted, function(a, b) return a.DistSq < b.DistSq end)
            local fired = false
            for _, Entry in ipairs(Sorted) do
                if fired then break end
                local Target = Entry.Character
                if Target then
                    if Now - (self.LastTimeFired or 0) >= FireRate then
                        self.LastTimeFired = Now
                        if HasPen then
                            local HitList = table.clone(CachedHitList)
                            local Found = { Entry }
                            for Index = 2, #Sorted do
                                if #Found >= 3 then break end
                                local Behind = Sorted[Index]
                                local Direction = Behind.Head.Position - Entry.Origin
                                VisibilityParams.FilterDescendantsInstances = HitList
                                local Result = workspace:Raycast(Entry.Origin, Direction, VisibilityParams)
                                if Result and Result.Instance:IsDescendantOf(Behind.Character) then
                                    Insert(Found, Behind)
                                    Insert(HitList, Behind.Character)
                                end
                            end
                            VisibilityParams.FilterDescendantsInstances = CachedHitList
                            for Pen, Pierce in ipairs(Found) do
                                local PierceHeadPos = Pierce.HeadPos or Pierce.Head.Position
                                self:Hit(Pierce.Character, Pen, NewCFrame(Pierce.Origin, PierceHeadPos), Pierce.Origin)
                            end
                            fired = true
                        else
                            self:Hit(Target, nil, nil, Entry.Origin)
                            fired = true
                        end
                    end
                end
            end
        end

        Ragebot = RB

        pcall(function()
            lp.Damage.Changed:Connect(function()
                if not A.ragebot then return end
                RB:ReplicateShoot()
                CanHitFX = true
            end)
        end)

        RunService.Stepped:Connect(function()
            if not A.ragebot then return end
            RB:UpdateFrameCache()
            RB:Scan()
        end)
    end)
end

-- ── FOV CIRCLE (Animated — Frame+UICorner+UIStroke+UIGradient, like Elisium)
local fovGui = Instance.new("ScreenGui")
fovGui.IgnoreGuiInset = true; fovGui.Name = "RW_FOV"; fovGui.ResetOnSpawn=false
pcall(function() fovGui.Parent = gethui() end)
if not fovGui.Parent then fovGui.Parent = lp.PlayerGui end

local fovFrame = Instance.new("Frame", fovGui)
fovFrame.BackgroundTransparency = 1; fovFrame.BorderSizePixel = 0; fovFrame.Visible = false
Instance.new("UICorner", fovFrame).CornerRadius = UDim.new(1, 0)
local fovStroke = Instance.new("UIStroke", fovFrame)
fovStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
local fovFillGrad = Instance.new("UIGradient", fovFrame)
local fovStrokeGrad = Instance.new("UIGradient", fovStroke)
local _fovRotation = 0
local _fovCurPos = Vector2.new(0,0)
local _fovCurRadius = 150
local _fovRbHue = 0  -- rainbow hue for FOV circle

-- ── Decorative FOV circle (purely cosmetic, same settings as main FOV) ──
local fovDecFrame = Instance.new("Frame", fovGui)
fovDecFrame.BackgroundTransparency = 1; fovDecFrame.BorderSizePixel = 0; fovDecFrame.Visible = false
Instance.new("UICorner", fovDecFrame).CornerRadius = UDim.new(1, 0)
local fovDecStroke = Instance.new("UIStroke", fovDecFrame)
fovDecStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
local fovDecFillGrad = Instance.new("UIGradient", fovDecFrame)
local fovDecStrokeGrad = Instance.new("UIGradient", fovDecStroke)
local _fovDecRotation = 0
local _fovDecCurPos = Vector2.new(0,0)
local _fovDecCurRadius = 150

-- Keep old segment frames table stub (empty) so old references don't break
local fovSegFrames = {}
local FOV_SEGS = 0


-- ── THUMBSTICK TRACKER (mobile fly input) ─────────────────────
-- Arsenal overrides MoveDirection every frame, but the thumbstick analog
-- value from UserInputService is raw and unmodified — read it here.
local _thumbVec = Vector2.zero  -- live thumbstick X/Z (-1 to 1)
-- Touch joystick: the on-screen stick is a GUI, it never fires KeyCode.Thumbstick1.
-- Read it straight from Roblox's ControlModule instead (raw input, Arsenal can't override it).
local _ctrlModule = nil
local function _getControls()
    if _ctrlModule then return _ctrlModule end
    pcall(function()
        local pm = lp:WaitForChild("PlayerScripts", 2):WaitForChild("PlayerModule", 2)
        _ctrlModule = require(pm):GetControls()
    end)
    return _ctrlModule
end
task.spawn(_getControls)
local function _flyInput()
    -- returns stick (x = right, y = forward, -1..1) and jump-held
    local x, y, jump = 0, 0, _flyJumpHeld
    local ctl = _getControls()
    if ctl then
        pcall(function()
            local mv = ctl:GetMoveVector()          -- camera-relative: X right, Z = -forward
            x, y = mv.X, -mv.Z
        end)
        pcall(function()
            local ac = ctl.activeController
            if ac and ac.GetIsJumping and ac:GetIsJumping() then jump = true end
        end)
    end
    if math.abs(x) < 0.05 and math.abs(y) < 0.05 then
        x, y = _thumbVec.X, _thumbVec.Y
    end
    if not jump then
        local h = getHum()
        if h and h.Jump then jump = true end
    end
    return x, y, jump
end
local _flyJumpHeld = false      -- jump button held for fly up
UserInputService.InputChanged:Connect(function(inp)
    if inp.KeyCode == Enum.KeyCode.Thumbstick1 then
        _thumbVec = Vector2.new(inp.Position.X, inp.Position.Y)
    end
end)
UserInputService.InputBegan:Connect(function(inp)
    if inp.KeyCode == Enum.KeyCode.ButtonA or inp.KeyCode == Enum.KeyCode.Jump then
        _flyJumpHeld = true
    end
end)
UserInputService.InputEnded:Connect(function(inp)
    if inp.KeyCode == Enum.KeyCode.ButtonA or inp.KeyCode == Enum.KeyCode.Jump then
        _flyJumpHeld = false
    end
end)

-- ── AUTO JUMP ─────────────────────────────────────────────────
local _autoJumpConn = nil
local function attachAutoJump()
    if _autoJumpConn then pcall(function() _autoJumpConn:Disconnect() end); _autoJumpConn=nil end
    _autoJumpConn = RunService.Heartbeat:Connect(function()
        if not E.autojump then return end
        local hum = getHum(); if not hum then return end
        if hum.FloorMaterial == Enum.Material.Air then return end
        pcall(function() hum.Jump = true end)
    end)
end

-- ── NOCLIP ────────────────────────────────────────────────────
-- Loop setting CanCollide=false on all character parts every heartbeat.
-- Lets you walk through walls and floors.
local _noclipConn = nil
local function startNoclip()
    if _noclipConn then return end
    _noclipConn = RunService.Heartbeat:Connect(function()
        if not E.noclip then
            _noclipConn:Disconnect(); _noclipConn = nil
            -- restore collisions
            local char = lp.Character; if not char then return end
            for _, p in char:GetDescendants() do
                if p:IsA("BasePart") and p.Name ~= "HumanoidRootPart" then
                    pcall(function() p.CanCollide = true end)
                end
            end
            return
        end
        local char = lp.Character; if not char then return end
        for _, p in char:GetDescendants() do
            if p:IsA("BasePart") then
                pcall(function() p.CanCollide = false end)
            end
        end
    end)
end

-- ── ARSENAL GUN HOOKS ─────────────────────────────────────────
-- Confirmed from full dump:
--   State table: ammocount, currentspread, reloading, mode,
--     equipped, primaryslot, primarystored, equipping, overheat
--   Shoot table: shoot(), projectileshoot() — hookable
--   Cast table: cast() — hitscan hook
--   getgamestate() global — returns state table directly

local _stLastCheck = 0

-- getgamestate() returns C userdata in this Arsenal version — cannot set fields on it.
-- We use it only as a live ammo/reload status read (via pcall index).
-- All patches go through function hooks or NumberValue writes instead.
local function getArsenalState()
    local now = tick()
    if _st and (now - _stLastCheck) < 2 then return _st end
    _stLastCheck = now
    if not _st then
        pcall(function()
            local gs = getgenv().getgamestate
            if type(gs) == "function" then
                local v = gs()
                -- Only keep if it's a table (older Arsenal); userdata is read-only, skip
                if type(v) == "table" then _st = v end
            end
        end)
    end
    if not _st then
        pcall(function()
            local t = filtergc("table", {Keys={"ammocount","gun","equipped"}}, true)
            if type(t) == "table" then _st = t end
        end)
    end
    if not _st then
        pcall(function()
            local t = filtergc("table", {Keys={"ammocount"}}, true)
            if type(t) == "table" then _st = t end
        end)
    end
    return _st  -- may be nil; callers must nil-check
end

-- Stepped: patch tool values + skins + ammo
local _skinTick=0

-- ── EXPLOITS ─────────────────────────────────────────────────
local function getHum() local c=lp.Character; return c and c:FindFirstChildOfClass("Humanoid") end
local function getRoot() local c=lp.Character; return c and c:FindFirstChild("HumanoidRootPart") end

local spinAngle = 0

-- ── FLY ──────────────────────────────────────────────────────────
-- BodyVelocity approach: inject a BodyVelocity into HRP each frame and
-- zero gravity via BodyForce. PlatformStand is NOT used — humanoid stays
-- active so Arsenal doesn't boot us. The BV is recreated if the server
-- destroys it (Arsenal resets on respawn).
-- ── FLY (moehack method: HumanoidStateType.Physics + AssemblyLinearVelocity) ──
local _flyConn   = nil
local _isFlying  = false

local function enableFly()
    if _flyConn then return end
    _flyConn = RunService.Heartbeat:Connect(function(dt)
        if not E.fly then return end
        local root = getRoot(); if not root then return end
        local hum  = getHum(); if not hum then return end

        if not _isFlying then
            _isFlying = true
            pcall(function() hum:ChangeState(Enum.HumanoidStateType.Physics) end)
        end

        local cf  = workspace.CurrentCamera.CFrame
        local spd = (E.fly_speed or 60)

        -- Use Roblox's native MoveDirection (fed by the on-screen joystick directly)
        -- and hum.Jump (set by the jump button before Arsenal intercepts).
        local rawMove = hum.MoveDirection  -- world-space unit vector from joystick
        local jumpHeld = hum.Jump or _flyJumpHeld

        -- Re-orient move input to camera look direction (keeps feel consistent)
        local camFlat = Vector3.new(cf.LookVector.X, 0, cf.LookVector.Z)
        local moveDir = Vector3.zero
        if rawMove.Magnitude > 0.05 then
            -- project joystick onto camera-relative axes
            local camRight = Vector3.new(cf.RightVector.X, 0, cf.RightVector.Z)
            if camFlat.Magnitude > 0 then camFlat = camFlat.Unit end
            if camRight.Magnitude > 0 then camRight = camRight.Unit end
            local dot_fwd = camFlat:Dot(rawMove)
            local dot_rt  = camRight:Dot(rawMove)
            if E.fly_mode == "Camera (Look Dir)" then
                moveDir = cf.LookVector * dot_fwd + camRight * dot_rt
            else
                moveDir = camFlat * dot_fwd + camRight * dot_rt
            end
        end
        if jumpHeld then moveDir = moveDir + Vector3.new(0, 1, 0) end

        local vel = moveDir.Magnitude > 0 and (moveDir.Unit * spd) or Vector3.zero
        pcall(function() root.AssemblyLinearVelocity = vel end)
    end)
end

local function disableFly()
    if _flyConn then pcall(function() _flyConn:Disconnect() end); _flyConn = nil end
    if _isFlying then
        _isFlying = false
        local root = getRoot(); local hum = getHum()
        pcall(function() root.AssemblyLinearVelocity = Vector3.zero end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.GettingUp) end)
    end
end
-- 3rd person: purely via CameraOffset (same as working reference)

local _speedConn = nil
local function attachSpeedLock()
    if _speedConn then pcall(function() _speedConn:Disconnect() end) end
    local hum = getHum(); if not hum then return end
    _speedConn = hum:GetPropertyChangedSignal("WalkSpeed"):Connect(function()
        if E.speed and hum.WalkSpeed ~= E.speed_val then
            pcall(function() hum.WalkSpeed = E.speed_val end)
        end
    end)
end

-- Jump lock — Arsenal resets JumpPower/JumpHeight every frame in its own loop.
-- Fight back with GetPropertyChangedSignal, same as speed.
local _jumpPowConn, _jumpHtConn
local function attachJumpLock()
    if _jumpPowConn then pcall(function() _jumpPowConn:Disconnect() end) end
    if _jumpHtConn  then pcall(function() _jumpHtConn:Disconnect() end) end
    local hum = getHum(); if not hum then return end
    _jumpPowConn = hum:GetPropertyChangedSignal("JumpPower"):Connect(function()
        if E.jumpboost and hum.JumpPower ~= E.jumpboost_pow then
            pcall(function() hum.JumpPower = E.jumpboost_pow end)
        end
    end)
    _jumpHtConn = hum:GetPropertyChangedSignal("JumpHeight"):Connect(function()
        if E.jumpboost and hum.JumpHeight ~= (E.jumpboost_pow * 0.5) then
            pcall(function() hum.JumpHeight = E.jumpboost_pow * 0.5 end)
        end
    end)
end

-- ── 3rd person: hook Player __newindex to block Arsenal flipping CameraMode back ──
-- Dump confirmed: Arsenal writes CameraMode=LockFirstPerson to kill 3rd person.
-- We intercept that write and swallow it while E.thirdperson is on.
pcall(function()
    local mt = getrawmetatable(lp)
    local oldNI = rawget(mt, "__newindex")
    setreadonly(mt, false)
    mt.__newindex = newcclosure(function(self, key, val)
        if key == "CameraMode" and val == Enum.CameraMode.LockFirstPerson then
            if E.thirdperson or E.shiftlock then return end
        end
        return oldNI(self, key, val)
    end)
    setreadonly(mt, true)
end)

-- ── 3rd person body visibility: hook LocalTransparencyModifier per part ──
local _tpBodyConns = {}
local function _tpClearBodyConns()
    for _, c in ipairs(_tpBodyConns) do pcall(function() c:Disconnect() end) end
    _tpBodyConns = {}
end

local function _tpForceVisible(part)
    -- Use task.defer so our set runs AFTER Arsenal's current-frame set wins the race
    task.defer(function()
        if E.thirdperson then
            pcall(function() part.LocalTransparencyModifier = 0 end)
        end
    end)
end

local function _tpAttachBodyHooks(char)
    _tpClearBodyConns()
    if not char then return end
    -- immediately zero out all parts (deferred so it fires after Arsenal's init)
    for _, p in ipairs(char:GetDescendants()) do
        if p:IsA("BasePart") then
            _tpForceVisible(p)
            -- hook: whenever Arsenal sets LocalTransparencyModifier, fight it back via defer
            local conn = p:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
                if E.thirdperson then
                    _tpForceVisible(p)
                end
            end)
            table.insert(_tpBodyConns, conn)
        end
    end
    -- also hook new descendants added later (tools, accessories)
    local addedConn = char.DescendantAdded:Connect(function(p)
        if p:IsA("BasePart") then
            _tpForceVisible(p)
            local conn = p:GetPropertyChangedSignal("LocalTransparencyModifier"):Connect(function()
                if E.thirdperson then
                    _tpForceVisible(p)
                end
            end)
            table.insert(_tpBodyConns, conn)
        end
    end)
    table.insert(_tpBodyConns, addedConn)
end

lp.CharacterAdded:Connect(function(char)
    task.wait(0.3)
    _isFlying = false  -- reset fly state on respawn so it re-enters Physics on next tick
    if E.fly then enableFly() end
    attachSpeedLock()
    attachJumpLock()
    attachAutoJump()
    -- re-hook body visibility whenever character respawns
    _tpAttachBodyHooks(char)
end)
-- hook current character if already spawned
if lp.Character then _tpAttachBodyHooks(lp.Character) end

pcall(attachSpeedLock)
pcall(attachJumpLock)
pcall(attachAutoJump)


-- ══════════════════════════════════════════════════════════════
-- WATERMARK: "REAPERWARE" gradient red text, black outline, wave bob
-- ══════════════════════════════════════════════════════════════
local wmGui = Instance.new("ScreenGui")
wmGui.Name = "RW_WM"; wmGui.IgnoreGuiInset = true
pcall(function() wmGui.Parent = gethui() end)
if not wmGui.Parent then wmGui.Parent = lp.PlayerGui end

local wmLbl = Instance.new("TextLabel")
wmLbl.Name = "RW_Watermark"
wmLbl.BackgroundTransparency = 1
wmLbl.TextColor3 = Color3.fromRGB(255, 40, 40)
wmLbl.TextStrokeTransparency = 0.5
wmLbl.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
wmLbl.TextSize = 10
wmLbl.Font = Enum.Font.RobotoMono
wmLbl.Text = "reaperware"
wmLbl.TextColor3 = Color3.fromRGB(255, 255, 255)
wmLbl.TextXAlignment = Enum.TextXAlignment.Center
wmLbl.Size = UDim2.fromOffset(80, 14)
wmLbl.ZIndex = 1000
wmLbl.Visible = false
wmLbl.Parent = wmGui


-- ══════════════════════════════════════════════════════════════
-- HUD BAR: draggable label — rainbow REAPERWARE + stats
-- ══════════════════════════════════════════════════════════════
pcall(function()
    local Stats = game:GetService("Stats")
    local HUD = Library:AddDraggableLabel("REAPERWARE | Private")

    HUD.Label.AnchorPoint = Vector2.new(1, 0)
    HUD.Label.Position = UDim2.new(1, -12, 0, 12)
    HUD.Label.RichText = true

    local function GradientText(Text, Phase, Mode)
        local Result = ""
        for i = 1, #Text do
            local Color
            if Mode == "Gold" then
                local Wave = math.sin(Phase + i * 0.55)
                Color = Color3.fromRGB(255, math.floor(170 + Wave*55), math.floor(35 + Wave*20))
            else
                local Hue = (Phase + i * 0.035) % 1
                Color = Color3.fromHSV(Hue, 1, 1)
            end
            local Hex = string.format("#%02X%02X%02X",
                math.floor(Color.R*255), math.floor(Color.G*255), math.floor(Color.B*255))
            Result = Result .. '<font color="'..Hex..'">'..Text:sub(i,i)..'</font>'
        end
        return Result
    end

    local FPS = 0
    local Ping = "--"
    local UpdateTimer = 0
    local PingTimer = 0

    RunService.RenderStepped:Connect(function(dt)
        FPS = math.floor(1 / math.max(dt, 0.001))
        UpdateTimer = UpdateTimer + dt
        PingTimer = PingTimer + dt

        if PingTimer >= 1 then
            PingTimer = 0
            pcall(function()
                local Raw = Stats.Network.ServerStatsItem["Data Ping"]:GetValueString()
                local Number = tonumber(tostring(Raw):match("[%d%.]+"))
                Ping = Number and tostring(math.floor(Number + 0.5)).."ms" or "--"
            end)
        end

        if UpdateTimer >= 0.05 then
            UpdateTimer = 0
            local Phase = os.clock() * 0.8
            local Title = GradientText("REAPERWARE", Phase, "Rainbow")
            local Free  = GradientText("FREE", Phase, "Gold")
            local Text = Title ..
                '<font color="#FFFFFF"> | </font>'..Free..'<font color="#FFFFFF"> | '..lp.Name..
                ' | '..#Players:GetPlayers()..' players'..
                ' | '..FPS..' fps'..
                ' | '..Ping..
                ' | '..os.date("%b %d, %Y")..'</font>'
            HUD:SetText(Text)
        end
    end)

    HUD:SetVisible(true)
end)

-- ══════════════════════════════════════════════════════════════
-- KILL ALL: triggerbot to every target
-- ══════════════════════════════════════════════════════════════
local function w2s(worldPos)
    local vp = camera.ViewportSize
    local lp2 = camera.CFrame:PointToObjectSpace(worldPos)
    local ar = vp.X / vp.Y
    local hh = -lp2.Z * math.tan(math.rad(camera.FieldOfView / 2))
    local hw = ar * hh
    if hh <= 0 then return Vector2.new(0,0), false end
    local sx = (lp2.X + hw) / (hw * 2)
    local sy = (-lp2.Y + hh) / (hh * 2)
    local on = -lp2.Z > 0 and sx >= 0 and sx <= 1 and sy >= 0 and sy <= 1
    return Vector2.new(sx * vp.X, sy * vp.Y), on
end

local kaCD = 0

-- ══════════════════════════════════════════════════════════════
-- TELEPORT BEHIND — dropdown-based player picker
-- ══════════════════════════════════════════════════════════════
local _tpTarget = nil  -- currently selected player name (Teleport Behind)
local _ktTarget = nil  -- currently selected player name (Kill Target)

local function _tpGetPlayerNames()
    local names = {}
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp then
            names[#names+1] = p.Name
        end
    end
    if #names == 0 then names[1] = "(no players)" end
    return names
end

local function teleportBehindTarget()
    local myChar = lp.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return end
    if not _tpTarget or _tpTarget == "(no players)" then return end

    local target = Players:FindFirstChild(_tpTarget)
    local tChar  = target and target.Character
    local tRoot  = tChar  and tChar:FindFirstChild("HumanoidRootPart")
    if not tRoot then return end

    pcall(function()
        myRoot.CFrame = tRoot.CFrame * CFrame.new(0, 0, 3)
    end)
end

-- ── SUPPRESS ARSENAL HIT TEXT ────────────────────────────────
-- Arsenal renders "Raycast failed", "Hit player friendly" etc as
-- red TextLabels parented directly into a ScreenGui in PlayerGui.
-- Hook DescendantAdded on PlayerGui to nuke them instantly.
local _badPatterns = {"raycast","friendly","failed","missed","invalid","hit player"}
local function killArsenalText(obj)
    pcall(function()
        if not (obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox")) then return end
        local t = obj.Text:lower()
        for _, pat in ipairs(_badPatterns) do
            if t:find(pat, 1, true) then
                obj.Visible = false
                obj.Text = ""
                return
            end
        end
    end)
end
local function killArsenalFrame(obj)
    -- also hide parent frames that only exist to show these labels
    pcall(function()
        if obj:IsA("Frame") or obj:IsA("ScreenGui") then
            for _, child in ipairs(obj:GetDescendants()) do
                killArsenalText(child)
            end
        end
    end)
    killArsenalText(obj)
end
pcall(function()
    lp.PlayerGui.DescendantAdded:Connect(function(obj)
        -- immediate kill + deferred kill (covers late Text assignment)
        killArsenalFrame(obj)
        task.defer(function() killArsenalFrame(obj) end)
    end)
    for _, obj in ipairs(lp.PlayerGui:GetDescendants()) do
        killArsenalFrame(obj)
    end
end)

-- ── OBSIDIAN WINDOW ───────────────────────────────────────────
Library.Scheme.AccentColor = Color3.fromRGB(220, 38, 38)  -- red

local Window = Library:CreateWindow({
    Title = "REAPERWARE",
    Footer = "Arsenal",
    Center = true,
    AutoShow = true,
    ToggleKeybind = Enum.KeyCode.RightControl,
    ShowMobileButtons = true,
    Resizable = true,
})

-- Accent color applier — sets scheme + walks UI to repaint any existing colored frames
local function applyAccentColor(col)
    pcall(function()
        Library.Scheme.AccentColor = col
        -- Walk the entire Obsidian GUI and repaint ImageLabels/Frames that use the accent
        for _, v in ipairs(gethui():GetDescendants()) do
            pcall(function()
                if v:IsA("Frame") or v:IsA("ImageLabel") or v:IsA("TextButton") then
                    if v:GetAttribute("RW_Accent") then
                        v.BackgroundColor3 = col
                    end
                end
            end)
        end
    end)
end

-- Remove Obsidian watermark
pcall(function() Library.Watermark:SetVisibility(false) end)
pcall(function() Library.Watermark.Enabled = false end)
pcall(function()
    for _, v in ipairs(gethui():GetDescendants()) do
        if v:IsA("TextLabel") and (v.Text:lower():find("obsidian") or v.Text:lower():find("deivid")) then
            v.Visible = false
        end
    end
end)


-- ── COMBAT TAB ────────────────────────────────────────────────
local aT  = Window:AddTab("Combat",   "sword")
local aL  = aT:AddLeftGroupbox("Aimbot")
local aR  = aT:AddRightGroupbox("FOV Circle")

-- LEFT: core aimbot
aL:AddToggle("aim_on",    { Text="Enable Aimbot",    Default=false, Callback=function(v) A.on=v end })
aL:AddToggle("aim_silent",{ Text="Silent Aim",       Default=false, Callback=function(v) A.ragebot=v; if v then pcall(setupRagebot) end end })
aL:AddToggle("aim_360",   { Text="360 Aimbot",       Default=false, Callback=function(v) A.aim360=v end })
aL:AddToggle("aim_vc",    { Text="Visible Check",    Default=false, Callback=function(v) A.vis=v end })
aL:AddToggle("aim_tc",    { Text="Team Check",       Default=false, Callback=function(v) A.team=v end })
aL:AddToggle("aim_sticky",{ Text="Sticky Aim",       Default=false, Callback=function(v) A.sticky=v end })
aL:AddToggle("aim_walls", { Text="Ignore Walls",     Default=false, Callback=function(v) A.aim_walls=v end })
aL:AddToggle("aim_snap",  { Text="Instant Snap",     Default=false, Callback=function(v) A.aim_snap=v end })
aL:AddToggle("aim_pred",  { Text="Prediction",       Default=false, Callback=function(v) A.pred=v end })
aL:AddSlider("aim_pamt",  { Text="Pred Amount",  Min=0,  Max=1,    Default=0.1,  Rounding=2, Callback=function(v) A.pred_amt=v end })
aL:AddSlider("aim_sm",    { Text="Smoothness",   Min=1,  Max=30,   Default=1,    Rounding=0, Callback=function(v) A.smooth=v end })
aL:AddSlider("aim_speed", { Text="Aim Speed",    Min=1,  Max=50,   Default=15,   Rounding=0, Callback=function(v) A.aim_speed=v end })
aL:AddSlider("aim_fov",   { Text="FOV Size",     Min=10, Max=800,  Default=150,  Rounding=0, Callback=function(v) A.fov=v end })
aL:AddSlider("aim_dist",  { Text="Max Distance", Min=0,  Max=1000, Default=200,  Rounding=0, Callback=function(v) A.aim_dist=v end })
aL:AddDropdown("aim_mode",{ Text="Aimbot Mode",  Values={"View","World"}, Default="View", Callback=function(v) A.target_mode=v end })
aL:AddDropdown("aim_meth",{ Text="Move Method",  Values={"Camera","Mouse"}, Default="Camera", Callback=function(v) A.aim_method=v end })

-- Target limb
local LIMB_VALUES = {"Head","Torso","Lower Torso","Left Arm","Right Arm","Left Leg","Right Leg","HRP"}
aL:AddDropdown("aim_part",{ Text="Target Limb",  Values=LIMB_VALUES, Default="Head", Callback=function(v)
    A.part_label = v
    A.part = LIMB_MAP[v] or "Head"
end })

-- RIGHT: FOV Circle
aR:AddToggle("aim_fovc",    { Text="Enable FOV Circle",  Default=false, Callback=function(v) A.fov_circle=v end })
aR:AddToggle("aim_fovc_deco",{ Text="FOV Decorative",    Default=false, Callback=function(v) A.fov_circle_deco=v end })
aR:AddToggle("aim_fovrb",   { Text="Rainbow",             Default=false, Callback=function(v) A.fov_rainbow=v end })
aR:AddToggle("aim_fovftgt", { Text="Follow Target",       Default=false, Callback=function(v) A.fov_follow_target=v end })
aR:AddToggle("aim_fovfg",   { Text="Follow Gun",          Default=false, Callback=function(v) A.fov_follow_gun=v end })
aR:AddSlider("aim_fovthk",  { Text="Thickness",    Min=1,   Max=10,  Default=2,   Rounding=0, Callback=function(v) A.fov_thickness=v end })
aR:AddSlider("aim_fovoa",   { Text="Outline Alpha", Min=0,   Max=1,   Default=0.2, Rounding=2, Callback=function(v) A.fov_outline_alpha=v end })
aR:AddSlider("aim_fovrot",  { Text="Spin Speed",   Min=0,   Max=360, Default=90,  Rounding=0, Callback=function(v) A.fov_rot_speed=v end })
aR:AddLabel("Color 1"):AddColorPicker("aim_fovcol",  { Default=Color3.fromRGB(255,255,255), Callback=function(v) A.fov_col=v end })
aR:AddLabel("Color 2"):AddColorPicker("aim_fovcol2", { Default=Color3.fromRGB(255,255,255), Callback=function(v) A.fov_col2=v end })
aR:AddToggle("aim_fovf",    { Text="Enable Fill",         Default=false, Callback=function(v) A.fov_fill=v end })
aR:AddSlider("aim_fovfa",   { Text="Fill Alpha",  Min=0, Max=1, Default=0.4, Rounding=2, Callback=function(v) A.fov_fill_alpha=v end })
aR:AddSlider("aim_fovgang", { Text="Grad Angle",  Min=0, Max=360, Default=45, Rounding=0, Callback=function(v) A.fov_fill_grad_angle=v end })
aR:AddLabel("Fill Color 1"):AddColorPicker("aim_fovfcol",  { Default=Color3.fromRGB(160,160,160), Callback=function(v) A.fov_fill_col=v end })
aR:AddLabel("Fill Color 2"):AddColorPicker("aim_fovfcol2", { Default=Color3.fromRGB(80,80,80),    Callback=function(v) A.fov_fill_col2=v end })

-- Second row: Kill All + Knife | Hitbox + Hitsound
local aKL = aT:AddLeftGroupbox("Kill All & Knife")
local aKR = aT:AddRightGroupbox("Hitbox Expander")

aKL:AddToggle("aim_af",    { Text="Kill All",             Default=false, Callback=function(v) getgenv().RW_AutoFarm=v end })
aKL:AddToggle("aim_aftc",  { Text="Team Check",           Default=true,  Callback=function(v) A.killall_team=v end })
aKL:AddSlider("aim_kadist",{ Text="Max Distance",   Min=10, Max=2000, Default=500, Rounding=0, Callback=function(v) A.killall_dist=v end })
aKL:AddToggle("aim_gk",   { Text="Golden Knife Hack",    Default=false, Callback=function(v) A.goldknife=v; if not v then _gkTarget=nil end end })
aKL:AddSlider("aim_gkd",  { Text="Knife Distance",  Min=1, Max=8, Default=2.5, Rounding=1, Callback=function(v) A.gk_dist=v end })
aKL:AddSlider("aim_gkmdist",{ Text="GK Max Distance",Min=10, Max=2000, Default=500, Rounding=0, Callback=function(v) A.gk_max_dist=v end })

-- Kill Target groupbox (Combat tab, below Kill All & Knife)
local ktGB = aT:AddLeftGroupbox("Kill Target")
do
    local _ktDropdown = ktGB:AddDropdown("aim_kttarget", {
        Text     = "Target Player",
        Values   = _tpGetPlayerNames(),
        Default  = _tpGetPlayerNames()[1],
        Callback = function(v)
            _ktTarget = v
        end,
    })
    _ktTarget = _tpGetPlayerNames()[1]

    Players.PlayerAdded:Connect(function()
        local names = _tpGetPlayerNames()
        _ktDropdown:SetValues(names)
        if not _ktTarget or not table.find(names, _ktTarget) then
            _ktTarget = names[1]
        end
    end)
    Players.PlayerRemoving:Connect(function()
        task.defer(function()
            local names = _tpGetPlayerNames()
            _ktDropdown:SetValues(names)
            if not _ktTarget or not table.find(names, _ktTarget) then
                _ktTarget = names[1]
            end
        end)
    end)
end
ktGB:AddToggle("aim_killtgt",  { Text="Kill Target",  Default=false, Callback=function(v) getgenv().RW_KillTarget=v end })
ktGB:AddToggle("aim_kttc",     { Text="Team Check",   Default=true,  Callback=function(v) A.killtgt_team=v end })
ktGB:AddSlider("aim_ktdist",   { Text="Max Distance", Min=10, Max=2000, Default=500, Rounding=0, Callback=function(v) A.killtgt_dist=v end })



aKR:AddToggle("e_hb",   { Text="Enable Hitbox",    Default=false, Callback=function(v) E.hitbox=v end })
aKR:AddSlider("e_hbv",  { Text="Hitbox Size",  Min=1, Max=50, Default=20, Rounding=0, Callback=function(v) E.hitbox_sz=v end })
aKR:AddToggle("e_hbvis",{ Text="Visualizer",       Default=false, Callback=function(v)
    E.hitbox_vis=v
    if not v then
        for _, p in ipairs(Players:GetPlayers()) do
            if p~=lp and p.Character then
                pcall(function()
                    local hb = p.Character:FindFirstChild("HeadHB")
                    if hb then local sb=hb:FindFirstChild("_RW_HBVis"); if sb then sb:Destroy() end end
                    local root = p.Character:FindFirstChild("HumanoidRootPart")
                    if root then local sb=root:FindFirstChild("_RW_HBVis"); if sb then sb:Destroy() end end
                end)
            end
        end
    end
end })
aKR:AddToggle("e_hbvis_rb",{ Text="Rainbow Visualizer", Default=false, Callback=function(v) E.hitbox_rainbow=v end })

-- Hitsound section (right, below hitbox)
local aHSR = aT:AddRightGroupbox("Hitsound")
local HS_NAMES = {"windows xp","minecraft bow","neverlose","steve","among us","bonk","rust","fatality","hitmarker","csgo","minecraft success"}
aHSR:AddToggle("hs_on",  { Text="Enable Hitsound",         Default=false, Callback=function(v) V.hitsound_en=v end })
aHSR:AddToggle("hs_dis", { Text="Mute Game Hitsound",      Default=false, Callback=function(v) V.hitsound_disable_default=v; _applyDisableDefault(v) end })
aHSR:AddDropdown("hs_sel",{ Text="Sound Pack", Values=HS_NAMES, Default="csgo", Callback=function(v)
    V.hitsound_sel=v; pcall(function() _hsSound.SoundId=_hitsoundDir[v] or _hitsoundDir["csgo"] end)
end })
aHSR:AddSlider("hs_vol",  { Text="Volume", Min=0, Max=1,   Default=0.7, Rounding=2, Callback=function(v) V.hitsound_vol=v; pcall(function() _hsSound.Volume=v end) end })
aHSR:AddSlider("hs_pitch",{ Text="Pitch",  Min=0.5, Max=2, Default=1.0, Rounding=2, Callback=function(v) V.hitsound_pitch=v; pcall(function() _hsSound.PlaybackSpeed=v end) end })
aHSR:AddToggle("hs_rp",   { Text="Random Pitch",             Default=false, Callback=function(v) V.hitsound_randpitch=v end })
aHSR:AddSlider("hs_rplo", { Text="Pitch Min", Min=0.3, Max=1.5, Default=0.7, Rounding=2, Callback=function(v) V.hitsound_pitch_min=v end })
aHSR:AddSlider("hs_rphi", { Text="Pitch Max", Min=0.5, Max=2.5, Default=1.4, Rounding=2, Callback=function(v) V.hitsound_pitch_max=v end })
aHSR:AddButton("hs_test", { Text="Test Sound", Callback=function() _playHitsound(true) end })


-- ── VISUALS TAB ───────────────────────────────────────────────
local vT = Window:AddTab("Visuals",   "eye")
local vL = vT:AddLeftGroupbox("ESP")
local vR = vT:AddRightGroupbox("Tracers")

-- ── LEFT: ESP ──
vL:AddToggle("v_box",    { Text="Box ESP",         Default=false, Callback=function(v) V.esp_box=v end })
vL:AddDropdown("v_boxtype",{ Text="Box Type", Values={"Normal","Corner"}, Default="Normal", Callback=function(v) V.box_type=v end })
vL:AddToggle("v_names",  { Text="Names",           Default=false, Callback=function(v) V.esp_names=v end })
vL:AddToggle("v_health", { Text="Health Bar",      Default=false, Callback=function(v) V.esp_health=v end })
vL:AddToggle("v_dist",   { Text="Distance",        Default=false, Callback=function(v) V.esp_dist=v end })
vL:AddToggle("v_tool",   { Text="Weapon",          Default=false, Callback=function(v) V.esp_tool=v end })
vL:AddToggle("v_skel",   { Text="Skeleton",        Default=false, Callback=function(v) V.esp_skel=v end })
vL:AddToggle("v_fill",   { Text="Box Fill",        Default=false, Callback=function(v) V.esp_fill=v end })
vL:AddSlider("v_fillalpha",{ Text="Fill Alpha", Min=0, Max=1, Default=0.75, Rounding=2, Callback=function(v) V.esp_fill_alpha=v end })
vL:AddToggle("v_imgfill", { Text="Image Fill", Default=false, Callback=function(v)
    V.esp_img_fill=v
    if v then V.esp_fill=false; pcall(function() Library.Options.v_fill:SetValue(false) end) end
end })
local _IMG_ASSETS = {
    ["Cat"]           = "rbxthumb://type=Asset&id=11176073582&w=420&h=420",
    ["Anime"]         = "rbxthumb://type=Asset&id=5326906309&w=420&h=420",
    ["Anime 2"]       = "rbxthumb://type=Asset&id=5188449834&w=420&h=420",
    ["Anime 3"]       = "rbxthumb://type=Asset&id=5188449834&w=420&h=420",
    ["Eyes"]          = "rbxthumb://type=Asset&id=7713734565&w=420&h=420",
    ["IDK"]           = "rbxthumb://type=Asset&id=7047935050&w=420&h=420",
    ["Hamster"]       = "rbxthumb://type=Asset&id=8450601370&w=420&h=420",
    ["Dwayne Johnson"]= "rbxthumb://type=Asset&id=11435555509&w=420&h=420",
    ["Stare"]         = "rbxthumb://type=Asset&id=13559711663&w=420&h=420",
    ["Dog"]           = "rbxthumb://type=Asset&id=13559711663&w=420&h=420",
    ["Man Sitting"]   = "rbxthumb://type=Asset&id=10204069544&w=420&h=420",
}
V.esp_img_fill_id = _IMG_ASSETS["Cat"]
vL:AddDropdown("v_imgfill_sel", {
    Text="Image Asset",
    Values={"Cat","Anime","Anime 2","Anime 3","Eyes","IDK","Hamster","Dwayne Johnson","Stare","Dog","Man Sitting"},
    Default="Cat",
    Callback=function(v) V.esp_img_fill_id = _IMG_ASSETS[v] or _IMG_ASSETS["Cat"] end,
})
vL:AddToggle("v_chams",  { Text="Chams",           Default=false, Callback=function(v)
    V.esp_chams=v; if not v and _G.RW_ClearHighlights then _G.RW_ClearHighlights("RW_Cham") end
end })
vL:AddToggle("v_highlight",{ Text="Highlight",     Default=false, Callback=function(v)
    V.esp_highlight=v; if not v and _G.RW_ClearHighlights then _G.RW_ClearHighlights("RW_HL") end
end })
vL:AddSlider("v_hlalpha", { Text="Highlight Alpha", Min=0, Max=1, Default=0.5, Rounding=2, Callback=function(v) V.esp_hl_alpha=v end })
vL:AddToggle("v_max_dist_en",{ Text="Max Distance",Default=false, Callback=function(v) V.esp_max_dist_en=v end })
vL:AddSlider("v_max_dist",   { Text="Max Dist (studs)", Min=50, Max=2000, Default=500, Rounding=0, Callback=function(v) V.esp_max_dist=v end })
vL:AddToggle("v_esp_tc",  { Text="Team Check",    Default=false, Callback=function(v) V.esp_teamcheck=v end })
vL:AddToggle("v_self_esp",{ Text="Self ESP",      Default=false, Callback=function(v) V.self_esp_en=v end })
vL:AddToggle("v_rainbow", { Text="Rainbow Mode",  Default=false, Callback=function(v) V.esp_rainbow=v end })
vL:AddLabel("ESP Color"):AddColorPicker("v_col", { Default=Color3.fromRGB(255,255,255), Callback=function(v) V.esp_col=v end })

-- ── RIGHT: Tracers ──
vR:AddToggle("v_tracer",    { Text="Enable Tracers",  Default=false, Callback=function(v) V.tracer_en=v end })
vR:AddDropdown("v_tracer_origin",{ Text="Origin",  Values={"Bottom","Middle","Upper"}, Default="Bottom", Callback=function(v) V.tracer_origin=v end })
vR:AddSlider("v_tracer_thick",   { Text="Thickness",    Min=1, Max=5,   Default=1,   Rounding=0, Callback=function(v) V.tracer_thick=v end })
vR:AddSlider("v_tracer_outline", { Text="Outline",      Min=0, Max=3,   Default=0.5, Rounding=1, Callback=function(v) V.tracer_outline_thick=v end })
vR:AddLabel("Tracer Color"):AddColorPicker("v_tracer_col", { Default=Color3.fromRGB(255,255,255), Callback=function(v) V.tracer_col=v end })

-- ── BULLET TRACERS (Visuals tab, second row left) ─────────────
local btL = vT:AddLeftGroupbox("Bullet Tracers")
btL:AddToggle("bt_en",       { Text="Enable",             Default=false, Callback=function(v) V.bt_en=v end })
btL:AddSlider("bt_travel",   { Text="Travel Time (s)",    Min=0, Max=0.5, Default=0.06, Rounding=2, Callback=function(v) V.bt_travel=v end })
btL:AddSlider("bt_dur",      { Text="Lifetime (s)",       Min=0.05, Max=2, Default=0.12, Rounding=2, Callback=function(v) V.bt_dur=v end })
btL:AddSlider("bt_w0",       { Text="Width Start",        Min=0.05, Max=1, Default=0.35, Rounding=2, Callback=function(v) V.bt_width0=v end })
btL:AddSlider("bt_w1",       { Text="Width End",          Min=0.05, Max=1, Default=0.15, Rounding=2, Callback=function(v) V.bt_width1=v end })
btL:AddSlider("bt_glow",     { Text="Glow",               Min=0,    Max=10, Default=4,   Rounding=1, Callback=function(v) V.bt_glow=v end })
btL:AddSlider("bt_spd",      { Text="Texture Speed",      Min=0,    Max=10, Default=3,   Rounding=1, Callback=function(v) V.bt_speed=v end })
btL:AddToggle("bt_shrink",   { Text="Shrink Fade",        Default=true,  Callback=function(v) V.bt_shrinkfade=v end })
btL:AddDropdown("bt_tex",    { Text="Texture", Values={"Default (solid)","Lightning","Beam","Heartrate","Chain","Glitch","Swirl","Neon","Arrow","Bullets","Laser","Line","DNA","Ray"}, Default="Default (solid)", Callback=function(v) V.bt_tex=v end })
btL:AddLabel("Color Start"):AddColorPicker("bt_col",  { Default=Color3.fromRGB(255,255,255), Callback=function(v) V.bt_col=v end })
btL:AddLabel("Color End"):AddColorPicker("bt_col2",   { Default=Color3.fromRGB(255,255,255), Callback=function(v) V.bt_col2=v end })
btL:AddToggle("bt_spring",   { Text="Spring Expand",      Default=false, Callback=function(v) V.bt_spring=v end })
btL:AddSlider("bt_sp_spd",   { Text="Spring Speed",       Min=1,   Max=30,  Default=12,  Rounding=0, Callback=function(v) V.bt_spring_spd=v end })
btL:AddSlider("bt_sp_damp",  { Text="Spring Damper",      Min=0.1, Max=2,   Default=0.6, Rounding=1, Callback=function(v) V.bt_spring_damp=v end })
btL:AddToggle("bt_curve",    { Text="Curve Around Walls", Default=false, Callback=function(v) V.bt_curve=v end })
btL:AddSlider("bt_curve_h",  { Text="Curve Height",       Min=1, Max=30, Default=14, Rounding=0, Callback=function(v) V.bt_curve_h=v end })

-- ── RAINBOW GUN (Visuals tab, second row right) ───────────────

-- ── CLIENT TAB ──────────────────────────────────────────────
local eT = Window:AddTab("Client",   "zap")
local eL = eT:AddLeftGroupbox("Movement")
local eR = eT:AddRightGroupbox("Gun")

-- Movement (left)
eL:AddToggle("e_spd",  { Text="Speed",          Default=false, Callback=function(v) E.speed=v; if not v then local h=getHum(); if h then pcall(function() h.WalkSpeed=16 end) end end end })
eL:AddSlider("e_spdv", { Text="Walk Speed",     Min=16, Max=500, Default=60,  Rounding=0, Callback=function(v) E.speed_val=v end })
eL:AddToggle("e_fly",  { Text="Fly",            Default=false, Callback=function(v) E.fly=v; if v then enableFly() else disableFly() end end })
eL:AddSlider("e_flyv", { Text="Fly Speed",      Min=1, Max=300, Default=60,  Rounding=0, Callback=function(v) E.fly_speed=v end })
-- Fly mode: Camera = move in direction camera faces (W/S/A/D + jump=up + look down=down)
eL:AddDropdown("e_flymode", { Text="Fly Mode", Values={"Camera (Look Dir)", "Noclip Style"}, Default=1, Callback=function(v)
    E.fly_mode = v
end })
eL:AddToggle("e_noclip",{ Text="Noclip",         Default=false, Callback=function(v) E.noclip=v; if v then startNoclip() end end })
eL:AddToggle("e_aj",   { Text="Auto Jump",      Default=false, Callback=function(v) E.autojump=v; if v then pcall(attachAutoJump) end end })
eL:AddToggle("e_jb",   { Text="Jump Boost",     Default=false, Callback=function(v)
    E.jumpboost=v
    if v then
        pcall(attachJumpLock)
        local h=getHum(); if h then pcall(function() h.JumpPower=E.jumpboost_pow end); pcall(function() h.JumpHeight=E.jumpboost_pow*0.5 end) end
    else
        local h=getHum(); if h then pcall(function() h.JumpPower=50 end); pcall(function() h.JumpHeight=7.2 end) end
    end
end })
eL:AddSlider("e_jbv",  { Text="Jump Boost Power", Min=50, Max=500, Default=100, Rounding=0, Callback=function(v) E.jumpboost_pow=v end })
eL:AddToggle("e_spin", { Text="Spinbot",         Default=false, Callback=function(v) E.spin=v; spinAngle=0 end })
eL:AddSlider("e_spinv",{ Text="Spin Speed",      Min=1, Max=100, Default=10,  Rounding=0, Callback=function(v) E.spin_spd=v end })
eL:AddToggle("e_3p",   { Text="3rd Person",Default=false, Callback=function(v)
    E.thirdperson=v
    if v then
        -- immediately slam the zoom so Arsenal can't hold it at 0
        local d = E.thirdperson_dist or 0
        pcall(function()
            lp.CameraMode = Enum.CameraMode.Classic
            lp.CameraMinZoomDistance = d
            lp.CameraMaxZoomDistance = d
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        end)
    else
        -- restore first person + mouse on disable
        pcall(function() lp.CameraMode = Enum.CameraMode.LockFirstPerson end)
        pcall(function() lp.CameraMinZoomDistance = 0 end)
        pcall(function() lp.CameraMaxZoomDistance = 128 end)
        pcall(function() UserInputService.MouseBehavior = Enum.MouseBehavior.Default end)
    end
end })
eL:AddSlider("e_3pdist", { Text="Cam Distance", Min=0, Max=20, Default=0, Rounding=0, Callback=function(v)
    E.thirdperson_dist = v
    -- immediately apply if currently in 3rd person
    if E.thirdperson then
        pcall(function()
            lp.CameraMinZoomDistance = v
            lp.CameraMaxZoomDistance = v
        end)
    end
end })
eL:AddToggle("e_shiftlock", { Text="Shiftlock", Default=false, Callback=function(v)
    E.shiftlock = v
    pcall(function()
        if v then
            lp.CameraMode = Enum.CameraMode.Classic
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
        else
            if not E.thirdperson then
                lp.CameraMode = Enum.CameraMode.LockFirstPerson
            end
            UserInputService.MouseBehavior = Enum.MouseBehavior.Default
        end
    end)
end })

E.smart_dist = false

-- Gun (right)
do
    local _tpDropdown = eR:AddDropdown("e_tptarget", {
        Text    = "Teleport Target",
        Values  = _tpGetPlayerNames(),
        Default = _tpGetPlayerNames()[1],
        Callback = function(v)
            _tpTarget = v
        end,
    })
    -- seed default
    _tpTarget = _tpGetPlayerNames()[1]

    -- refresh list when players join/leave
    Players.PlayerAdded:Connect(function()
        local names = _tpGetPlayerNames()
        _tpDropdown:SetValues(names)
        if not _tpTarget or not table.find(names, _tpTarget) then
            _tpTarget = names[1]
        end
    end)
    Players.PlayerRemoving:Connect(function()
        task.defer(function()
            local names = _tpGetPlayerNames()
            _tpDropdown:SetValues(names)
            if not _tpTarget or not table.find(names, _tpTarget) then
                _tpTarget = names[1]
            end
        end)
    end)

    eR:AddButton("e_tpbehind", { Text = "Teleport Behind", Callback = function()
        teleportBehindTarget()
    end })
end


-- ── UNLOCK ALL ───────────────────────────────────────────────
-- Full OOP UnlockAll module, initialised async so Delta loads clean.
local _UA = nil

task.defer(function()
    pcall(function()
        local Players = game:GetService("Players")
        local ReplicatedStorage = game:GetService("ReplicatedStorage")
        local ReplicatedFirst = game:GetService("ReplicatedFirst")
        local LocalPlayer = Players.LocalPlayer

        local PlayerData = require(ReplicatedFirst:WaitForChild("Client"):WaitForChild("Utility"):WaitForChild("PlayerData"))
        local Bridge = require(ReplicatedFirst:WaitForChild("Client"):WaitForChild("Utility"):WaitForChild("Bridge"))
        local ItemUtil = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("ItemUtil"))
        local GetIcon = require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("GetIcon"))
        local State = require(ReplicatedFirst:WaitForChild("Client"):WaitForChild("Utility"):WaitForChild("State"))

        local UnlockAll = {}
        UnlockAll.__index = UnlockAll

        function UnlockAll.new()
            local self = setmetatable({
                Player = LocalPlayer,
                PlayerData = PlayerData,
                Bridge = Bridge,
                ItemUtil = ItemUtil,
                GetIcon = GetIcon,
                State = State,
                Disabled = true,
                RealState = nil,
                RebuildPending = false,
                WrappedFunctions = {},
                Skin = nil,
                Announcer = nil,
                KillEffect = nil,
                WeaponSkin = nil,
                MeleeSkin = nil,
                MeleeMetaCache = {},
                SoundHooked = false,
                OrigPlaysound = nil,
                OrigRplaysound = nil,
                Categories = {
                    "Skins","Melees","Emotes","KillEffects","Cards",
                    "Announcers","WeaponSkins","Themes","Kits"
                }
            }, UnlockAll)
            PlayerData.Wait()
            self:BackfillMeleeAnimations()
            self:HookViewmodel()
            self:HookCharacterUpdates()
            self:HookInventoryUpdates()
            self:HookInventoryIcon()
            self:HookEquipped()
            self:HookDataValues()
            self:HookRagdoll()
            self:HookCharacterAdded()
            self:HookMeleeMeta()
            self:HookMeleeSounds()
            if not self.Disabled then
                self:UnlockAll()
                self:AdoptLoadout()
                self:PushAll()
                self:PaintMeleeIcon()
            end
            return self
        end

        function UnlockAll:GetImages()
            local ItemData = ReplicatedStorage:FindFirstChild("ItemData")
            return ItemData and ItemData:FindFirstChild("Images")
        end

        function UnlockAll:IsValidImage(Category, Name)
            if type(Name) ~= "string" or Name == "" then return false end
            if Name == "None" or Name == "Default" or Name == "Shuffle" then return true end
            local Images = self:GetImages()
            local CategoryFolder = Images and Images:FindFirstChild(Category)
            return CategoryFolder and CategoryFolder:FindFirstChild(Name) ~= nil
        end

        function UnlockAll:IsValidSkin(Name)
            if Name == "curr" or Name == "none" or Name == "del" then return false end
            return self:IsValidImage("Skins", Name)
        end

        function UnlockAll:IsValidMelee(Name)
            if type(Name) ~= "string" or Name == "" then return false end
            if Name == "None" or Name == "Default" or Name == "Shuffle" then return false end
            local Viewmodels = ReplicatedStorage:FindFirstChild("Viewmodels")
            if not Viewmodels or not Viewmodels:FindFirstChild("v_" .. Name) then return false end
            return self:IsValidImage("Melees", Name)
        end

        function UnlockAll:UnlockAll()
            if self.Disabled then return 0 end
            local Images = self:GetImages()
            local Items = self.PlayerData.Data.Items
            if not Images or type(Items) ~= "table" then return 0 end
            local UnlockedCount = 0
            for _, Category in ipairs(self.Categories) do
                local SourceFolder = Images:FindFirstChild(Category)
                local DestinationItems = Items[Category]
                if SourceFolder and type(DestinationItems) == "table" then
                    for _, Item in ipairs(SourceFolder:GetChildren()) do
                        if DestinationItems[Item.Name] == nil then
                            DestinationItems[Item.Name] = 1
                            UnlockedCount = UnlockedCount + 1
                        end
                    end
                end
            end
            return UnlockedCount
        end

        function UnlockAll:DeepCopy(Value, Depth)
            if Depth > 6 or type(Value) ~= "table" then return Value end
            local Result = {}
            for Key, Item in pairs(Value) do Result[Key] = self:DeepCopy(Item, Depth + 1) end
            return Result
        end

        function UnlockAll:Disable()
            self.Disabled = true
            local Success, FreshData = pcall(function()
                return ReplicatedStorage:WaitForChild("Events"):WaitForChild("GetInventory"):InvokeServer({"GetData"})
            end)
            if not Success or type(FreshData) ~= "table" then return false end
            self.RealState = self:DeepCopy(FreshData, 0)
            self.PlayerData.Data = FreshData
            self.Skin = nil; self.Announcer = nil; self.KillEffect = nil
            self.WeaponSkin = nil; self.MeleeSkin = nil
            return true
        end

        function UnlockAll:Enable()
            self.Disabled = false
            self:UnlockAll(); self:AdoptLoadout(); self:PushAll(); self:PaintMeleeIcon()
        end

        function UnlockAll:BackfillMeleeAnimations()
            local Melees = ReplicatedStorage:FindFirstChild("Melees")
            local Dagger = Melees and Melees:FindFirstChild("Dagger")
            local WalkAnimation = Dagger and Dagger:FindFirstChild("Walk")
            local BackwardsWalkAnimation = Dagger and Dagger:FindFirstChild("BWalk")
            if not WalkAnimation or not BackwardsWalkAnimation then return end
            for _, Melee in ipairs(Melees:GetChildren()) do
                if not Melee:FindFirstChild("Walk") then WalkAnimation:Clone().Parent = Melee end
                if not Melee:FindFirstChild("BWalk") then BackwardsWalkAnimation:Clone().Parent = Melee end
            end
        end

        function UnlockAll:PushAll()
            if self.Disabled then return end
            local PlayerDataFolder = self.Player:FindFirstChild("Data")
            if not PlayerDataFolder then return end
            if self.Skin and self:IsValidSkin(self.Skin) then
                local SkinValue = PlayerDataFolder:FindFirstChild("Skin")
                if SkinValue then
                    SkinValue.Value = self.Skin
                    local SleeveValue = SkinValue:FindFirstChild("Sleeve")
                    if SleeveValue then SleeveValue.Value = self.Skin end
                end
                self.Player:SetAttribute("ForceSleeves", self.Skin)
            end
            if self.Announcer and self:IsValidImage("Announcers", self.Announcer) then
                local v = PlayerDataFolder:FindFirstChild("Announcer")
                if v then v.Value = self.Announcer end
            end
            if self.KillEffect and self:IsValidImage("KillEffects", self.KillEffect) then
                local v = PlayerDataFolder:FindFirstChild("KillEffect")
                if v then v.Value = self.KillEffect end
            end
            if self.WeaponSkin then
                local EquippedValue = self.Player:FindFirstChild("Equipped")
                if EquippedValue and EquippedValue.Value ~= self.WeaponSkin then
                    EquippedValue.Value = self.WeaponSkin
                end
            end
        end

        function UnlockAll:ScheduleWeaponSkinRebuild()
            if self.RebuildPending then return end
            self.RebuildPending = true
            task.delay(0.35, function()
                self.RebuildPending = false
                self:PushAll()
                pcall(function() self.Bridge.GiveTools:Fire() end)
            end)
        end

        function UnlockAll:AdoptLoadout(Loadout)
            if self.Disabled then return end
            Loadout = Loadout or self.PlayerData.Data.Loadout
            if type(Loadout) ~= "table" then return end
            if self:IsValidSkin(Loadout.Skin) and Loadout.Skin ~= self.Skin then self.Skin = Loadout.Skin end
            if self:IsValidImage("Announcers", Loadout.Announcer) and Loadout.Announcer ~= self.Announcer then self.Announcer = Loadout.Announcer end
            if self:IsValidImage("KillEffects", Loadout.KillEffect) and Loadout.KillEffect ~= self.KillEffect then self.KillEffect = Loadout.KillEffect end
            if type(Loadout.WeaponSkins) == "string" and Loadout.WeaponSkins ~= "" and Loadout.WeaponSkins ~= self.WeaponSkin and self:IsValidImage("WeaponSkins", Loadout.WeaponSkins) then
                self.WeaponSkin = Loadout.WeaponSkins
                self:ScheduleWeaponSkinRebuild()
            end
            if type(Loadout.Melee) == "string" and Loadout.Melee ~= self.MeleeSkin and self:IsValidMelee(Loadout.Melee) then
                self.MeleeSkin = Loadout.Melee
                task.defer(function() self:PaintMeleeIcon() end)
            end
            self:PushAll()
        end

        function UnlockAll:PaintMeleeIcon()
            if self.Disabled then return end
            if not self:IsValidMelee(self.MeleeSkin) then return end
            local Image
            pcall(function() Image = self.GetIcon.getWeaponOfKiller(self.MeleeSkin) end)
            if type(Image) ~= "string" or Image == "" then
                pcall(function() Image = self.ItemUtil.GetInfo(self.MeleeSkin, "Melees"):unwrapOr(self.ItemUtil.FALLBACK_ITEM).Image end)
            end
            if type(Image) ~= "string" or Image == "" then return end
            local PlayerGui = self.Player:FindFirstChild("PlayerGui")
            local MainGui = PlayerGui and PlayerGui:FindFirstChild("GUI")
            local Inventory = MainGui and MainGui:FindFirstChild("Inventory")
            local InventoryItem = Inventory and Inventory:FindFirstChild("Item3")
            if not InventoryItem then return end
            local WeaponImage = InventoryItem:FindFirstChild("Weapon")
            if WeaponImage then WeaponImage.Image = Image end
            local ToolName = InventoryItem:FindFirstChild("ToolName")
            if ToolName then ToolName.Text = self.MeleeSkin end
        end

        function UnlockAll:Equip(Type, Name)
            if self.Disabled then return end
            if Type == "Skin" and self:IsValidSkin(Name) then
                self.Skin = Name; self.PlayerData.Data.Loadout.Skin = Name; self:PushAll()
            elseif Type == "Announcer" and self:IsValidImage("Announcers", Name) then
                self.Announcer = Name; self.PlayerData.Data.Loadout.Announcer = Name; self:PushAll()
            elseif Type == "KillEffect" and self:IsValidImage("KillEffects", Name) then
                self.KillEffect = Name; self.PlayerData.Data.Loadout.KillEffect = Name; self:PushAll()
            elseif Type == "WeaponSkin" and self:IsValidImage("WeaponSkins", Name) then
                self.WeaponSkin = Name; self.PlayerData.Data.Loadout.WeaponSkins = Name
                self:PushAll(); self:ScheduleWeaponSkinRebuild()
            elseif Type == "MeleeSkin" and self:IsValidMelee(Name) then
                self.MeleeSkin = Name; self.PlayerData.Data.Loadout.Melee = Name
                task.defer(function() self:PaintMeleeIcon() end)
            end
        end

        function UnlockAll:GetMeleeMeta(Name)
            if type(Name) ~= "string" or Name == "" then return nil end
            local Cached = self.MeleeMetaCache[Name]
            if Cached ~= nil then return Cached == false and nil or Cached end
            local Melees = ReplicatedStorage:FindFirstChild("Melees")
            local Folder = Melees and Melees:FindFirstChild(Name)
            local Meta = Folder and Folder:FindFirstChild("Meta")
            if not Meta then self.MeleeMetaCache[Name] = false; return nil end
            local Ok, Mod = pcall(require, Meta)
            if not Ok or type(Mod) ~= "table" then self.MeleeMetaCache[Name] = false; return nil end
            self.MeleeMetaCache[Name] = Mod
            return Mod
        end

        function UnlockAll:GetEffectColor()
            if self.State.meleeslot == "Golden Knife" then return Color3.fromRGB(245, 205, 48) end
            local Color = nil
            pcall(function() Color = self.Player.TeamColor.Color end)
            local Wkspc = ReplicatedStorage:FindFirstChild("wkspc")
            local FFA = Wkspc and Wkspc:FindFirstChild("FFA")
            local Gametype = Wkspc and Wkspc:FindFirstChild("gametype")
            local IsFFA = false
            pcall(function() IsFFA = FFA.Value == true or Gametype.Value == "Juggernaut" end)
            if IsFFA then pcall(function() Color = self.Player.DesignColor.Value.Color end) end
            return Color
        end

        function UnlockAll:ApplySpoofedMetaToArms()
            if self.Disabled then return end
            local MeleeName = self.MeleeSkin
            if not self:IsValidMelee(MeleeName) then return end
            local IsMeleeView = false
            pcall(function()
                IsMeleeView = self.State.equipped == "melee"
                    and (self.State.meleeslot == "Knife" or self.State.meleeslot == "Golden Knife")
            end)
            if not IsMeleeView then return end
            local Arms = nil
            pcall(function() local Camera = workspace.CurrentCamera; Arms = Camera and Camera:FindFirstChild("Arms") end)
            if typeof(Arms) ~= "Instance" then return end
            local Meta = self:GetMeleeMeta(MeleeName)
            if not Meta then return end
            local Color = nil
            pcall(function() Color = self:GetEffectColor() end)
            if typeof(Color) ~= "Color3" then pcall(function() Color = self.Player.TeamColor.Color end) end
            if Meta.VM_INIT and typeof(Color) == "Color3" then pcall(function() Meta.VM_INIT(Arms, Color) end) end
            if Meta.POST_EQUIP then task.spawn(function() pcall(function() Meta.POST_EQUIP(Arms) end) end) end
            if Meta.ANIM_KEYFRAME_REACHED then
                pcall(function() Meta.ANIM_KEYFRAME_REACHED(Arms, "Equip") end)
                local CapturedArms = Arms; local CapturedName = MeleeName
                task.delay(0.35, function()
                    if self.Disabled or self.MeleeSkin ~= CapturedName then return end
                    local Current = nil
                    pcall(function() local Camera = workspace.CurrentCamera; Current = Camera and Camera:FindFirstChild("Arms") end)
                    if Current ~= CapturedArms then return end
                    pcall(function() Meta.ANIM_KEYFRAME_REACHED(CapturedArms, "Equip") end)
                end)
            end
        end

        function UnlockAll:HookMeleeMeta()
            local Ok, Fn = pcall(function() return filtergc("function", { IgnoreExecutor = true, Name = "CreateViewmodel" }, true) end)
            if not Ok or type(Fn) ~= "function" then return end
            local Old
            Old = hookfunction(Fn, function(Gun, Speed)
                local Results = {pcall(Old, Gun, Speed)}
                pcall(function() self:ApplySpoofedMetaToArms() end)
                local CallOk = table.remove(Results, 1)
                if not CallOk then error(Results[1], 2) end
                return table.unpack(Results)
            end)
        end

        function UnlockAll:RemapMeleeSound(SoundVal)
            if self.Disabled then return SoundVal end
            local OkInst, IsInst = pcall(function() return typeof(SoundVal) == "Instance" end)
            if not OkInst or not IsInst then return SoundVal end
            local OkClass, IsStr = pcall(function() return SoundVal:IsA("StringValue") end)
            if not OkClass or not IsStr then return SoundVal end
            local Slot = nil
            pcall(function() Slot = SoundVal.Name end)
            if type(Slot) ~= "string" then return SoundVal end
            local Allowed = { Hit1=true,Hit2=true,Hit3=true,Hit4=true,Hit5=true,Shoot=true,Shoot2=true,On=true,Idle=true,World1=true,World2=true,Taunt=true,Equip=true }
            if not Allowed[Slot] then return SoundVal end
            local IsMeleeView = false
            pcall(function()
                IsMeleeView = self.State.equipped == "melee"
                    and (self.State.meleeslot == "Knife" or self.State.meleeslot == "Golden Knife")
            end)
            if not IsMeleeView then return SoundVal end
            local RealName = nil
            pcall(function()
                local Folder = self.Player:FindFirstChild("Data")
                local MeleeValue = Folder and Folder:FindFirstChild("Melee")
                RealName = MeleeValue and string.split(MeleeValue.Value or "", "_")[1]
            end)
            local Spoof = self.MeleeSkin
            if not self:IsValidMelee(Spoof) then return SoundVal end
            if type(RealName) ~= "string" or RealName == "" or RealName == Spoof then return SoundVal end
            local Model = nil
            pcall(function() Model = SoundVal.Parent end)
            if typeof(Model) ~= "Instance" or Model.Name ~= "Model" then return SoundVal end
            local HolderName = nil
            pcall(function() HolderName = Model.Parent and Model.Parent.Name end)
            local Melees = ReplicatedStorage:FindFirstChild("Melees")
            if not Melees then return SoundVal end
            if HolderName == RealName then
                local SpoofModel = nil
                pcall(function()
                    local SpoofFolder = Melees:FindFirstChild(Spoof)
                    SpoofModel = SpoofFolder and SpoofFolder:FindFirstChild("Model")
                end)
                local SpoofSlot = SpoofModel and SpoofModel:FindFirstChild(Slot)
                if SpoofSlot then return SpoofSlot end
                return SoundVal
            end
            local RealValue, CurValue = nil, nil
            pcall(function()
                local RealFolder = Melees:FindFirstChild(RealName)
                local RealModel = RealFolder and RealFolder:FindFirstChild("Model")
                local RealSlot = RealModel and RealModel:FindFirstChild(Slot)
                RealValue = RealSlot and RealSlot.Value
            end)
            pcall(function() CurValue = SoundVal.Value end)
            if RealValue ~= nil and CurValue ~= nil and RealValue == CurValue then
                local SpoofSlot = nil
                pcall(function()
                    local SpoofFolder = Melees:FindFirstChild(Spoof)
                    local SpoofModel = SpoofFolder and SpoofFolder:FindFirstChild("Model")
                    SpoofSlot = SpoofModel and SpoofModel:FindFirstChild(Slot)
                end)
                if SpoofSlot then return SpoofSlot end
            end
            return SoundVal
        end

        function UnlockAll:HookMeleeSounds()
            if self.SoundHooked then return end
            local Ok, SoundTable = pcall(function() return require(ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Sound")) end)
            if not Ok or type(SoundTable) ~= "table" then return end
            local OrigPlay, OrigRPlay = nil, nil
            pcall(function() OrigPlay = SoundTable.playsound end)
            pcall(function() OrigRPlay = SoundTable.rplaysound end)
            if type(OrigPlay) ~= "function" then return end
            self.OrigPlaysound = OrigPlay; self.OrigRplaysound = OrigRPlay; self.SoundHooked = true
            SoundTable.playsound = function(A, B, ...)
                if A == SoundTable then return OrigPlay(A, self:RemapMeleeSound(B), ...) end
                return OrigPlay(self:RemapMeleeSound(A), B, ...)
            end
            if type(OrigRPlay) == "function" then
                SoundTable.rplaysound = function(A, B, ...)
                    if A == SoundTable then return OrigRPlay(A, self:RemapMeleeSound(B), ...) end
                    return OrigRPlay(self:RemapMeleeSound(A), B, ...)
                end
            end
        end

        function UnlockAll:HookViewmodel()
            local ViewmodelFunction = filtergc("function", { IgnoreExecutor = true, Name = "getmyvmodel" }, true)
            assert(type(ViewmodelFunction) == "function", "getmyvmodel not found")
            hookfunction(ViewmodelFunction, function()
                local CurrentViewmodel = self.State.gun and self.State.gun.Name
                if self.State.gun and self.State.gun:FindFirstChild("Viewmodel") then
                    CurrentViewmodel = self.State.gun.Viewmodel.Value
                end
                local PlayerDataFolder = self.Player:FindFirstChild("Data")
                local MeleeValue = PlayerDataFolder and PlayerDataFolder:FindFirstChild("Melee")
                local MeleeName = string.split(MeleeValue and MeleeValue.Value or "", "_")[1]
                if (self.State.meleeslot == "Knife" or self.State.meleeslot == "Golden Knife")
                    and self.State.equipped == "melee" and PlayerDataFolder
                    and (ReplicatedStorage.Melees:FindFirstChild(MeleeName) or MeleeName == "Shuffle") then
                    if MeleeName ~= "Shuffle" then
                        local SelectedMelee = self.MeleeSkin
                        if type(SelectedMelee) == "string" and SelectedMelee ~= "" and self.State.equipped == "melee" then
                            local Viewmodels = ReplicatedStorage:FindFirstChild("Viewmodels")
                            if Viewmodels and Viewmodels:FindFirstChild("v_" .. SelectedMelee) then return SelectedMelee end
                        end
                        return MeleeName
                    end
                end
                return CurrentViewmodel
            end)
        end

        function UnlockAll:HookCharacterUpdates()
            self.Bridge.ChangeVisibleCharacter:Connect(function(Skin)
                if self:IsValidSkin(Skin) and Skin ~= self.Skin then self.Skin = Skin; self:PushAll() end
            end)
            self.Bridge.LockerPreviewVoiceline:Connect(function(Announcer)
                if self:IsValidImage("Announcers", Announcer) and Announcer ~= self.Announcer then self.Announcer = Announcer; self:PushAll() end
            end)
            self.Bridge.UpdateTracker:Connect(function()
                task.defer(function()
                    pcall(function() self:AdoptLoadout() end)
                    pcall(function() self:PaintMeleeIcon() end)
                end)
            end)
            self.PlayerData.Updated:Connect(function(Key)
                if Key == "Items" then task.defer(function() self:UnlockAll() end) end
            end)
        end

        function UnlockAll:HookInventoryIcon()
            self.Bridge.UpdateInventory:Connect(function()
                task.defer(function()
                    if not self.Disabled then pcall(function() self:PaintMeleeIcon() end) end
                end)
            end)
        end

        function UnlockAll:HookInventoryUpdates()
            local Events = ReplicatedStorage:WaitForChild("Events")
            local PartialDataUpdate = Events:WaitForChild("PartialDataUpdate")
            PartialDataUpdate.OnClientEvent:Connect(function()
                task.defer(function()
                    if self.Disabled then
                        if self.RealState then self.PlayerData.Data = self:DeepCopy(self.RealState, 0) end
                        self.Skin = nil; self.Announcer = nil; self.KillEffect = nil; self.WeaponSkin = nil; self.MeleeSkin = nil
                        return
                    end
                    self:UnlockAll()
                    pcall(function() self:AdoptLoadout() end)
                    pcall(function() self:PushAll() end)
                end)
            end)
        end

        function UnlockAll:HookEquipped()
            local EquippedValue = self.Player:FindFirstChild("Equipped") or self.Player:WaitForChild("Equipped", 5)
            if not EquippedValue then return end
            EquippedValue:GetPropertyChangedSignal("Value"):Connect(function()
                if self.WeaponSkin and self:IsValidImage("WeaponSkins", self.WeaponSkin) and EquippedValue.Value ~= self.WeaponSkin then
                    EquippedValue.Value = self.WeaponSkin
                    self:ScheduleWeaponSkinRebuild()
                end
            end)
        end

        function UnlockAll:HookDataValues()
            for _, ValueName in ipairs({"Skin", "Announcer"}) do
                local PlayerDataFolder = self.Player:FindFirstChild("Data")
                local DataValue = PlayerDataFolder and PlayerDataFolder:FindFirstChild(ValueName)
                if DataValue then
                    DataValue:GetPropertyChangedSignal("Value"):Connect(function()
                        task.defer(function() self:PushAll() end)
                    end)
                end
            end
        end

        function UnlockAll:HookRagdoll()
            local RagdollEvent = ReplicatedStorage:WaitForChild("Events"):WaitForChild("CreateRagdoll")
            for _, Connection in ipairs(getconnections(RagdollEvent.OnClientEvent)) do
                local ConnectedFunction = Connection.Function
                if type(ConnectedFunction) == "function" and not self.WrappedFunctions[ConnectedFunction] then
                    self.WrappedFunctions[ConnectedFunction] = true
                    pcall(function() Connection:Disable() end)
                    RagdollEvent.OnClientEvent:Connect(function(...)
                        local ArgumentCount = select("#", ...)
                        local Arguments = {...}
                        if self.KillEffect and self.KillEffect ~= "None" then
                            local Target = Arguments[2]
                            local KillerName = Arguments[11]
                            if Target ~= self.Player and KillerName == self.Player.Name then
                                Arguments[12] = self.KillEffect
                            end
                        end
                        return ConnectedFunction(table.unpack(Arguments, 1, ArgumentCount))
                    end)
                end
            end
        end

        function UnlockAll:HookCharacterAdded()
            self.Player.CharacterAdded:Connect(function()
                for _, Delay in ipairs({0.5, 1.5, 3}) do
                    task.delay(Delay, function() self:UnlockAll(); self:PushAll() end)
                end
            end)
        end

        function UnlockAll:RefreshInventoryUI()
            if self.Disabled then return end
            pcall(function() self:PushAll() end)
            pcall(function() self:PaintMeleeIcon() end)
            if self.WeaponSkin then self:ScheduleWeaponSkinRebuild() end
            pcall(function() self.Bridge.UpdateInventory:Fire() end)
            pcall(function() self.Bridge.UpdateTracker:Fire() end)
        end

        function UnlockAll:GetConfig()
            return { Disabled=self.Disabled and true or false, Skin=self.Skin, Announcer=self.Announcer, KillEffect=self.KillEffect, WeaponSkin=self.WeaponSkin, MeleeSkin=self.MeleeSkin }
        end

        function UnlockAll:LoadConfig(Data)
            if type(Data) ~= "table" then return end
            if Data.Disabled then if not self.Disabled then self:Disable() end; return end
            if self.Disabled then self:Enable() end
            if type(Data.Skin) == "string" then self:Equip("Skin", Data.Skin) end
            if type(Data.Announcer) == "string" then self:Equip("Announcer", Data.Announcer) end
            if type(Data.KillEffect) == "string" then self:Equip("KillEffect", Data.KillEffect) end
            if type(Data.WeaponSkin) == "string" then self:Equip("WeaponSkin", Data.WeaponSkin) end
            if type(Data.MeleeSkin) == "string" then self:Equip("MeleeSkin", Data.MeleeSkin) end
            task.defer(function() self:RefreshInventoryUI() end)
            task.delay(0.2, function() if not self.Disabled then self:RefreshInventoryUI() end end)
        end

        _UA = UnlockAll.new()
    end)
end)

-- ── UNLOCK ALL UI ─────────────────────────────────────────────
do
    local eUL = eT:AddLeftGroupbox("Unlock All")

    eUL:AddToggle("e_ua_enable", { Text = "Enable Unlock All", Default = false, Callback = function(v)
        task.spawn(function()
            if not _UA then return end
            if v then pcall(function() _UA:Enable() end)
            else pcall(function() _UA:Disable() end) end
        end)
    end })

    eUL:AddDropdown("e_ua_skin", { Text = "Skin", Values = {"None","Default","Shuffle"}, Default = "None", Callback = function(v)
        task.spawn(function() if not _UA then return end; pcall(function() _UA:Equip("Skin", v) end) end)
    end })

    eUL:AddDropdown("e_ua_announcer", { Text = "Announcer", Values = {"None","Default","Shuffle"}, Default = "None", Callback = function(v)
        task.spawn(function() if not _UA then return end; pcall(function() _UA:Equip("Announcer", v) end) end)
    end })

    eUL:AddDropdown("e_ua_killfx", { Text = "Kill Effect", Values = {"None","Default","Shuffle"}, Default = "None", Callback = function(v)
        task.spawn(function() if not _UA then return end; pcall(function() _UA:Equip("KillEffect", v) end) end)
    end })

    eUL:AddDropdown("e_ua_melee", { Text = "Melee Skin", Values = {"None","Default","Shuffle"}, Default = "None", Callback = function(v)
        task.spawn(function() if not _UA then return end; pcall(function() _UA:Equip("MeleeSkin", v) end) end)
    end })
end

-- (Options tab removed — merged into Misc)

-- ── RAINBOW GUN (Visuals right, below Tracers) ───────────────
-- ── SKINS TAB ───────────────────────────────────────────────
local skT  = Window:AddTab("Skins", "palette")
local skGL = skT:AddLeftGroupbox("Gun Skin")
local skGR = skT:AddRightGroupbox("Arm Skin")

-- Gun Skin (static color)
skGL:AddToggle("cos_gunskin",  { Text="Enable Gun Skin",  Default=false, Callback=function(v) E.gun_skin=v end })
skGL:AddLabel("Gun Color"):AddColorPicker("cos_guncol", { Default=Color3.fromRGB(255,0,0), Title="Gun Color", Callback=function(v) E.gun_col=v end })
-- Single material dropdown — used by both static skin and rainbow gun
skGL:AddDropdown("cos_gunmat", { Text="Material", Values=MAT_VALS, Default="Solid", Callback=function(v) E.gun_mat=v end })
-- Rainbow Gun (wave mode)
skGL:AddToggle("cos_rbwave",   { Text="Rainbow Gun",  Default=false, Callback=function(v) E.rbow_wave=v end })
skGL:AddSlider("cos_rbspeed",  { Text="Speed",        Min=0.00001,Max=0.005, Default=0.0001, Rounding=5, Callback=function(v) E.rbow_speed=v end })
skGL:AddSlider("cos_rbspread", { Text="Wave",         Min=0,      Max=1,    Default=0.125,  Rounding=3, Callback=function(v) E.rbow_wave_spread=v end })
skGL:AddSlider("cos_rbgunglow",{ Text="Glow",         Min=0,      Max=10,   Default=0,      Rounding=1, Callback=function(v) E.rbow_gun_glow=v end })

-- Arm Skin (static color)
skGR:AddToggle("cos_armskin",  { Text="Enable Arm Skin",  Default=false, Callback=function(v)
    E.arm_skin=v
end })
skGR:AddLabel("Arm Color"):AddColorPicker("cos_armcol", { Default=Color3.fromRGB(255,255,255), Title="Arm Color", Callback=function(v) E.arm_col=v end })
-- Single material dropdown — shared by static arm skin and rainbow arm
skGR:AddDropdown("cos_armmat", { Text="Material", Values=ARM_MAT_VALS, Default="Plastic", Callback=function(v) E.arm_mat=v end })
-- Rainbow Arm
skGR:AddToggle("cos_rbarm",      { Text="Rainbow Arm",   Default=false, Callback=function(v)
    E.rbow_arm=v
end })
skGR:AddSlider("cos_rbarmspeed", { Text="Speed",         Min=0.00001, Max=0.005, Default=0.0001, Rounding=5, Callback=function(v) E.rbow_arm_speed=v end })
skGR:AddSlider("cos_rbarmspread",{ Text="Wave",          Min=0,       Max=1,     Default=0.125,  Rounding=3, Callback=function(v) E.rbow_arm_spread=v end })
skGR:AddSlider("cos_rbarmglow",  { Text="Glow",          Min=0,       Max=10,    Default=0,      Rounding=1, Callback=function(v) E.rbow_arm_glow=v end })

-- ── MISC TAB (Optimize + World + Settings + Server Hop) ──────
local wldT = Window:AddTab("Misc",    "globe")
local wldL = wldT:AddLeftGroupbox("World")
local wldR = wldT:AddRightGroupbox("Optimize")

local Lighting = game:GetService("Lighting")
local _defLighting = {
    Brightness            = Lighting.Brightness,
    ClockTime             = Lighting.ClockTime,
    FogEnd                = Lighting.FogEnd,
    FogStart              = Lighting.FogStart,
    FogColor              = Lighting.FogColor,
    Ambient               = Lighting.Ambient,
    OutdoorAmbient        = Lighting.OutdoorAmbient,
    GlobalShadows         = Lighting.GlobalShadows,
    EnvironmentDiffuseScale  = Lighting.EnvironmentDiffuseScale,
    EnvironmentSpecularScale = Lighting.EnvironmentSpecularScale,
}

local _brightWanted = _defLighting.Brightness
local _brightConn = nil
local function _brightApply()
    if _brightConn and Lighting.Brightness ~= _brightWanted then
        Lighting.Brightness = _brightWanted
    end
end
wldL:AddToggle("wld_bright", { Text="Custom Brightness", Default=false, Callback=function(v)
    if v then
        _brightWanted = Options["wld_brightv"] and Options["wld_brightv"].Value or 1
        Lighting.Brightness = _brightWanted
        if not _brightConn then
            _brightConn = Lighting:GetPropertyChangedSignal("Brightness"):Connect(_brightApply)
        end
    else
        if _brightConn then _brightConn:Disconnect(); _brightConn=nil end
        Lighting.Brightness = _defLighting.Brightness
    end
end })
wldL:AddSlider("wld_brightv", { Text="Brightness", Min=0, Max=10, Default=1, Rounding=1, Callback=function(v)
    _brightWanted = v
    if Toggles["wld_bright"] and Toggles["wld_bright"].Value then Lighting.Brightness=v end
end })

local _timeWanted = _defLighting.ClockTime
local _timeConn = nil
local function _timeApply()
    if _timeConn and Lighting.ClockTime ~= _timeWanted then
        Lighting.ClockTime = _timeWanted
    end
end
wldL:AddToggle("wld_time", { Text="Custom Time", Default=false, Callback=function(v)
    if v then
        _timeWanted = Options["wld_timev"] and Options["wld_timev"].Value or 14
        Lighting.ClockTime = _timeWanted
        if not _timeConn then
            _timeConn = Lighting:GetPropertyChangedSignal("ClockTime"):Connect(_timeApply)
        end
    else
        if _timeConn then _timeConn:Disconnect(); _timeConn=nil end
        Lighting.ClockTime = _defLighting.ClockTime
    end
end })
wldL:AddSlider("wld_timev", { Text="Time of Day", Min=0, Max=24, Default=14, Rounding=1, Callback=function(v)
    _timeWanted = v
    if Toggles["wld_time"] and Toggles["wld_time"].Value then Lighting.ClockTime=v end
end })

wldL:AddToggle("wld_noshadow", { Text="No Shadows", Default=false, Callback=function(v)
    Lighting.GlobalShadows = not v
end })

wldL:AddToggle("wld_fullbright", { Text="Fullbright", Default=false, Callback=function(v)
    if v then
        Lighting.Brightness=10
        Lighting.Ambient=Color3.fromRGB(255,255,255)
        Lighting.OutdoorAmbient=Color3.fromRGB(255,255,255)
    else
        Lighting.Brightness=_defLighting.Brightness
        Lighting.Ambient=_defLighting.Ambient
        Lighting.OutdoorAmbient=_defLighting.OutdoorAmbient
    end
end })

-- Custom fog: Arsenal overrides Lighting.FogEnd/FogStart every frame.
-- Use GetPropertyChangedSignal to fight back, same as WalkSpeed.
local _fogEndConn, _fogStartConn, _fogColConn
local _fogWanted = { FogEnd=1000, FogStart=0, FogColor=Color3.fromRGB(200,200,200) }
local function _fogOn()
    if _fogEndConn then pcall(function() _fogEndConn:Disconnect() end) end
    if _fogStartConn then pcall(function() _fogStartConn:Disconnect() end) end
    if _fogColConn then pcall(function() _fogColConn:Disconnect() end) end
    Lighting.FogEnd   = _fogWanted.FogEnd
    Lighting.FogStart = _fogWanted.FogStart
    Lighting.FogColor = _fogWanted.FogColor
    _fogEndConn   = Lighting:GetPropertyChangedSignal("FogEnd"):Connect(function()
        if Toggles["wld_fog"] and Toggles["wld_fog"].Value then
            if Lighting.FogEnd ~= _fogWanted.FogEnd then Lighting.FogEnd = _fogWanted.FogEnd end
        end
    end)
    _fogStartConn = Lighting:GetPropertyChangedSignal("FogStart"):Connect(function()
        if Toggles["wld_fog"] and Toggles["wld_fog"].Value then
            if Lighting.FogStart ~= _fogWanted.FogStart then Lighting.FogStart = _fogWanted.FogStart end
        end
    end)
    _fogColConn = Lighting:GetPropertyChangedSignal("FogColor"):Connect(function()
        if Toggles["wld_fog"] and Toggles["wld_fog"].Value then
            if Lighting.FogColor ~= _fogWanted.FogColor then Lighting.FogColor = _fogWanted.FogColor end
        end
    end)
end
local function _fogOff()
    if _fogEndConn then pcall(function() _fogEndConn:Disconnect() end); _fogEndConn=nil end
    if _fogStartConn then pcall(function() _fogStartConn:Disconnect() end); _fogStartConn=nil end
    if _fogColConn then pcall(function() _fogColConn:Disconnect() end); _fogColConn=nil end
    Lighting.FogEnd   = _defLighting.FogEnd
    Lighting.FogStart = _defLighting.FogStart
    Lighting.FogColor = _defLighting.FogColor
end
wldR:AddToggle("wld_fog", { Text="Custom Fog", Default=false, Callback=function(v)
    if v then _fogOn() else _fogOff() end
end })
wldR:AddSlider("wld_fogend",   { Text="Fog Far",  Min=0, Max=10000, Default=1000, Rounding=0, Callback=function(v)
    _fogWanted.FogEnd=v
    if Toggles["wld_fog"] and Toggles["wld_fog"].Value then Lighting.FogEnd=v end
end })
wldR:AddSlider("wld_fogstart", { Text="Fog Near", Min=0, Max=1000,  Default=0,    Rounding=0, Callback=function(v)
    _fogWanted.FogStart=v
    if Toggles["wld_fog"] and Toggles["wld_fog"].Value then Lighting.FogStart=v end
end })
wldR:AddLabel("Fog Color"):AddColorPicker("wld_fogcol", { Default=Color3.fromRGB(200,200,200), Callback=function(v)
    _fogWanted.FogColor=v
    if Toggles["wld_fog"] and Toggles["wld_fog"].Value then Lighting.FogColor=v end
end })

-- Custom Ambient: own state (no Toggles table needed), applied the moment it's
-- switched on, and re-applied whenever Arsenal / a map change resets it.
local AMB = { on=false, amb=Color3.fromRGB(0,0,0), out=Color3.fromRGB(127,127,127) }
local function _ambApply()
    if not AMB.on then return end
    pcall(function()
        if Lighting.Ambient ~= AMB.amb then Lighting.Ambient = AMB.amb end
        if Lighting.OutdoorAmbient ~= AMB.out then Lighting.OutdoorAmbient = AMB.out end
    end)
end
Lighting:GetPropertyChangedSignal("Ambient"):Connect(_ambApply)
Lighting:GetPropertyChangedSignal("OutdoorAmbient"):Connect(_ambApply)
wldR:AddToggle("wld_ambient", { Text="Custom Ambient", Default=false, Callback=function(v)
    AMB.on = v
    if v then _ambApply()
    else
        pcall(function()
            Lighting.Ambient=_defLighting.Ambient
            Lighting.OutdoorAmbient=_defLighting.OutdoorAmbient
        end)
    end
end })
wldR:AddLabel("Ambient Color"):AddColorPicker("wld_ambcol", { Default=Color3.fromRGB(0,0,0), Callback=function(v)
    AMB.amb = v; _ambApply()
end })
wldR:AddLabel("Outdoor Ambient"):AddColorPicker("wld_outambcol", { Default=Color3.fromRGB(127,127,127), Callback=function(v)
    AMB.out = v; _ambApply()
end })

-- ── CUSTOM SKYBOX (client-side) ───────────────────────────────
-- Why the scriptblox one fails in Arsenal: it adds a 2nd Sky while the map's
-- ── SKYBOX ────────────────────────────────────────────────────
local Skies = {
    Afternoon             = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://162001926", SkyboxDn="rbxassetid://161998893", SkyboxFt="rbxassetid://162001897", SkyboxBk="rbxassetid://162001887", SkyboxLf="rbxassetid://162001904", SkyboxRt="rbxassetid://162001919" },
    ["Blue Space"]        = { StarCount=0, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://367149078", SkyboxDn="rbxassetid://367147970", SkyboxFt="rbxassetid://366731193", SkyboxBk="rbxassetid://366731024", SkyboxLf="rbxassetid://366731613", SkyboxRt="rbxassetid://366731514" },
    ["Classic Roblox"]    = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://11138465883", SkyboxDn="rbxassetid://11138453351", SkyboxFt="rbxassetid://11138458027", SkyboxBk="rbxassetid://11138450201", SkyboxLf="rbxassetid://11138460736", SkyboxRt="rbxassetid://11138463127", SunTextureId="rbxassetid://11138537872" },
    Cloudy                = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://246480504", SkyboxDn="rbxassetid://246480523", SkyboxFt="rbxassetid://246480105", SkyboxBk="rbxassetid://246480323", SkyboxLf="rbxassetid://246480549", SkyboxRt="rbxassetid://246480565" },
    Dusk                  = { StarCount=3000, SunAngularSize=0, MoonAngularSize=11, SkyboxUp="rbxassetid://9778106496", SkyboxDn="rbxassetid://9778110864", SkyboxFt="rbxassetid://9778101192", SkyboxBk="rbxassetid://9778108979", SkyboxLf="rbxassetid://9778103329", SkyboxRt="rbxassetid://9778104889" },
    Dawn                  = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://323478865", SkyboxDn="rbxassetid://323481190", SkyboxFt="rbxassetid://323480314", SkyboxBk="rbxassetid://323479840", SkyboxLf="rbxassetid://323480786", SkyboxRt="rbxassetid://323480131" },
    ["Dark Skies"]        = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://149397702", SkyboxDn="rbxassetid://149397686", SkyboxFt="rbxassetid://149397697", SkyboxBk="rbxassetid://149397692", SkyboxLf="rbxassetid://149397684", SkyboxRt="rbxassetid://149397688" },
    Earth                 = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://15753304473", SkyboxDn="rbxassetid://15753362674", SkyboxFt="rbxassetid://15753305823", SkyboxBk="rbxassetid://15753305495", SkyboxLf="rbxassetid://15753310707", SkyboxRt="rbxassetid://15753304774" },
    Ethereal              = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://16823395515", SkyboxDn="rbxassetid://16823388586", SkyboxFt="rbxassetid://16823390254", SkyboxBk="rbxassetid://16823386986", SkyboxLf="rbxassetid://16823392344", SkyboxRt="rbxassetid://16823394120" },
    Galaxy                = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://2049518578", SkyboxDn="rbxassetid://2049519279", SkyboxFt="rbxassetid://2049519882", SkyboxBk="rbxassetid://2049520382", SkyboxLf="rbxassetid://2049522478", SkyboxRt="rbxassetid://2049521207" },
    Heaven                = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://7951703855", SkyboxDn="rbxassetid://7951706908", SkyboxFt="rbxassetid://7951694757", SkyboxBk="rbxassetid://7951826533", SkyboxLf="rbxassetid://7951697216", SkyboxRt="rbxassetid://7951700251" },
    ["Horizontal Milky Way"] = { StarCount=0, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://714276621", SkyboxDn="rbxassetid://714276541", SkyboxFt="rbxassetid://714276657", SkyboxBk="rbxassetid://714276643", SkyboxLf="rbxassetid://714276648", SkyboxRt="rbxassetid://714276638" },
    Jungle                = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://525546479", SkyboxDn="rbxassetid://525544628", SkyboxFt="rbxassetid://525548536", SkyboxBk="rbxassetid://525546178", SkyboxLf="rbxassetid://525550171", SkyboxRt="rbxassetid://525545319" },
    Mountains             = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://15359412677", SkyboxDn="rbxassetid://15359411132", SkyboxFt="rbxassetid://15359412131", SkyboxBk="rbxassetid://15359410490", SkyboxLf="rbxassetid://15359411633", SkyboxRt="rbxassetid://15359417656", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Nebula                = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://171448889", SkyboxDn="rbxassetid://171448902", SkyboxFt="rbxassetid://171448848", SkyboxBk="rbxassetid://171448875", SkyboxLf="rbxassetid://171448933", SkyboxRt="rbxassetid://171448925" },
    Night                 = { StarCount=0, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://12064131", SkyboxDn="rbxassetid://12064152", SkyboxFt="rbxassetid://12064121", SkyboxBk="rbxassetid://12064107", SkyboxLf="rbxassetid://12063984", SkyboxRt="rbxassetid://12064115" },
    ["Night Light"]       = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://171447068", SkyboxDn="rbxassetid://171447094", SkyboxFt="rbxassetid://171447041", SkyboxBk="rbxassetid://171447054", SkyboxLf="rbxassetid://171447128", SkyboxRt="rbxassetid://171447111" },
    ["Ocean Sky"]         = { StarCount=3000, SunAngularSize=1, MoonAngularSize=0, SkyboxUp="rbxassetid://11854708161", SkyboxDn="rbxassetid://11854687121", SkyboxFt="rbxassetid://11854693863", SkyboxBk="rbxassetid://11854686548", SkyboxLf="rbxassetid://11854696162", SkyboxRt="rbxassetid://11854698541", SunTextureId="rbxassetid://4774583925", MoonTextureId="rbxassetid://4774580371" },
    ["Pink Clouds"]       = { StarCount=1334, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://271077958", SkyboxDn="rbxassetid://271077243", SkyboxFt="rbxassetid://271042556", SkyboxBk="rbxassetid://271042516", SkyboxLf="rbxassetid://271042310", SkyboxRt="rbxassetid://271042467" },
    ["Red Dusk"]          = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://136208328681929", SkyboxDn="rbxassetid://123407860042117", SkyboxFt="rbxassetid://132624761762466", SkyboxBk="rbxassetid://85146619291315", SkyboxLf="rbxassetid://102069641249982", SkyboxRt="rbxassetid://136526747107728" },
    Redshift              = { StarCount=0, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://401664936", SkyboxDn="rbxassetid://401664862", SkyboxFt="rbxassetid://401664960", SkyboxBk="rbxassetid://401664839", SkyboxLf="rbxassetid://401664881", SkyboxRt="rbxassetid://401664901" },
    Saturn                = { StarCount=3000, SunAngularSize=10, MoonAngularSize=0, SkyboxUp="rbxassetid://1898736761", SkyboxDn="rbxassetid://1898727189", SkyboxFt="rbxassetid://1898722814", SkyboxBk="rbxassetid://1898724755", SkyboxLf="rbxassetid://1898729298", SkyboxRt="rbxassetid://1898741025", MoonTextureId="rbxassetid://0" },
    SFOTH                 = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://1014449", SkyboxDn="rbxassetid://1012891", SkyboxFt="rbxassetid://1012887", SkyboxBk="rbxassetid://1012890", SkyboxLf="rbxassetid://1012889", SkyboxRt="rbxassetid://1012888" },
    Smoke                 = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://171410742", SkyboxDn="rbxassetid://171410748", SkyboxFt="rbxassetid://171410730", SkyboxBk="rbxassetid://171410736", SkyboxLf="rbxassetid://171410766", SkyboxRt="rbxassetid://171410755" },
    ["Solid Black"]       = { StarCount=0, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://2013298", SkyboxDn="rbxassetid://2013298", SkyboxFt="rbxassetid://2013298", SkyboxBk="rbxassetid://2013298", SkyboxLf="rbxassetid://2013298", SkyboxRt="rbxassetid://2013298" },
    Space                 = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://166510114", SkyboxDn="rbxassetid://166510057", SkyboxFt="rbxassetid://166510116", SkyboxBk="rbxassetid://166509999", SkyboxLf="rbxassetid://166510092", SkyboxRt="rbxassetid://166510131", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Storm                 = { SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://1618913654", SkyboxDn="rbxassetid://1618913943", SkyboxFt="rbxassetid://1618913244", SkyboxBk="rbxassetid://1618912481", SkyboxLf="rbxassetid://1618912849", SkyboxRt="rbxassetid://1618911568", SunTextureId="rbxassetid://1084351190", MoonTextureId="rbxassetid://1075087760" },
    Sunset                = { StarCount=5000, SunAngularSize=18, MoonAngularSize=11, SkyboxUp="rbxassetid://264907379", SkyboxDn="rbxassetid://264907909", SkyboxFt="rbxassetid://264909420", SkyboxBk="rbxassetid://264908339", SkyboxLf="rbxassetid://264909758", SkyboxRt="rbxassetid://264908886" },
    Underworld            = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://171561009", SkyboxDn="rbxassetid://171561019", SkyboxFt="rbxassetid://171560968", SkyboxBk="rbxassetid://171560994", SkyboxLf="rbxassetid://171561065", SkyboxRt="rbxassetid://171561026" },
    ["Vertical Milky Way"]= { StarCount=3000, SunAngularSize=1.44, MoonAngularSize=0.57, SkyboxUp="rbxassetid://5559302033", SkyboxDn="rbxassetid://5559290893", SkyboxFt="rbxassetid://5559300879", SkyboxBk="rbxassetid://5559289158", SkyboxLf="rbxassetid://5559292825", SkyboxRt="rbxassetid://5559302989" },
    White                 = { StarCount=0, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://321136141", SkyboxDn="rbxassetid://321136141", SkyboxFt="rbxassetid://321136141", SkyboxBk="rbxassetid://321136141", SkyboxLf="rbxassetid://321136141", SkyboxRt="rbxassetid://321136141" },
    GreenHaze             = { SunAngularSize=0, SkyboxUp="rbxassetid://160193458", SkyboxDn="rbxassetid://160193466", SkyboxFt="rbxassetid://160193461", SkyboxBk="rbxassetid://160193404", SkyboxLf="rbxassetid://160193469", SkyboxRt="rbxassetid://160193463" },
    Space2                = { StarCount=3000, SunAngularSize=11, MoonAngularSize=20, SkyboxUp="rbxassetid://11844053742", SkyboxDn="rbxassetid://11844069700", SkyboxFt="rbxassetid://11844067209", SkyboxBk="rbxassetid://11844076072", SkyboxLf="rbxassetid://11844063543", SkyboxRt="rbxassetid://11844058446", MoonTextureId="rbxassetid://11844121592" },
    PinkMountains         = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://160188588", SkyboxDn="rbxassetid://160188614", SkyboxFt="rbxassetid://160188609", SkyboxBk="rbxassetid://160188495", SkyboxLf="rbxassetid://160188589", SkyboxRt="rbxassetid://160188597" },
    Valentines            = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://11427771954", SkyboxDn="rbxassetid://11427770685", SkyboxFt="rbxassetid://11427769401", SkyboxBk="rbxassetid://11427769401", SkyboxLf="rbxassetid://11427769401", SkyboxRt="rbxassetid://11427769401" },
    PinkArt               = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://79190209626172", SkyboxDn="rbxassetid://78865378050055", SkyboxFt="rbxassetid://104560113223878", SkyboxBk="rbxassetid://71607054149497", SkyboxLf="rbxassetid://80395333901607", SkyboxRt="rbxassetid://87570388049514" },
    PurplePlanet          = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://16262366016", SkyboxDn="rbxassetid://16262358026", SkyboxFt="rbxassetid://16262360469", SkyboxBk="rbxassetid://16262356578", SkyboxLf="rbxassetid://16262362003", SkyboxRt="rbxassetid://16262363873", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Blizzard              = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://16653228333", SkyboxDn="rbxassetid://16653222701", SkyboxFt="rbxassetid://16653224051", SkyboxBk="rbxassetid://16653221738", SkyboxLf="rbxassetid://16653225849", SkyboxRt="rbxassetid://16653227200", SunTextureId="rbxassetid://6196665106", MoonTextureId="rbxassetid://6444320592" },
    Winter                = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://155674931", SkyboxDn="rbxassetid://155674246", SkyboxFt="rbxassetid://155657609", SkyboxBk="rbxassetid://155657655", SkyboxLf="rbxassetid://155657671", SkyboxRt="rbxassetid://155657619", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    FlamingSunset         = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://415688354", SkyboxDn="rbxassetid://415688193", SkyboxFt="rbxassetid://415688242", SkyboxBk="rbxassetid://415688378", SkyboxLf="rbxassetid://415688310", SkyboxRt="rbxassetid://415688274", SunTextureId="rbxassetid://6196665106", MoonTextureId="rbxassetid://6444320592" },
    FPSBoost              = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://11457548274", SkyboxDn="rbxassetid://11457548274", SkyboxFt="rbxassetid://11457548274", SkyboxBk="rbxassetid://11457548274", SkyboxLf="rbxassetid://11457548274", SkyboxRt="rbxassetid://11457548274", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    AestheticMountains    = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://15470207755", SkyboxDn="rbxassetid://15470151245", SkyboxFt="rbxassetid://15470200128", SkyboxBk="rbxassetid://15470198023", SkyboxLf="rbxassetid://15470202648", SkyboxRt="rbxassetid://15470204862", SunTextureId="rbxassetid://6196665106", MoonTextureId="rbxassetid://6444320592" },
    BetterNight           = { StarCount=3000, SkyboxUp="rbxassetid://15470303050", SkyboxDn="rbxassetid://15470291746", SkyboxFt="rbxassetid://15470294431", SkyboxBk="rbxassetid://15470289121", SkyboxLf="rbxassetid://15470297162", SkyboxRt="rbxassetid://15470299887" },
    BetterNight3          = { StarCount=500, SunAngularSize=21, MoonAngularSize=1.5, SkyboxUp="rbxassetid://2670644331", SkyboxDn="rbxassetid://2670643365", SkyboxFt="rbxassetid://2670643214", SkyboxBk="rbxassetid://2670643994", SkyboxLf="rbxassetid://2670643070", SkyboxRt="rbxassetid://2670644173", SunTextureId="rbxassetid://6196665106", MoonTextureId="rbxassetid://1075087760" },
    Galaxy2               = { StarCount=500, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://14164405298", SkyboxDn="rbxassetid://14164386126", SkyboxFt="rbxassetid://14164389230", SkyboxBk="rbxassetid://14164368678", SkyboxLf="rbxassetid://14164398493", SkyboxRt="rbxassetid://14164402782", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Galaxy3               = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://14543371676", SkyboxDn="rbxassetid://14543358958", SkyboxFt="rbxassetid://14543257810", SkyboxBk="rbxassetid://14543264135", SkyboxLf="rbxassetid://14543275895", SkyboxRt="rbxassetid://14543280890", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Aesthetic3            = { StarCount=500, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://151165227", SkyboxDn="rbxassetid://151165197", SkyboxFt="rbxassetid://151165224", SkyboxBk="rbxassetid://151165214", SkyboxLf="rbxassetid://151165191", SkyboxRt="rbxassetid://151165206", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    PurpleSpace           = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://15983964246", SkyboxDn="rbxassetid://15983966825", SkyboxFt="rbxassetid://5260817288", SkyboxBk="rbxassetid://15983968922", SkyboxLf="rbxassetid://15983967420", SkyboxRt="rbxassetid://15983966246", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Pink                  = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://271077958", SkyboxDn="rbxassetid://271077243", SkyboxFt="rbxassetid://271042556", SkyboxBk="rbxassetid://271042516", SkyboxLf="rbxassetid://271042310", SkyboxRt="rbxassetid://271042467", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    PurpleNight           = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://5084576400", SkyboxDn="rbxassetid://5260653793", SkyboxFt="rbxassetid://5260817288", SkyboxBk="rbxassetid://5260808177", SkyboxLf="rbxassetid://5260800833", SkyboxRt="rbxassetid://5260800833", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Flame                 = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://6286790025", SkyboxDn="rbxassetid://6286782353", SkyboxFt="rbxassetid://6286784186", SkyboxBk="rbxassetid://6286780109", SkyboxLf="rbxassetid://6286785801", SkyboxRt="rbxassetid://6286788245", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Milkyway              = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://137817405681365", SkyboxDn="rbxassetid://108406529909981", SkyboxFt="rbxassetid://104400530594543", SkyboxBk="rbxassetid://129876530632297", SkyboxLf="rbxassetid://73372229972523", SkyboxRt="rbxassetid://87408857415924", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    PurpleClouds          = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://570557727", SkyboxDn="rbxassetid://570557775", SkyboxFt="rbxassetid://570557559", SkyboxBk="rbxassetid://570557514", SkyboxLf="rbxassetid://570557620", SkyboxRt="rbxassetid://570557672", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    BlueClouds            = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://591059642", SkyboxDn="rbxassetid://591059876", SkyboxFt="rbxassetid://591058104", SkyboxBk="rbxassetid://591058823", SkyboxLf="rbxassetid://591057861", SkyboxRt="rbxassetid://591057625", SunTextureId="rbxassetid://6196665106", MoonTextureId="rbxassetid://6444320592" },
    NetherWorld           = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://14365019327", SkyboxDn="rbxassetid://14365023350", SkyboxFt="rbxassetid://14365018399", SkyboxBk="rbxassetid://14365019002", SkyboxLf="rbxassetid://14365018705", SkyboxRt="rbxassetid://14365018143", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    NewYork               = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://11333967970", SkyboxDn="rbxassetid://11333969768", SkyboxFt="rbxassetid://11333964303", SkyboxBk="rbxassetid://11333973069", SkyboxLf="rbxassetid://11333971332", SkyboxRt="rbxassetid://11333982864", SunTextureId="rbxassetid://6196665106", MoonTextureId="rbxassetid://6444320592" },
    Purple2               = { StarCount=3000, SunAngularSize=11, MoonAngularSize=0, SkyboxUp="rbxassetid://8107849791", SkyboxDn="rbxassetid://6444884785", SkyboxFt="rbxassetid://8107841671", SkyboxBk="rbxassetid://8107841671", SkyboxLf="rbxassetid://8107841671", SkyboxRt="rbxassetid://8107841671", SunTextureId="rbxassetid://6196665106", MoonTextureId="rbxassetid://6444320592" },
    FunnyStorm            = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://6280942402", SkyboxDn="rbxassetid://6280935347", SkyboxFt="rbxassetid://6280936575", SkyboxBk="rbxassetid://6280934001", SkyboxLf="rbxassetid://6280938749", SkyboxRt="rbxassetid://6280940989", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    BlueSpace             = { StarCount=3000, SunAngularSize=21, MoonAngularSize=0, SkyboxUp="rbxassetid://16876552681", SkyboxDn="rbxassetid://16876543880", SkyboxFt="rbxassetid://16876546384", SkyboxBk="rbxassetid://16876541778", SkyboxLf="rbxassetid://16876548320", SkyboxRt="rbxassetid://16876550345", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Purple3               = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://433274285", SkyboxDn="rbxassetid://433274194", SkyboxFt="rbxassetid://433274131", SkyboxBk="rbxassetid://433274085", SkyboxLf="rbxassetid://433274370", SkyboxRt="rbxassetid://433274429", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Nebula2               = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://16932810138", SkyboxDn="rbxassetid://16932797813", SkyboxFt="rbxassetid://16932800523", SkyboxBk="rbxassetid://16932794531", SkyboxLf="rbxassetid://16932803722", SkyboxRt="rbxassetid://16932806825", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Nebula6               = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://16694204069", SkyboxDn="rbxassetid://16694190947", SkyboxFt="rbxassetid://16694194795", SkyboxBk="rbxassetid://16694187412", SkyboxLf="rbxassetid://16694197080", SkyboxRt="rbxassetid://16694200892", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    LunarNight            = { StarCount=0, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://187712111", SkyboxDn="rbxassetid://187712428", SkyboxFt="rbxassetid://187712836", SkyboxBk="rbxassetid://187713366", SkyboxLf="rbxassetid://187713755", SkyboxRt="rbxassetid://187714525", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Purple                = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://8539981085", SkyboxDn="rbxassetid://8539981943", SkyboxFt="rbxassetid://8539981721", SkyboxBk="rbxassetid://8539982183", SkyboxLf="rbxassetid://8539981424", SkyboxRt="rbxassetid://8539980766", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    Hell                  = { StarCount=3000, SunAngularSize=0, MoonAngularSize=11, SkyboxUp="rbxassetid://11730857150", SkyboxDn="rbxassetid://11730842997", SkyboxFt="rbxassetid://11730849615", SkyboxBk="rbxassetid://11730840088", SkyboxLf="rbxassetid://11730852920", SkyboxRt="rbxassetid://11730855491", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    DarkishPink           = { StarCount=3000, SunAngularSize=21, MoonAngularSize=11, SkyboxUp="rbxassetid://570555929", SkyboxDn="rbxassetid://570555964", SkyboxFt="rbxassetid://570555800", SkyboxBk="rbxassetid://570555736", SkyboxLf="rbxassetid://570555840", SkyboxRt="rbxassetid://570555882", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
    RedNight              = { StarCount=3000, SunAngularSize=0, MoonAngularSize=0, SkyboxUp="rbxassetid://401664936", SkyboxDn="rbxassetid://401664862", SkyboxFt="rbxassetid://401664960", SkyboxBk="rbxassetid://401664839", SkyboxLf="rbxassetid://401664881", SkyboxRt="rbxassetid://401664901", SunTextureId="rbxassetid://8281961896", MoonTextureId="rbxassetid://6444320592" },
}
local _skyKeys = {}
for k in pairs(Skies) do _skyKeys[#_skyKeys+1] = k end
table.sort(_skyKeys)

local wldSky = wldT:AddLeftGroupbox("Skybox")
local SKY = { on=false, preset=nil, ours=nil, parked={} }
local SKY_FACE_KEYS = {"SkyboxBk","SkyboxDn","SkyboxFt","SkyboxLf","SkyboxRt","SkyboxUp"}
local SKY_OPT_KEYS  = {"StarCount","SunAngularSize","MoonAngularSize","SunTextureId","MoonTextureId"}

local function _skyPark(sky)
    if sky == SKY.ours then return end
    SKY.parked[#SKY.parked+1] = sky
    pcall(function() sky.Parent = nil end)
end
local function _skyApply()
    if not SKY.on or not SKY.preset then return end
    local data = Skies[SKY.preset]
    if not data then return end
    for _, ch in ipairs(Lighting:GetChildren()) do
        if ch:IsA("Sky") and ch ~= SKY.ours then _skyPark(ch) end
    end
    if not SKY.ours or not SKY.ours.Parent then
        SKY.ours = Instance.new("Sky")
        SKY.ours.Name = "RW_Sky"
    end
    for _, f in ipairs(SKY_FACE_KEYS) do
        if data[f] then pcall(function() SKY.ours[f] = data[f] end) end
    end
    for _, k in ipairs(SKY_OPT_KEYS) do
        if data[k] ~= nil then pcall(function() SKY.ours[k] = data[k] end) end
    end
    SKY.ours.Parent = Lighting
end
local function _skyOff()
    if SKY.ours then pcall(function() SKY.ours:Destroy() end); SKY.ours = nil end
    for _, sky in ipairs(SKY.parked) do pcall(function() sky.Parent = Lighting end) end
    SKY.parked = {}
end
Lighting.ChildAdded:Connect(function(ch)
    if SKY.on and ch:IsA("Sky") and ch ~= SKY.ours then
        task.defer(function() _skyPark(ch); _skyApply() end)
    end
end)
wldSky:AddToggle("wld_sky", { Text="Custom Skybox", Default=false, Callback=function(v)
    SKY.on = v
    if v then _skyApply() else _skyOff() end
end })
wldSky:AddDropdown("wld_skypreset", {
    Text="Preset", Values=_skyKeys, Default=_skyKeys[1],
    Callback=function(v)
        SKY.preset = v
        if SKY.on then _skyApply() end
    end
})
SKY.preset = _skyKeys[1]

-- Right groupbox: Optimize + FPS Cap + Settings
wldR:AddToggle("op_part", { Text="No Particles",  Default=false, Callback=function(v) OPT.no_particles=v; _optScanWorkspace() end })
wldR:AddToggle("op_shad", { Text="No Shadows",    Default=false, Callback=function(v) OPT.no_shadows=v;   _optApplyShadows() end })
wldR:AddToggle("op_post", { Text="No PostFX",     Default=false, Callback=function(v) OPT.no_postfx=v;   _optScanLighting() end })
wldR:AddToggle("op_tex",  { Text="No Textures",   Default=false, Callback=function(v) OPT.no_textures=v; _optScanWorkspace() end })
wldR:AddToggle("op_atmo", { Text="No Atmosphere", Default=false, Callback=function(v) OPT.no_atmosphere=v; _optApplyAtmosphere() end })
wldR:AddToggle("op_lq",   { Text="Low Quality",   Default=false, Callback=function(v) OPT.low_quality=v;  _optApplyQuality() end })
wldR:AddButton("op_all",  { Text="Enable All Optimizations", Callback=function()
    OPT.no_particles=true; OPT.no_shadows=true; OPT.no_postfx=true
    OPT.no_textures=true; OPT.no_atmosphere=true; OPT.low_quality=true
    _optScanWorkspace(); _optScanLighting(); _optApplyShadows(); _optApplyAtmosphere(); _optApplyQuality()
    pcall(function() Toggles.op_part:SetValue(true) end)
    pcall(function() Toggles.op_shad:SetValue(true) end)
    pcall(function() Toggles.op_post:SetValue(true) end)
    pcall(function() Toggles.op_tex:SetValue(true) end)
    pcall(function() Toggles.op_atmo:SetValue(true) end)
    pcall(function() Toggles.op_lq:SetValue(true) end)
end })
wldR:AddToggle("op_fpsc", { Text="FPS Cap",    Default=false, Callback=function(v) OPT.fps_cap_en=v; _optApplyFpsCap() end })
wldR:AddSlider("op_fpsv", { Text="FPS Limit",  Min=10, Max=120, Default=60, Rounding=0, Callback=function(v) OPT.fps_cap=v; _optApplyFpsCap() end })


-- ── CROSSHAIR ──────────────────────────────────────────────
pcall(function()
    pcall(function()
        local cg = game:GetService("CoreGui")
        local existing = cg:FindFirstChild("RW_CrosshairOverlay")
        if existing then existing:Destroy() end
    end)

    local CH = {
        Enabled   = false,
        Color     = Color3.fromRGB(255, 255, 255),
        Size      = 8,
        Thickness = 2,
        Gap       = 4,
        Outline   = true,
        Dot       = false,
        DotSize   = 4,
        Spin      = false,
        SpinSpeed = 180,
        Watermark      = false,
        WatermarkColor = Color3.fromRGB(255, 255, 255),
        WatermarkRainbow = false,
        Rainbow   = false,
    }

    local chGUI = Instance.new("ScreenGui")
    chGUI.Name = "RW_CrosshairOverlay"
    chGUI.IgnoreGuiInset = true
    chGUI.ResetOnSpawn = false
    chGUI.DisplayOrder = 998
    pcall(function() chGUI.Parent = game:GetService("CoreGui") end)

    local chHolder = Instance.new("Frame")
    chHolder.Name = "Crosshair"
    chHolder.Size = UDim2.fromOffset(1, 1)
    chHolder.Position = UDim2.fromScale(0.5, 0.5)
    chHolder.AnchorPoint = Vector2.new(0.5, 0.5)
    chHolder.BackgroundTransparency = 1
    chHolder.Parent = chGUI

    local chArms = {}
    for _ = 1, 4 do
        local ol = Instance.new("Frame")
        ol.BackgroundColor3 = Color3.new(0, 0, 0)
        ol.BorderSizePixel = 0
        ol.Visible = false
        ol.ZIndex = 1
        ol.Parent = chHolder
        local fl = Instance.new("Frame")
        fl.BackgroundColor3 = CH.Color
        fl.BorderSizePixel = 0
        fl.Visible = false
        fl.ZIndex = 2
        fl.Parent = chHolder
        table.insert(chArms, { Outline = ol, Fill = fl })
    end

    local chDotOutline = Instance.new("Frame")
    chDotOutline.AnchorPoint = Vector2.new(0.5, 0.5)
    chDotOutline.BackgroundColor3 = Color3.new(0, 0, 0)
    chDotOutline.BorderSizePixel = 0
    chDotOutline.ZIndex = 3
    chDotOutline.Parent = chHolder

    local chDot = Instance.new("Frame")
    chDot.AnchorPoint = Vector2.new(0.5, 0.5)
    chDot.BackgroundColor3 = CH.Color
    chDot.BorderSizePixel = 0
    chDot.ZIndex = 4
    chDot.Parent = chHolder

    local chWatermark = Instance.new("TextLabel")
    chWatermark.Name = "ReaperwareWatermark"
    chWatermark.AnchorPoint = Vector2.new(0.5, 0)
    chWatermark.Size = UDim2.fromOffset(180, 20)
    chWatermark.BackgroundTransparency = 1
    chWatermark.Text = "reaperware"
    chWatermark.TextColor3 = Color3.fromRGB(255, 255, 255)
    chWatermark.TextSize = 12
    chWatermark.Font = Enum.Font.Code
    chWatermark.TextStrokeTransparency = 0.5
    chWatermark.TextStrokeColor3 = Color3.new(0, 0, 0)
    chWatermark.Visible = false
    chWatermark.ZIndex = 10
    chWatermark.Parent = chGUI

    local function chUpdateCrosshair()
        local col = CH.Rainbow and rbColor() or CH.Color
        local S = math.floor(CH.Size + 0.5)
        local T = math.floor(CH.Thickness + 0.5)
        local G = math.floor(CH.Gap + 0.5)
        local D = math.floor(CH.DotSize + 0.5)
        local HT = math.floor(T / 2)
        local positions = {
            { -HT, -(G + S), T, S },
            { -HT,  G,       T, S },
            { -(G + S), -HT, S, T },
            {  G,       -HT, S, T },
        }
        for i, data in ipairs(positions) do
            local X, Y, W, H = data[1], data[2], data[3], data[4]
            local arm = chArms[i]
            arm.Fill.Position = UDim2.fromOffset(X, Y)
            arm.Fill.Size = UDim2.fromOffset(W, H)
            arm.Fill.BackgroundColor3 = col
            arm.Fill.Visible = CH.Enabled
            arm.Outline.Position = UDim2.fromOffset(X - 1, Y - 1)
            arm.Outline.Size = UDim2.fromOffset(W + 2, H + 2)
            arm.Outline.Visible = CH.Enabled and CH.Outline
        end
        chDot.Size = UDim2.fromOffset(D, D)
        chDotOutline.Size = UDim2.fromOffset(D + 2, D + 2)
        chDot.BackgroundColor3 = col
        chDot.Visible = CH.Enabled and CH.Dot
        chDotOutline.Visible = CH.Enabled and CH.Dot and CH.Outline
        local cam = workspace.CurrentCamera
        if cam then
            local vp = cam.ViewportSize
            chWatermark.Position = UDim2.fromOffset(vp.X / 2, vp.Y / 2 + G + S + 5)
        end
        chWatermark.Visible = CH.Enabled and CH.Watermark
        if not CH.Rainbow then
            chWatermark.TextColor3 = CH.WatermarkColor
        end
    end

    chUpdateCrosshair()

    -- Rainbow + spin run every RenderStepped (same loop rhythm as rest of script)
    RunService.RenderStepped:Connect(function(dt)
        if CH.Enabled and CH.Spin then
            chHolder.Rotation = (chHolder.Rotation + CH.SpinSpeed * dt) % 360
        end
        if CH.Enabled and CH.Rainbow then
            local col = rbColor()  -- shared clock — stays in sync with gun/arm/esp
            for _, arm in ipairs(chArms) do
                arm.Fill.BackgroundColor3 = col
            end
            chDot.BackgroundColor3 = col
            if CH.Watermark then
                chWatermark.TextColor3 = col
            end
        end
    end)

    -- ── Crosshair Tab ──
    local chT = Window:AddTab("Crosshair", "target")
    local chMain       = chT:AddLeftGroupbox("Main")
    local chAppear     = chT:AddRightGroupbox("Appearance")
    local chAnim       = chT:AddLeftGroupbox("Animation")
    local chBranding   = chT:AddRightGroupbox("Branding")

    chMain:AddToggle("ch_enabled", {
        Text = "Enable Crosshair", Default = false,
        Callback = function(v) CH.Enabled = v; chUpdateCrosshair() end
    })
    chMain:AddSlider("ch_size", {
        Text = "Size", Default = 8, Min = 1, Max = 30, Rounding = 0,
        Callback = function(v) CH.Size = v; chUpdateCrosshair() end
    })
    chMain:AddSlider("ch_thick", {
        Text = "Thickness", Default = 2, Min = 1, Max = 10, Rounding = 0,
        Callback = function(v) CH.Thickness = v; chUpdateCrosshair() end
    })
    chMain:AddSlider("ch_gap", {
        Text = "Gap", Default = 4, Min = 0, Max = 25, Rounding = 0,
        Callback = function(v) CH.Gap = v; chUpdateCrosshair() end
    })

    local chColorToggle = chAppear:AddToggle("ch_color_toggle", {
        Text = "Crosshair Color", Default = true
    })
    chColorToggle:AddColorPicker("ch_color_picker", {
        Default = Color3.fromRGB(255, 255, 255),
        Title   = "Crosshair Color",
        Callback = function(v) CH.Color = v; chUpdateCrosshair() end
    })
    chAppear:AddToggle("ch_rainbow", {
        Text = "Rainbow Mode", Default = false,
        Callback = function(v) CH.Rainbow = v; chUpdateCrosshair() end
    })
    chAppear:AddToggle("ch_outline", {
        Text = "Outline", Default = true,
        Callback = function(v) CH.Outline = v; chUpdateCrosshair() end
    })
    chAppear:AddToggle("ch_dot", {
        Text = "Center Dot", Default = false,
        Callback = function(v) CH.Dot = v; chUpdateCrosshair() end
    })
    chAppear:AddSlider("ch_dotsize", {
        Text = "Dot Size", Default = 4, Min = 1, Max = 20, Rounding = 0,
        Callback = function(v) CH.DotSize = v; chUpdateCrosshair() end
    })

    chAnim:AddToggle("ch_spin", {
        Text = "Spin", Default = false,
        Callback = function(v) CH.Spin = v end
    })
    chAnim:AddSlider("ch_spinspeed", {
        Text = "Spin Speed", Default = 180, Min = 0, Max = 1080, Rounding = 0,
        Callback = function(v) CH.SpinSpeed = v end
    })

    chBranding:AddToggle("ch_watermark", {
        Text = "Watermark", Default = false,
        Callback = function(v) CH.Watermark = v; chUpdateCrosshair() end
    })
    local chWmColorToggle = chBranding:AddToggle("ch_wm_color_toggle", {
        Text = "Watermark Color", Default = true
    })
    chWmColorToggle:AddColorPicker("ch_wm_color_picker", {
        Default  = Color3.fromRGB(255, 255, 255),
        Title    = "Watermark Color",
        Callback = function(v) CH.WatermarkColor = v; chUpdateCrosshair() end
    })

    chAppear:AddButton({
        Text = "Reset",
        Func = function()
            CH.Enabled   = true
            CH.Size      = 8
            CH.Thickness = 2
            CH.Gap       = 4
            CH.Color     = Color3.fromRGB(255, 255, 255)
            CH.Outline   = true
            CH.Dot       = false
            CH.DotSize   = 4
            CH.Spin      = false
            CH.SpinSpeed = 180
            CH.Watermark         = false
            CH.WatermarkColor    = Color3.fromRGB(255, 255, 255)
            CH.WatermarkRainbow  = false
            CH.Rainbow           = false
            chHolder.Rotation = 0
            chUpdateCrosshair()
            pcall(function() Library:Notify("Crosshair reset!", 3) end)
        end
    })
end) -- end crosshair pcall

-- ── SETTINGS + SAVE CONFIG ─────────────────────────────────
-- ── SETTINGS TAB ──────────────────────────────────────────
local miscSettT = Window:AddTab("Settings", "settings")

local miscDiscR = miscSettT:AddGroupbox({
    Side     = "Right",
    Name     = "Discord",
    IconName = "message-circle",
})

local _discBtn
_discBtn = miscDiscR:AddButton({
    Text = "Copy Discord Link",
    Func = function()
        pcall(function() setclipboard("https://discord.gg/RweRfWkq28") end)
        pcall(function() _discBtn:SetText("Copied!") end)
        task.delay(1, function()
            pcall(function() _discBtn:SetText("Copy Discord Link") end)
        end)
    end,
})

if SaveManager then
    pcall(function() SaveManager:BuildConfigSection(miscSettT) end)
end

local miscSetL = miscSettT:AddGroupbox({
    Side     = "Left",
    Name     = "Menu",
    IconName = "wrench",
})

miscSetL:AddToggle("e_smartdist", { Text="Smart Distance", Default=false, Callback=function(v) E.smart_dist=v end })

if ThemeManager then
    pcall(function() ThemeManager:ApplyToGroupbox(miscSetL) end)
end

if InterfaceManager then
    pcall(function() InterfaceManager:BuildInterfaceSection(miscSetL) end)
end

pcall(function()
    miscSetL:AddToggle("KeybindMenuOpen", {
        Default = Library.KeybindFrame and Library.KeybindFrame.Visible or false,
        Text = "Open Keybind Menu",
        Callback = function(value)
            if Library.KeybindFrame then Library.KeybindFrame.Visible = value end
        end,
    })
end)
pcall(function()
    miscSetL:AddToggle("KeybindMenuVisibilityControl", {
        Default = false,
        Text = "Keybind Menu Visibility",
        Callback = function(value)
            if Library.KeybindMenu then Library.KeybindMenu:SetVisibilityControl(value) end
        end,
    })
end)
pcall(function()
    miscSetL:AddToggle("ShowCustomCursor", {
        Text = "Custom Cursor",
        Default = Library.ShowCustomCursor or false,
        Callback = function(value)
            Library.ShowCustomCursor = value
        end,
    })
end)
pcall(function()
    miscSetL:AddToggle("AlwaysOnTop", {
        Text = "Always On Top",
        Default = Window.AlwaysOnTop or false,
        Callback = function(value)
            Window:SetAlwaysOnTop(value)
        end,
    })
end)
pcall(function()
    miscSetL:AddDropdown("NotificationSide", {
        Values = { "Left", "Right" },
        Default = "Right",
        Text = "Notification Side",
        Callback = function(value)
            Library:SetNotifySide(value)
        end,
    })
end)
pcall(function()
    miscSetL:AddDropdown("DPIDropdown", {
        Values = { "50%", "75%", "100%", "125%", "150%", "175%", "200%" },
        Default = "100%",
        Text = "DPI Scale",
        Callback = function(value)
            value = value:gsub("%%", "")
            local dpi = tonumber(value)
            Library:SetDPIScale(dpi)
        end,
    })
end)
pcall(function()
    miscSetL:AddSlider("UICornerSlider", {
        Text = "Corner Radius",
        Default = Library.CornerRadius or 4,
        Min = 0,
        Max = 20,
        Rounding = 0,
        Callback = function(value)
            Window:SetCornerRadius(value)
        end,
    })
end)

miscSetL:AddDivider()
miscSetL:AddLabel("Menu bind")
    :AddKeyPicker("MenuKeybind", { Default = "RightShift", NoUI = true, Text = "Menu keybind" })

Library.ToggleKeybind = Library.Options.MenuKeybind

miscSetL:AddButton({
    Text = "Unload",
    Func = function()
        pcall(function() Library:Unload() end)
    end,
})


-- Library:Notify removed — crashes Delta mobile executor

-- ── UNIFIED RENDER LOOP ────────────────────────────────────
-- ── MASTER RENDER LOOP (single RenderStepped — all visuals) ─────
local _masterIdx  = 1   -- round-robin player index for ESP
local _masterTick = 0
local _masterFrame = 0

RunService.RenderStepped:Connect(function(dt)
    _masterFrame = _masterFrame + 1

    local now = tick()

    -- ── SMART DISTANCE ───────────────────────────────────────────
    if E.smart_dist and _masterFrame % 30 == 0 then
        pcall(function()
            local myRoot = getRoot()
            if not myRoot then return end
            local farthest = 0
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= lp then
                    local char = p.Character
                    local root = char and char:FindFirstChild("HumanoidRootPart")
                    if root then
                        local d = (root.Position - myRoot.Position).Magnitude
                        if d > farthest then farthest = d end
                    end
                end
            end
            if farthest > 0 then
                local smart = math.max(0, farthest - 50)
                A.aim_dist      = smart
                A.killall_dist  = smart
                A.gk_max_dist   = smart
                A.killtgt_dist  = smart
                V.esp_max_dist  = smart
                pcall(function() Library.Options.aim_dist:SetValue(math.floor(smart)) end)
                pcall(function() Library.Options.aim_kadist:SetValue(math.floor(smart)) end)
                pcall(function() Library.Options.aim_gkmdist:SetValue(math.floor(smart)) end)
                pcall(function() Library.Options.aim_ktdist:SetValue(math.floor(smart)) end)
                pcall(function() Library.Options.v_max_dist:SetValue(math.floor(smart)) end)
            end
        end)
    end

    -- ── AIMBOT ───────────────────────────────────────────────────
    if A.on then
        pcall(function()
            local t = nil
            -- sticky aim: stay on last target while they're alive
            if A.sticky and A._stickyTarget then
                local char = A._stickyTarget
                local hum = char and char:FindFirstChildOfClass("Humanoid")
                if hum and hum.Health > 0 then
                    local limb = getLimb(char)
                    if limb and (not A.vis or isVisible(limb)) then
                        t = limb
                    else
                        A._stickyTarget = nil
                        A._stickyPlayer = nil
                    end
                else
                    A._stickyTarget = nil
                    A._stickyPlayer = nil
                end
            end
            if not t then
                local newTarget = getTarget()
                if newTarget then
                    -- store character for sticky
                    local char = newTarget:FindFirstAncestorOfClass("Model")
                    A._stickyTarget = char
                    t = newTarget
                end
            end
            if not t then return end
            -- wall check
            if A.vis and not isVisible(t) then return end
            local vp = camera.ViewportSize
            local sp, onS = camera:WorldToViewportPoint(t.Position)
            if not onS then return end
            local offX = sp.X - vp.X * 0.5
            local offY = sp.Y - vp.Y * 0.5
            -- alpha: instant snap or speed-based
            local alpha
            if A.aim_snap then
                alpha = 1
            else
                -- speed slider drives lerp; smooth slider is legacy fallback
                local spd = A.aim_speed or 15
                alpha = math.clamp(spd * dt, 0, 1)
                -- also respect old smooth slider if it was set above 1
                if A.smooth > 1 then
                    alpha = math.min(alpha, math.clamp(1/A.smooth, 0.05, 1))
                end
            end
            if A.aim_method == "Mouse" then
                local mx = offX * alpha
                local my = offY * alpha
                -- sub-pixel snap
                if math.abs(mx) < 1 and math.abs(offX) > 0.5 then mx = offX > 0 and 1 or -1 end
                if math.abs(my) < 1 and math.abs(offY) > 0.5 then my = offY > 0 and 1 or -1 end
                mousemoverel(mx, my)
            else
                -- Camera method
                local goal = CFrame.new(camera.CFrame.Position, t.Position)
                camera.CFrame = camera.CFrame:Lerp(goal, alpha)
            end
        end)
    else
        A._stickyTarget = nil
        A._stickyPlayer = nil
    end

    -- rainbow hue updated unconditionally so deco circle works without main circle
    _fovRbHue = rbHue()

    -- ── FOV CIRCLE (Animated Elisium-style) ──────────────────────
    pcall(function()
        if not A.fov_circle then fovFrame.Visible=false; return end
        local vp=camera.ViewportSize
        local center=Vector2.new(vp.X/2, vp.Y/2)
        local targetPos=center
        -- follow target?
        if A.fov_follow_target then
            local t=getTarget()
            if t then
                local sp,onsc=camera:WorldToViewportPoint(t.Position)
                if onsc then targetPos=Vector2.new(sp.X,sp.Y) end
            end
        end
        if A.fov_follow_gun then
            do
                local muzzleWorld = getMuzzlePos()
                local sp, onsc = camera:WorldToViewportPoint(muzzleWorld)
                if onsc then targetPos = Vector2.new(sp.X, sp.Y) end
            end
        end
        -- lerp position and radius
        local lerpT=math.min(dt*8, 1)
        _fovCurPos=_fovCurPos:Lerp(targetPos, lerpT)
        _fovCurRadius=_fovCurRadius+(A.fov-_fovCurRadius)*lerpT
        _fovRotation=(_fovRotation+A.fov_rot_speed*dt)%360
        local r=_fovCurRadius
        fovFrame.Size=UDim2.fromOffset(r*2, r*2)
        fovFrame.Position=UDim2.fromOffset(_fovCurPos.X-r, _fovCurPos.Y-r)
        fovFrame.Rotation=_fovRotation
        -- fill
        if A.fov_fill then
            fovFrame.BackgroundTransparency=A.fov_fill_alpha
            if A.fov_rainbow then
                -- Rainbow fill: solid moving color (single hue cycling)
                local rbCol = Color3.fromHSV(_fovRbHue, 1, 1)
                fovFrame.BackgroundColor3 = rbCol
                -- Disable gradient so it's truly solid rainbow color
                fovFillGrad.Enabled = false
            else
                fovFrame.BackgroundColor3=A.fov_fill_col
                fovFillGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,A.fov_fill_col),ColorSequenceKeypoint.new(1,A.fov_fill_col2)})
                fovFillGrad.Rotation=_fovRotation; fovFillGrad.Enabled=true
            end
        else
            fovFrame.BackgroundTransparency=1; fovFillGrad.Enabled=false
        end
        -- stroke/outline
        if A.fov_rainbow then
            -- Rainbow outline: solid cycling color (same hue as fill, no gradient)
            local rbOutlineCol = Color3.fromHSV(_fovRbHue, 1, 1)
            fovStroke.Color = rbOutlineCol
            fovStroke.Transparency = A.fov_outline_alpha
            fovStroke.Thickness = A.fov_thickness
            fovStrokeGrad.Enabled = false  -- disable gradient, keep it solid
        else
            fovStroke.Color=A.fov_col; fovStroke.Transparency=A.fov_outline_alpha; fovStroke.Thickness=A.fov_thickness
            fovStrokeGrad.Enabled=true
            fovStrokeGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,A.fov_col),ColorSequenceKeypoint.new(1,A.fov_col2 or A.fov_col)})
            fovStrokeGrad.Rotation=_fovRotation
        end
        fovFrame.Visible=true
    end)

    -- ── DECORATIVE FOV CIRCLE (cosmetic only, always at screen center) ──
    pcall(function()
        if not A.fov_circle_deco then fovDecFrame.Visible=false; return end
        local vp=camera.ViewportSize
        local center=Vector2.new(vp.X/2, vp.Y/2)
        local decTarget=center
        -- follow gun on decorative (uses shared getMuzzlePos)
        if A.fov_follow_gun then
            local muzzleWorld = getMuzzlePos()
            local sp,onsc = camera:WorldToViewportPoint(muzzleWorld)
            if onsc then decTarget=Vector2.new(sp.X,sp.Y) end
        end
        -- follow target on decorative
        if A.fov_follow_target then
            local t=getTarget()
            if t then
                local sp,onsc=camera:WorldToViewportPoint(t.Position)
                if onsc then decTarget=Vector2.new(sp.X,sp.Y) end
            end
        end
        local lerpT=math.min(dt*8, 1)
        _fovDecCurPos=_fovDecCurPos:Lerp(decTarget, lerpT)
        _fovDecCurRadius=_fovDecCurRadius+(A.fov-_fovDecCurRadius)*lerpT
        _fovDecRotation=(_fovDecRotation+A.fov_rot_speed*dt)%360
        local r=_fovDecCurRadius
        fovDecFrame.Size=UDim2.fromOffset(r*2, r*2)
        fovDecFrame.Position=UDim2.fromOffset(_fovDecCurPos.X-r, _fovDecCurPos.Y-r)
        fovDecFrame.Rotation=_fovDecRotation
        -- fill
        if A.fov_fill then
            fovDecFrame.BackgroundTransparency=A.fov_fill_alpha
            if A.fov_rainbow then
                local rbCol=Color3.fromHSV(_fovRbHue,1,1)
                fovDecFrame.BackgroundColor3=rbCol
                fovDecFillGrad.Enabled=false
            else
                fovDecFrame.BackgroundColor3=A.fov_fill_col
                fovDecFillGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,A.fov_fill_col),ColorSequenceKeypoint.new(1,A.fov_fill_col2)})
                fovDecFillGrad.Rotation=_fovDecRotation; fovDecFillGrad.Enabled=true
            end
        else
            fovDecFrame.BackgroundTransparency=1; fovDecFillGrad.Enabled=false
        end
        -- stroke
        if A.fov_rainbow then
            local rbOutlineCol=Color3.fromHSV(_fovRbHue,1,1)
            fovDecStroke.Color=rbOutlineCol
            fovDecStroke.Transparency=A.fov_outline_alpha
            fovDecStroke.Thickness=A.fov_thickness
            fovDecStrokeGrad.Enabled=false
        else
            fovDecStroke.Color=A.fov_col; fovDecStroke.Transparency=A.fov_outline_alpha; fovDecStroke.Thickness=A.fov_thickness
            fovDecStrokeGrad.Enabled=true
            fovDecStrokeGrad.Color=ColorSequence.new({ColorSequenceKeypoint.new(0,A.fov_col),ColorSequenceKeypoint.new(1,A.fov_col2 or A.fov_col)})
            fovDecStrokeGrad.Rotation=_fovDecRotation
        end
        fovDecFrame.Visible=true
    end)

    -- fly runs on its own Heartbeat connection (enableFly)


    -- ── Rainbow hue tick (shared clock) ──────────────────────────
    _rbHue = rbHue()

    -- ── Rainbow Gun ───────────────────────────────────────────────
    if E.rbow_wave then
        local arms = getArms()
        if arms then
            local spread  = E.rbow_wave_spread or 0.125
            local speed   = E.rbow_speed or 0.0001
            local newMat  = MAT_MAP[E.gun_mat] or Enum.Material.SmoothPlastic
            local matChanged = (newMat ~= _rbGunMat) or (arms ~= _rbGunArms)
            if matChanged then
                _rbGunMat  = newMat
                _rbGunArms = arms
            end
            local glow = E.rbow_gun_glow or 0
            -- manage a PointLight on the Arms model for glow effect
            local pl = arms:FindFirstChildOfClass("PointLight")
            if glow > 0 then
                if not pl then pl = Instance.new("PointLight"); pl.Name = "_RW_GunGlow"; pl.Parent = arms end
                pl.Brightness = glow
                pl.Range      = 16
                pl.Color      = Color3.fromHSV(_rbGunHue % 1, 1, 1)
            elseif pl and pl.Name == "_RW_GunGlow" then
                pl:Destroy()
            end
            local idx = 0
            for _, v in pairs(arms:GetDescendants()) do
                if v.ClassName == "MeshPart" and v.Name ~= 'Right Arm' and v.Name ~= 'Left Arm' then
                    if matChanged then v.Material = newMat end
                    v.Color   = Color3.fromHSV(zigzag(_rbGunHue + idx * spread), 1, 1)
                    _rbGunHue = _rbGunHue + speed
                    idx       = idx + 1
                end
            end
        end
    end

    -- ── Gun Static Skin ───────────────────────────────────────────
    if E.gun_skin and not E.rbow_wave then
        local arms = getArms()
        if arms then
            local col = E.gun_col or Color3.fromRGB(255,0,0)
            local mat = MAT_MAP[E.gun_mat] or Enum.Material.SmoothPlastic
            for _, v in pairs(arms:GetDescendants()) do
                if v:IsA("MeshPart") and v.Name ~= 'Right Arm' and v.Name ~= 'Left Arm' then
                    pcall(function()
                        v.Color    = col
                        v.Material = mat
                    end)
                end
            end
        end
    end

    -- ── Rainbow Arm (runs in master loop so dt is real and Arms ref stays fresh) ──
    if E.rbow_arm then
        local arms = getArms()
        if arms then
            local mat    = ARM_MAT_MAP[E.arm_mat] or Enum.Material[E.arm_mat] or Enum.Material.Plastic
            local rbcol  = Color3.fromHSV(_rbArmHue % 1, 1, 1)
            local armGlow = E.rbow_arm_glow or 0
            for _, O in pairs(arms:GetDescendants()) do
                if O.Name == 'Right Arm' or O.Name == 'Left Arm' then
                    if O:IsA("BasePart") then
                        O.Material = mat
                        O.Color    = rbcol
                        -- per-arm PointLight for glow
                        local pl = O:FindFirstChildOfClass("PointLight")
                        if armGlow > 0 then
                            if not pl then pl = Instance.new("PointLight"); pl.Name = "_RW_ArmGlow"; pl.Parent = O end
                            pl.Brightness = armGlow
                            pl.Range      = 12
                            pl.Color      = rbcol
                        elseif pl and pl.Name == "_RW_ArmGlow" then
                            pl:Destroy()
                        end
                    end
                elseif O:IsA("SpecialMesh") then
                    local p = O.Parent
                    if p and (p.Name == 'Right Arm' or p.Name == 'Left Arm') then
                        O.TextureId   = 'rbxassetid://0'
                        O.VertexColor = Vector3.new(rbcol.R, rbcol.G, rbcol.B)
                    end
                elseif O.Name == 'L' or O.Name == 'R' then
                    O:Destroy()
                end
            end
            _rbArmHue = (_rbArmHue + (E.rbow_arm_speed or 0.0001) * 200 * dt) % 1
        end
    end

    -- ── Arm Static Skin (runs in master loop so Arms ref stays fresh) ──
    if E.arm_skin and not E.rbow_arm then
        local arms = getArms()
        if arms then
            local col = E.arm_col or Color3.fromRGB(255,255,255)
            local mat = ARM_MAT_MAP[E.arm_mat] or Enum.Material[E.arm_mat] or Enum.Material.Plastic
            for _, O in pairs(arms:GetDescendants()) do
                if O.Name == 'Right Arm' or O.Name == 'Left Arm' then
                    if O:IsA("BasePart") then
                        O.Material = mat
                        O.Color    = col
                    end
                elseif O:IsA("SpecialMesh") then
                    local p = O.Parent
                    if p and (p.Name == 'Right Arm' or p.Name == 'Left Arm') then
                        O.TextureId   = 'rbxassetid://0'
                        O.VertexColor = Vector3.new(col.R, col.G, col.B)
                    end
                elseif O.Name == 'L' or O.Name == 'R' then
                    O:Destroy()
                end
            end
        end
    end


    -- shiftlock: rotate HRP to face camera direction (works in both 1st and 3rd person)
    if E.shiftlock then
        pcall(function()
            lp.CameraMode = Enum.CameraMode.Classic
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            local root = getRoot()
            if root then
                local camCF = camera.CFrame
                root.CFrame = CFrame.new(root.Position, Vector3.new(
                    camCF.LookVector.X + root.Position.X,
                    root.Position.Y,
                    camCF.LookVector.Z + root.Position.Z
                ))
            end
            -- if NOT in 3rd person, enforce small zoom + LTM=0 so body is visible
            if not E.thirdperson then
                lp.CameraMinZoomDistance = 5
                lp.CameraMaxZoomDistance = 5
                local char = lp.Character
                if char then
                    for _, p in ipairs(char:GetDescendants()) do
                        if p:IsA("BasePart") then
                            p.LocalTransparencyModifier = 0
                        end
                    end
                end
            end
        end)
    end

    -- 3rd person: enforce zoom + CameraMode every RenderStepped (fires LAST, after Arsenal's Heartbeat)
    -- Moehack method: CameraMode.Classic + locked zoom distance + mouse locked to center
    if E.thirdperson then
        pcall(function()
            local dist = E.thirdperson_dist or 0
            -- force-set every frame — no equality check — so Arsenal can never win
            lp.CameraMinZoomDistance = dist
            lp.CameraMaxZoomDistance = dist
            -- Classic = 3rd person orbit camera
            lp.CameraMode = Enum.CameraMode.Classic
            -- lock mouse to center so camera rotates properly (moehack method)
            UserInputService.MouseBehavior = Enum.MouseBehavior.LockCenter
            -- disable occlusion so walls don't clip the camera zoom
            if lp.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.Disabled then
                lp.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.Disabled
            end
        end)
    else
        pcall(function()
            if lp.DevCameraOcclusionMode ~= Enum.DevCameraOcclusionMode.ZoomTowardObject then
                lp.DevCameraOcclusionMode = Enum.DevCameraOcclusionMode.ZoomTowardObject
            end
        end)
    end

end)

-- ── GAME LOGIC LOOP (Heartbeat — no rendering here) ──────────────
RunService.Heartbeat:Connect(function(dt)
    if kaCD>0 then kaCD=kaCD-dt end


    -- kill all (teleport to nearest enemy)
    local ok,e=pcall(function()
        if not getgenv().RW_AutoFarm then return end
        local myChar=lp.Character; local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local closestPlayer,closestDist=nil,math.huge
        for _,p in ipairs(Players:GetPlayers()) do
            if p==lp then continue end
            if A.killall_team and isSameTeam(p) then continue end
            local c=p.Character; local hum=c and c:FindFirstChildOfClass("Humanoid")
            local root=c and c:FindFirstChild("HumanoidRootPart")
            if not root or not hum or hum.Health<=0 then continue end
            local dist=(myRoot.Position-root.Position).Magnitude
            if dist>(A.killall_dist or 500) then continue end
            if dist<closestDist then closestDist=dist; closestPlayer=p end
        end
        if closestPlayer then
            local ec=closestPlayer.Character
            local eRoot=ec and ec:FindFirstChild("HumanoidRootPart")
            local eHead=getLimb(ec)
            if eRoot and eHead then
                local targetPos=eRoot.Position-eRoot.CFrame.LookVector*2+Vector3.new(0,2,0)
                pcall(function() myRoot.CFrame=CFrame.new(targetPos) end)
                pcall(function() camera.CFrame=CFrame.new(camera.CFrame.Position,eHead.Position) end)
            end
        end
    end)
    if not ok then RWerr("killall",e) end

    -- kill target (own target dropdown, team check, max distance — same teleport logic as kill all)
    local ok3,e3=pcall(function()
        if not getgenv().RW_KillTarget then return end
        if not _ktTarget or _ktTarget == "(no players)" then return end
        local myChar=lp.Character; local myRoot=myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then return end
        local target=Players:FindFirstChild(_ktTarget)
        if not target or target==lp then return end
        if A.killtgt_team and isSameTeam(target) then return end
        local ec=target.Character
        local hum=ec and ec:FindFirstChildOfClass("Humanoid")
        local eRoot=ec and ec:FindFirstChild("HumanoidRootPart")
        local eHead=getLimb(ec)
        if not eRoot or not hum or hum.Health<=0 then return end
        local dist=(myRoot.Position-eRoot.Position).Magnitude
        if dist>(A.killtgt_dist or 500) then return end
        local targetPos=eRoot.Position-eRoot.CFrame.LookVector*2+Vector3.new(0,2,0)
        pcall(function() myRoot.CFrame=CFrame.new(targetPos) end)
        pcall(function() camera.CFrame=CFrame.new(camera.CFrame.Position,eHead.Position) end)
    end)
    if not ok3 then RWerr("killtarget",e3) end


end)

-- ── GOLDEN KNIFE HACK ─────────────────────────────────────────
-- Locks onto the closest enemy, sits right behind their back (same height,
-- facing them) and keeps your camera on their target limb. Moves to the
-- next closest enemy once they die.
A.goldknife = false
A.gk_dist   = 2.5
local _gkTarget = nil
local function _gkHolding()
    local held = false
    pcall(function()
        local nr = lp:FindFirstChild("NRPBS")
        local et = nr and nr:FindFirstChild("EquippedTool")
        if et and et.Value == "Golden Knife" then held = true end
    end)
    if not held then
        local c = lp.Character
        if c and c:FindFirstChild("Golden Knife") then held = true end
    end
    return held
end
local function _gkValid(p)
    if not p or not p.Parent then return false end
    if A.killall_team and isSameTeam(p) then return false end
    local c = p.Character
    local h = c and c:FindFirstChildOfClass("Humanoid")
    local r = c and c:FindFirstChild("HumanoidRootPart")
    return h ~= nil and r ~= nil and h.Health > 0
end
local function _gkPick()
    local myRoot = getRoot(); if not myRoot then return nil end
    local best, bestD = nil, math.huge
    local maxD = A.gk_max_dist or 500
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= lp and _gkValid(p) then
            local d = (p.Character.HumanoidRootPart.Position - myRoot.Position).Magnitude
            if d <= maxD and d < bestD then bestD = d; best = p end
        end
    end
    return best
end
-- teleport behind (Heartbeat, after physics)
RunService.Heartbeat:Connect(function()
    if not A.goldknife or not _gkHolding() then _gkTarget = nil; return end
    pcall(function()
        local myRoot = getRoot(); if not myRoot then return end
        if not _gkValid(_gkTarget) then _gkTarget = _gkPick() end
        if not _gkTarget then return end
        local eRoot = _gkTarget.Character.HumanoidRootPart
        local behind = eRoot.Position - eRoot.CFrame.LookVector * (A.gk_dist or 2.5)
        myRoot.CFrame = CFrame.lookAt(behind, Vector3.new(eRoot.Position.X, behind.Y, eRoot.Position.Z))
        myRoot.AssemblyLinearVelocity = Vector3.zero
    end)
end)
-- aim at their target limb (RenderStepped so the camera write sticks)
RunService.RenderStepped:Connect(function()
    if not A.goldknife or not _gkTarget then return end
    pcall(function()
        local limb = getLimb(_gkTarget.Character); if not limb then return end
        camera.CFrame = CFrame.lookAt(camera.CFrame.Position, limb.Position)
    end)
end)

local _steppedFrame = 0
RunService.Stepped:Connect(function(_, dt)
    _steppedFrame = _steppedFrame + 1

    pcall(function()
        local char=lp.Character; if not char then return end

        if not E.thirdperson then
            pcall(function()
                if lp:GetAttribute("rw_thirdy") then
                    lp:SetAttribute("rw_thirdy", nil)
                    lp.CameraMode = Enum.CameraMode.LockFirstPerson
                    lp.CameraMinZoomDistance = 8
                    lp.CameraMaxZoomDistance = 8
                end
            end)
        else
            pcall(function() lp:SetAttribute("rw_thirdy", true) end)
        end
    end)
    local ok,e=pcall(function()
        if E.speed then
            local h=getHum()
            if h and h.WalkSpeed ~= E.speed_val then
                h.WalkSpeed=E.speed_val
            end
        end
        -- Jump values maintained by attachJumpLock() signal connections, not polled here
        if E.spin then
            local r = getRoot()
            if r then
                spinAngle = (spinAngle + E.spin_spd * dt * 60) % 360
                r.CFrame = CFrame.new(r.Position) * CFrame.Angles(0, math.rad(spinAngle), 0)
            end
        end
        if E.hitbox and _steppedFrame % 10 == 0 then
            local sz = E.hitbox_sz or 5
            for _,p in ipairs(Players:GetPlayers()) do
                if p==lp then continue end
                local c=p.Character; if not c then continue end
                -- Arsenal's real hitscan target is HeadHB
                local hb = c:FindFirstChild("HeadHB")
                if hb and hb:IsA("BasePart") then
                    hb.Size = Vector3.new(sz, sz, sz)
                    hb.CanCollide = false
                end
                -- Also expand HumanoidRootPart as fallback
                local r = c:FindFirstChild("HumanoidRootPart")
                if r and r:IsA("BasePart") then
                    r.Size = Vector3.new(sz, sz, sz)
                    r.CanCollide = false
                end

                -- Hitbox visualizer: SelectionBox on HeadHB (or HumanoidRootPart fallback)
                if E.hitbox_vis then
                    local visPart = hb or r
                    if visPart then
                        local sb = visPart:FindFirstChild("_RW_HBVis")
                        if not sb then
                            pcall(function()
                                sb = Instance.new("SelectionBox")
                                sb.Name = "_RW_HBVis"
                                sb.LineThickness = 0.05
                                sb.SurfaceTransparency = 0.7
                                sb.Adornee = visPart
                                sb.Parent = visPart
                            end)
                        end
                        -- update color each frame (rainbow or static red)
                        if sb then
                            pcall(function()
                                local hbCol = E.hitbox_rainbow
                                    and rbColor()
                                    or Color3.fromRGB(255, 0, 0)
                                sb.Color3 = hbCol
                                sb.SurfaceColor3 = hbCol
                            end)
                        end
                    end
                end
            end
        elseif E.hitbox_vis then
            -- hitbox expander off but visualizer on — still show boxes at natural size
            for _,p in ipairs(Players:GetPlayers()) do
                if p==lp then continue end
                local c=p.Character; if not c then continue end
                local visPart = c:FindFirstChild("HeadHB") or c:FindFirstChild("HumanoidRootPart")
                if visPart then
                    local sb = visPart:FindFirstChild("_RW_HBVis")
                    if not sb then
                        pcall(function()
                            sb = Instance.new("SelectionBox")
                            sb.Name = "_RW_HBVis"
                            sb.LineThickness = 0.05
                            sb.SurfaceTransparency = 0.7
                            sb.Adornee = visPart
                            sb.Parent = visPart
                        end)
                    end
                    if sb then
                        pcall(function()
                            local hbCol = E.hitbox_rainbow
                                and rbColor()
                                or Color3.fromRGB(255, 0, 0)
                            sb.Color3 = hbCol
                            sb.SurfaceColor3 = hbCol
                        end)
                    end
                end
            end
        end
    end)
    if not ok then RWerr("exp",e) end
end)


-- ── LOADED NOTIFICATION ───────────────────────────────────────
task.defer(function()
    local ok = pcall(function() Library:Notify({ Title = "REAPERWARE", Description = "Loaded. v.86", Time = 5 }) end)
    if not ok then pcall(function() Library:Notify("Loaded. v.86", 5) end) end
end)
