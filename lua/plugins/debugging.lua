local splitStr = function(inputstr)
  split = "%s"
  local t = {}
  for str in string.gmatch(inputstr, "([^%s]+)") do
    table.insert(t, str)
  end
  return t
end

return {
  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio",
    },
  },
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "leoluz/nvim-dap-go",
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      require("dapui").setup()
      require("dap-go").setup()

      local dap, dapui = require("dap"), require("dapui")
      local os_name = vim.loop.os_uname().sysname
      dap.listeners.before.attach.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.launch.dapui_config = function()
        dapui.open()
      end
      dap.listeners.before.event_terminated.dapui_config = function()
        dapui.close()
      end
      dap.listeners.before.event_exited.dapui_config = function()
        dapui.close()
      end

      dap.adapters.lldb = {
        type = "executable",
        command = "codelldb", -- adjust as needed, must be absolute path
        name = "lldb",
      }

      if os_name == "Linux" then
        dap.adapters.gdb = {
          type = "executable",
          command = "gdb",
          args = { "--interpreter=dap", "--eval-command", "set print pretty on" },
        }
        -- c-lang
        dap.configurations.c = {
          {
            name = "Launch with gdb",
            type = "gdb",
            request = "launch",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            args = {}, -- provide arguments if needed
            cwd = "${workspaceFolder}",
            stopAtBeginningOfMainSubprogram = true,
          },
          {
            name = "Select and attach to process with gdb",
            type = "gdb",
            request = "attach",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            pid = function()
              local name = vim.fn.input("Executable name (filter): ")
              return require("dap.utils").pick_process({ filter = name })
            end,
            cwd = "${workspaceFolder}",
          },
          {
            name = "Attach to gdbserver :1234",
            type = "gdb",
            request = "attach",
            target = "localhost:1234",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            cwd = "${workspaceFolder}",
          },
        }

        -- c3-lang
        dap.configurations.c3 = {
          {
            name = "Launch with gdb",
            type = "gdb",
            request = "launch",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            args = {}, -- provide arguments if needed
            cwd = "${workspaceFolder}",
            stopAtBeginningOfMainSubprogram = true,
          },
        }
      elseif os_name == "Darwin" then
        -- c-lang
        dap.configurations.c = {
          {
            name = "Launch with lldb",
            type = "lldb",
            request = "launch",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            cwd = "${workspaceFolder}",
            stopOnEntry = false,
            args = {},
          },
        }
        -- c3-lang
        dap.configurations.c3 = {
          {
            name = "Launch with lldb",
            type = "lldb",
            request = "launch",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
            end,
            cwd = "${workspaceFolder}",
            stopOnEntry = false,
            args = {},
          },
        }

        -- zig - lang
        -- See this link https://github.com/Calder-Ty/dotfiles/blob/master/files/.config/nvim/lua/calderty/plugins/debugger.lua
        dap.configurations.zig = {
          {
            name = "Run Program",
            type = "lldb",
            request = "launch",
            program = function()
              co = coroutine.running()
              if co then
                cb = function(item)
                  coroutine.resume(co, item)
                end
              end
              cb = vim.schedule_wrap(cb)
              vim.ui.select(vim.fn.glob(vim.fn.getcwd() .. "**/zig-out/**/*", false, true), {
                prompt = "Select executable",
                kind = "file",
              }, cb)
              return coroutine.yield()
            end,
            cwd = "${workspaceFolder}",
            stopOnEntry = false,
            args = function()
              return splitStr(vim.fn.input("Args: "))
            end,
          },
        }

        -- rust - lang
        dap.configurations.rust = {
          {
            name = "Launch file",
            type = "lldb",
            request = "launch",
            program = function()
              return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/target/debug/", "file")
            end,
            cwd = "${workspaceFolder}",
            stopOnEntry = false,
            runInTerminal = true,
            -- for rust symbols
            initCommands = function()
              -- Find out where to look for the pretty printer Python module
              local rustc_sysroot = vim.fn.trim(vim.fn.system("rustc --print sysroot"))

              local script_import = 'command script import "'
                  .. rustc_sysroot
                  .. '/lib/rustlib/etc/lldb_lookup.py"'
              local commands_file = rustc_sysroot .. "/lib/rustlib/etc/lldb_commands"

              local commands = {}
              local file = io.open(commands_file, "r")
              if file then
                for line in file:lines() do
                  table.insert(commands, line)
                end
                file:close()
              end
              table.insert(commands, 1, script_import)

              return commands
            end,
          },
        }
      elseif os_name == "Windows" then
      else
        print("Running on an unknown OS: " .. os_name)
      end

      vim.keymap.set("n", "<Leader>dt", ":DapToggleBreakpoint<CR>")
      vim.keymap.set("n", "<Leader>dc", ":DapContinue<CR>")
      vim.keymap.set("n", "<Leader>dx", ":DapTerminate<CR>")
      vim.keymap.set("n", "<Leader>do", ":DapStepOver<CR>")
      vim.keymap.set("n", "<Leader>uo", ":lua require('dapui').open()<CR>")
      vim.keymap.set("n", "<Leader>uc", ":lua require('dapui').close()<CR>")
    end,
  },
}
