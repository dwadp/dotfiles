-- Rex configuration, migrated from tmux, Ghostty, WezTerm and Alacritty.

-- tmux (~/.tmux.conf), prefix ctrl+a
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>m", "pane.zoom")
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })

-- Repeat mode for tmux `bind -r` bindings: ctrl+a then ctrl+r enters, enter or escape leaves
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/m", "pane.zoom")
rex.bind("repeat/h", "pane.focus", { direction = "left" })
rex.bind("repeat/j", "pane.focus", { direction = "down" })
rex.bind("repeat/k", "pane.focus", { direction = "up" })
rex.bind("repeat/l", "pane.focus", { direction = "right" })

-- Alacritty (~/.config/alacritty/alacritty.toml:29)
rex.bind("ctrl+shift+n", "client.window.new")

-- tmux built-in prefix keys, matched to `tmux list-keys -T prefix`.
-- Keys are written unshifted: shift+4 is $, shift+7 is &, and so on (US layout).

-- Windows (Rex tabs)
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
for i = 1, 9 do
  rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>shift+7", "client.tab.close") -- &
rex.bind("ctrl+a>w", "pane.go_to")
rex.bind("ctrl+a>f", "pane.go_to")
-- No prefix, from .tmux.conf (swap-window)
rex.bind("ctrl+shift+left", "client.tab.move.backward")
rex.bind("ctrl+shift+right", "client.tab.move.forward")

-- Panes
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>o", "pane.focus_next")
rex.bind("ctrl+a>;", "client.navigate.back") -- last-pane, but also crosses tabs
rex.bind("ctrl+a>shift+1", "pane.move_to_new_tab") -- !
rex.bind("ctrl+a>shift+[", "pane.move", { direction = "left" }) -- {
rex.bind("ctrl+a>shift+]", "pane.move", { direction = "right" }) -- }
rex.bind("ctrl+a>shift+e", "pane.balance")

-- Arrows focus, ctrl+arrows resize a little, alt+arrows resize more.
-- Rex resizes by percent of the split, tmux by cells.
for _, dir in ipairs({ "left", "right", "up", "down" }) do
  for _, at in ipairs({ "ctrl+a>", "repeat/" }) do
    rex.bind(at .. dir, "pane.focus", { direction = dir })
    rex.bind(at .. "ctrl+" .. dir, "pane.resize", { direction = dir, amount = 1 })
    rex.bind(at .. "alt+" .. dir, "pane.resize", { direction = dir, amount = 5 })
  end
end

-- Copy mode (Rex's own copy mode keys are already vi-style) and paste
rex.bind("ctrl+a>[", "pane.copy_mode.enter")
rex.bind("ctrl+a>v", "pane.copy_mode.enter")
rex.bind("ctrl+a>]", "pane.paste")

-- Sessions
rex.bind("ctrl+a>s", "session.switch")
rex.bind("ctrl+a>shift+4", "session.rename") -- $
rex.bind("ctrl+a>shift+9", "session.previous") -- (
rex.bind("ctrl+a>shift+0", "session.next") -- )

-- Help
rex.bind("ctrl+a>shift+;", "client.palette.toggle") -- :
rex.bind("ctrl+a>shift+/", "client.key_hints.show") -- ?
