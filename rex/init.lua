-- Managed workstation Rex keybindings
-- Uses Alt (Option) for all Rex multiplexer bindings so AeroSpace can own Cmd
-- without interfering with Rex tabs, panes, splits, or sessions.

-- Tabs
rex.bind("alt+t", "client.tab.new")
rex.bind("alt+shift+w", "client.tab.close")
rex.bind("alt+r", "client.tab.rename")
rex.bind("alt+]", "client.tab.next")
rex.bind("alt+[", "client.tab.previous")

for i = 1, 9 do
  rex.bind("alt+" .. i, "client.tab.goto", { index = i })
end

-- Panes & splits
rex.bind("alt+d", "pane.split.right")
rex.bind("alt+shift+d", "pane.split.down")
rex.bind("alt+w", "pane.close")
rex.bind("alt+z", "pane.zoom")
rex.bind("alt+enter", "pane.zoom")
rex.bind("alt+=", "pane.balance")

-- Pane focus (vim directions)
rex.bind("alt+h", "pane.focus.left")
rex.bind("alt+j", "pane.focus.down")
rex.bind("alt+k", "pane.focus.up")
rex.bind("alt+l", "pane.focus.right")

-- Move panes
rex.bind("alt+shift+h", "pane.move.left")
rex.bind("alt+shift+j", "pane.move.down")
rex.bind("alt+shift+k", "pane.move.up")
rex.bind("alt+shift+l", "pane.move.right")

-- Sessions, agents/activity, palette, find, sidebar, settings
rex.bind("alt+s", "session.switch")
rex.bind("alt+n", "session.new")
rex.bind("alt+shift+]", "session.next")
rex.bind("alt+shift+[", "session.previous")
rex.bind("alt+g", "client.sidebar.filter.focus")
rex.bind("alt+a", "client.sidebar.activity.toggle")
rex.bind("alt+shift+a", "client.sidebar.activity.by_priority")
rex.bind("alt+p", "client.palette.toggle")
rex.bind("alt+f", "client.find.open")
rex.bind("alt+b", "client.sidebar.toggle")
rex.bind("alt+,", "client.settings")

-- Vim-style nav (normal) mode: press Alt+Space to enter, Esc/i/q/Enter to exit
rex.bind("alt+space", "client.mode.enter", { name = "nav" })
rex.bind("nav/escape", "client.mode.exit")
rex.bind("nav/i", "client.mode.exit")
rex.bind("nav/q", "client.mode.exit")
rex.bind("nav/enter", "client.mode.exit")
rex.bind("nav/space", "client.mode.exit")

rex.bind("nav/h", "pane.focus.left")
rex.bind("nav/j", "pane.focus.down")
rex.bind("nav/k", "pane.focus.up")
rex.bind("nav/l", "pane.focus.right")

rex.bind("nav/shift+h", "pane.move.left")
rex.bind("nav/shift+j", "pane.move.down")
rex.bind("nav/shift+k", "pane.move.up")
rex.bind("nav/shift+l", "pane.move.right")

rex.bind("nav/ctrl+h", "pane.resize", { direction = "left" })
rex.bind("nav/ctrl+j", "pane.resize", { direction = "down" })
rex.bind("nav/ctrl+k", "pane.resize", { direction = "up" })
rex.bind("nav/ctrl+l", "pane.resize", { direction = "right" })

rex.bind("nav/d", "pane.split.right")
rex.bind("nav/shift+d", "pane.split.down")
rex.bind("nav/w", "pane.close")
rex.bind("nav/z", "pane.zoom")
rex.bind("nav/=", "pane.balance")
rex.bind("nav/v", "pane.copy_mode.enter")

rex.bind("nav/t", "client.tab.new")
rex.bind("nav/shift+w", "client.tab.close")
rex.bind("nav/r", "client.tab.rename")
rex.bind("nav/]", "client.tab.next")
rex.bind("nav/[", "client.tab.previous")
for i = 1, 9 do
  rex.bind("nav/" .. i, "client.tab.goto", { index = i })
