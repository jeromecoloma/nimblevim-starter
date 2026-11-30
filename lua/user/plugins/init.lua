-- Your own plugins, as lazy.nvim specs. Nimble Vim does not touch this folder.
--
-- Intelephense licence: Intelephense reads it by itself from ~/intelephense/licence.txt or
-- ~/.config/intelephense/global/licence.txt. To keep the file somewhere else, add this spec:
--   { "neovim/nvim-lspconfig", opts = { servers = { intelephense = {
--     init_options = { licenceKey = vim.fn.expand("~/somewhere/licence.txt") },
--   } } } },
return {}
