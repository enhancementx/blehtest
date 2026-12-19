if not game:IsLoaded() then
	game.Loaded:Wait()
end

local RAW_BASE = "https://raw.githubusercontent.com/enhancementx/blehtest/main"
local Directory = "spookv4"

local cloneref = cloneref or function(ref) return ref end

local ALL_FILES = {
	"dropdown/gui.json",
	"dropdown/profile.txt",
	"dropdown/sync.json",
	"dropdown/profiles/blatant.json",
	"dropdown/profiles/blatant2.json",
	"dropdown/profiles/closet.json",
	"dropdown/profiles/default.json",
	"dropdown/profiles/legit.json",
	"dropdown/profiles/panic.json",
	"dropdown/profiles/silent.json",
	"ui/spotify.json",
	"ui/assets/dropdown/add.png",
	"ui/assets/dropdown/aim.png",
	"ui/assets/dropdown/aimarrow.png",
	"ui/assets/dropdown/allowedicon.png",
	"ui/assets/dropdown/allowediconmini.png",
	"ui/assets/dropdown/arrowmodule.png",
	"ui/assets/dropdown/backmini.png",
	"ui/assets/dropdown/bind.png",
	"ui/assets/dropdown/bindbkg.png",
	"ui/assets/dropdown/blank.png",
	"ui/assets/dropdown/blatant.png",
	"ui/assets/dropdown/blurnoti.png",
	"ui/assets/dropdown/chams-grid.png",
	"ui/assets/dropdown/chams-hex.png",
	"ui/assets/dropdown/chams-scan.png",
	"ui/assets/dropdown/cheat_switch.png",
	"ui/assets/dropdown/close.png",
	"ui/assets/dropdown/closemini.png",
	"ui/assets/dropdown/closetiny.png",
	"ui/assets/dropdown/colorpreview.png",
	"ui/assets/dropdown/combat.png",
	"ui/assets/dropdown/customtheme.png",
	"ui/assets/dropdown/discord.png",
	"ui/assets/dropdown/downexpand.png",
	"ui/assets/dropdown/downexpandslider.png",
	"ui/assets/dropdown/edit.png",
	"ui/assets/dropdown/empty.png",
	"ui/assets/dropdown/expandarrow.png",
	"ui/assets/dropdown/favoritesicon.png",
	"ui/assets/dropdown/inventory.png",
	"ui/assets/dropdown/legit_atmosphere.png",
	"ui/assets/dropdown/legit_bedalarm.png",
	"ui/assets/dropdown/legit_bedbreakeffect.png",
	"ui/assets/dropdown/legit_breadcrumbs.png",
	"ui/assets/dropdown/legit_bullettracers.png",
	"ui/assets/dropdown/legit_cape.png",
	"ui/assets/dropdown/legit_chinahat.png",
	"ui/assets/dropdown/legit_cleankit.png",
	"ui/assets/dropdown/legit_clock.png",
	"ui/assets/dropdown/legit_compass.png",
	"ui/assets/dropdown/legit_coords.png",
	"ui/assets/dropdown/legit_crosshair.png",
	"ui/assets/dropdown/legit_damageindicator.png",
	"ui/assets/dropdown/legit_disguise.png",
	"ui/assets/dropdown/legit_fflageditor.png",
	"ui/assets/dropdown/legit_fixguis.png",
	"ui/assets/dropdown/legit_fov.png",
	"ui/assets/dropdown/legit_fps.png",
	"ui/assets/dropdown/legit_fpsboost.png",
	"ui/assets/dropdown/legit_fpsunlocker.png",
	"ui/assets/dropdown/legit_hideshield.png",
	"ui/assets/dropdown/legit_hitcolor.png",
	"ui/assets/dropdown/legit_hitfix.png",
	"ui/assets/dropdown/legit_hitsound.png",
	"ui/assets/dropdown/legit_interface.png",
	"ui/assets/dropdown/legit_keybinds.png",
	"ui/assets/dropdown/legit_keystrokes.png",
	"ui/assets/dropdown/legit_killeffect.png",
	"ui/assets/dropdown/legit_killsound.png",
	"ui/assets/dropdown/legit_memory.png",
	"ui/assets/dropdown/legit_mode_icon.png",
	"ui/assets/dropdown/legit_ping.png",
	"ui/assets/dropdown/legit_potionstatus.png",
	"ui/assets/dropdown/legit_reachdisplay.png",
	"ui/assets/dropdown/legit_songbeats.png",
	"ui/assets/dropdown/legit_soundchanger.png",
	"ui/assets/dropdown/legit_speedmeter.png",
	"ui/assets/dropdown/legit_switch.png",
	"ui/assets/dropdown/legit_timechanger.png",
	"ui/assets/dropdown/legit_uicleanup.png",
	"ui/assets/dropdown/legit_viewmodel.png",
	"ui/assets/dropdown/legit_wineffect.png",
	"ui/assets/dropdown/min.png",
	"ui/assets/dropdown/noti_alert.png",
	"ui/assets/dropdown/noti_info.png",
	"ui/assets/dropdown/noti_warning.png",
	"ui/assets/dropdown/notification.png",
	"ui/assets/dropdown/npcs.png",
	"ui/assets/dropdown/overlaydots.png",
	"ui/assets/dropdown/overlays.png",
	"ui/assets/dropdown/overlayslarge.png",
	"ui/assets/dropdown/pin.png",
	"ui/assets/dropdown/players.png",
	"ui/assets/dropdown/profiles.png",
	"ui/assets/dropdown/proxima.json",
	"ui/assets/dropdown/proxima.ttf",
	"ui/assets/dropdown/proximabd.ttf",
	"ui/assets/dropdown/rainbow_1.png",
	"ui/assets/dropdown/rainbow_2.png",
	"ui/assets/dropdown/rainbow_3.png",
	"ui/assets/dropdown/rainbow_4.png",
	"ui/assets/dropdown/range.png",
	"ui/assets/dropdown/rangeindicator.png",
	"ui/assets/dropdown/render.png",
	"ui/assets/dropdown/search.png",
	"ui/assets/dropdown/settingdots.png",
	"ui/assets/dropdown/settings.png",
	"ui/assets/dropdown/spotify.png",
	"ui/assets/dropdown/star.png",
	"ui/assets/dropdown/targetinfo.png",
	"ui/assets/dropdown/textgui.png",
	"ui/assets/dropdown/textguiline.png",
	"ui/assets/dropdown/theme.png",
	"ui/assets/dropdown/utility.png",
	"ui/assets/dropdown/v4.png",
	"ui/assets/dropdown/v4mini.png",
	"ui/assets/dropdown/vape.png",
	"ui/assets/dropdown/vapelogo.png",
	"ui/assets/dropdown/vapelogomini.png",
	"ui/assets/dropdown/world.png",
	"assets/drawing/wedge.png",
}