end

rex.bind("nav/s", "session.switch")
rex.bind("nav/n", "session.new")
rex.bind("nav/shift+]", "session.next")
rex.bind("nav/shift+[", "session.previous")
rex.bind("nav/a", "client.sidebar.activity.toggle")
rex.bind("nav/shift+a", "client.sidebar.activity.by_priority")
rex.bind("nav/g", "client.sidebar.filter.focus")
rex.bind("nav/b", "client.sidebar.toggle")
rex.bind("nav/p", "client.palette.toggle")
rex.bind("nav/f", "client.find.open")
rex.bind("nav/,", "client.settings")

-- Custom fzf session/tab picker with live color terminal preview (toggleable centered floating layer)
rex.action{
  name = "session_picker",
  title = "Session Picker (fzf preview)",
  description = "Toggle fuzzy picker for Rex sessions/tabs with live color terminal preview",
  keywords = "session picker fzf preview switch",
  run = function(ctx, args)
    local view = rex.session.view{}
    if view and view.windows then
      for _, win in ipairs(view.windows) do
        if win.window_id == view.active_window_id and win.layers then
          for _, layer in ipairs(win.layers) do
            if layer.kind ~= "tiled" and layer.blocks then
              for _, block in ipairs(layer.blocks) do
                if block.label == "Session Picker" then
                  rex.session.close_layer{ layer_id = layer.layer_id }
                  return
                end
              end
            end
          end
        end
      end
    end

    local picker = (os.getenv("HOME") or "") .. "/.local/bin/rex-picker"
    local _, err = rex.session.new_layer{
      bounds = { 0.1, 0.1, 0.8, 0.75 },
      focus = true,
      layout = rex.layout.block{
        flavor = "com.superlogical.terminal.shell",
        label = "Session Picker",
        options = {
          command = { picker },
        },
      },
    }
    if err ~= nil then error(err, 0) end
  end,
}

rex.bind("alt+shift+s", "session_picker")
rex.bind("nav/shift+s", "session_picker")

-- tmux / Herdr-style Ctrl+a prefix for Vi Copy Mode and scrollback in $EDITOR
rex.bind("ctrl+a>[", "pane.copy_mode.enter")
rex.bind("ctrl+a>v", "pane.copy_mode.enter")
rex.bind("alt+v", "pane.copy_mode.enter")
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

rex.action{
  name = "edit_scrollback",
  title = "Edit Scrollback in Neovim",
  description = "Capture the focused pane's scrollback and open it in Neovim",
  keywords = "scrollback copy nvim editor visual",
  run = function(ctx, args)
    local tmp = string.format("/tmp/rex-scrollback-%d.txt", os.time())
    local r, err = rex.exec({ "sh", "-c", string.format(
      'export PATH="$HOME/.local/bin:/opt/homebrew/bin:$HOME/.local/share/mise/shims:$PATH"; rex capture -s %q -b %q --format=text --trim > %q',
      ctx.session_id or "",
      ctx.block_id or "",
      tmp
    ) })
    if r == nil then error(err, 0) end
    if not r.ok then error(r.stderr, 0) end

    local _, layer_err = rex.session.new_layer{
      bounds = { 0.05, 0.05, 0.9, 0.85 },
      focus = true,
      layout = rex.layout.block{
        flavor = "com.superlogical.terminal.shell",
        label = "Scrollback",
        options = {
          command = { "sh", "-c", string.format(
            'export PATH="$HOME/.local/bin:/opt/homebrew/bin:$HOME/.local/share/mise/shims:$PATH"; "${EDITOR:-nvim}" + %q; rm -f %q',
            tmp,
            tmp
          ) },
        },
      },
    }
    if layer_err ~= nil then error(layer_err, 0) end
  end,
}

rex.bind("ctrl+a>e", "edit_scrollback")
