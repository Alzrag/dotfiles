return {
  "nvim-treesitter/nvim-treesitter",
  build = ":TSUpdate",
  opts = {
    ensure_installed = { "c_sharp", "lua", "vim", "vimdoc" },
    highlight = { enable = true },
  },
}
