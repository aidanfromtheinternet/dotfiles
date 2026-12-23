local S = require("modules.settings")

hl.config({
    general = { layout = "scrolling" },
    scrolling = {
        fullscreen_on_one_column = true,
        column_width             = 0.5,
        focus_fit_method         = 1,
        follow_focus             = true,
    },
})

if not S.auto_fit then return end

local is_browser = {}
for _, class in ipairs(S.browsers) do is_browser[class] = true end

local function auto_fit()
    if hl.get_active_special_workspace() then return end
    local ws = hl.get_active_workspace()
    if not ws then return end

    local count = 0
    for _, w in ipairs(hl.get_windows()) do
        if w.workspace and w.workspace.id == ws.id and not w.floating then
            if is_browser[w.class] then return end
            count = count + 1
        end
    end

    if count == 2 or count == 3 then
        hl.dispatch(hl.dsp.layout("fit all"))
    end
end

local function sleep()
    hl.timer(auto_fit, { timeout = 50, type = "oneshot" })
end

hl.on("window.open", sleep)
hl.on("window.close", sleep)
