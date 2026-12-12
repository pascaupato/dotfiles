-- Floating setup for the editor from here: https://github.com/folke/snacks.nvim/discussions/1306
return {
  "folke/snacks.nvim",
  init = function()
    -- Make the picker windows use the regular `Normal` background instead of
    -- `NormalFloat`'s: any SnacksPicker* group whose bg is NormalFloat's gets Normal's.
    local function picker_bg()
      local float = vim.api.nvim_get_hl(0, { name = "NormalFloat", link = false }).bg
      local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false }).bg
      if not float or float == normal then
        return
      end
      for name in pairs(vim.api.nvim_get_hl(0, {})) do
        if name:find("^SnacksPicker") then
          local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
          if hl.bg == float then
            hl.bg = normal
            vim.api.nvim_set_hl(0, name, hl)
          end
        end
      end
    end
    vim.api.nvim_create_autocmd("User", { pattern = "SnacksPickerLoaded", callback = picker_bg })
    vim.api.nvim_create_autocmd("ColorScheme", { callback = vim.schedule_wrap(picker_bg) })
    vim.api.nvim_create_autocmd("FileType", { pattern = "snacks_picker_*", callback = picker_bg })
    -- Multi-line math hides its middle lines with a `conceal_lines` extmark, which
    -- snacks forgets to drop when the placement is hidden (cursor on the equation),
    -- so those lines stayed invisible. Drop it while hidden.
    vim.api.nvim_create_autocmd("User", {
      pattern = "VeryLazy",
      once = true,
      callback = function()
        if vim.fn.has("mac") ~= 1 then
          return
        end
        local P = require("snacks.image.placement")
        local render = P._render
        P._render = function(self, extmarks)
          if self.hidden then
            extmarks = vim.tbl_filter(function(e)
              return not e.conceal_lines
            end, extmarks)
          end
          return render(self, extmarks)
        end
      end,
    })
  end,
  opts = {
    image = {
      enabled = vim.fn.has("mac") == 1, -- kitty graphics + tectonic, Mac only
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
              backdrop = false, -- no dimmed backdrop, keep the regular background visible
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
