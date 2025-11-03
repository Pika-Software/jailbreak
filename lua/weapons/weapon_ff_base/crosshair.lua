
--[[-------------------------------------------------------------------------
crosshair color
---------------------------------------------------------------------------]]
local cv_crosshair_color = CreateClientConVar("cl_ff_crosshair_color", "0 255 0 255", true, false, "Crosshair color")
local color_crosshair = string.ToColor(cv_crosshair_color:GetString()) or color_white
cvars.AddChangeCallback("cl_ff_crosshair_color", function(convar_name, value_old, value_new) 
	color_crosshair = string.ToColor(value_new) or color_white
end)

-- cvars.AddToReset("cl_ff_crosshair_color", false) 

--[[-------------------------------------------------------------------------
crosshair dot color
---------------------------------------------------------------------------]]
local cv_crosshair_dot_color = CreateClientConVar("cl_ff_crosshair_dot_color", "255 0 0 255", true, false, "Crosshair dot color")	
local color_crosshair_dot = string.ToColor(cv_crosshair_dot_color:GetString()) or color_white
cvars.AddChangeCallback("cl_ff_crosshair_dot_color", function(convar_name, value_old, value_new) 
	color_crosshair_dot = string.ToColor(value_new) or color_white
end)

--[[-------------------------------------------------------------------------
crosshair dot
---------------------------------------------------------------------------]]
local cv_crosshair_size = CreateClientConVar("cl_ff_crosshair_size", 5, true, false, "Crosshair size", 1)

--[[-------------------------------------------------------------------------
crosshair dot dymamitc
---------------------------------------------------------------------------]]

local cv_crosshair_dot_dynamic = CreateClientConVar("cl_ff_crosshair_dot_dynamic", 0, true, false, "Crosshair dot view last shot bullet", 0, 1)
--[[-------------------------------------------------------------------------
crosshair dynamic
---------------------------------------------------------------------------]]

local cv_crosshair_dynamic = CreateClientConVar("cl_ff_crosshair_dynamic", 1, true, false, "Crosshair dynamic", 0, 1)
--[[-------------------------------------------------------------------------
crosshair enable
---------------------------------------------------------------------------]]
local cv_crosshair_dot_enable = CreateClientConVar("cl_ff_crosshair_dot", 1, true, false, "Enable/Disable crosshair dot", 0, 1)	

--[[-------------------------------------------------------------------------
draw default crosshair
---------------------------------------------------------------------------]]
local cv_crosshair_draw_default = CreateClientConVar("cl_ff_crosshair_draw_default", 0, true, false, "Draw default garry's mod crosshair", 0, 1)

--[[-------------------------------------------------------------------------
crosshair line width
---------------------------------------------------------------------------]]

local cv_crosshair_line_width = CreateClientConVar("cl_ff_crosshair_line_width", 2, true, false, "Crosshair line width", 2)


local function DrawOutlineBox(x, y, w, h, color, thicknessColor, thickness) 
	local thickness = thickness or 1
	local thicknessColor = thicknessColor or color_black
	local color = color or color_white

	surface.SetDrawColor(color.r, color.g, color.b, color.a)
	surface.DrawRect(x, y, w, h)

	surface.SetDrawColor(thicknessColor.r, thicknessColor.g, thicknessColor.b, thicknessColor.a)
	surface.DrawRect(x, y, w, thickness)
	surface.DrawRect(x, y, thickness, h)

	surface.DrawRect(x + (w - thickness), y, thickness, h)
	surface.DrawRect(x, y + (h - thickness), w, thickness)
end

local function evenNum(n1, n2)
	if n1 % 2 == 0 then
		return n1 + n2
	end

	return n1
end

local mat_dot = Material("crosshair/cross_dot.png", "smooth")
local mat_cross = Material("crosshair/cross_black.png", "smooth")
local dot_x, dot_y = -1, -1
local calc_spead = 0

function FFDrawCrosshair(ply, punch, spread, x, y) 
	if dot_x == -1 then
		dot_x, dot_y = x, y
	end

	if !cv_crosshair_dot_dynamic:GetBool() then
		dot_x, dot_y = x, y
	else 
		dot_x, dot_y = Lerp(FrameTime() * 4, dot_x, x), Lerp(FrameTime() * 4, dot_y, y)
	end

	local size_line_w = 13
	local size_line_h = (cv_crosshair_line_width:GetInt() % 2 != 0 and cv_crosshair_line_width:GetInt() + 1 or cv_crosshair_line_width:GetInt()) + 2

	local x_add = cv_crosshair_size:GetInt()

	x_add = math.floor(evenNum(x_add, 1))


	calc_spead = Lerp(FrameTime() * 15, calc_spead, (spread) * 500)
	if cv_crosshair_dynamic:GetBool() then
		if punch.x < punch.y then
			x_add = x_add + (-punch.x * 8)
		else 
			x_add = x_add + (-punch.y * 8)
		end

		x_add = x_add + (calc_spead)
	end

	surface.SetDrawColor( color_crosshair.r, color_crosshair.g, color_crosshair.b, color_crosshair.a )

	--left
	DrawOutlineBox(x + x_add, y - (size_line_h * 0.5), size_line_w, size_line_h, color_crosshair)

	--right
	DrawOutlineBox(x - (x_add + size_line_w), y - (size_line_h * 0.5), size_line_w, size_line_h, color_crosshair)
	
	--down
	DrawOutlineBox(x - (size_line_h * 0.5), y + x_add, size_line_h, size_line_w, color_crosshair)

	--up
	DrawOutlineBox(x - (size_line_h * 0.5), y - (x_add + size_line_w), size_line_h, size_line_w, color_crosshair)

	if cv_crosshair_dot_enable:GetBool() then
		surface.SetDrawColor(0, 0, 0, 255)
		surface.SetMaterial(mat_cross)
		surface.DrawTexturedRect(dot_x - 5, dot_y - 5, 10, 10)

		surface.SetDrawColor(224, 0, 0, color_crosshair_dot.a)
		surface.SetMaterial(mat_dot)
		surface.DrawTexturedRect(dot_x - 5, dot_y - 5, 10, 10)
	end
end

function SWEP:DoDrawCrosshair( x, y )
	if self:GetInZoom() and self.Secondary.ZoomNoCrosshair then
		return true
	end

	if !cv_crosshair_draw_default:GetBool() then
		local ply = self:GetOwner()
		local punch = self:GetViewPunch2()

		FFDrawCrosshair(ply, punch, self:CalcSpread(), x, y) 

		return true
	end
end

hook.Add("ReceiveWeaponShot", "DetectShot", function(ply2, ent, pos) 
	local ply = LocalPlayer()
	
	if ply2 == ply then
		local midX = ScrW() * 0.5
		local midY = ScrH() * 0.5
		pos = pos:ToScreen()

		dot_x = math.floor(pos.x + 1)
		dot_y = math.floor(pos.y)

		if dot_y > midY then
			dot_y = midY
		end

		timer.Create("reset_dot", 1, 1, function() 
			dot_x = midX
			dot_y = midY
		end)
	end	
end)

hook.Add("InitPostEntity", "FFWeaponsCrosshair", function() 
	color_crosshair = string.ToColor(cv_crosshair_color:GetString()) or color_white
	color_crosshair_dot = string.ToColor(cv_crosshair_dot_color:GetString()) or color_white
end)
