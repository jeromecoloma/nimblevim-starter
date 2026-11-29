local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.uv.fs_stat(lazypath) then
  local out = vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "--branch=stable",
    "https://github.com/folke/lazy.nvim.git",
    lazypath,
  })
  if vim.v.shell_error ~= 0 then
    error("Failed to clone lazy.nvim:\n" .. out)
  end
end
vim.opt.rtp:prepend(lazypath)

-- Nimble Vim has no published repo yet, so it loads from a local checkout.
local dev = vim.env.NIMBLEVIM_DEV
if not dev or dev == "" then
  error("Nimble Vim is not published yet. Start it with bin/nv from a nimblevim checkout, or set NIMBLEVIM_DEV to that checkout.")
end

vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("lazy").setup({
  spec = {
    { dir = dev, name = "nimblevim", lazy = false, priority = 10000, opts = {}, import = "nimblevim.plugins" },
    { import = "user.plugins" },
  },
  install = { colorscheme = { "habamax" } },
})
