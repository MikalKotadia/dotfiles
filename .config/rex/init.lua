rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>ctrl+r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.mode("lazygit", { exclusive = true })
rex.bind("lazygit/escape", "client.mode.exit")

local function bind_popup(key, name, title, program)
  rex.action{
    name = name,
    title = title,
    run = function(ctx)
      assert(ctx.block_id, "A focused pane is required")
      local process = assert(rex.block.call("com.superlogical.terminal", "process", {}))
      local cwd = process.foreground and process.foreground.cwd
      assert(cwd and cwd ~= "", "Could not read the focused pane's working directory")

      return assert(rex.session.new_layer{
        bounds = { 0.08, 0.08, 0.84, 0.84 },
        focus = true,
        layout = rex.layout.block{
          flavor = "com.superlogical.terminal.shell",
          options = { cwd = cwd, command = { program } },
        },
      })
    end,
  }
  rex.bind("lazygit/" .. key, name)
end

bind_popup("g", "open_lazygit", "Open lazygit", "lazygit")
bind_popup("d", "open_lazydocker", "Open lazydocker", "lazydocker")

rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

rex.bind("ctrl+b>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+b>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+b>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+b>l", "pane.focus", { direction = "right" })

rex.bind("ctrl+b>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+b>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+b>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+b>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })

rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })

rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>ctrl+h", "client.tab.previous")
rex.bind("repeat/ctrl+h", "client.tab.previous")
rex.bind("ctrl+b>ctrl+l", "client.tab.next")
rex.bind("repeat/ctrl+l", "client.tab.next")
for index = 1, 9 do
  rex.bind("ctrl+b>" .. index, "client.tab.goto", { index = index })
end

rex.bind("ctrl+b>ctrl+c", "session.new")
rex.bind("ctrl+b>r", "client.config.reload")
rex.bind("ctrl+b>f", "client.mode.enter", { name = "lazygit", once = true })
rex.bind("ctrl+b>s", "session.switch")
rex.bind("ctrl+b>,", "client.settings")

rex.bind("cmd+c", "pane.copy")
rex.bind("cmd+v", "pane.paste")
