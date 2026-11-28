-- Clear screen: plain Ctrl+L moves focus instead, so mirror tmux and send it
-- through the prefix. A fast Ctrl+A then L can report the second key with Ctrl
-- still held, so bind that form too.
rex.bind("ctrl+a>ctrl+l", "pane.send_key", { key = "ctrl+l" })

rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>shift+z", "pane.float")

rex.bind("cmd+s", "sessionizer")
rex.bind("ctrl+a>ctrl+t", "sessionizer")
rex.bind("ctrl+a>ctrl+k", "session.close")
rex.bind("ctrl+a>ctrl+s", "session.switch")
