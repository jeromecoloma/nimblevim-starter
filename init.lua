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

vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- lazy.nvim installs Nimble Vim from GitHub, on the commit lazy-lock.json pins. With NIMBLEVIM_DEV set
-- (bin/nv in a nimblevim checkout sets it), it loads from that checkout instead.
local nimblevim = { "jeromecoloma/nimblevim", lazy = false, priority = 10000, opts = {}, import = "nimblevim.plugins" }
local dev = vim.env.NIMBLEVIM_DEV
if dev and dev ~= "" then
  nimblevim.dir = dev
  -- lazy.nvim leaves a plugin loaded from a folder out of lazy-lock.json. Keep Nimble Vim's pin when
  -- it writes the file, as it keeps a disabled plugin's, so the pin survives a :Lazy update here.
  local lock = require("lazy.manage.lock")
  local write = lock.update
  lock.update = function()
    local disabled = require("lazy.core.config").spec.disabled
    local was = disabled.nimblevim
    disabled.nimblevim = was or nimblevim
    local ok, err = pcall(write)
    disabled.nimblevim = was
    if not ok then
      error(err, 0)
    end
  end
end

require("lazy").setup({
  spec = {
    nimblevim,
    { import = "user.plugins" },
  },
  install = { colorscheme = { "habamax" } },
  -- Looks for plugin updates in the background, at most once an hour, without a message: the start
  -- screen shows how many are waiting.
  checker = { enabled = true, notify = false },
})
