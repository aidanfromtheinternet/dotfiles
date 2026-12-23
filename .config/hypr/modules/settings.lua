-- Values used by more than one module

local S = {
    -- Style
    color_1        = "rgba(33ccffee)",
    color_2        = "rgba(00ff99ee)",
    color_inactive = "rgba(595959aa)",
    color_shadow   = "0xee1a1a1a",
    color_splash   = "0x55ffffff",

    -- Modifier key
    mod = "SUPER",

    -- Programs
    terminal       = "kitty",
    quick_terminal = "kitten quick-access-terminal",
    file_manager   = "dolphin",
    launcher       = "hyprlauncher",

    -- Window management
    auto_fit    = true,
    resize_step = 0.125,

    browsers = { "firefox", "firefox-developer-edition", "librewolf", "zen", "chromium", "google-chrome",
                 "brave-browser", "vivaldi-stable" },
    games    = "^(steam_app.*|gamescope|cs2)$",
}

return S
