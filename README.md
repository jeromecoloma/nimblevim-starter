# Nimble Vim starter

This folder is the config for Nimble Vim. It starts lazy.nvim, loads the Nimble Vim plugin, and keeps your own settings in `lua/user/`. Link it as `~/.config/nimble` (or `~/.config/nvim`) and start Nimble Vim with `bin/nv` from the nimblevim checkout. The install steps, the key map and the module list are in the nimblevim README.

## What each file is for

| File | What it does | Who writes it |
| --- | --- | --- |
| `init.lua` | Clones lazy.nvim on the first start, on the commit `lazy-lock.json` pins, then loads Nimble Vim from the folder in `NIMBLEVIM_DEV` (`bin/nv` sets it) and your plugins from `lua/user/plugins/`. Sets Space as the leader. Lets lazy.nvim look for plugin updates once an hour, quietly, for the start screen's count. | you, rarely |
| `nimble.json` | Which modules are on or off and your settings, only where they differ from the defaults. `{}` means all defaults. | Nimble Vim, when you change something in the panel (`,m`) or with `:NimbleOn` and `:NimbleOff`; you may edit it while Nimble Vim is closed |
| `lazy-lock.json` | The version of every plugin. A first start installs these versions; `:Lazy restore` goes back to them. | lazy.nvim, when you run `:Lazy update` |
| `lua/user/options.lua` | Your options and autocmds. Runs after Nimble Vim's options, so yours win. Also the place for highlight changes. | you |
| `lua/user/keys.lua` | Your keys, as a list in the same shape as a module's keys. Set last, so they replace Nimble Vim keys. | you |
| `lua/user/plugins/init.lua` | Your own plugins, as lazy.nvim specs. More files in this folder work too. | you |
| `lua/user/presets.lua` | Your presets for the panel's Presets tab. | you |

Each file in `lua/user/` has an example in a comment.

## Make it your own

Your changes live in this folder, so keep it in a git repository you control:

- **Fork it** on your git host, clone your fork, and link that clone as the config. To take later changes to the starter, pull them from the original into your fork.
- **Or copy it**: copy the folder, run `git init` in it, and commit. You then take changes to the starter by hand. They are rare: most of Nimble Vim lives in the plugin, not here.

Commit `nimble.json` and `lazy-lock.json` along with `lua/user/`, so another machine gets the same modules, settings and plugin versions.

## Where your things go

- An option, such as `vim.opt.relativenumber = false`: `lua/user/options.lua`.
- A key, such as `{ "n", "<leader>xx", "<cmd>echo 'hi'<cr>", desc = "Say hi" }`: `lua/user/keys.lua`. `desc` is required; the panel's Keys tab shows it.
- A plugin Nimble Vim does not ship: a lazy.nvim spec in `lua/user/plugins/`.
- A change to a plugin Nimble Vim ships: a spec with the same name in `lua/user/plugins/`. lazy.nvim merges it with Nimble Vim's. The Intelephense licence example in `lua/user/plugins/init.lua` works this way.
- Colours: `require("nimblevim.theme").add(...)` in `lua/user/options.lua`.
- A set of modules to switch in one go: `lua/user/presets.lua`.
- A whole module of your own: `lua/nimblevim/modules/<group>/<name>.lua` in this folder. See `:help nimblevim-module-format`.

Keep these out of the plugin checkout, so that pulling a Nimble Vim update never clashes with your changes.
