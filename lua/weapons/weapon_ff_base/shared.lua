local Lerp = Lerp
local IsValid = IsValid
local LocalPlayer = LocalPlayer
local util = util
local net = net
local hook = hook
local sound = sound
local math = math
local cv_debugHitgroup = CreateConVar( "sv_ff_debug_hitgroup", 0, FCVAR_REPLICATED + FCVAR_NOTIFY, "", 0, 1 )
local cv_defaultDamageForce = CreateConVar( "sv_ff_default_damage_force", 0, FCVAR_REPLICATED + FCVAR_NOTIFY, "", 0, 1 )
local cv_clientSideHitreg = CreateConVar( "sv_ff_clientside_hitreg", 0, FCVAR_REPLICATED + FCVAR_NOTIFY, "", 0, 1 )

if SERVER then
    cvars.AddChangeCallback( "sv_ff_default_damage_force", function( cvName, value_old, value_new )
        local n = tobool( tonumber( value_new ) or 0 )

        if n then
            for _, v in player.Iterator( ) do
                v:RemoveEFlags( EFL_NO_DAMAGE_FORCES )
            end
        else
            for _, v in player.Iterator( ) do
                v:AddEFlags( EFL_NO_DAMAGE_FORCES )
            end
        end
    end )
end

local game_AddAmmoType = game.AddAmmoType
local lang_Add
if CLIENT then
    lang_Add = language.Add
end

AddCSLuaFile( )
include( "ammo.lua" )
if CLIENT then
    include( "bloodimpacts/cl_init.lua" )
    include( "scope.lua" )
else
    AddCSLuaFile( "bloodimpacts/cl_init.lua" )
    AddCSLuaFile( "scope.lua" )
    AddCSLuaFile( "ammo.lua" )
    include( 'bloodimpacts/sv_init.lua' )
end

--[[-------------------------------------------------------------------------
shell sound
---------------------------------------------------------------------------]]
sound.Add({
    name = "newshell.pistol",
    channel = CHAN_ITEM,
    volume = 0.5,
    level = 75,
    sound = {
        "weapons/shell/pistol01.wav",
        "weapons/shell/pistol01.wav",
        "weapons/shell/pistol03.wav",
    }
})
sound.Add({
    name = "newshell.rifle",
    channel = CHAN_ITEM,
    volume = 0.5,
    level = 75,
    sound = {
        "weapons/shell/rifle01.wav",
        "weapons/shell/rifle02.wav",
        "weapons/shell/rifle03.wav",
    }
})

sound.Add({
    name = "newshell.shotgun",
    channel = CHAN_ITEM,
    volume = 0.5,
    level = 100,
    sound = {
        "weapons/shell/shotgun01.wav",
        "weapons/shell/shotgun02.wav",
        "weapons/shell/shotgun03.wav",
    }
})

local cv_flipviewmodel
if CLIENT then
    cv_flipviewmodel = CreateClientConVar( "cl_ff_flip", 0, true, false, "Flip viewmodel", 0, 1 )

    cvars.AddChangeCallback( "cl_ff_flip", function( convar_name, value_old, value_new )
        local list = ents.GetAll( )

        for i = 1, #list do
            local v = list[ i ]

            if IsValid( v ) and v:IsWeapon( ) and v.IsFrontfireWep then
                local bFlip = false

                if v.ViewModelStandartFlip then
                    bFlip = not cv_flipviewmodel:GetBool( )
                else
                    bFlip = cv_flipviewmodel:GetBool( )
                end

                if ( bFlip ) ~= v.ViewModelFlip then
                    v.ViewModelFlip = bFlip
                end
            end
        end
    end )

end

SWEP.Base = "weapon_base"
SWEP.IsFrontfireWep = true

SWEP.PrintName = "Frontfire base"
SWEP.Author = "denomito"
SWEP.Slot = 1
SWEP.SlotPos = 0
SWEP.ViewModelFOV = 65
SWEP.ViewModelFlip = false
SWEP.ViewModelStandartFlip = false
SWEP.DrawAmmo = true
SWEP.DrawCrosshair = true
SWEP.CSMuzzleFlashes = true
SWEP.CSMuzzleX = true
SWEP.AutoSwitchTo = false
SWEP.AutoSwitchFrom = false
SWEP.ArmorScale = 0.75
SWEP.MoveSpeedMult = 1
SWEP.DamageForceApply = true
SWEP.DamageForce = 65

SWEP.Weight = -1
SWEP.ResetFireShotsTime = 0.03
SWEP.ViewPunchAnglesScale = 3

SWEP.HoldType = "shotgun"

SWEP.Category = "Frontfire"
SWEP.UseHands = true
SWEP.Spawnable = false

SWEP.MoveAddSpreadAir = 0.04
SWEP.MoveAddSpreadCrouch = 0
SWEP.MoveAddSpreadSlowWalk = 0
SWEP.MoveAddSpreadWalk = 0.043
SWEP.MoveAddSpreadSprinting = 0.06

SWEP.DeployShotDelay = -1

SWEP.DelayShellDrop = 0

SWEP.Primary.Sound = nil
SWEP.Primary.Damage = 1
SWEP.Primary.NumShots = 1
SWEP.Primary.ClipSize = -1
SWEP.Primary.DefaultClip = -1
SWEP.Primary.Ammo = "none"
SWEP.Primary.Automatic = false
SWEP.Primary.TakeAmmo = 1
SWEP.Primary.AnimAttack = ACT_VM_PRIMARYATTACK
SWEP.Primary.AnimAttackSilenced = ACT_VM_PRIMARYATTACK_SILENCED
SWEP.Primary.RPM = 600
SWEP.Primary.Delay = .1
SWEP.Primary.ChanceChangeSide = 45
SWEP.Primary.Pitch = -.5
SWEP.Primary.Yaw = .3
SWEP.Primary.MultSpreadPerShot = 1.1
SWEP.Primary.DistanceMax = 600
SWEP.Primary.DistanceMin = 200
SWEP.Primary.PunchScale = 0.022
SWEP.Primary.ScaleShotgunPatternX = 1
SWEP.Primary.ScaleShotgunPatternY = 1
SWEP.Primary.AddSpeadPerShot = 0.01
SWEP.Primary.MaxSpread = 0.045
SWEP.Primary.ResetShotsScale = 1.8
SWEP.Primary.ResetShotsScaleBurst = 1.3
SWEP.PenetrationMax = 2
SWEP.PenetrationPower = 64
SWEP.PenetrationDamageScale = 1

SWEP.Secondary.ClipSize = -1
SWEP.Secondary.DefaultClip = -1
SWEP.Secondary.Ammo = "none"
SWEP.Secondary.Automatic = false
SWEP.Secondary.TakeAmmo = 1
SWEP.Secondary.AnimAttack = ACT_VM_SECONDARYATTACK
SWEP.Secondary.Zoom = {
    0.25,
    0.1
}
SWEP.Secondary.ScopeWScale = 0.9
SWEP.Secondary.ScopeHScale = 0.9
SWEP.Secondary.ScopeColor = color_white
SWEP.Secondary.ZoomTime = 0.2
SWEP.Secondary.ZoomRPMScale = 1
SWEP.Secondary.ZoomMaxState = 1
SWEP.Secondary.ZoomUnZoomOnAttack = false
SWEP.Secondary.SpeadNoZoom = 0
SWEP.Secondary.IsSilent = false

SWEP.ShellModel = 1
SWEP.ShellAttachment = "2"
SWEP.IconScaleW = 0.8
SWEP.IconScaleH = 0.8

SWEP.PercentForAddSpread = 0.25

