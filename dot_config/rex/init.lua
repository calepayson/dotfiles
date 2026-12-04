-- Migrated from iTerm2 (com.googlecode.iterm2).

rex.bind("cmd+h", "pane.focus", { direction = "left" })
rex.bind("cmd+l", "pane.focus", { direction = "right" })
rex.bind("cmd+k", "pane.focus", { direction = "up" })
rex.bind("cmd+j", "pane.focus", { direction = "down" })

rex.bind("shift+cmd+h", "pane.move", { direction = "left" })
rex.bind("shift+cmd+l", "pane.move", { direction = "right" })
rex.bind("shift+cmd+k", "pane.move", { direction = "up" })
rex.bind("shift+cmd+j", "pane.move", { direction = "down" })

rex.bind("cmd+;", "session.switch")
