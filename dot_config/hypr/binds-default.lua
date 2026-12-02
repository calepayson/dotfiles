local mainMod = "SUPER"

local terminal         = "ghostty"
local browser          = "firefox"
local notes            = "obsidian --ozone-platform-hint=auto"
local document_viewer  = "zathura"
local password_manager = "1password"

local function key(k) return mainMod .. " + " .. k end
local function shiftkey(k) return mainMod .. " + SHIFT + " .. k end

-- Program binds
hl.bind(key("F"),     hl.dsp.exec_cmd(terminal))
hl.bind(key("D"),     hl.dsp.exec_cmd(browser))
hl.bind(key("S"),     hl.dsp.exec_cmd(notes))
hl.bind(key("N"),     hl.dsp.exec_cmd(document_viewer))
hl.bind(key("slash"), hl.dsp.exec_cmd(password_manager))
hl.bind(key("comma"), hl.dsp.exec_cmd('grim -g "$(slurp)" ~/photos/$(date +%Y%m%d_%H%M%S).png'))
hl.bind(key("M"),     hl.dsp.exec_cmd("ghostty -e btop"))
hl.bind(key("A"),     hl.dsp.exec_cmd("anki"))
hl.bind(key("V"),     hl.dsp.window.fullscreen())
hl.bind(key("C"),     hl.dsp.window.close())
hl.bind(key("Z"),     hl.dsp.exit())

-- Move focus / move windows (vim keys)
local dirs = { H = "left", L = "right", K = "up", J = "down" }
for k, dir in pairs(dirs) do
    hl.bind(key(k),      hl.dsp.focus({ direction = dir }))
    hl.bind(shiftkey(k), hl.dsp.window.move({ direction = dir }))
end

-- Workspaces (number row); 0 = workspace 10
for i = 1, 10 do
    local k = tostring(i % 10)
    hl.bind(key(k),      hl.dsp.focus({ workspace = i }))
    hl.bind(shiftkey(k), hl.dsp.window.move({ workspace = i }))
end

-- Mouse binds
hl.bind(key("mouse:272"), hl.dsp.window.drag(),   { mouse = true })
hl.bind(key("mouse:273"), hl.dsp.window.resize(), { mouse = true })

-- Volume and brightness (bindel = locked + repeating)
local le = { locked = true, repeating = true }
hl.bind("XF86AudioRaiseVolume",  hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), le)
hl.bind("XF86AudioLowerVolume",  hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      le)
hl.bind("XF86AudioMute",         hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     le)
hl.bind("XF86AudioMicMute",      hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   le)
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                  le)
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                  le)

-- Media keys (bindl = locked)
local l = { locked = true }
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       l)
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), l)
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   l)