local BaseClass = baseclass.Get( "weapon_base" )
if CLIENT then
    local reg = debug.getregistry( )
    local GetVelocity = reg.Entity.GetVelocity
    local Length = reg.Vector.Length
    local Right = reg.Angle.Right
    local Up = reg.Angle.Up
    local Forward = reg.Angle.Forward
    local RotateAroundAxis = reg.Angle.RotateAroundAxis

    function SWEP:DrawWorldModel( )
        local owner = self:GetOwner( )
        local wm = self.WMEnt
        if not ( self.WMPos and self.WMAng ) then
            self:DrawModel( )
        elseif IsValid( wm ) and not ( LocalPlayer( ):GetObserverMode( ) == OBS_MODE_IN_EYE and LocalPlayer( ):GetObserverTarget( ) == owner ) then
            if IsValid( owner ) then
                local bone = self:GetOwner( ):LookupBone( "ValveBiped.Bip01_R_Hand" )
                if bone then
                    local pos, ang = self:GetOwner( ):GetBonePosition( bone )

                    if pos and ang then
                        RotateAroundAxis( ang, Right( ang ), self.WMAng[ 1 ])
                        RotateAroundAxis( ang, Up( ang ), self.WMAng[ 2 ])
                        RotateAroundAxis( ang, Forward( ang ), self.WMAng[ 3 ])

                        pos = pos + self.WMPos[ 1 ] * Right( ang )
                        pos = pos + self.WMPos[ 2 ] * Forward( ang )
                        pos = pos + self.WMPos[ 3 ] * Up( ang )

                        wm:SetRenderOrigin( pos )
                        wm:SetRenderAngles( ang )
                        wm:DrawModel( )
                    end
                end
            else
                wm:SetRenderOrigin( self:GetPos( ))
                wm:SetRenderAngles( self:GetAngles( ))
                wm:DrawModel( )
                wm:DrawShadow( )
            end
        else
            self:DrawModel( )
        end
    end

    --[[-------------------------------------------------------------------------
    да я спиздил код у этого чела https://steamcommunity.com/id/schwarzkruppzo
    ---------------------------------------------------------------------------]]
    local classic_bob = CreateClientConVar( "cl_ff_classicviewbob", 1, true, false, "", 0, 1 )

    local CL_BOBCYCLE = 0.8
    local CL_BOBUP = 0.5
    local CL_BOB = 0.01

    local bob, bobcycle = 0, 0

    function SWEP:CalcBob( )
        local ply = self:GetOwner( )
        local bobtime = CurTime( )

        if not ( IsValid( ply ) and ply.GetVelocity ) then
            return
        end

        bobcycle = bobtime - math.ceil(( bobtime / CL_BOBCYCLE )) * CL_BOBCYCLE
        bobcycle = bobcycle / CL_BOBCYCLE

        if bobcycle < CL_BOBUP then
            bobcycle = math.pi * bobcycle / CL_BOBUP
        else
            bobcycle = math.pi + math.pi * ( bobcycle - CL_BOBUP ) / ( 1.0 - CL_BOBUP )
        end

        local bobvel = ply:GetVelocity( )
        bobvel[ 3 ] = 0

        bob = math.sqrt( bobvel[ 1 ] * bobvel[ 1 ] + bobvel[ 2 ] * bobvel[ 2 ]) * CL_BOB
        bob = bob * 0.3 + bob * 0.7 * math.sin( bobcycle )
        bob = math.Clamp( bob, -7, 4 )

        return bob or 0
    end

    SWEP.ViewModelOffsetPos = Vector( 1.5, 3.6, 0 )
    SWEP.ViewModelOffsetAng = Angle( 0, 0, 0 )
    function SWEP:CalcViewModelView( vm, oldPos, oldAng, pos, ang )
        local ply = self:GetOwner( )

        if not IsValid( ply ) then
            return
        end

        local offsetPos = self.ViewModelOffsetPos
        local offsetAng = self.ViewModelOffsetAng

        local angPuch = ply.GetViewPunchAngles and ply:GetViewPunchAngles( )

        if not angPuch then
            return
        end

        local nPos, nAng = oldPos, oldAng

        if classic_bob:GetBool( ) then
            local bob_int = self:CalcBob( ) or 0

            if not ( oldPos and oldAng and bob_int ) then
                return
            end

            nPos = nPos + (( nAng:Forward( ) - nAng:Right( ) * 0.05 + nAng:Up( ) * 0.25 ) * bob_int * 0.4 ) - Vector( 0, 0, 1 - bob_int )
        else
            nPos, nAng = pos, ang

        end

        local newPos = nPos

        local add = ang:Right( )
        add:Mul( offsetPos.x )
        local up = ang:Up( )
        up:Mul( offsetPos.z )
        add:Sub( up )
        local forward = ang:Forward( )
        forward:Mul( offsetPos.y )
        add:Sub( forward )

        newPos:Add( add )
        nAng:Add( offsetAng )

        return nPos, nAng
    end

    local cv_fov = GetConVar( "fov_desired" )
    -- local cv_viewmodel_fov_scale = CreateClientConVar("cl_ff_viemodel_fov_scale", 1, true, false, "Weapons viewmodel fov scale", 0.8, 1.2)
    function SWEP:CalcView( ply, pos, ang, fov )
        local ply = self:GetOwner( )
        local lply = LocalPlayer( )

        local curFov = cv_fov:GetInt( )
        local defFov = cv_fov:GetDefault( )
        defFov = tonumber( defFov ) or 75
        -- print(curFov, defFov, fov)
        if not lply:Alive( ) and lply:GetObserverTarget( ) == ply then
            if fov >= defFov then
                fov = fov + ( curFov - fov )
            end
        end

        fov = fov * self:GetFOVScale( )

        if classic_bob:GetBool( ) then
            local bob_int = self:CalcBob( ) or 0

            pos[ 3 ] = pos[ 3 ] + bob_int
        end

        return pos, ang, fov
    end

    surface.CreateFont( "CSSelectIcons", { font = "csd", weight = "500", size = ScreenScale( 60 ), antialiasing = true, additive = true })
    surface.CreateFont( "CSKillIcons", { font = "csd", weight = "500", size = ScreenScale( 30 ), antialiasing = true, additive = true })

    SWEP.IconScaleW = 1
    SWEP.IconScaleH = 0.5
    function SWEP:DrawWeaponSelection( x, y, wide, tall, alpha )
        if self.Icon then
            local icon_size_h = tall * self.IconScaleH

            surface.SetDrawColor( 255, 255, 255, 255 )
            surface.SetTexture( self.Icon )
            surface.DrawTexturedRect( x + ( wide * 0.2 ), y + ( icon_size_h * 0.5 ), tall * self.IconScaleW, icon_size_h )
            return
        end

        if self.IconLetter then
            draw.SimpleText( self.IconLetter, "CSSelectIcons", x + ( wide * 0.5 ), y + ( tall * 0.2 ), color_white, TEXT_ALIGN_CENTER )
        else

            BaseClass.DrawWeaponSelection( self, x, y, wide, tall, alpha )
        end
    end

    function SWEP:PreDrawViewModel( vm, wep, ply )
        -- if not cv_default_viewmodel:GetBool() then
        --  -- vm:SetNoDraw(true)
        --  -- if wep.SkinModelView and wep.SkinModelView ~= vm:GetModel() then

        --  --  -- vm:SetModel()
        --  --  vm:SetWeaponModel(wep.SkinModelView, wep)
        --  --  -- vm:SetModel(wep.SkinModelView)

        --  --  -- print("Set model", wep.SkinModelView)
        --  -- end

        --  -- print(vm, vm:GetModel(), wep, ply)
        -- end
    end

    -- function SWEP:PreDrawViewModel(vm, ply, weapon)
    --  vm:SetSubMaterial()
    --  if self.ViewModelCustomMaterial then
    --      vm:SetSubMaterial(1, self.ViewModelCustomMaterial)

    --      -- print("set mat", 1, self.ViewModelCustomMaterial, vm, weapon)
    --  end
    -- end
else

    FFForcePVSWeapons = FFForcePVSWeapons or { }
    FFForcePVSWeaponsCount = FFForcePVSWeaponsCount or 0

    function SWEP:AddForcePVS( )
        if IsValid( self ) then
            self.FFForcePVS = true

            table.insert( FFForcePVSWeapons, self )

            FFForcePVSWeaponsCount = #FFForcePVSWeapons
        end
    end

    hook.Add( "EntityRemoved", "FFRemoveEnt", function( ent )
        if ent.FFForcePVS then
            table.RemoveByValue( FFForcePVSWeapons, ent )

            FFForcePVSWeaponsCount = #FFForcePVSWeapons
        end
    end )

    --лееее брат зачем ругаешься

    local AddOriginToPVS = AddOriginToPVS
    hook.Add( "SetupPlayerVisibility", "FFForcePVSWeapons", function( ply )
        for i = 1, FFForcePVSWeaponsCount do
            local v = FFForcePVSWeapons[ i ]

            if IsValid( v ) and not v:TestPVS( ply ) then
                AddOriginToPVS( v:GetPos( ))
            end
        end
    end )
end

function SWEP:ShouldDrawViewModel( )
    if self:GetInZoom( ) and self.Secondary.ZoomNoDrawViewModel then
        return false
    else
        return true
    end
end

function FFGenerageRandomShotgunPattern( basenumber, count, min, max )
    local t = { }

    for i = 1, SWEP.Primary.NumShots do
        local seed = basenumber + i

        math.randomseed( seed )

        table.insert( t, Angle( math.Rand( min, max ), math.Rand( min, max ), math.Rand( min, max )))
    end
    math.randomseed( os.time( ))
    return t
end

-- function SWEP:TranslateFOV(fov)
--  self.smooth_fov = self.smooth_fov or 0

--  if self:GetSmoothFovStart() > -1 then
--      self.smooth_fov = Lerp((CurTime() - self:GetStartZoomTime()) / self.Secondary.ZoomTime, self:GetSmoothFovStart(), self:GetSmoothFovEnd())
--  end

--  return fov + -(self.smooth_fov or 0)
-- end

function SWEP:Initialize2( )

end

function SWEP:Initialize( )
    self:SetHoldType( self.HoldType )

    if CLIENT then
        if self.WMPos and self.WMAng then
            self.WMEnt = ClientsideModel( self.WorldModel, RENDERGROUP_BOTH )
            self.WMEnt:SetNoDraw( true )
        end

        local bFlip = false

        if self.ViewModelStandartFlip then
            bFlip = not cv_flipviewmodel:GetBool( )
        else
            bFlip = cv_flipviewmodel:GetBool( )
        end

        if ( bFlip ) ~= self.ViewModelFlip then
            self.ViewModelFlip = bFlip
        end
    end

    -- PrintTable(self:GetMaterials())

    -- timer.Simple(0, function()
    --  if IsValid(self) then
    local auto_sound_table = self.SoundTableAuto
    if auto_sound_table then
        for i = 1, #auto_sound_table do
            local v = auto_sound_table[ i ]

            local snds = { }
            for i2 = 1, #v.song do
                local snd = v.song[ i2 ]

                self.MuteSounds = self.MuteSounds or { }
                self.MuteSounds[ snd ] = true

                snds[ i2 ] = "FF"..snd

                FFCopySound( snd )
            end

            self.SoundTable = self.SoundTable or { }
            table.insert( self.SoundTable, {
                time = v.time,
                song = snds
            })

        end
    end
    --  end
    -- end)

    self:Initialize2( )
end

function SWEP:Resets( )
    self.ShotgunReloadStart = nil
    self:SetSilentTime( -1 )
    self:SetFireModeDelay( -1 )

    if self.LockFireReset then
        self.LockFire = nil
        self.LockFireTimer = nil
    end
end

function SWEP:NextPrimaryFire( delay )
    local curtime = CurTime( )
    local curatt = self:GetNextPrimaryFire( )
    local diff = curtime - curatt

    if diff > engine.TickInterval( ) or diff < 0 then
        curatt = curtime
    end

    self:SetNextPrimaryFire( curatt + delay )
end

function SWEP:NextSecondaryFire( delay )
    local curtime = CurTime( )
    local curatt = self:GetNextSecondaryFire( )
    local diff = curtime - curatt

    if diff > engine.TickInterval( ) or diff < 0 then
        curatt = curtime
    end

    self:SetNextSecondaryFire( curatt + delay )
end

function SWEP:Deploy( )
    local ply = self:GetOwner( )
    local anim = self:GetSilenced( ) and ACT_VM_DRAW_SILENCED or ACT_VM_DRAW
    local len = self:SequenceDuration( seq )

    self:SendWeaponAnim( anim )

    self:SetNextIdle( CurTime( ) + len )

    self:Resets( )

    local seq = self:SelectWeightedSequence( anim )

    self.NextCheckReload = CurTime( ) + ( len * 1.1 )

    self.BurstFire = nil

    if self.DeployShotDelay >= 0 then
        len = self.DeployShotDelay
    end

    self:SetShotsFired( 0 )

    self:SetFireLockTime( len, true )
    self:SetInZoom( false )
    self:SetZoomState( 0 )
    self:SetShotsFiredTime( -1 )
    self:SetRecoverZoomState( 0 )
    self:SetRecoverZoom( -1 )
    self:SetFOVScale( 1 )
    self:SetInReload( false )
    self:SetReloadEnd( 0 )
    self.SoundTablePlay = nil
    self:SetFireModeDelay( -1 )
    self:SetShotgunReloadNext( -1 )
    self:SetShotgunReloadFinish( -1 )
    self:NextPrimaryFire( len )
    self:NextSecondaryFire( len )

    if self.DelayShell then
        self.DelayShellTime = CurTime( ) + self.DelayShellDrop
    end

    self.FixRapidFirePrimary = false

    if CLIENT then
        local bFlip = false

        if self.ViewModelStandartFlip then
            bFlip = not cv_flipviewmodel:GetBool( )
        else
            bFlip = cv_flipviewmodel:GetBool( )
        end

        if ( bFlip ) ~= self.ViewModelFlip then
            self.ViewModelFlip = bFlip
        end
    end

    self.TimeDeploySound = nil
    if self.DeploySound and IsFirstTimePredicted( ) then
        if ( self.DeploySoundTime or 0 ) <= 0 then
            if CurTime( ) >= ( self.NextDeploySound or 0 ) then
                if self.DeploySoundOnlyClient then
                    if CLIENT then
                        ply:EmitSound( self.DeploySound )
                    end
                else
                    ply:EmitSound( self.DeploySound )
                end

                self.NextDeploySound = CurTime( ) + 0.1
            end
        else
            self.TimeDeploySound = CurTime( ) + ( self.DeploySoundTime or 0 )
        end
    end

    -- if self.SkinModelView then
    --  -- local vm0 = self:GetOwner():GetViewModel(0)
    --  -- if IsValid(vm0) then
    --  --  vm0:SetWeaponModel(self.SkinModelView, self)
    --  -- end
    -- end

    return true
