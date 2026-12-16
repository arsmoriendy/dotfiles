return {
  "kristijanhusak/vim-dadbod-ui",
  dependencies = {
    "tpope/vim-dadbod",
    "kristijanhusak/vim-dadbod-completion",
  },
  cmd = {
    "DBUI",
    "DBUIToggle",
    "DBUIAddConnection",
    "DBUIFindBuffer",
  },
  init = function()
    -- Your DBUI configuration
    vim.g.db_ui_use_nerd_fonts = 1

    vim.cmd("highlight NotificationInfo guibg=#3C3836")
    vim.cmd("highlight NotificationWarning guibg=#3C3836 guifg=#FB4934")
    vim.cmd("highlight NotificationError guibg=#3C3836 guifg=#FABD2F")
  end,
}
