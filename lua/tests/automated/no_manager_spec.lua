local actions = require "telescope.actions"
local state = require "telescope.state"

-- A picker has no entry manager until its first search starts; keys can arrive before that.
describe("actions on a picker with no entry manager yet", function()
  local bufnr

  before_each(function()
    bufnr = vim.api.nvim_create_buf(false, true)
    state.set_status(bufnr, {
      picker = {
        manager = false,
        max_results = 10,
        sorting_strategy = "ascending",
        set_selection = function()
          error "moved the selection"
        end,
      },
    })
  end)

  after_each(function()
    state.clear_status(bufnr)
    vim.api.nvim_buf_delete(bufnr, { force = true })
  end)

  for _, name in ipairs { "move_to_top", "move_to_middle", "move_to_bottom", "send_to_qflist", "send_to_loclist" } do
    it(name .. " does nothing", function()
      assert.has_no.errors(function()
        actions[name](bufnr)
      end)
    end)
  end
end)
