local subnameMap = {
	['BARb stable'] = "BARbarian AI",
	['NullAI 0.1'] = "Inactive AI",
	['ScavengersAI'] = "ScavengersDefense AI",
	['RaptorsAI'] = "RaptorsDefense AI",
	['SimpleAIEasy'] = "SimpleAI Easy",
	['SimpleAI'] = "SimpleAI",
	['SimpleAIHard'] = "SimpleAI Hard",
	['SimpleDefenderAI'] = "SimpleDefenderAI",
}

local function GetAiSimpleName(name)
	return subnameMap[name]
end

-- What to add instead when the selected game version does not have the AI yet.
local fallbackAi = {
	['SimpleAIEasy'] = "SimpleAI",
}

local function GetPlayableAi(shortName, gameName)
	local fallback = fallbackAi[shortName]
	if not fallback then
		return shortName
	end
	for _, ai in pairs(VFS.GetAvailableAIs(gameName)) do
		if ai.shortName == shortName then
			return shortName
		end
	end
	return fallback
end

local simpleAiOrder = {
	['BARb stable'] = 01,
	['SimpleAIEasy'] = 10,
	['SimpleAI'] = 11,
	['SimpleAIHard'] = 12,
	['SimpleDefenderAI'] = 13,
	['ScavengersAI'] = 31,
	['RaptorsAI'] = 41,
	['NullAI 0.1'] = 51,
}

local aiTooltip = {
	['SimpleAIEasy'] = "A simple, slow beginner AI, attacks late and in small groups (Great for your first game!)",
	['SimpleAI'] = "A simple, easy playing beginner AI (Great for your first game!)",
	['SimpleAIHard'] = "The strongest SimpleAI, for players who find the normal one too easy",
	['SimpleDefenderAI'] = "An easy AI, mostly defends and doesnt attack much",
	['ScavengersAI'] = "This is a PvE game mode, with an increasing difficulty waves of Scavenger AI controlled units attacking the players. Only add 1 per game.",
	['NullAI 0.1'] = "A game-testing AI. Literally does nothing.",
	['BARb stable'] = "The recommended excellent performance, adjustable difficulty, non-cheating AI. Add as many as you wish!",
	['RaptorsAI'] = "This is a PvE game mode, where hordes of alien creatures attack the players. Only add 1 per game.",
}

return {
	GetAiSimpleName = GetAiSimpleName,
	GetPlayableAi = GetPlayableAi,
	simpleAiOrder = simpleAiOrder,
	aiTooltip = aiTooltip
}
