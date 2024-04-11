return {
  {
    "rcarriga/nvim-dap-ui",
    dependencies = {
      "mfussenegger/nvim-dap",
      "nvim-neotest/nvim-nio",
    },
  },
  {
    --"mfussenegger/nvim-dap",
    dir = "~/projects/nvim_lua/plugin/nvim-dap",
    dependencies = {
      "leoluz/nvim-dap-go",
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
    },
    config = function()
      require("dapui").setup()
      require("dap-go").setup()

      local dap, dapui = require("dap"), require("dapui")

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

      dap.adapters.probe_rs = {
        type = "server",
        host = "127.0.0.1",
        port = "${port}",
        executable = {
          command = "probe-rs",
          args = { "dap-server", "--port", "${port}" },
          detached = true,
        },
      }
      dap.adapters.probe_rs_dap_50001 = {
        type = "server",
        host = "127.0.0.1",
        port = 50001,
        options = {
          initialize_timeout_sec = 5,
          disconnect_timeout_sec = 3,
          source_filetype = "rs",
        },
      }

      dap.adapters.lldb = {
        type = "executable",
        command = "/usr/local/bin/lldb-vscode", -- adjust as needed, must be absolute path
        name = "lldb",
      }

      dap.configurations.rust = {
        {
          name = "Launch lldb debugger",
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
        {
          name = "launch with probe-rs",
          type = "probe_rs_dap_50001",
          request = "launch",
          cwd = "${workspaceFolder}",
          chip = "RP2040",
          flashingConfig = {
            flashingEnabled = true,
            haltAfterReset = true,
            formatOptions = {
              format = "elf",
            },
          },
          coreConfigs = {
            {
              coreIndex = 0,
              -- auto populate bin file name
              programBinary = "target/thumbv6m-none-eabi/debug/${fileBasenameNoExtension}",
              -- Let user specify bin name
              -- programBinary = function()
              --   local path = vim.fn.input({
              --     prompt = "Path to elf file: ",
              --     default = "target/thumbv6m-none-eabi/debug/",
              --     completion = "file",
              --   })
              --   return (path and path ~= "") and path or dap.ABORT
              -- end,
            },
          },
          consoleLogLevel = "Console",
        },
        {
          name = "attach to probe-rs",
          type = "probe_rs_dap_50001",
          request = "attach",
          cwd = "${workspaceFolder}",
          chip = "RP2040",
          coreConfigs = {
            {
              coreIndex = 0,
              -- auto populate bin file name
              programBinary = "target/thumbv6m-none-eabi/debug/${fileBasenameNoExtension}",
              -- programBinary = function()
              --   local path = vim.fn.input({
              --     prompt = "Path to elf file: ",
              --     default = "target/thumbv6m-none-eabi/debug/",
              --     completion = "file",
              --   })
              --   return (path and path ~= "") and path or dap.ABORT
              -- end,
            },
          },
          consoleLogLevel = "Console",
        },
      }

      vim.keymap.set("n", "<Leader>dt", ":DapToggleBreakpoint<CR>")
      vim.keymap.set("n", "<Leader>dc", ":DapContinue<CR>")
      vim.keymap.set("n", "<Leader>dx", ":DapTerminate<CR>")
      vim.keymap.set("n", "<Leader>do", ":DapStepOver<CR>")
      vim.keymap.set("n", "<Leader>uo", ":lua require('dapui').open()<CR>")
      vim.keymap.set("n", "<Leader>uc", ":lua require('dapui').close()<CR>")
    end,
  },
}
