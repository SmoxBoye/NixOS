local function window_rule(rule)
  hl.window_rule(rule)
end

window_rule({ match = { class = "rofi" }, float = true })
window_rule({ match = { class = "swaync" }, float = true })
window_rule({ match = { class = "xdg-desktop-portal-gtk" }, float = true })
window_rule({ match = { class = "solaar" }, float = true })
window_rule({ match = { class = "steam_app_2739990" }, float = true }) -- Mahjong Soul

-- window_rule({ match = { class = "^steam_app_%d+$" }, tag = "+games" })
-- window_rule({ match = { tag = "games*" }, confine_pointer = true})

return true
