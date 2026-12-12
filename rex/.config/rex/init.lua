-- Rex config migrated from tmux, Herdr, Ghostty and iTerm2.
-- Prefix: ` (backtick). Conflicts between tmux and Herdr: Herdr wins.
-- cmd+k keeps Rex's session picker.

-- Send a literal ` to the program (tmux.conf:24)
rex.bind("`>'", "pane.send_key", { key = "`" })

-- Config
rex.bind("`>shift+r", "client.config.reload")             -- tmux.conf:28

-- Tabs
rex.bind("`>c", "client.tab.new")                         -- herdr:29 (tmux:60)
rex.bind("`>space", "client.tab.next")                    -- herdr:31 (tmux:54)
rex.bind("`>n", "client.tab.next")                        -- herdr:31
rex.bind("`>backspace", "client.tab.previous")            -- herdr:33 (tmux:55)
rex.bind("`>1", "client.tab.goto", { index = 1 })         -- herdr:35
rex.bind("`>2", "client.tab.goto", { index = 2 })
rex.bind("`>3", "client.tab.goto", { index = 3 })
rex.bind("`>4", "client.tab.goto", { index = 4 })
rex.bind("`>5", "client.tab.goto", { index = 5 })
rex.bind("`>6", "client.tab.goto", { index = 6 })
rex.bind("`>7", "client.tab.goto", { index = 7 })
rex.bind("`>8", "client.tab.goto", { index = 8 })
rex.bind("`>9", "client.tab.goto", { index = 9 })
rex.bind("`>shift+t", "client.tab.rename")                -- herdr:37
rex.bind("`>,", "client.tab.rename")                      -- herdr:37
rex.bind("`>shift+x", "client.tab.close")                 -- herdr:38
rex.bind("`>shift+7", "client.tab.close")                 -- herdr:38
rex.bind("shift+cmd+left", "client.tab.move", { direction = "backward" }) -- iTerm2
rex.bind("shift+cmd+right", "client.tab.move", { direction = "forward" }) -- iTerm2

-- Panes
rex.bind("`>\\", "pane.split", { direction = "right" })   -- herdr:42 (tmux:59)
rex.bind("`>shift+5", "pane.split", { direction = "right" }) -- herdr:42 (%)
rex.bind("`>-", "pane.split", { direction = "down" })     -- herdr:44 (tmux:58)
rex.bind("`>shift+'", "pane.split", { direction = "down" }) -- herdr:44 (")
rex.bind("`>m", "pane.zoom")                              -- herdr:46 (tmux:62)
rex.bind("`>z", "pane.zoom")                              -- herdr:46
rex.bind("`>x", "pane.close")                             -- herdr:50
rex.bind("`>shift+1", "pane.move_to_new_tab")             -- tmux:66
rex.bind("`>h", "pane.focus", { direction = "left" })     -- herdr:54 (beats tmux:64)
rex.bind("ctrl+alt+h", "pane.focus", { direction = "left" })
rex.bind("`>down", "pane.focus", { direction = "down" })  -- herdr:55
rex.bind("`>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+alt+j", "pane.focus", { direction = "down" })
rex.bind("`>up", "pane.focus", { direction = "up" })      -- herdr:56
rex.bind("`>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+alt+k", "pane.focus", { direction = "up" })
rex.bind("`>right", "pane.focus", { direction = "right" }) -- herdr:57
rex.bind("`>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+alt+l", "pane.focus", { direction = "right" })
rex.bind("`>o", "pane.focus_next")                        -- herdr:58
rex.bind("`>tab", "pane.focus_next")                      -- herdr:58
rex.bind("cmd+left", "pane.focus_previous")               -- iTerm2
rex.bind("cmd+right", "pane.focus_next")                  -- iTerm2
rex.bind("`>ctrl+k", "pane.send_key", { key = "ctrl+k" }) -- tmux:89

-- Copy mode (vim-style keyboard selection)
rex.bind("`>v", "pane.copy_mode.enter")

-- Vim-aware ctrl+h/j/k/l (port of herdr navigate.sh): forward the key to
-- (n)vim/fzf, which calls `rex focus <dir>` at its edges; otherwise focus the
-- neighboring block.
local nav_keys = { left = "ctrl+h", down = "ctrl+j", up = "ctrl+k", right = "ctrl+l" }

local function is_vim_like(name)
  name = (name or ""):lower()
  if name == "fzf" then return true end
  name = (name:gsub("^g", ""):gsub("diff$", ""))
  return name == "view" or name:match("^l?n?vim?x?$") ~= nil
end

rex.action{
  name = "vim_navigate",
  title = "Navigate (vim-aware)",
  args = { direction = "string" },
  run = function(ctx, args)
    local ok, p = pcall(rex.block.call, "com.superlogical.terminal", "process", {})
    local fg = ok and p and p.foreground and p.foreground.name
    if is_vim_like(fg) then
      rex.client.queue("pane.send_key", { key = nav_keys[args.direction] })
    else
      rex.client.queue("pane.focus", { direction = args.direction })
    end
  end,
}
for dir, key in pairs(nav_keys) do
  rex.bind(key, "vim_navigate", { direction = dir })
end

-- Resize (tmux:72-75, bind -r) with a repeat mode
rex.bind("`>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("`>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("`>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("`>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.mode("repeat", { exclusive = true })
rex.bind("`>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

-- Sessions
rex.bind("`>w", "session.switch")                         -- herdr:70
rex.bind("`>ctrl+j", "session.switch")                    -- herdr:70 (tmux:84)
rex.bind("`>shift+w", "session.rename")                   -- herdr:72
rex.bind("`>shift+4", "session.rename")                   -- herdr:72
rex.bind("`>g", "session.switch")                         -- herdr:74
rex.bind("`>f", "session.switch")                         -- herdr:74
rex.bind("`>shift+n", "session.new")                      -- herdr:76
rex.bind("`>shift+c", "session.new")                      -- herdr:76
rex.bind("`>shift+9", "session.previous")                 -- herdr:78
rex.bind("`>shift+0", "session.next")                     -- herdr:79
