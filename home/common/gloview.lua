local border_color = 0xffffffff
local border_size = hl.get_config("general.border_size")

hl.config({
    plugin = {
        gloview = {
            layout = "natural",
            preview_filter = "linear", -- fixes previews on other monitors
            preview_round = hl.get_config("decoration.rounding"),

            hover_border = border_color,
            hover_border_size = border_size,
            select_border = border_color,
            select_border_size = border_size,
            strip_active_border = border_color,
            strip_active_border_size = border_size,
            strip_hover_border = border_color,
            strip_hover_border_size = border_size,

            dynamic_workspaces = 0,
            show_empty = 1,
            autodelete_empty = 0,
        },
    },
})
