local state, treesitter_configs = pcall(require, "nvim-treesitter")
if not state then
  return
end

treesitter_configs.setup {
  install_dir = vim.fn.stdpath('data') .. '/site'
}
treesitter_configs.install({ 'go', 'lua', 'rust', 'tsx', 'typescript', 'ruby', 'vimdoc', 'vim' })