end

function SWEP:Holster( )
    local ply = self:GetOwner( )
    self:Resets( )

    self:SetInZoom( false )
    self:SetZoomState( 0 )
    self:SetRecoverZoomState( 0 )
    self:SetRecoverZoom( -1 )
    self:SetFOVScale( 1 )

    return true
end

function SWEP:GetViewPunch2( )
    local x, y, z = 0, 0, 0

    if self.viewpunch then
        local max = self:GetViewPunchMax( )

        x = self.viewpunch.x or 0
        y = self.viewpunch.y or 0

        local max_x, max_y, max_z = math.abs( max.x ), math.abs( max.y ), math.abs( max.z )

        x = math.Clamp( x, -max_x, max_x )
        y = math.Clamp( y, -max_y, max_y )
        z = math.Clamp( z, -max_z, max_z )
    end

    return Angle( x, y, z )
end

function SWEP:ViewPunch2( ang, max, nosend, omitsend )
    local cur_ang = self:GetViewPunch2( )
    cur_ang = Vector( cur_ang.x, cur_ang.y, cur_ang.z )

    ang = Vector( ang.x, ang.y, ang.z )
    max = Vector( max.x, max.y, max.z )

    self.viewpunch = self.viewpunch or { }

    self:SetViewPunchStart( CurTime( ))
    self:SetViewPunchFrom( cur_ang )
    self:SetViewPunchTimeBack( CurTime( ) + 0.1 )
    self:SetViewPunchTo( ang )
    self:SetViewPunchLerp( 0.01 )
    self:SetViewPunchMax( max or nil )

    local ang_from = self:GetViewPunchFrom( )
    local ang_to = self:GetViewPunchTo( )

    self.viewpunch.x = Lerp(( CurTime( ) - self:GetViewPunchLerp( )) / self:GetViewPunchLerp( ), ang_from.x, ang_to.x )
    self.viewpunch.y = Lerp(( CurTime( ) - self:GetViewPunchLerp( )) / self:GetViewPunchLerp( ), ang_from.y, ang_to.y )
    self.viewpunch.z = Lerp(( CurTime( ) - self:GetViewPunchLerp( )) / self:GetViewPunchLerp( ), ang_from.z, ang_to.z )
end

function SWEP:ThinkViewPunch( )
    if self.viewpunch then
        local ang_from = self:GetViewPunchFrom( )
        local ang_to = self:GetViewPunchTo( )

        self.viewpunch.x = Lerp(( CurTime( ) - self:GetViewPunchStart( )) / self:GetViewPunchLerp( ), ang_from.x, ang_to.x )
        self.viewpunch.y = Lerp(( CurTime( ) - self:GetViewPunchStart( )) / self:GetViewPunchLerp( ), ang_from.y, ang_to.y )
        self.viewpunch.z = Lerp(( CurTime( ) - self:GetViewPunchStart( )) / self:GetViewPunchLerp( ), ang_from.z, ang_to.z )
    end
end

function SWEP:SetupDataTables( )
    self:NetworkVar( "Int", 0, "ShotsFired" )
    self:NetworkVar( "Int", 1, "ShotsFiredOld" )
    self:NetworkVar( "Int", 2, "FireMode" )
    self:NetworkVar( "Int", 3, "ZoomState" )
    self:NetworkVar( "Int", 4, "FireModeBulletShoted" )

    self.NetworkVarIntCount = 4

    self:NetworkVar( "Float", 0, "ResetFireShots" )
    self:NetworkVar( "Float", 1, "RecoverZoom" )
    self:NetworkVar( "Float", 2, "RecoverZoomState" )
    self:NetworkVar( "Float", 3, "ReloadEnd" )
    self:NetworkVar( "Float", 4, "ViewPunchStart" )
    self:NetworkVar( "Float", 5, "ViewPunchTimeBack" )
    self:NetworkVar( "Float", 6, "ViewPunchLerp" )

    self:NetworkVar( "Float", 7, "FOVScale" )
    self:NetworkVar( "Float", 8, "FOVScaleStart" )
    self:NetworkVar( "Float", 9, "FOVScaleTime" )
    self:NetworkVar( "Float", 10, "FOVScaleTo" )
    self:NetworkVar( "Float", 11, "FOVScaleFrom" )

    self:NetworkVar( "Float", 12, "ShotsFiredTime" )
    self:NetworkVar( "Float", 13, "SilentTime" )
    self:NetworkVar( "Float", 14, "FireModeDelay" )
    self:NetworkVar( "Float", 15, "ShotgunReloadFinish" )
    self:NetworkVar( "Float", 16, "ShotgunReloadNext" )
    self:NetworkVar( "Float", 17, "NextIdle" )

    self.NetworkVarIntFloat = 17

    self:NetworkVar( "Bool", 0, "Silenced" )
    self:NetworkVar( "Bool", 1, "Automatic" )
    self:NetworkVar( "Bool", 2, "InZoom" )
    self:NetworkVar( "Bool", 3, "IsLeftBarrel" )
    self:NetworkVar( "Bool", 4, "InReload" )

    self.NetworkVarIntBool = 4

    self:NetworkVar( "Vector", 1, "ViewPunchFrom" )
    self:NetworkVar( "Vector", 2, "ViewPunchTo" )
    self:NetworkVar( "Vector", 3, "ViewPunchMax" )
    self.NetworkVarIntVector = 3

    self:SetSilentTime( -1 )
    self:SetShotsFired( 0 )
    self:SetShotsFiredTime( -1 )
    self:SetZoomState( 0 )
    self:SetInZoom( false )
    self:SetFireMode( 1 )
    self:SetAutomatic( self.Primary.Automatic )
    self:SetResetFireShots( -1 )
    self:SetRecoverZoomState( 0 )
    self:SetRecoverZoom( -1 )
    self:SetFOVScaleStart( -1 )
    self:SetFOVScaleTo( -1 )
    self:SetFOVScale( 1 )
    self:SetFOVScaleTime( -1 )
    self:SetNextIdle( 0 )

    if self.OnSetupDataTables then
        self:OnSetupDataTables( )
    end

    self:SetFOVScaleStart( -1 )
end

local default_hitgroup = { }
function SWEP:GetScaleHitGroup( hitgroup, dmginfo, target, tr )
    local callback = hook.Run( "FFHitGroupScale", self, hitgroup, dmginfo, target, tr )

    if callback then
        return callback[ hitgroup ] or 1
    end

    if self.HitGroupScale then
        return self.HitGroupScale[ hitgroup ] or 1
    else
        return default_hitgroup[ hitgroup ] or 1
    end
end

function SWEP:CalculateDamageDistance( currentDistance, endDamageDistance, startDamageDistance, baseDamage, minDamage )
    if currentDistance < startDamageDistance then
        return baseDamage
    end

    if currentDistance >= startDamageDistance and currentDistance <= endDamageDistance then
        local damageRange = endDamageDistance - startDamageDistance
        local distanceFromStart = currentDistance - startDamageDistance
        local damageFactor = distanceFromStart / damageRange
        local calculatedDamage = baseDamage - ( baseDamage - minDamage ) * damageFactor
        return calculatedDamage
    end

    if currentDistance > endDamageDistance then
        return minDamage
    end
end

function SWEP:OnPrimaryAttack( ) end

function SWEP:GetPrimaryAttackAnim( )
    local anim = self.Primary.AnimAttack
    if isstring( self.Primary.AnimAttack ) then
        anim = self:LookupSequence( self.Primary.AnimAttack )
    end

    if self:GetSilenced( ) then
        anim = self.Primary.AnimAttackSilenced

        if isstring( self.Primary.AnimAttackSilenced ) then
            anim = self:LookupSequence( self.Primary.AnimAttackSilenced )
        end
    end

    return anim
end

function SWEP:GetAkimboAttackAnim( )
    return not self:GetIsLeftBarrel( ) and ACT_VM_PRIMARYATTACK or ACT_VM_SECONDARYATTACK
end

function SWEP:GetWorldModelEnt( )
    if CLIENT then
        if IsValid( self.WMEnt ) then
            return self.WMEnt
        end
    end

    return self
end

local default_rate = {

}
function SWEP:GetAnimRate( anim )
    if self.AnimRate[ anim ] then
        return self.AnimRate[ anim ]
    end

    return default_rate or 1
end

function SWEP:GetRPM( )
    local num = 60 / self.Primary.RPM

    if self:GetInZoom( ) then
        num = num * self.Secondary.ZoomRPMScale

        if self.Secondary.ZoomRPM then
            num = 60 / self.Secondary.ZoomRPM
        end
    end

    return num
end

--[[-------------------------------------------------------------------------
Get punch
---------------------------------------------------------------------------]]

