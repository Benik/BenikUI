local E, L, V, P, G = unpack(ElvUI);
local DT = E:GetModule('DataTexts')

local _G = _G
local strjoin = strjoin
local BreakUpLargeNumbers = BreakUpLargeNumbers

local IsInGuild = IsInGuild
local GetTotalAchievementPoints = GetTotalAchievementPoints
local GetNumCompletedAchievements = GetNumCompletedAchievements
local GetGuildInfo = GetGuildInfo

local GUILD = GUILD
local ACHIEVEMENTS_COMPLETED = ACHIEVEMENTS_COMPLETED

local icon = E.Retail and "|TInterface\\AchievementFrame\\UI-Achievement-TinyShield:16:16:0:-2:100:100:4:60:4:60|t" or "|TInterface\\AddOns\\ElvUI_BenikUI\\media\\textures\\buttons\\legacy:24|t"

local displayString = ''

local function OnClick()
	_G.ToggleAchievementFrame()
end

local function OnEnter()
	DT.tooltip:ClearLines()

	if E.Retail then
		if IsInGuild() then
			local points = BreakUpLargeNumbers(GetTotalAchievementPoints(true))
			local guildName = GetGuildInfo("player")
			DT.tooltip:AddLine(GUILD)
			DT.tooltip:AddDoubleLine(guildName, points, 1, 1, 1, 0, 1, 0)
			DT.tooltip:AddLine(" ")
		end

		local total, completed = GetNumCompletedAchievements()
		local diff = (total ~= 0 and total) or 1
		local percent = (completed / diff * 100)

		DT.tooltip:AddLine(ACHIEVEMENTS_COMPLETED)
		DT.tooltip:AddDoubleLine(format('%s / %s', BreakUpLargeNumbers(completed), BreakUpLargeNumbers(total)), format('%.2f%%', percent), 1, 1, 1, 0, 1, 0)
		DT.tooltip:Show()
	end
	if E.Forever then
		if Constants.LegacyConsts then
			local CurrentLegacyPoints = C_MajorFactions.GetCurrentRenownLevel(Constants.LegacyConsts.LEGACY_REWARD_TRACK_FACTION_ID)
			local MaxLegacyPoints = C_Traits.GetMaxAvailableTraitCurrency(Constants.LegacyConsts.LEGACY_POINTS_TRAIT_CURRENCY_ID, false)
			local diff = (MaxLegacyPoints ~= 0 and MaxLegacyPoints) or 1
			local percent = (CurrentLegacyPoints / diff * 100)

			DT.tooltip:AddLine(LEGACY_BUTTON)
			DT.tooltip:AddDoubleLine(format('%s / %s', BreakUpLargeNumbers(CurrentLegacyPoints), BreakUpLargeNumbers(MaxLegacyPoints)), format('%.2f%%', percent), 1, 1, 1, 0, 1, 0)
			DT.tooltip:Show()
		end
	end
end

local function OnEvent(self)
	if E.Retail then
		local points = E.Retail and BreakUpLargeNumbers(GetTotalAchievementPoints()) or C_MajorFactions.GetCurrentRenownLevel(Constants.LegacyConsts.LEGACY_REWARD_TRACK_FACTION_ID)
		self.text:SetFormattedText(displayString, icon, points)
	end
	if E.Forever then
		local CurrentLegacyPoints = C_MajorFactions.GetCurrentRenownLevel(Constants.LegacyConsts.LEGACY_REWARD_TRACK_FACTION_ID)
		self.text:SetFormattedText(displayString, icon, CurrentLegacyPoints)
	end
end

local function ValueColorUpdate(self, hex)
	displayString = strjoin('', '%s ', hex, '%s|r')

	OnEvent(self)
end

DT:RegisterDatatext('Achievement Points (BenikUI)', 'BenikUI', {'ACHIEVEMENT_EARNED'}, OnEvent, nil, OnClick, OnEnter, nil, nil, nil, ValueColorUpdate)
