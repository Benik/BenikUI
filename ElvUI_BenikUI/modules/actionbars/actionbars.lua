local BUI, E, L, V, P, G = unpack((select(2, ...)))
local mod = BUI:GetModule('Actionbars')
local AB = E:GetModule('ActionBars')
local T = E:GetModule('TotemTracker')

if E.private.actionbar.enable ~= true then return end

local _G = _G
local next = next
local hooksecurefunc = hooksecurefunc
local MAX_TOTEMS = MAX_TOTEMS
local MAX_STANCES = GetNumShapeshiftForms()
local Masque = E.Masque
local MasqueGroup = Masque and E.private.actionbar.masque.actionbars

local classColor = E:ClassColor(E.myclass, true)

local otherBackdops = {ElvUI_BarPet, ElvUI_StanceBar, ElvUI_MicroBar}

function mod:StyleBackdrops()
	for _, bar in next, AB.handledBars do
		if bar then
			bar.backdrop:BuiStyle('Outside', nil, true, true)

			if E.db.benikui.general.shadows and not MasqueGroup then
				for _, button in next, bar.buttons do
					if button then
						button:CreateSoftShadow()
					end
				end
			end
		end
	end

	-- Other bar backdrops
	for _, frame in next, otherBackdops do
		if frame.backdrop then
			frame.backdrop:BuiStyle('Outside', nil, true, true)
		end
	end
end

function mod:ToggleStyle()
	local db = E.db.benikui.actionbars.style

	for i = 1, 10 do
		if _G['ElvUI_Bar'..i].backdrop.style then
			_G['ElvUI_Bar'..i].backdrop.style:SetShown(db['bar'..i])
		end
	end

	for i = 13, 15 do
		if _G['ElvUI_Bar'..i].backdrop.style then
			_G['ElvUI_Bar'..i].backdrop.style:SetShown(db['bar'..i])
		end
	end

	-- Other bar backdrops
	local elvPetBar = _G.ElvUI_BarPet
	if elvPetBar.backdrop.style then
		elvPetBar.backdrop.style:SetShown(db.petbar)
	end

	local elvStanceBar = _G.ElvUI_StanceBar
	if elvStanceBar.backdrop.style then
		elvStanceBar.backdrop.style:SetShown(db.stancebar)
	end

	local elvMicroBar = _G.ElvUI_MicroBar
	if elvMicroBar.backdrop.style then
		elvMicroBar.backdrop.style:SetShown(db.microbar)
	end
end

local r, g, b = 0, 0, 0
function mod:StyleColor()
	if E.db.benikui.general.benikuiStyle ~= true then return end
	local db = E.db.benikui.colors

	for _, bar in next, AB.handledBars do
		if bar then
			if db.abStyleColor == 1 then
				r, g, b = classColor.r, classColor.g, classColor.b
			elseif db.abStyleColor == 2 then
				r, g, b = BUI:unpackColor(db.customAbStyleColor)
			elseif db.abStyleColor == 3 then
				r, g, b = BUI:unpackColor(E.db.general.valuecolor)
			elseif E.db.benikui.colors.StyleColor == 4 then
				r, g, b = BUI:unpackColor(E.db.general.backdropcolor)
			else
				r, g, b = BUI:unpackColor(E.db.general.classColors[E.myclass])
			end
			if bar.backdrop.style then
				bar.backdrop.style:SetBackdropColor(r, g, b, db.abAlpha or 1)
			end
		end
	end

	for _, frame in next, otherBackdops do
		local name = _G[frame:GetName()].backdrop.style

		if db.abStyleColor == 1 then
			r, g, b = classColor.r, classColor.g, classColor.b
		elseif db.abStyleColor == 2 then
			r, g, b = BUI:unpackColor(db.customAbStyleColor)
		elseif db.abStyleColor == 3 then
			r, g, b = BUI:unpackColor(E.db.general.valuecolor)
		else
			r, g, b = BUI:unpackColor(E.db.general.backdropcolor)
		end
		if name then
			name:SetBackdropColor(r, g, b, db.abAlpha or 1)
		end
	end
end

function mod:PetShadows()
	-- Pet Buttons
	for i = 1, _G.NUM_PET_ACTION_SLOTS do
		local button = _G['PetActionButton'..i]
		if (button and E.db.benikui.general.shadows) and not MasqueGroup then
			button:CreateSoftShadow()
		end
	end
end

function mod:StancebarShadows()
	for i = 1, MAX_STANCES do
		local button = _G['ElvUI_StanceBarButton'..i]
		if (button and E.db.benikui.general.shadows) and not MasqueGroup then
			button:CreateSoftShadow()
		end
	end
end

function mod:TotemShadows()
	if not E.private.general.totemTracker then return end
	for i = 1, MAX_TOTEMS do
		local button = T.bar[i]
		button:BuiStyle()
	end
end

local function ApplyFlyoutShadows(btn)
	if not btn.shadow then
		btn:CreateSoftShadow()
	end
end

function mod.FlyoutShadows()
	local btn, i = _G['LABFlyoutButton1'], 1
	while btn do
		if btn.shadow then break end
		ApplyFlyoutShadows(btn)

		i = i + 1
		btn = _G['LABFlyoutButton'..i]
	end
end

function mod:ExtraAB() -- shadows
	if not E.private.actionbar.enable then return end
	hooksecurefunc(_G.ZoneAbilityFrame, "UpdateDisplayedZoneAbilities", function(button)
		for spellButton in button.SpellButtonContainer:EnumerateActive() do
			if spellButton and not spellButton.hasShadow then
				spellButton:CreateSoftShadow()
				spellButton.hasShadow = true
			end
		end
	end)

	for i = 1, _G.ExtraActionBarFrame:GetNumChildren() do
		local button = _G["ExtraActionButton"..i]
		if button then
			button:CreateSoftShadow()
		end
	end
end

local function VehicleExit()
	if E.db.actionbar.vehicleExitButton.enable ~= true then
		return
	end

	if not MasqueGroup then
		local f = _G.MainMenuBarVehicleLeaveButton
		local arrow = "Interface\\AddOns\\ElvUI_BenikUI\\media\\textures\\flightMode\\arrow"
		f:SetNormalTexture(arrow)
		f:SetPushedTexture(arrow)
		f:SetHighlightTexture(arrow)

		f:GetNormalTexture():SetTexCoord(0, 1, 0, 1)
		f:GetPushedTexture():SetTexCoord(0, 1, 0, 1)

		if E.db.benikui.general.shadows then
			f.backdrop:CreateSoftShadow()
		end
	end
end

function mod:Init()
	if E.IsGamepadActive then return end
	mod:StyleBackdrops()
	mod:PetShadows()
	mod:StyleColor()
	mod:ToggleStyle()
	mod:TotemShadows()
	mod:StancebarShadows()

	VehicleExit()

	mod:LoadRequestButton()
	mod:RegisterEvent("ACTIVE_TALENT_GROUP_CHANGED", "StyleColor")

	hooksecurefunc(BUI, "SetupColorThemes", mod.StyleColor)

	if not E.db.benikui.general.shadows then return end
	mod:FlyoutShadows()
	mod:ExtraAB()

	mod.initialized = true
end

function mod:PLAYER_LOGIN()
	mod:Init()
end

function mod:Initialize()
	mod:RegisterEvent('PLAYER_LOGIN')
end

BUI:RegisterModule(mod:GetName())