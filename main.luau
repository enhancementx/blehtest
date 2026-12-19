local RAW_BASE = "https://raw.githubusercontent.com/enhancementx/blehtest/main"
local Directory = "spookv4"
local Queue = queue_on_teleport or queueonteleport or (syn and syn.queue_on_teleport)

if Queue and not shared.SpookTeleportQueued then
	shared.SpookTeleportQueued = true
	local Script = string.format(
		'loadstring(game:HttpGet("%s/init.lua", true), "init")()',
		RAW_BASE
	)
	pcall(Queue, Script)
end

if game.GameId == 2619619496 then
	local ok, src = pcall(game.HttpGet, game, RAW_BASE .. "/games/bedwars.luau", true)
	if ok and src then
		loadstring(src)()
	end
end
