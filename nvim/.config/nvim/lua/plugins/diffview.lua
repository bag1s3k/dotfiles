return {
  "sindrets/diffview.nvim",
  opts = function()
    local actions = require("diffview.actions")

    return {
      keymaps = {
        view = {
          { "n", "<leader>mo", actions.conflict_choose("ours"), { desc = "Choose ours" } },
          { "n", "<leader>mt", actions.conflict_choose("theirs"), { desc = "Choose theirs" } },
          { "n", "<leader>mb", actions.conflict_choose("base"), { desc = "Choose base" } },
          { "n", "<leader>ma", actions.conflict_choose("all"), { desc = "Choose all" } },
        },
      },
    }
  end,
}
