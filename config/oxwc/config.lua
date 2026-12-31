local mod = "Mod4"
local alt = "Mod1"
local terminal = "xdg-terminal-exec"
local tags = { "1", "2", "3", "4", "5", "6" }
local bind = oxwc.key.bind

local function command(modifiers, key, cmd, description)
	bind(modifiers, key, oxwc.spawn(cmd), description)
end

local function noctalia(modifiers, key, args, description)
	command(modifiers, key, "noctalia msg " .. args, description)
end

oxwc.set_modkey(mod)
oxwc.set_terminal(terminal)
oxwc.set_tags(tags)
oxwc.set_layout("tiling")
oxwc.layout.set_num_master(1)
oxwc.layout.set_master_factor(0.55)
oxwc.set_floating_position("center")
oxwc.set_focus_follows_mouse(true)
oxwc.set_warp_cursor(false)
oxwc.set_warp_cursor_on_send(false)
oxwc.set_cursor_theme("Bibata-Modern-Ice", 24)

oxwc.border.set_width(1)
oxwc.border.set_focused_color("#ccbeff")
oxwc.border.set_unfocused_color("#745a68")
oxwc.gaps.set(1, 1)
oxwc.gaps.set_smart(false)

oxwc.output.set("eDP-1", { mode = "1920x1200@60", position = { x = 0, y = 0 }, scale = 1 })
oxwc.output.set("HDMI-A-1", { mode = "1920x1200@60" })

oxwc.input.keyboard({ layout = "us", variant = "altgr-intl", options = "lv3:caps_switch" })
oxwc.input.touchpad({ natural_scroll = true })

oxwc.rule.add({ class = "steam", floating = true })
oxwc.rule.add({ app_id = "com.Util", floating = true })

oxwc.autostart({
	"XDG_CURRENT_DESKTOP=oxwc dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP; exec noctalia",
})

bind({ mod }, "Return", oxwc.spawn_terminal(), "Open terminal")
command({ mod }, "B", "xdg-filemanager-exec", "Open file manager")
command({ mod }, "Y", "xdg-browser-exec", "Open browser")
command({ mod }, "R", "wofi-repos", "Open repository launcher")
command({ mod }, "C", [[wl-copy < "$HOME/Documents/PhD/papers/prompt.md"]], "Copy prompt")
noctalia({ mod }, "Space", "panel-toggle launcher", "Toggle launcher")
noctalia({ mod }, "A", "bar-toggle", "Toggle bar")
noctalia({ mod, "Shift" }, "L", "session lock", "Lock session")
noctalia({ mod, alt }, "M", "session logout", "Log out")
noctalia({ mod }, "Comma", "notification-clear-active", "Clear active notification")
noctalia({ mod, "Shift" }, "Comma", "notification-dnd-toggle", "Toggle do not disturb")
noctalia({}, "Print", "screenshot-region", "Capture region")
noctalia({ mod }, "S", "screenshot-region", "Capture region")
noctalia({ mod, "Shift" }, "S", "screenshot-region --save-to-file", "Save region capture")

bind({ mod }, "Q", oxwc.client.kill(), "Close window")
bind({ mod }, "T", oxwc.client.toggle_floating(), "Toggle floating")
bind({ mod }, "F", oxwc.client.toggle_fullscreen(), "Toggle fullscreen")
bind({ mod, "Shift" }, "J", oxwc.layout.cycle(), "Cycle layout")
bind({ mod, "Control" }, "R", oxwc.reload(), "Reload configuration")
bind({ mod, "Shift" }, "Q", oxwc.quit(), "Quit OXWC")

for _, key in ipairs({ "Left", "Up" }) do
	bind({ mod }, key, oxwc.client.focus_stack(-1), "Focus previous window")
end
for _, key in ipairs({ "Right", "Down" }) do
	bind({ mod }, key, oxwc.client.focus_stack(1), "Focus next window")
end
for _, key in ipairs({ "H", "K" }) do
	bind({ mod }, key, oxwc.client.move_stack(-1), "Move window back")
end
for _, key in ipairs({ "J", "L" }) do
	bind({ mod }, key, oxwc.client.move_stack(1), "Move window forward")
end
bind({ alt }, "Tab", oxwc.client.focus_stack(1), "Focus next window")
bind({ mod, "Shift" }, "Left", oxwc.set_master_factor(-5), "Shrink master area")
bind({ mod, "Shift" }, "Right", oxwc.set_master_factor(5), "Grow master area")

for index, tag in ipairs(tags) do
	bind({ mod }, tag, oxwc.tag.view(index - 1), "View tag " .. tag)
	bind({ mod, "Shift" }, tag, oxwc.tag.move_to(index - 1), "Move window to tag " .. tag)
end
bind({ "Control", alt }, "Left", oxwc.tag.view_prev(), "View previous tag")
bind({ "Control", alt }, "Right", oxwc.tag.view_next(), "View next tag")

command({}, "XF86AudioRaiseVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%+", "Raise volume")
command({}, "XF86AudioLowerVolume", "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-", "Lower volume")
command({}, "XF86AudioMute", "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle", "Toggle audio mute")
command({}, "XF86AudioMicMute", "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle", "Toggle microphone mute")
command({}, "XF86MonBrightnessUp", "brightnessctl s +5%", "Raise brightness")
command({}, "XF86MonBrightnessDown", "brightnessctl s 5%-", "Lower brightness")
