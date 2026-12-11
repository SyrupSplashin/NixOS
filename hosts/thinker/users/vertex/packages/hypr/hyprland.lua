-- Display Configuration
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1,
})

-- Workspace Rules
hl.workspace_rule({ workspace = "1",  monitor = "eDP-1", default = true, persistent = true })
hl.workspace_rule({ workspace = "10", persistent = true })

-- General Configuration
hl.config({
    general = {
        layout = "master",
    },
    input = {
        kb_layout = "us",
        kb_variant = "dvorak",
        follow_mouse = 2,
    },
})