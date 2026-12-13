return {
  "olimorris/codecompanion.nvim",
  version = "^19.0.0",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  opts = {
    interactions = {
      chat = {
        tools = {
          groups = {
            ["Cronk"] = {
              description = "You're my minion",
              system_prompt = function(group, ctx)
                return string.format("You are a coding agent. The date is %s. The user is on %s.", ctx.date, ctx.os)
              end,
              tools = { "read_file", "edit_file", "run_command" },
              opts = {
                collapse_tools = false,
                ignore_system_prompt = true,
                ignore_tool_system_prompt = true,
              },
            },
          },
        },
      },
    },
  },
}
