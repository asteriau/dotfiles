hl.config({
    general = {
        col = {
            active_border   = "rgba(4a464499)",
            inactive_border = "rgba(1e1e1e33)",
        },
    },
    misc = {
        background_color = "rgba(151515FF)",
    },
})

hl.window_rule({ -- not sure how to syntax "pin 1"
    match        = { pin = 1 },
    border_color = "rgba(8da3b9AA) rgba(8da3b977)",
})
