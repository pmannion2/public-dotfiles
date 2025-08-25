return {
  -- Seamless navigation between tmux panes and vim windows
  {
    "christoomey/vim-tmux-navigator",
    cmd = {
      "TmuxNavigateLeft",
      "TmuxNavigateDown",
      "TmuxNavigateUp",
      "TmuxNavigateRight",
      "TmuxNavigatePrevious",
    },
    keys = {
      { "<c-h>", "<cmd>TmuxNavigateLeft<cr>" },
      { "<c-j>", "<cmd>TmuxNavigateDown<cr>" },
      { "<c-k>", "<cmd>TmuxNavigateUp<cr>" },
      { "<c-l>", "<cmd>TmuxNavigateRight<cr>" },
      { "<c-\\>", "<cmd>TmuxNavigatePrevious<cr>" },
    },
    config = function()
      -- Disable default mappings if you want to use custom ones
      vim.g.tmux_navigator_no_mappings = 0
      
      -- Write all buffers before navigating from Vim to tmux pane
      vim.g.tmux_navigator_save_on_switch = 2
      
      -- Disable wrapping when navigating to the next/previous pane
      vim.g.tmux_navigator_wrap_around = 1
      
      -- Preserve zoom when switching panes
      vim.g.tmux_navigator_preserve_zoom = 1
    end,
  },

  -- tmux.nvim for better tmux integration
  {
    "aserowy/tmux.nvim",
    keys = {
      { "<leader>tr", "<cmd>lua require('tmux').resize()<cr>", desc = "Tmux resize mode" },
      { "<leader>ts", "<cmd>lua require('tmux').switch_session()<cr>", desc = "Switch tmux session" },
      { "<leader>tw", "<cmd>lua require('tmux').switch_window()<cr>", desc = "Switch tmux window" },
    },
    opts = {
      copy_sync = {
        enable = true,
        ignore_buffers = { empty = false },
        redirect_to_clipboard = false,
        register_offset = 0,
        sync_clipboard = true,
        sync_registers = true,
        sync_deletes = true,
        sync_unnamed = true,
      },
      navigation = {
        cycle_navigation = true,
        enable_default_keybindings = false, -- We use vim-tmux-navigator
      },
      resize = {
        enable_default_keybindings = true,
        resize_step_x = 2,
        resize_step_y = 2,
      },
    },
  },
}
