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
  -- Start on the lazy.nvim commit lazy-lock.json pins, as every other plugin does.
  local ok, lock = pcall(function()
    return vim.json.decode(table.concat(vim.fn.readfile(vim.fn.stdpath("config") .. "/lazy-lock.json"), "\n"))
  end)
  local commit = ok and type(lock) == "table" and vim.tbl_get(lock, "lazy.nvim", "commit")
  if commit then
    out = vim.fn.system({ "git", "-C", lazypath, "checkout", "--quiet", commit })
    if vim.v.shell_error ~= 0 then
      vim.notify(
        "lazy.nvim stays on its stable tag: could not check out " .. commit .. "\n" .. out,
        vim.log.levels.WARN
      )
    end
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
  -- Looks for plugin updates in the background, at most once an hour, without a message: the start
  -- screen shows how many are waiting.
  checker = { enabled = true, notify = false },
})
