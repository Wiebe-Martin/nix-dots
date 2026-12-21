hl.config({
    input = {
        kb_layout = "eu",
        kb_variant = "",
        kb_model = "",
        kb_options = "caps:escape",
        kb_rules = "",

        follow_mouse = 1,

        sensitivity = 0.35,
        repeat_rate = 35,
        repeat_delay = 250,

        touchpad = {
            natural_scroll = true,
            tap_to_click = false,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})
