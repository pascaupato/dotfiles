-- Floating setup for the editor from here: https://github.com/folke/snacks.nvim/discussions/1306
return {
  "folke/snacks.nvim",
  init = function()
    -- snacks forces inline math to 1 row and adds a fixed +2 cells of width, which
    -- stretches small formulas ($e$, $t$...). Size by the real aspect ratio instead.
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      once = true,
      callback = function()
        local P = require("snacks.image.placement")
        local state = P.state
        P.state = function(self)
          local s = state(self)
          local info = self.img and self.img.info
          if self.opts.inline and self.opts.type == "math" and s.loc.height == 1 and info then
            local t = Snacks.image.terminal.size()
            local aspect = info.size.width / info.dpi.width / (info.size.height / info.dpi.height)
            s.loc.width = math.max(1, math.floor(aspect * t.cell_height / t.cell_width + 0.5))
          end
          return s
        end
      end,
    })
  end,
  opts = {
    image = {
      enabled = true,
      math = {
        latex = { font_size = "normalsize" }, -- default "Large" was too big
      },
    },
    explorer = {
      -- your explorer configuration comes here
      -- or leave it empty to use the default settings
      -- refer to the configuration section below
    },
    dashboard = {
      preset = {
        pick = function(cmd, opts)
          return LazyVim.pick(cmd, opts)()
        end,
        header = [[
    ⠀⠀⠀⠀⠀⠀⢒⣤⠲⠂⠤⣀⠀⠀⠀⠀⢀⡀⠐⢂⠀⠀⠀⠀⠀⠀⣠⣶⣿⣿⡿⣿⡿⣿⣤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⡀⣶⣾⢟⢟⠛⠓⢿⣴⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⡀⣿⣿⡻⠟⠿⣿⣧⡦⣤⣤⣶⣿⠛⠋⠉⠳⠉⠀⠀⣾⣿⣿⢿⠋⠋⠉⠀⣻⣶⣽⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣀⠰⣿⣿⣿⣿⣿⣿⣿⣶⣠⢀⠀⠀⠀⠀⠐⠙⠋⠁⠀⠀⠀⠐⡁⠘⠙⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⣴⣿⡷⠁⠀⠀⠀⠀⠉⠁⠀⠀⠀⡍⠽⠀⠐⠀⠀⣿⣿⠋⠀⣀⠀⠀⠀⠠⢘⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⢠⢫⠭⢻⣿⣿⣿⣿⣿⣟⣿⣿⣛⣿⣽⣯⠛⣀⡷⠛⠛⠿⣿⠀⠀⠀⠀⠀⠈⠀⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⢠⣿⣿⡷⡀⠀⠀⠀⠀⠀⠀⠀⠀⢀⣤⣄⠀⠀⠈⢾⡇⠀⠀⠀⡰⢀⠈⠰⣿⣿⡿⠀⠀⠀⠀⠀⠀⣴⣿⣿⠻⣶⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⡇⠀⡏⣴⡀⢰⠈⣾⣿⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠀⠸⣿⢛⣿⣶⡀⠀⠀⠀⠀⠀⠏⠚⢖⢈⠃⠀⠀⠈⠙⠛⠋⠁⠐⢠⣼⣿⣿⠋⠀⠀⠀⠀⠀⣠⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣷⡀⡇⡉⣱⣶⠀⣿⣿⡇⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠀⠀⠀⠿⠗⠉⠀⠛⠒⠀⠀⠀⢠⣰⡾⠋⠀⠀⠀⠀⠀⠀⠀⣶⠀⣾⣽⠟⠀⠀⠀⠀⣤⣶⣿⣿⣿⣿⣿⣿⣿⡿⠛⣛⠉⠿⣷⣿⣿⣽⣟⣿⣿⣿⣿⣷⣦⡭⠋⠀⠀⣿⣿⠛⠤⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠀⠀⢀⣤⣨⣵⣾⣿⠿⠛⣒⣩⣵⣖⣶⣶⣶⣶⣤⣴⣶⠂⠛⠃⠻⣰⠁⣶⣾⣿⣿⣿⣿⣿⣿⢻⣿⣿⣿⡿⠀⣿⡆⣰⣷⡟⣷⣄⠉⠙⠛⠛⠛⠉⠉⠁⠀⠀⠀⠀⠀⣿⣿⠋⠰⡌⠲⠀⠀⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠄⠛⣿⣿⠟⠀⠀⠐⠃⢉⠛⠛⠛⢉⣉⣉⡛⢟⣿⣟⠀⣿⠀⠛⠃⠃⣿⣿⡿⡿⢿⣿⡿⢋⣾⣿⣿⡿⢀⣿⣿⠑⠁⠀⢀⣺⣿⠿⣿⡄⡠⣴⣶⣶⣤⡀⠀⠀⠀⢀⣾⣿⣿⠁⠀⢻⢱⡞⠃⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠎⠙⣿⠟⠀⠀⠀⠀⠀⠀⣠⣾⣿⡿⣿⠻⣿⣿⣦⠀⣿⢀⠙⠟⢸⠀⣴⣾⣿⣿⣿⣿⣿⠟⣴⣿⠋⠈⣿⣿⠀⢹⣿⠂⣤⡄⢲⠘⣿⢛⣿⣍⠻⣟⣿⣿⡷⠀⣴⣿⣿⣿⠀⠀⠀⠀⡿⣯⣉⠉⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⣅⠉⣿⢭⠀⣀⣀⣤⣶⣿⣿⠟⠚⠛⡈⠊⠁⠻⠿⠈⣿⡀⠿⠟⢸⣿⣤⢉⣙⡃⣴⡌⣰⣿⣿⡷⠘⣿⠗⢸⣿⣿⢠⣿⣿⣟⢿⠀⠙⡍⠋⣉⡿⣿⣶⣴⣿⣿⣿⠟⣷⠀⣀⣀⠀⠀⣿⢩⣬⠉⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠀⣠⣾⢻⢦⠹⣿⣿⡿⢛⡉⠛⠀⣴⣿⣿⢿⡟⡿⠀⠛⠂⣝⢿⠃⢻⣿⣿⣿⠠⣹⠁⣿⣿⣿⠘⣿⣿⠘⢴⣿⠟⣭⣿⣿⣿⣿⣿⡋⣁⢯⢳⣠⠻⠿⠉⠭⠛⠹⠋⣴⠛⠀⠁⢿⣿⣄⠙⠈⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⢸⠃⠀⠀⣀⣻⠉⠿⠀⠉⠀⠀⣾⡿⢛⡄⢬⣽⠑⠦⠀⣭⣌⠉⠻⠦⢨⠉⠁⠈⠁⠀⣿⣿⠛⠘⣿⡖⠸⢀⣶⠀⠛⠓⣿⣿⣿⣿⣿⢰⠉⠀⢼⡝⢁⣭⠉⠉⢀⠿⠀⠾⠀⣴⢆⠉⣿⣿⠈⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠈⡀⠀⡠⢉⡏⠀⠀⠀⠀⠀⣼⡟⠛⠀⠀⠀⠀⠀⠀⠐⠒⢀⠙⠃⠀⠙⠋⡀⠉⠉⠀⣿⣿⣥⠘⠂⠀⠃⠀⠀⠀⠀⠀⠌⣿⣿⣿⣿⣆⠀⠀⠀⠀⠀⠀⠀⣴⠙⣠⠛⠁⠀⠁⠀⠀⠐⣿⣿⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠀⠀⢠⢁⡿⠀⠀⠀⠀⠀⠀⠿⢡⠀⠀⠀⠀⠀⣀⣤⣶⣿⣿⣿⣿⣶⣦⣤⣤⣤⣴⣿⣿⠟⣀⠛⠁⠛⠀⠀⠀⠀⠀⠀⠀⣿⣿⣿⣿⠿⣶⡀⠀⠀⣠⣶⣻⢉⡖⡬⠀⠀⠀⠋⠆⢷⠀⣼⣿⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠊⠀⠘⠀⡮⠄⠀⣠⣴⣿⢿⣿⣿⣿⣶⣴⣽⣿⣿⣿⣟⣽⣿⡿⠻⣿⣿⣿⣷⢿⠿⠋⢽⣶⠀⣀⠛⠀⠀⠀⠀⠀⠀⠀⠀⢀⣿⠿⣿⣿⢿⣿⣿⣿⠏⠿⠈⣛⠋⠀⠀⠀⠀⠀⡐⠀⢀⣾⠟⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠀⠐⠠⠠⡤⣾⠋⠉⠉⠀⠀⠀⠉⠛⠿⠿⠿⠿⠛⠉⠉⠉⠀⠀⠀⠀⠈⠁⠐⠓⣩⠉⠤⠈⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠲⠆⠀⠓⡀⠙⠀⠛⠀⠀⠀⠀⠀⠀⠀⠀⠀⠈⠉⠀⠀⠀⠀⠀⠀⠀⠀⠀
    ⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
]],
       -- stylua: ignore
       ---@type snacks.dashboard.Item[]
       keys = {},
      },
    },
    picker = {
      sources = {
        files = {
          layout = { preset = "default" },
        },
        explorer = {
          actions = {
            bufadd = function(_, item)
              if vim.fn.bufexists(item.file) == 0 then
                local buf = vim.api.nvim_create_buf(true, false)
                vim.api.nvim_buf_set_name(buf, item.file)
                vim.api.nvim_buf_call(buf, vim.cmd.edit)
              end
            end,
            confirm_nofocus = function(picker, item)
              if item.dir then
                picker:action("confirm")
              else
                picker:action("bufadd")
              end
            end,
          },
          win = {
            list = {
              keys = {
                ["l"] = "confirm_nofocus",
                ["L"] = "confirm",
              },
            },
          },
          auto_close = true,
          layout = {
            cycle = true,
            preview = true, ---@diagnostic disable-line: assign-type-mismatch
            layout = {
              box = "horizontal",
              position = "float",
              height = 0.8,
              width = 0.85,
              border = "rounded",
              {
                box = "vertical",
                width = 40,
                min_width = 40,
                { win = "input", height = 1, title = "{title} {live} {flags}", border = "single" },
                { win = "list" },
              },
              { win = "preview", width = 0, border = "left" },
            },
          },
        },
      },
    },
  },
}