function SWEP:GetPunch( )
    local ply = self:GetOwner( )
    local punch
    if self.Primary.UsePatternPunch then
        punch = self.Primary.PatternPunch[ math.min( self:GetShotsFired( ), #self.Primary.PatternPunch ) or 1 ] or self.Primary.PatternPunch[ 1 ] or Angle( )
    else
        punch = self.RandomPatternPunch[ math.min( self:GetShotsFired( ), # self.RandomPatternPunch ) or 1 ] or self.RandomPatternPunch[ 1 ] or Angle( )
    end

    punch = hook.Run( "FFWeaponGetPunchPattern", self, punch ) or punch

    return punch
end

--[[-------------------------------------------------------------------------
Spread
---------------------------------------------------------------------------]]

function SWEP:GetSpread( )
    local shoot_number = self:GetShotsFired( ) - 1
    local spread = shoot_number * self.Primary.AddSpeadPerShot
    spread = math.min( spread, self.Primary.MaxSpread )

    return spread
end

function SWEP:SetFireLockTime( time, resetondeploy )
    -- self.LockFire = true
    -- self.LockFireTimer = CurTime() + time
    -- self.LockFireReset = resetondeploy

    self:NextPrimaryFire( time )
    self:NextSecondaryFire( time )
end

--[[-------------------------------------------------------------------------
Max ammo
---------------------------------------------------------------------------]]

function SWEP:GetMaxAmmoPrimary( ply )
    local ammo = self.Primary.DefaultClip - self:GetMaxClip1( )

    if self.Primary.MaxAmmo then
        ammo = self.Primary.MaxAmmo
    end

    if ply:GetNW2Bool( "PouchesExtend", false ) then
        ammo = self.Primary.DefaultClip2 or ( self.Primary.DefaultClip * 2 )

        ammo = ammo - self:GetMaxClip1( )
    end

    if self.Primary.MaxAmmoExt and ply:GetNW2Bool( "PouchesExtend", false ) then
        ammo = self.Primary.MaxAmmoExt
    end

    local callback = hook.Run( "FFMaxPrimaryAmmo", self, ply, ammo )

    if callback then
        return callback
    end

    return ammo
end

function SWEP:GetMaxAmmoSecondary( ply )
    local ammo = self.Secondary.DefaultClip - self:GetMaxClip1( )

    if self.Secondary.MaxAmmo then
        ammo = self.Primary.MaxAmmo
    end

    if ply:GetNW2Bool( "PouchesExtend", false ) then
        ammo = self.Secondary.DefaultClip2 or ( self.Secondary.DefaultClip * 2 )

        ammo = ammo - self:GetMaxClip1( )
    end

    if self.Secondary.MaxAmmoExt and ply:GetNW2Bool( "PouchesExtend", false ) then
        ammo = self.Secondary.MaxAmmoExt
    end

    local callback = hook.Run( "FFMaxPrimaryAmmo", self, ply, ammo )

    if callback then
        return callback
    end

    return ammo
end

--[[-------------------------------------------------------------------------
Think
---------------------------------------------------------------------------]]
function SWEP:Think2( ) end

function SWEP:Think( )
    local ply = self:GetOwner( )

    if CLIENT and not self.Primary.Automatic then
        if self:CanPrimaryAttack( true ) and LocalPlayer( ):KeyPressed( IN_ATTACK ) then
            if not self.FixRapidFirePrimary and CurTime( ) < self:GetNextPrimaryFire( ) then
                self.FixRapidFirePrimary = true
            elseif self.FixRapidFirePrimary and CurTime( ) > self:GetNextPrimaryFire( ) then
                RunConsoleCommand( "+attack" )
                RunConsoleCommand( "-attack" )
                self.FixRapidFirePrimary = nil
            end
        end
    end

    if self.TimeDeploySound and IsFirstTimePredicted( ) then
        if CurTime( ) >= self.TimeDeploySound then
            if self.DeploySoundOnlyClient and CLIENT then
                ply:EmitSound( self.DeploySound )
            else
                ply:EmitSound( self.DeploySound )
            end

            self.TimeDeploySound = nil
        end
    end

    self:ThinkViewPunch( )
    if self:GetResetFireShots( ) ~= -1 and CurTime( ) > self:GetResetFireShots( ) then
        self:SetShotsFiredTime( CurTime( ))

        self:SetResetFireShots( -1 )
        self:SetShotsFiredOld( self:GetShotsFired( ))
    end

    if self:GetShotsFiredTime( ) ~= -1 then
        local time_lerp = self:GetShotsFiredOld( ) / 200
        time_lerp = math.Clamp( time_lerp, 0.01, 0.05 )

        local lerp = Lerp(( CurTime( ) - self:GetShotsFiredTime( )) / time_lerp, self:GetShotsFiredOld( ), 0 )
        self:SetShotsFired( math.ceil( lerp ))

        self:SetViewPunchTimeBack( -1 )

        local cur_ang = self:GetViewPunch2( )
        cur_ang = Vector( cur_ang.x, cur_ang.y, cur_ang.z )

        self:SetViewPunchStart( CurTime( ))
        self:SetViewPunchFrom( cur_ang )
        self:SetViewPunchTo( Vector( 0, 0, 0 ))
        self:SetViewPunchLerp( time_lerp )

        if self:GetShotsFired( ) <= 0 then
            self:SetShotsFiredTime( -1 )

            self:SetResetFireShots( -1 )
        end
    end

    if self.LockFireTimer and CurTime( ) >= self.LockFireTimer then
        self.LockFire = false
        self.LockFireTimer = nil
    end

    if IsFirstTimePredicted( ) then
        if SERVER and self:GetMaxClip1( ) > 0 and self:Clip1( ) <= 0 and CurTime( ) > ( self.NextCheckReload or 0 ) then
            self:Reload( )
        end
    end

    if SERVER then
        self:ShotgunReload( )
    end

    if self:GetSilentTime( ) ~= -1 and CurTime( ) >= self:GetSilentTime( ) then
        self:SetSilenced( not self:GetSilenced( ))

        self:SetSilentTime( -1 )
    end

    local BMode = self.BurstFire

    if BMode and self:GetFireModeDelay( ) ~= -1 and CurTime( ) >= self:GetFireModeDelay( ) then
        if self:Clip1( ) <= 0 then
            self:SetFireModeDelay( -1 )
            return
        end

        self:ShootEffects2( )
        ply:LagCompensation( true )

        -- if IsFirstTimePredicted() then
        local punch = self:GetViewPunch2( )

        self:SetShotsFired( self:GetShotsFired( ) + 1 )
        self:FireBullets2( self:GetDir( BMode.XScale or 1, BMode.YScale or 1 ), self.Primary.NumShots, self:CalcSpread( BMode.SpreadScale or 1 ))

        self:SetFireModeBulletShoted( self:GetFireModeBulletShoted( ) - 1 )

        BMode.CurDelay = CurTime( ) + BMode.Delay

        local ang = self:GetPunch( )
        ang = Angle( ang.x * ( BMode.XScale or 1 ), ang.y * ( BMode.YScale or 1 ), 0 )

        self:ViewPunch2( punch + ang, self.Primary.MaxViewPunch, false, true )
        local viewang = ply:GetViewPunchAngles( ) + ( ang * self.ViewPunchAnglesScale )
        ply:SetViewPunchAngles( viewang )

        for _, v in ipairs( ply:GetPlayerSpectatorsInEyes( )) do
            v:SetViewPunchAngles( viewang )
        end

        ply:LagCompensation( false )

        self:EmitSound( self:GetPrimarySound( ))
        self:TakePrimaryAmmo( 1 )

        self:SetResetFireShots( CurTime( ) + ( self:GetRPM( ) * self.Primary.ResetShotsScaleBurst ))
        self:SetShotsFiredTime( -1 )

        self:SetFireModeDelay( CurTime( ) + BMode.Delay )

        if self:GetFireModeBulletShoted( ) <= 0 then
            self:SetFireModeDelay( -1 )
        end
    end

    if self:GetAutomatic( ) ~= self.Primary.Automatic then
        self.Primary.Automatic = self:GetAutomatic( )
    end

    if self:GetRecoverZoom( ) > -1 and CurTime( ) >= self:GetRecoverZoom( ) then
        self:Zoom( true, self:GetRecoverZoomState( ))
        self:SetRecoverZoom( -1 )
    end

    if self.DelayShell and self.DelayShellTime and CurTime( ) >= self.DelayShellTime and self:GetShotgunReloadNext( ) == -1 and self:GetShotgunReloadFinish( ) == -1 and CLIENT then
        local t = self.DelayShellInfo

        self:CreateShell( t[ 1 ], t[ 2 ], t[ 3 ], t[ 4 ])

        self.DelayShellTime = nil
        self.DelayShell = nil
        self.DelayShellInfo = nil

        if SERVER then
            net.Start( "ff_weapon.shell" )
            net.WriteEntity( self )
            net.WriteTable({ t[ 1 ], t[ 2 ], t[ 3 ], t[ 4 ]})
            net.SendOmit( ply )
        end
    end

    if self:GetInReload( ) and self:GetReloadEnd( ) ~= -1 and CurTime( ) >= self:GetReloadEnd( ) then
        local ammo = self:GetPrimaryAmmoType( )
        local amount = ply:GetAmmoCount( ammo )
        local clipAdd = self:GetMaxClip1( ) - self:Clip1( )
        clipAdd = math.min( clipAdd, amount )

        self:SetClip1( self:Clip1( ) + clipAdd, ammo )
        ply:SetAmmo( amount - clipAdd, ammo )

        self:SetInReload( false )
        self:SetReloadEnd( -1 )
    end

    if self:GetFOVScaleStart( ) ~= -1 then
        local lerp = Lerp(( CurTime( ) - self:GetFOVScaleStart( )) / self:GetFOVScaleTime( ), self:GetFOVScaleFrom( ), self:GetFOVScaleTo( ))

        self:SetFOVScale( lerp )

        if self:GetFOVScaleTo( ) >= self:GetFOVScale( ) then
            self:SetFOVScaleStart( -1 )
        end
    end

    local nextIdle = self:GetNextIdle( )

    if nextIdle > 0 and CurTime( ) >= nextIdle then
        self:SetNextIdle( 0 )
        self:SendWeaponAnim( self:GetSilenced( ) and ACT_VM_IDLE_SILENCED or ACT_VM_IDLE )
    end

    self:Think2( )
    if SERVER then
        if self.SoundTablePlay and #self.SoundTablePlay > 0 and SERVER then
            for k, v in ipairs( self.SoundTablePlay or { }) do
                if CurTime( ) >= v.time then
                    local song = table.Random( v.song )
                    ply:EmitSound( song )

                    table.remove( self.SoundTablePlay, k )
                end
            end
        end
    else
        local bFlip = false

        if self.ViewModelStandartFlip then
            bFlip = not cv_flipviewmodel:GetBool( )
        else
            bFlip = cv_flipviewmodel:GetBool( )
        end

        if ( bFlip ) ~= self.ViewModelFlip then
            self.ViewModelFlip = bFlip
        end
    end
end

function SWEP:AdjustMouseSensitivity( )
    local ply = self:GetOwner( )

    if IsValid( ply ) and ply.GetFOV then
        local fov = ply:GetFOV( ) * self:GetFOVScale( )
        local max_fov = math.Clamp( GetConVar( "fov_desired" ):GetInt( ), 75, GetConVar( "fov_desired" ):GetMax( ) or 100 )

        if self:GetInZoom( ) and fov < max_fov then
            local diff = max_fov - fov

            local percent = ( diff / max_fov ) * 100
            percent = percent / 100
            percent = 1 - percent

            return percent
        end
    end

    return 1
end
--[[-------------------------------------------------------------------------
shell
---------------------------------------------------------------------------]]
function SWEP:CreateShell( shell, attachment, shelltype, delay )
    if delay == 0 or not delay then
        local vm = self.Owner.GetViewModel and self.Owner:GetViewModel( )

        if IsValid( vm ) then
            local fx = EffectData( )
            local attach = vm:GetAttachment( attachment )

            if attach then
                fx:SetEntity( self )
                fx:SetSurfaceProp( tonumber( shell ) or 0 )
                fx:SetAttachment( attachment )
                fx:SetMagnitude( 1 )
                fx:SetScale( 1 )
                fx:SetOrigin( attach.Pos )
                fx:SetNormal( attach.Ang:Forward( ))
                fx:SetAngles( vm:GetAngles( ))
                util.Effect( "cs16_shell", fx )
            end
        end
    else
        self.DelayShell = true
        self.DelayShellTime = CurTime( ) + delay
        self.DelayShellInfo = { shell, attachment, shelltype, 0 }
    end
end

function SWEP:GetShellDir( attach )
    local ShellVelocity, ShellOrigin = Vector( ), Vector( )
    local velocity = self.Owner:GetVelocity( )
    local punchangle = self:GetViewPunch2( )
    local angles = self.Owner:EyeAngles( )
    angles.x = punchangle.x + angles.x
    angles.y = punchangle.y + angles.y

    ShellVelocity, ShellOrigin = GetDefaultShellInfo( self.Owner, attach, velocity, ShellVelocity, ShellOrigin, angles, 20, -8, not self.ViewModelFlip and 10 or - 10, false )

    return ShellOrigin, ShellVelocity, angles.y
end

function SWEP:GetPercentForAddSpread( )
    return self.PercentForAddSpread
end

function SWEP:GetAddSpread( )
    local ply = self:GetOwner( )

    if not IsValid( ply ) then
        return
    end

    if not ply:OnGround( ) then
        return self.MoveAddSpreadAir or 0.1
    end

    if ply:Crouching( ) then
        return self.MoveAddSpreadCrouch or 0.1
    end

    if ply:IsWalking( ) then
        if ply:GetVelocity( ):Length( ) >= ply:GetMaxSpeed( ) * self:GetPercentForAddSpread( ) then
            return self.MoveAddSpreadSlowWalk or 0.1
        end
    end

    if ply:IsSprinting( ) then
        if ply:GetVelocity( ):Length( ) >= ply:GetMaxSpeed( ) * self:GetPercentForAddSpread( ) then
            return self.MoveAddSpreadSprinting or 0.1
        end
    end

    if ply:GetVelocity( ):Length2D( ) >= ply:GetMaxSpeed( ) * self:GetPercentForAddSpread( ) then
        return self.MoveAddSpreadWalk or 0.1
    end

    return 0
end

function SWEP:GetShellModel( )
    return self.ShellModel
end

function SWEP:GetShellAttachment( )
    return self.ShellAttachment
end

function SWEP:ShootEffects2( anim )
    local ply = self:GetOwner( )

    anim = anim or self:GetPrimaryAttackAnim( )

    local seq = self:SelectWeightedSequence( anim )
    local len = self:SequenceDuration( seq )

    self:SetNextIdle( CurTime( ) + len )

    if IsValid( ply ) then
        ply:MuzzleFlash( )
        ply:SetAnimation( PLAYER_ATTACK1 )
        self:SendWeaponAnim( anim )

        if IsFirstTimePredicted( ) then
            if not self.NoShell then
                self:CreateShell( self:GetShellModel( ), self:GetShellAttachment( ), nil, self.DelayShellDrop )
            end
            if SERVER then
                net.Start( "ff_weapon.shell" )
                net.WriteEntity( self )
                net.WriteTable({ self:GetShellModel( ), self:GetShellAttachment( ), nil, self.DelayShellDrop })
                net.SendOmit( ply )
            end
        end

        if not self:GetSilenced( ) and ply:Alive( ) then
            local data = EffectData( )
            data:SetFlags( 0 )
            data:SetEntity( self:GetOwner( ):GetViewModel( ))
            data:SetAttachment( math.floor(( 5001 - 4991 ) / 10 ))
            data:SetScale( 1 ) -- Change me

            if ( self.CSMuzzleX ) then
                util.Effect( "CS_MuzzleFlash_X", data )
            else
                util.Effect( "CS_MuzzleFlash", data )
            end
        end
    end
end

function SWEP:FireAnimationEvent( pos, ang, event, options )
    if ( not self.CSMuzzleFlashes ) then return end

    -- CS Muzzle flashes
    if ( event == 5001 or event == 5011 or event == 5021 or event == 5031 and self:GetSilenced( )) then
        return true
    end

    if event == 20 then
        return true
    end
end

function SWEP:ShotgunReload( )
    local ply = self:GetOwner( )
    --
    if self:GetShotgunReloadFinish( ) ~= -1 and CurTime( ) >= self:GetShotgunReloadFinish( ) then
        self:SendWeaponAnim( ACT_SHOTGUN_RELOAD_FINISH )
        self:SetShotgunReloadFinish( -1 )

        self.DelayShell = CurTime( ) + self.DelayShellDrop

        local anim = ACT_SHOTGUN_RELOAD_FINISH
        local seq = self:SelectWeightedSequence( anim )
        local len = self:SequenceDuration( seq )

        self:SetNextIdle( CurTime( ) + len )
    end

    if self:GetShotgunReloadNext( ) ~= -1 and CurTime( ) >= self:GetShotgunReloadNext( ) then
        local seq = self:SelectWeightedSequence( ACT_VM_RELOAD )
        local len = self:SequenceDuration( seq )
        len = len * 1.1

        self:SetClip1( math.min( self:Clip1( ) + 1, self:GetMaxClip1( )))
        ply:SetAmmo( ply:GetAmmoCount( self:GetPrimaryAmmoType( )) - 1, self:GetPrimaryAmmoType( ))

        self:SetShotgunReloadNext( CurTime( ) + len )

        if self:Clip1( ) >= self:GetMaxClip1( ) or ply:GetAmmoCount( self:GetPrimaryAmmoType( )) <= 0 then

            self:SendWeaponAnim( ACT_VM_RELOAD )
            self:SetShotgunReloadFinish( CurTime( ) + len )
            self:SetShotgunReloadNext( -1 )
        else
            self:SendWeaponAnim( ACT_VM_RELOAD )

            self:GetOwner( ):SetAnimation( PLAYER_RELOAD )
        end
    end

    -- self.BurstFire = nil
end
--[[-------------------------------------------------------------------------
Reload
---------------------------------------------------------------------------]]

function SWEP:GetReloadAnim( )
    return tobool( self:GetSilenced( )) and ACT_VM_RELOAD_SILENCED or ACT_VM_RELOAD
end

function SWEP:StandartReload( anim )
    if self:GetMaxClip1( ) > 0 and self:Clip1( ) < self:GetMaxClip1( ) and self:GetOwner( ):GetAmmoCount( self:GetPrimaryAmmoType( )) > 0 and not self:GetInReload( ) then
        local seq = self:SelectWeightedSequence( anim )
        local len = self:SequenceDuration( seq )

        self.NextCheckReload = CurTime( ) + ( len * 1.5 )

        self:SetInReload( true )
        self:SetReloadEnd( CurTime( ) + len )

        self:SendWeaponAnim( anim )

        self:PlaySoundTable( )

        self:SetNextIdle( CurTime( ) + len )
    end
end

function SWEP:Reload( )
    local ply = self:GetOwner( )

    if CLIENT then
        return
    end

    if CurTime( ) < self:GetNextPrimaryFire( ) then
        return
    end

    if CurTime( ) < self:GetNextSecondaryFire( ) then
        return
    end

    if self.LockFire then
        return
    end

    if ply:GetAmmoCount( self:GetPrimaryAmmoType( )) <= 0 then
        return
    end

    self:SetInZoom( false )

    self:SetNextIdle( 0 )

    if not self.ShotgunReloadLike then
        local anim = self:GetReloadAnim( )

        local seq = self:SelectWeightedSequence( self:GetReloadAnim( ))
        local len = self:SequenceDuration( seq )

        self.NextCheckReload = CurTime( ) + ( len * 1.5 )

        self:StandartReload( anim )
        self:UnZoom( )

    elseif CurTime( ) >= self:GetNextPrimaryFire( ) and self:Clip1( ) < self:GetMaxClip1( ) then

        local seq = self:SelectWeightedSequence( ACT_SHOTGUN_RELOAD_START )
        local len = self:SequenceDuration( seq )

        seq = self:SelectWeightedSequence( ACT_VM_RELOAD )
        local len_reload = self:SequenceDuration( seq )

        self:SendWeaponAnim( ACT_SHOTGUN_RELOAD_START )
        self:GetOwner( ):SetAnimation( ACT_SHOTGUN_RELOAD_START )

        -- self.ShotgunReloadStart = true
        -- self.ShotgunReloadNext = CurTime() + (len)

        self:SetShotgunReloadNext( CurTime( ) + ( len ))
        -- self:SetShotgunReloadFinish(CurTime() + (len))

        self:SetFireLockTime(( len + self:GetRPM( ) + len_reload ) * 1.1, true )

        self:UnZoom( )
        self:PlaySoundTable( )
    end

    self:SetFireModeDelay( -1 )
end

--[[-------------------------------------------------------------------------
Primary sound
---------------------------------------------------------------------------]]

function SWEP:GetPrimarySound( )
    if not self:GetSilenced( ) then
        return self.Primary.Sound
    else
        return self.Primary.SoundSilenced, 65
    end

    return self.Primary.Sound, 75
end

--[[-------------------------------------------------------------------------
Realod custom sound
---------------------------------------------------------------------------]]

function SWEP:PlaySoundTable( )
    if SERVER then
        self.SoundTablePlay = { }
        for k, v in ipairs( self.SoundTable or { }) do
            table.insert( self.SoundTablePlay, {
                song = v.song,
                time = CurTime( ) + v.time,
            })
        end
    end
end

function SWEP:CalculateTimeToKill( targetHealth, fireRate, damage, dist, hitgroup )
    targetHealth = targetHealth or 100
    fireRate = fireRate or 600
    damage = damage or 30

    if dist then

        damage = self:CalculateDamageDistance( dist, self.Primary.DistanceMax, self.Primary.DistanceMin, damage, self.Primary.DamageMin or dmginfo:GetDamage( ) * 0.5 )
    end

    if hitgroup then
        damage = self:GetScaleHitGroup( tr.HitGroup )
    end

    local shotsToKill = math.ceil( targetHealth / damage )

    local timeToKill = shotsToKill / ( fireRate / 60 )

    return timeToKill
end

function SWEP:GetDamageForce( )
    local forceTable = {
        force = self.DamageForce
    }

    hook.Run( "MultiplierCustomDamageForce", self, forceTable )
    return forceTable.force
end

function SWEP:GetArmorScale( target, attacker, dmginfo )
    local armorScale = self.ArmorScale

    local hookArmorScale = hook.Run( "FFArmorScale", self, armorScale, target, attacker, dmginfo )

    if hookArmorScale then
        armorScale = hookArmorScale
    end

    return armorScale
end

function SWEP:GetPrimaryDamage( tr, dmginfo )
    local callbackHook = hook.Run( "FFPrimaryDamage", self, tr, dmginfo )

    if callbackHook then
        return callbackHook
    end

    return self.Primary.Damage
end

--[[-------------------------------------------------------------------------
HITGROUP_GENERIC    0   1:1 damage. Melee weapons and fall damage typically hit this hitgroup. This hitgroup is not present on default player models.

It is unknown how this is generated in GM:ScalePlayerDamage, but it occurs when shot by NPCs ( npc_combine_s ) for example.
HITGROUP_HEAD           1   Head
HITGROUP_CHEST          2   Chest
HITGROUP_STOMACH        3   Stomach
HITGROUP_LEFTARM        4   Left arm
HITGROUP_RIGHTARM       5   Right arm
HITGROUP_LEFTLEG        6   Left leg
HITGROUP_RIGHTLEG       7   Right leg
HITGROUP_GEAR           10  Gear. Supposed to be belt area.

This hitgroup is not present on default player models.

Alerts NPC, but doesn't do damage or bleed (1/100th damage)
---------------------------------------------------------------------------]]

local hitgroups_names = {
    "HITGROUP_HEAD", "HITGROUP_CHEST", "HITGROUP_STOMACH", "HITGROUP_LEFTARM", "HITGROUP_RIGHTARM", "HITGROUP_LEFTLEG", "HITGROUP_RIGHTLEG", "HITGROUP_GEAR"
}

local client_bullets = { }

local bulletPenetrationMatScale = {
    MAT_CONCRETE = 0.5,
    MAT_DIRT = 0.7,
    MAT_METAL = 0.5,
    MAT_WOOD = 0.8,
    MAT_GRASS = 0.9,
    MAT_TILE = 0.9,
    MAT_SAND = 0.9,
    MAT_DEFAULT = 0,
}

local num = 2 ^ 32
local cv_ff_tracer
if CLIENT then
    cv_ff_tracer = CreateClientConVar( "cl_ff_tracer", "default", true, false, "Tracer name" )
end


local impactSoundMat = {
    [ MAT_METAL ] = true,
    [ MAT_WOOD ] = true,
    [ MAT_VENT ] = true,
    [ MAT_TILE ] = true,
    [ MAT_COMPUTER ] = true,
    [ MAT_PLASTIC ] = true,
    [ MAT_CONCRETE ] = true,
    [ MAT_DIRT ] = true,
}

local table_hitsents = { }
local function fireBullets2( self, dir, NumShots, spread, start, src, damage, bullet_num )
    local ply = self:GetOwner( )
    src = src or ply:GetShootPos( )
    damage = damage or self.Primary.Damage

    bullet_num = bullet_num or 1

    damageForce = self:GetDamageForce( dir, NumShots, spread, start, scr, damage )

    local Bullet = { }
    Bullet.Num = NumShots
    Bullet.Src = src
    Bullet.Dir = dir
    Bullet.Spread = Vector( spread, spread, 0 )
    Bullet.Damage = self.Primary.Damage
    Bullet.AmmoType = self.Primary.Ammo
    local tracer = nil
    if CLIENT and cv_ff_tracer:GetString( ) ~= "default" then
        tracer = cv_ff_tracer:GetString( )
    end
    Bullet.TracerName = tracer
    Bullet.Tracer = 1
    Bullet.Force = damageForce
    Bullet.Callback = function( ent, tr, dmginfo )
        local target = tr.Entity
        if IsValid( target ) and SERVER then
            if self.damagedEntity[ target:EntIndex( )] then
                dmginfo:SetDamage( 0 )
                return false, false
            else
                self.damagedEntity[ target:EntIndex( )] = true
            end
        end

        if IsValid( self ) then
            dmginfo:SetDamage( self:GetPrimaryDamage( tr, dmginfo ))
            local damage = dmginfo:GetDamage( )

            if SERVER then
                if self.Primary.DistanceMin and self.Primary.DistanceMax then
                    local oldDmg = dmginfo:GetDamage( )
                    local newDmg = self:CalculateDamageDistance( tr.HitPos:Distance( src ), self.Primary.DistanceMax, self.Primary.DistanceMin, dmginfo:GetDamage( ), self.Primary.DamageMin or dmginfo:GetDamage( ) * 0.5 )

                    dmginfo:ScaleDamage( newDmg / oldDmg )
                end

                dmginfo:ScaleDamage( self:GetScaleHitGroup( tr.HitGroup, dmginfo, target, tr ))

                if dmginfo:GetDamage( ) > 0 and Bullet.Force > 0 and IsValid( target ) and target:IsPlayer( ) then
                    local direction = ( tr.HitPos - tr.StartPos ):GetNormalized( )
                    local force = direction * Bullet.Force

                    if not target:OnGround( ) then
                        force = force * 3
                    end

                    dmginfo:SetDamageForce( force )
                end
            end

            dmginfo:SetInflictor( self )

            if IsValid( target ) and target:IsPlayer( ) then
                if bullet_num > 1 then
                    -- dmginfo:SetDamageType(bit.bor(dmginfo:GetDamageType(), DMG_SNIPER))
                    table.insert( table_hitsents, target )
                end
            end
        end

        if SERVER then
            net.Start( "ff_weapon.fire" )
            net.WriteEntity( ply )
            net.WriteEntity( self )
            net.WriteVector( tr.HitPos )
            net.Send( ply )
        else
            table.insert( client_bullets, { tr.StartPos, tr.HitPos, CurTime( ) + 3 })
        end

    end

    local shotpos = ply and ply.GetShootPos and ply:GetShootPos( )
    local aimvector = ply and ply.GetAimVector and ply:GetAimVector( )

    if shotpos and aimvector then
        local fx = EffectData( )
        fx:SetEntity( self )
        fx:SetOrigin( ply:GetShootPos( ))
        fx:SetNormal( ply:GetAimVector( ))
        fx:SetAttachment( "1" )
        util.Effect( "lee_muzzle_rifle", fx )
    end

    if IsValid( ply ) then
        ply:FireBullets( Bullet )
    end

    return Bullet
end

function SWEP:GetDamageData( dmginfo )
    return ff_damage_table[ dmginfo ]
end

if SERVER then
    util.AddNetworkString( "ff_weapon.fireClient" )
    net.Receive( "ff_weapon.fireClient", function( len, ply )
        if not cv_clientSideHitreg:GetBool( ) then
            return
        end

        local wep = net.ReadEntity( )
        local scr = net.ReadVector( )
        local dir = net.ReadVector( )
        local trace = net.ReadTable( )
        local traceList = net.ReadTable( )
        local damage = net.ReadUInt( 32 )

        if wep ~= ply:GetActiveWeapon( ) then
            return
        end

        if not ( IsValid( ply ) and wep.IsFrontfireWep ) then
            return
        end

        if not ply:Alive( ) then
            return
        end

        wep.damagedEntity = { }

        fireBullets2( wep, dir, 1, 0, start, trace.StartPos, damage, nil, scr )

        for i, trace in ipairs( traceList ) do
            local modifiedStartPos = trace.HitPos + ( trace.Normal * 16 )
            local modifiedEndPos = dir * num
            local ent = trace.Entity

            local scale = bulletPenetrationMatScale[ trace.MatType ] or 0.5
            damage = damage * scale
            damage = damage * wep.PenetrationDamageScale
            damage = math.floor( damage )

            local dist = start:Distance( trace.StartPos )

            -- print(i, dist)
            if dist >= wep.PenetrationPower then
                break
            end

            if damage <= 0 then
                break
            end

            local dmg = damage
            if IsValid( ent ) then
                if wep.damagedEntity[ ent:EntIndex( )] then
                    dmg = 0
                else
                    wep.damagedEntity[ ent:EntIndex( )] = true
                end
            end

            fireBullets2( wep, dir, 1, 0, start, trace.StartPos, dmg, i + 1 )
        end
    end )
end

function SWEP:FireBullets2( dir, NumShots, spread, src, damage, damageForce )
    local ply = self:GetOwner( )

    if not ( IsValid( ply ) and ply.GetShootPos ) then
        return
    end

    if cv_clientSideHitreg:GetBool( ) then
        if CLIENT and IsFirstTimePredicted( ) and ply == LocalPlayer( ) then
            local spread_y = math.Rand( -spread, spread )
            local spread_z = math.Rand( -spread, spread )
            damage = damage or self.Primary.Damage

            local scr = ply:GetShootPos( )
            dir = LocalToWorld( Vector( 0, spread_y, spread_z ), Angle( ), dir, ply:GetAngles( ))

            local start = self:GetPos( )
            local trace = util.TraceLine({
                start = scr,
                endpos = dir * num,
                filter = ply,
                mask = MASK_SHOT,
            })

            local traceList = { }

            fireBullets2( self, dir, 1, 0, start, trace.StartPos, damage, nil, scr )

            for i = 1, self.PenetrationMax - 1 do
                local modifiedStartPos = trace.HitPos + ( trace.Normal * 16 )
                local modifiedEndPos = dir * num
                local ent = trace.Entity

                local start = trace.HitPos
                trace = util.TraceLine({
                    start = modifiedStartPos,
                    endpos = modifiedEndPos,
                    mask = MASK_SHOT,
                })

                local scale = bulletPenetrationMatScale[ trace.MatType ] or 0.5
                damage = damage * scale
                damage = damage * self.PenetrationDamageScale
                damage = math.floor( damage )

                local dist = start:Distance( trace.StartPos )

                -- print(i, dist)
                if dist >= self.PenetrationPower then
                    break
                end

                if damage <= 0 then
                    break
                end

                local dmg = damage
                if IsValid( ent ) then
                    if self.damagedEntity[ ent:EntIndex( )] then
                        dmg = 0
                    else
                        self.damagedEntity[ ent:EntIndex( )] = true
                    end
                end

                traceList[ #traceList + 1 ] = trace
            end

            net.Start( "ff_weapon.fireClient" )
            net.WriteEntity( self )
            net.WriteVector( scr )
            net.WriteVector( dir )
            net.WriteTable( trace )
            net.WriteTable( traceList )
            net.ReadUInt( math.ceil( damage ), 32 )
            net.SendToServer( )
        end
    else
        local scr = ply:GetShootPos( )
        damageForce = damageForce or self.DamageForce

        -- spread = spread
        damage = damage or self.Primary.Damage

        local spread_y = util.SharedRandom( "SpreadY", -spread, spread )
        local spread_z = util.SharedRandom( "SpreadZ", -spread, spread )

        -- scr = LocalToWorld(Vector(0, spread_y, spread_z), Angle(0, 0, 0), scr, ply:GetAngles())
        dir = LocalToWorld( Vector( 0, spread_y, spread_z ), Angle( ), dir, ply:GetAngles( ))

        local start = self:GetPos( )
        local trace = util.TraceLine({
            start = scr,
            endpos = dir * num,
            filter = ply,
            mask = MASK_SHOT,
        })

        self.damagedEntity = { }

        fireBullets2( self, dir, 1, 0, start, trace.StartPos, damage, nil, scr )

        for i = 1, self.PenetrationMax - 1 do
            local modifiedStartPos = trace.HitPos + ( trace.Normal * 16 )
            local modifiedEndPos = dir * num
            local ent = trace.Entity

            local start = trace.HitPos
            trace = util.TraceLine({
                start = modifiedStartPos,
                endpos = modifiedEndPos,
                mask = MASK_SHOT,
            })

            local scale = bulletPenetrationMatScale[ trace.MatType ] or 0.5
            damage = damage * scale
            damage = damage * self.PenetrationDamageScale
            damage = math.floor( damage )

            local dist = start:Distance( trace.StartPos )

            -- print(i, dist)
            if dist >= self.PenetrationPower then
                break
            end

            if damage <= 0 then
                break
            end

            local dmg = damage
            if IsValid( ent ) then
                if self.damagedEntity[ ent:EntIndex( )] then
                    dmg = 0
                else
                    self.damagedEntity[ ent:EntIndex( )] = true
                end
            end

            fireBullets2( self, dir, 1, 0, start, trace.StartPos, dmg, i + 1 )
        end
    end
end

function SWEP:GetShotgunPattern( )
    return self.Primary.ShotGunPattern
end

function SWEP:ToggleSilenced( )

    local anim = self:GetSilenced( ) and ACT_VM_DETACH_SILENCER or ACT_VM_ATTACH_SILENCER
    self:SendWeaponAnim( anim )

    if IsFirstTimePredicted( ) then

        local seq = self:SelectWeightedSequence( anim )
        local len = self:SequenceDuration( seq )

        self:SetFireLockTime( len, true )

        self:SetSilentTime( CurTime( ) + len )

        self:NextSecondaryFire( len )
    end
end

function SWEP:NextFireMode( )
    local curFireMode = self:GetFireMode( )
    local nextFireMode = curFireMode + 1

    if not self:GetFireModes( )[ nextFireMode ] then
        nextFireMode = 1
    end

    if self:GetFireModes( )[ nextFireMode ].Automatic then
        self:SetAutomatic( true )
    else
        self:SetAutomatic( false )
    end

    self:SetFireMode( nextFireMode )
end

function SWEP:ToggleFireMode( )
    self:NextFireMode( )

    local curFireMode = self:GetFireMode( )

    if CLIENT then
        self:GetOwner( ):PrintMessage( HUD_PRINTCENTER, language.GetPhrase(( self:GetFireModes( )[ curFireMode ] or { }).Name or "Unknown" ))
    end

    self:NextPrimaryFire( 0.1 )
    self:NextSecondaryFire( 0.3 )

    if CLIENT then
        self:GetOwner( ):EmitSound( "weapons/elite/elite_sliderelease.wav", 75, 100, 1, CHAN_ITEM )
    end
end

function SWEP:SetFOVScaleSmooth( fov, time )
    time = time or 0

    if time <= 0 then
        self:SetFOVScale( fov )
    else
        self:SetFOVScaleStart( CurTime( ))
        self:SetFOVScaleTime( time )
        self:SetFOVScaleTo( fov )
        self:SetFOVScaleFrom( self:GetFOVScale( ) or 1 )
    end
end

function SWEP:UnZoom( )
    self:SetInZoom( false )
    self:SetZoomState( 0 )

    self:SetFOVScale( 1 )
end

function SWEP:Zoom( b, state )
    state = state or 1

    if b then
        local tbl = self.Secondary.Zoom or { }
        local fov = tbl[ math.min( state, #tbl )] or 0

        self:SetInZoom( true )
        self:SetZoomState( state )

        local time = self.Secondary.ZoomTime

        if self.Secondary.ZoomTime == 0 then
            time = nil
        end

        self:SetFOVScaleSmooth( fov, time )
    else
        self:SetInZoom( false )
        self:SetZoomState( 0 )

        local time = self.Secondary.ZoomTime

        if self.Secondary.ZoomTime == 0 then
            time = nil
        end

        self:GetOwner( ):SetFOV( 0 )
        self:SetFOVScale( 1, time )
    end
end

function SWEP:ToggleScope( )
    if CurTime( ) < self:GetRecoverZoom( ) then
        return
    end

    local stateZoom = self:GetZoomState( )

    if not self:GetInZoom( ) then
        self:Zoom( true, 1 )
    else
        if stateZoom + 1 > self.Secondary.ZoomMaxState then
            self:Zoom( false )
        else
            self:Zoom( true, stateZoom + 1 )
        end
    end
end

function SWEP:GetDir( punch, XScale, YScale )
    local ply = self:GetOwner( )
    local punch = self:GetViewPunch2( ) + ( ply:GetViewPunchAngles( ) * 0.33 )

    XScale = XScale or 1
    YScale = YScale or 1

    local x, y = ( punch.y * self.Primary.PunchScale ), -( punch.x * self.Primary.PunchScale )
    x = x * XScale
    y = y * YScale
    local dir, dir_ang = LocalToWorld( Vector( 0, x, y ), Angle( 0, 0, 0 ), ply:GetAimVector( ), ply:GetAngles( ))

    return dir, dir_ang, x, y
end

function SWEP:ShotWeapon( dir, spread, punch, ang )
    local ply = self:GetOwner( )

    if self.IsShotgunPattern and self:GetShotgunPattern( ) then
        local pattern = self:GetShotgunPattern( )

        for _, v in ipairs( pattern ) do
            local p_x = ( v.x * self.Primary.ScaleShotgunPatternX )
            local p_y = ( v.y * self.Primary.ScaleShotgunPatternY )
            x, y = ( punch.y * self.Primary.PunchScale ), -( punch.x * self.Primary.PunchScale )
            dir, dir_ang = LocalToWorld( Vector( 0, x + ( p_x ), y + p_y ), Angle( 0, 0, 0 ), ply:GetAimVector( ), ply:GetAngles( ))

            self:FireBullets2( dir, 1, 0 )
        end
    else
        self:FireBullets2( dir, self.Primary.NumShots, spread )
    end

    -- print(punch, ang)

    self:ViewPunch2( punch + ang, self.Primary.MaxViewPunch, false, true )
    local viewang = ply:GetViewPunchAngles( ) + ( ang * self.ViewPunchAnglesScale )
    ply:SetViewPunchAngles( viewang )

    for _, v in ipairs( ply:GetPlayerSpectatorsInEyes( )) do
        v:SetViewPunchAngles( viewang )
    end
end

function SWEP:ShotWeaponBurst( mode )
    local lockTime = ( mode.Delay * mode.ShotCount ) + ( mode.LockTime or 0.2 )
    self.BurstFire = mode

    -- self:SetFireLockTime(lockTime, true)
    self:NextPrimaryFire( lockTime )
    self:NextSecondaryFire( lockTime )

    self:SetFireModeDelay( CurTime( ) + 0 )
    self:SetFireModeBulletShoted( mode.ShotCount )
    -- self:ShootEffects2()
end

function SWEP:CalcSpread( scale )
    scale = scale or 1

    local spread = self:GetSpread( ) or 0
    spread = spread + self:GetAddSpread( )

    if not self:GetInZoom( ) then
        spread = spread + self.Secondary.SpeadNoZoom
    end

    spread = spread * scale
    spread = math.max( spread, 0 )

    return spread
end

local default_fire_mode = {
    {
        Name = "Automatic",
        Automatic = true,
        ShotCount = 1,
        Delay = 0,
    },
}
function SWEP:GetFireModeTable( )
    if self.Primary.FireModes and self.Primary.FireModes[ self:GetFireMode( )] then
        return self.Primary.FireModes[ self:GetFireMode( )]
    elseif default_fire_mode[ self:GetFireMode( )] then
        return default_fire_mode[ self:GetFireMode( )]
    end

    return default_fire_mode[ 1 ]
end

function SWEP:GetFireModes( )
    return self.Primary.FireModes or default_fire_mode
end

function SWEP:CanPrimaryAttack( nocheckclip )
    if self:GetInReload( ) then
        return false
    end

    if hook.Run( "FFWeaponDoFire", self ) == false then
        return false
    end

    if not nocheckclip then
        if self:Clip1( ) <= 0 then
            self:EmitSound( "Weapon_Pistol.Empty" )
            self:NextPrimaryFire( 0.3 )
            self:NextSecondaryFire( 0.3 )
            if SERVER then
                self:Reload( )
            end
            return false
        end
    end

    return true
end

function SWEP:CanSecondaryAttack( nocheckclip )
    if self:GetInReload( ) then
        return false
    end

    if hook.Run( "FFWeaponDoFire", self ) == false then
        return false
    end

    if not nocheckclip then
        if self:Clip1( ) <= 0 then
            self:EmitSound( "Weapon_Pistol.Empty" )
            if SERVER then
                self:Reload( )
            end
            self:NextPrimaryFire( 0.3 )
            self:NextSecondaryFire( 0.3 )
            return false
        end
    end

    return true
end

function SWEP:Attack1( dir, mode, punch, spread, ang, anim )
    self:SetShotgunReloadNext( -1 )
    self:SetShotgunReloadNext( -1 )
    local ply = self:GetOwner( )
    mode = mode or self:GetFireModeTable( )
    dir = dir or self:GetDir( )

    self:NextPrimaryFire( self:GetRPM( ))
    self:NextSecondaryFire( self:GetRPM( ))
    if not self:CanPrimaryAttack( ) or self.LockFire then
        return
    end

    self.ShotgunReloadStart = nil
    self:SetShotsFired( self:GetShotsFired( ) + 1 )
    ply:LagCompensation( true )

    punch = punch or self:GetViewPunch2( )
    spread = spread or self:CalcSpread( )
    ang = ang or self:GetPunch( )

    --[[-------------------------------------------------------------------------
    shoting
    ---------------------------------------------------------------------------]]
    if mode.Burst then
        self:ShotWeaponBurst( mode )
    else
        self:ShotWeapon( dir, spread, punch, ang )
    end

    self:SetResetFireShots( CurTime( ) + ( self:GetRPM( ) * self.Primary.ResetShotsScale ))
    self:SetShotsFiredTime( -1 )

    if not mode.Burst then
        self:ShootEffects2( anim )
        self:TakePrimaryAmmo( 1 )
    end

    ply:LagCompensation( false )

    -- self:EmitSound(self:GetPrimarySound())

    self:EmitSound( self:GetPrimarySound( ))
    self:OnPrimaryAttack( )

    if self.Secondary.ZoomUnZoomOnAttack and self:GetInZoom( ) then
        self:SetInZoom( 0 )

        local state = self:GetZoomState( )

        self:SetRecoverZoomState( state )
        self:SetRecoverZoom( CurTime( ) + self:GetRPM( ))
        self:UnZoom( )
    end

    -- local fx = EffectData()
    -- fx:SetEntity(self)
    -- fx:SetOrigin(ply:GetShootPos())
    -- fx:SetNormal(ply:GetAimVector())
    -- fx:SetAttachment("1")

    -- util.Effect("MuzzleEffect", fx)

end

function SWEP:PrimaryAttack( )
    self:Attack1( )

    return false
end

function SWEP:SecondaryAttack( )
    -- if not self:CanSecondaryAttack() then
    --  return false
    -- end

    if self.Secondary.IsSilent then
        if not self:GetInReload( ) then
            self:ToggleSilenced( )
        end
    end
end

--[[-------------------------------------------------------------------------
lua_run timer.Simple(1, function() Entity(1):SetNW2Float("FFMoveMax", 100) Entity(1):SetNW2Float("FFMoveTime", CurTime() + 5) end)
---------------------------------------------------------------------------]]

local function min( n1, n2 )
    if n1 > n2 then
        return n2
    end

    return n1
end
hook.Add( "Move", "FFWeapon", function( ply, mv )
    local wep = ply:GetActiveWeapon( )

    if IsValid( wep ) and wep.IsFrontfireWep and wep.MoveSpeedMult ~= 1 then
        if ply:OnGround( ) then
            local max_speed = mv:GetMaxSpeed( ) * wep.MoveSpeedMult

            mv:SetMaxSpeed( max_speed )
            mv:SetMaxClientSpeed( max_speed )
        end
    end

    -- target:SetNW2Float("MoveSpeed", 0.8)
    -- target:SetNW2Float("MoveTime", CurTime() + 0.5)

    local scale = ply:GetNW2Float( "MoveSpeed", 0.8 )
    local time = ply:GetNW2Float( "MoveTime", 0 )

    if CurTime( ) <= time then
        local max_speed = mv:GetMaxSpeed( )

        max_speed = max_speed * scale

        mv:SetMaxSpeed( max_speed )
        mv:SetMaxClientSpeed( max_speed )
    end

    -- local velocity_scale = ply:GetNW2Float("MarkScaleVelocity", 1)
    -- if ply:OnGround() and velocity_scale ~= 1 then
    --  local velocity = mv:GetVelocity()
    --  local oldz = velocity.z
    --  velocity = velocity * velocity_scale

    --  ply:SetNW2Float("MarkScaleVelocity", 1)
    --  ply:ChatPrint(tostring(velocity))
    -- end
end )

if SERVER then
    util.AddNetworkString( "ff_weapon.fire" )
    util.AddNetworkString( "ff_weapon.reload" )
    util.AddNetworkString( "ff_weapon.shell" )
    util.AddNetworkString( "ff_weapon.viewpunch" )
    util.AddNetworkString( "ff_weapon.hitgroup_info" )

    net.Receive( "ff_weapon.reload", function( len, ply )
        if ply:IsSuperAdmin( ) or GetConVar( "sv_cheats" ):GetBool( ) then
            local wep = ply:GetActiveWeapon( )

            if IsValid( wep ) and wep.IsFrontfireWep then
                wep:Reload( )
            end
        end
    end )

    hook.Add( "PlayerAmmoChanged", "ff_weapon_autoreload", function( ply, ammoid )
        local wep = ply:GetActiveWeapon( )

        if IsValid( wep ) and wep.IsFrontfireWep and wep:GetMaxClip1( ) > 0 and ply:GetAmmoCount( ammoid ) > 0 and wep:Clip1( ) <= 0 then
            wep:Reload( )
        end
    end )

    hook.Add( "PostPlayerDeath", "FFResetMoveSpeed", function( ply )
        ply:SetNW2Float( "MoveSpeed", 1 )
        ply:SetNW2Float( "MoveTime", 0 )
    end )

    hook.Add( "PlayerInitialSpawn", "ff_weapons", function( ply )
        ply.HitGroupsDamage = { }
        ply.TotalDamage = { }
        ply.FFLastAttackers = { }
    end )

    hook.Add( "PlayerDeath", "ff_weapons", function( target, inf, attacker )
        timer.Simple( 0, function( )
            if IsValid( target ) and IsValid( inf ) then
                local lastAttackers = target.FFLastAttackers
                local targetIndex = target:UserID( )

                local isValidAttacker = IsValid( attacker )
                local isPlayerAttacker = isValidAttacker and attacker:IsPlayer( )
                local attackerID = isPlayerAttacker and attacker:UserID( ) or 0

                local tableDamage = isPlayerAttacker and attacker.HitGroupsDamage or { }
                local targetDamage = tableDamage[ targetIndex ] or { }

                local tableDamageTotal = isPlayerAttacker and attacker.TotalDamage or { }
                local targetDamageTotal = tableDamageTotal[ targetIndex ] or 0

                if not table.IsEmpty( targetDamage ) then
                    net.Start( "ff_weapon.hitgroup_info" )
                    net.WriteEntity( target )
                    net.WriteEntity( inf )
                    net.WriteEntity( attacker )
                    net.WriteTable( targetDamage )
                    net.WriteUInt( targetDamageTotal, 32 )
                    net.Send( target )
                end

                hook.Run( "FFKillTargetHitgroupInfo", target, inf, attacker, tableDamage, targetDamage )
                tableDamage[ targetIndex ] = nil
                table.Empty( target.HitGroupsDamage )
                table.Empty( tableDamageTotal )
                table.Empty( target.TotalDamage )
            end
        end )
    end )

    hook.Add( "PlayerSpawn", "ff_weapons", function( ply )
        if cv_defaultDamageForce:GetBool( ) then
            ply:RemoveEFlags( EFL_NO_DAMAGE_FORCES )
        elseif not ply:IsEFlagSet( EFL_NO_DAMAGE_FORCES ) then
            ply:AddEFlags( EFL_NO_DAMAGE_FORCES )
        end
    end )

    hook.Add( "PostEntityTakeDamage", "ff_weapons", function( target, dmginfo )
        local inf = dmginfo:GetInflictor( )
        local attacker = dmginfo:GetAttacker( )
        local isValidAttacker = IsValid( attacker )
        local isValidTarget = IsValid( target )
        local isPlayerTarget = isValidTarget and target:IsPlayer( )
        local isPlayerAttacker = isValidAttacker and attacker:IsPlayer( )
        local attackerIndex = isPlayerAttacker and attacker:UserID( )
        local isBullet = dmginfo:IsBulletDamage( )
        local hitGroup = target.LastHitGroup and target:LastHitGroup( ) or HITGROUP_GENERIC
        local hitroupsDamage = isPlayerTarget and target.HitGroupsDamage or { }
        local totalDamage = isPlayerTarget and target.TotalDamage or { }
        local damage = dmginfo:GetDamage( )
        target.FFLastAttackers = target.FFLastAttackers or { }

        if cv_debugHitgroup:GetBool( ) then
            if isValidTarget and target:IsPlayer( ) and isBullet and inf == attacker and IsValid( attacker ) and attacker:IsPlayer( ) and dmginfo:GetDamage( ) > 0 then
                attacker:ChatPrint( "HITGROUP: " .. ( hitgroups_names[ target:LastHitGroup( )] or "UNKNOWN" ) .. " " .. tostring( dmginfo ) .. " - " .. tostring( target ))
            end
        end

        local inf = dmginfo:GetInflictor( )
        if inf == attacker and isBullet then
            if isValidAttacker and attacker:IsPlayer( ) then
                inf = attacker:GetActiveWeapon( )
            end
        end

        if not cv_defaultDamageForce:GetBool( ) and damage > 0 and isValidTarget and ( inf and inf.DamageForceApply ) then
            target:SetVelocity( dmginfo:GetDamageForce( ))
        end

        if isBullet and isPlayerTarget and isPlayerAttacker and hitGroup ~= HITGROUP_GENERIC then
            hitroupsDamage[ attackerIndex ] = hitroupsDamage[ attackerIndex ] or { }
            hitroupsDamage[ attackerIndex ][ hitGroup ] = ( hitroupsDamage[ attackerIndex ][ hitGroup ] or 0 ) + damage
        end

        if isPlayerTarget and isPlayerAttacker then
            totalDamage[ attackerIndex ] = totalDamage[ attackerIndex ] or 0
            totalDamage[ attackerIndex ] = totalDamage[ attackerIndex ] + damage

            if IsValid( inf ) and inf.IsFrontfireWep and isBullet then
                if target.IsTeamFriend then
                    if not target:IsTeamFriend( attacker ) then
                        target:SetNW2Float( "MoveSpeed", 0.5 )
                        target:SetNW2Float( "MoveTime", CurTime( ) + 0.5 )
                    end
                elseif target:Team( ) ~= attacker:Team( ) then
                    target:SetNW2Float( "MoveSpeed", 0.5 )
                    target:SetNW2Float( "MoveTime", CurTime( ) + 0.5 )
                end
            end
        end

        if isValidAttacker and isPlayerAttacker then
            target.FFLastAttackers[ attackerIndex ] = true
        end
    end )
else
    net.Receive( "ff_weapon.shell", function( len, ply )
        local wep = net.ReadEntity( )
        local t = net.ReadTable( )

        if IsValid( wep ) and wep.CreateShell then
            wep:CreateShell( unpack( t ))
        end
    end )
    local tbl = { }
    net.Receive( "ff_weapon.fire", function( len, ply )
        local ply2 = net.ReadEntity( )
        local ent = net.ReadEntity( )
        local pos = net.ReadVector( )

        table.insert( tbl, {
            pos = pos,
            time = CurTime( ) + 5,
        })

        hook.Run( "ReceiveWeaponShot", ply2, ent, pos )
    end )

    net.Receive( "ff_weapon.hitgroup_info", function( )
        local target = net.ReadEntity( )
        local inf = net.ReadEntity( )
        local attacker = net.ReadEntity( )
        local tbl = net.ReadTable( )
        local totalDamage = net.ReadUInt( 32 )

        hook.Run( "ClientFFKillTargetHitgroupInfo", target, inf, attacker, tbl, totalDamage )
    end )

    hook.Add( "PostDrawTranslucentRenderables", "test", function( )

        if LocalPlayer( ):IsSuperAdmin( ) and GetConVar( "developer" ):GetInt( ) >= 2 then
            for k, v in ipairs( tbl ) do
                if CurTime( ) > v.time then
                    table.remove( tbl, k )
                    break
                end

                render.SetColorMaterial( )

                -- Draw the spherenot
                render.DrawSphere( v.pos, 2, 5, 5, color_white )
            end
        end

        if client_bullets and GetConVar( "developer" ):GetInt( ) >= 2 then
            for _, v in ipairs( client_bullets ) do
                if CurTime( ) >= v[ 3 ] then
                    table.RemoveByValue( client_bullets, v )
                    break
                end

                render.DrawLine( v[ 1 ], v[ 2 ], color_white, true )
            end
        end
    end )

    hook.Add( "InitPostEntity", "FFWeaponsIcons", function( )
        for k, v in ipairs( weapons.GetList( )) do
            if v.Base == "weapon_ff_base" then
                if v.KillIconAddFont then
                    killicon.AddFont( v.ClassName, unpack( v.KillIconAddFont ))
                end

                if v.KillIconAdd then
                    killicon.Add( v.ClassName, unpack( v.KillIconAdd ))
                end
            end
        end
    end )
end

--[[-------------------------------------------------------------------------
SWEP.Primary.Sound          = Sound( "Weapon_M4A1.Single" )
SWEP.Primary.SoundSilenced  = Sound( "Weapon_M4a1.Silenced" )
---------------------------------------------------------------------------]]
hook.Add("EntityEmitSound", "ReloadSoundSupp", function(data)
    local ent = data.Entity
    local origSnd = data.OriginalSoundName

    if CLIENT and ent == LocalPlayer() and LocalPlayer().FFWeaponCheckingTiming then
        local t = [[{
time = %s,
song = {"%s"},
},
        ]]

        print(string.format(t, CurTime() - LocalPlayer().FFWeaponCheckingTiming, origSnd))
    end

    if IsValid(ent) and ent:IsPlayer() then
        local wep = ent:GetActiveWeapon()
        if IsValid(wep) and wep.IsFrontfireWep and wep:GetInReload() and wep.MuteSounds and wep.MuteSounds[origSnd] then
            return false
        end
    end

end)

concommand.Add( "ff_weapon_reload_check", function( )
    local wep = LocalPlayer( ):GetActiveWeapon( )
    if IsValid( wep ) and wep.IsFrontfireWep then
        LocalPlayer( ).FFWeaponCheckingTiming = CurTime( )

        net.Start( "ff_weapon.reload" )
        net.SendToServer( )

        local seq = wep:SelectWeightedSequence( wep:GetReloadAnim( ))
        local len = wep:SequenceDuration( seq )

        timer.Simple( len * 1.1, function( )
            LocalPlayer( ).FFWeaponCheckingTiming = nil
        end )
    end
end )

concommand.Add( "ff_get_weapon_ttk", function( ply, cmd, args )
    local wep = LocalPlayer( ):GetActiveWeapon( )
    if IsValid( wep ) and wep.IsFrontfireWep then
        print( wep:CalculateTimeToKill( tonumber( args[ 1 ]), wep.Primary.RPM, wep.Primary.Damage, tonumber( tonumber( args[ 1 ])), tonumber( args[ 3 ])))
    end
end )

concommand.Add( "ff_get_seq", function( )
    local msg = ""

    for k, v in pairs( LocalPlayer( ):GetSequenceList( )) do
        msg = msg .. "[" ..k.."] = "..v .. "\n"
    end

    SetClipboardText( msg )
end )
