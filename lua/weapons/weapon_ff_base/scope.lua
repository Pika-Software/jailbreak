function SWEP:DrawHUD() 
	local ply = self:GetOwner()
	local size_scope_w = math.floor(ScrH() * self.Secondary.ScopeWScale)
	local size_scope_h = math.floor(ScrH() * self.Secondary.ScopeHScale)
	local midX = ScrW() * 0.5
	local midY = ScrH() * 0.5
	local color = self.Secondary.ScopeColor

	--
	if self:GetInZoom() and self.Secondary.ScopeMaterial then
		local center_scope_w = math.floor(size_scope_w * 0.5)
		local center_scope_h = math.floor(size_scope_h * 0.5)
		local size_top = math.floor((ScrH() * 0.5) - math.floor(size_scope_h * 0.5) )	

		--lines
		if self.Secondary.ZoomDrawLines then
			
			surface.SetDrawColor(2, 3, 2, 255)
			surface.DrawRect(0, ScrH() * 0.5, ScrW(), 1 )

			surface.SetDrawColor(2, 3, 2, 255)
			surface.DrawRect(ScrW() * 0.5, 0, 1, ScrH() )
		end


		surface.SetDrawColor(color.r, color.g, color.b, color.a)
		surface.SetTexture(self.Secondary.ScopeMaterial)
		surface.DrawTexturedRect(midX - center_scope_w, midY - center_scope_h, size_scope_w, size_scope_h)

		local size = midX - center_scope_w
		surface.SetDrawColor(2, 3, 2, 255)

		--right
		surface.DrawRect(0, 0, size, ScrH())

		--left

		surface.DrawRect(ScrW() - size, 0, size, ScrH())

		--up
		surface.DrawRect(0, 0, ScrW(), size_top )

		--down
		surface.DrawRect(0, ScrH() - size_top, ScrW(), size_top )
	end
end