-- Create all required folders
for _, folder in {
	Directory,
	Directory .. "/games",
	Directory .. "/dropdown",
	Directory .. "/dropdown/profiles",
	Directory .. "/ui",
	Directory .. "/ui/assets",
	Directory .. "/ui/assets/dropdown",
	Directory .. "/ui/assets/compacted",
	Directory .. "/ui/spotify",
	Directory .. "/assets",
	Directory .. "/assets/drawing",
} do
	if not isfolder(folder) then
		makefolder(folder)
	end
end

local pending = 0
local done = Instance.new("BindableEvent")

local function download(path)
	local localPath = Directory .. "/" .. path
	if not isfile(localPath) then
		pending += 1
		task.spawn(function()
			local ok, content = pcall(game.HttpGet, game, RAW_BASE .. "/" .. path, true)
			if ok and content and #content > 0 then
				pcall(writefile, localPath, content)
			end
			pending -= 1
			if pending == 0 then
				done:Fire()
			end
		end)
	end
end

for _, path in ALL_FILES do
	download(path)
end

if pending > 0 then
	done.Event:Wait()
end
done:Destroy()

local ok, bwSrc = pcall(game.HttpGet, game, RAW_BASE .. "/games/bedwars.luau", true)
if ok and bwSrc then
	writefile(Directory .. "/games/bedwars.luau", bwSrc)
end

local ok2, mainSrc = pcall(game.HttpGet, game, RAW_BASE .. "/main.luau", true)
assert(ok2 and mainSrc, "spookv4: failed to fetch main.luau")

return loadstring(mainSrc, "loader")()
