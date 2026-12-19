# Nimble Vim starter

The config folder for [Nimble Vim](https://github.com/jeromecoloma/nimblevim), a Neovim setup with flat shortcuts and features you switch on and off in a panel.

## What it is

This folder is the config Nimble Vim starts from. It starts lazy.nvim, which installs the Nimble Vim plugin and the plugins it uses, and it keeps your own settings in `lua/user/`. Nimble Vim itself lives in the plugin; this folder holds what is yours. The key map and the module list are in the [nimblevim README](https://github.com/jeromecoloma/nimblevim).

## Requirements

Neovim 0.11.0 or newer, git, and a [Nerd Font](https://www.nerdfonts.com) (version 3) as your terminal's font. The [nimblevim README](https://github.com/jeromecoloma/nimblevim#requirements) lists the other programs, and which modules need them.

## Install

    mkdir -p ~/.config
    git clone https://github.com/jeromecoloma/nimblevim-starter.git ~/.config/nimble
    NVIM_APPNAME=nimble nvim

Nimble Vim runs beside your normal Neovim config, from `~/.config/nimble`, with its plugins in `~/.local/share/nimble`. The first start downloads lazy.nvim, Nimble Vim and its plugins, on the versions in `lazy-lock.json`. The full steps, with the programs to install first and the `nv` command that lets the panel restart Nimble Vim, are in the [nimblevim README](https://github.com/jeromecoloma/nimblevim#install).

To keep your settings in a repository of your own, fork this repository and clone your fork instead. See [Make it your own](#make-it-your-own).

## Quick start

- `,m` opens the panel: switch modules on and off, change settings, and see in Health what is missing.
- `,k` lists the keys that work now.
- `:help nimblevim` has the reference.

## Configuration

### What each file is for

| File | What it does | Who writes it |
| --- | --- | --- |
| `init.lua` | Clones lazy.nvim on the first start, on the commit `lazy-lock.json` pins, then has it install and load Nimble Vim from GitHub, and your plugins from `lua/user/plugins/`. With `NIMBLEVIM_DEV` set to a nimblevim checkout (the checkout's `bin/nv` sets it), loads Nimble Vim from that checkout instead. Keeps the `lazy-lock.json` pins of plugins that are not installed, such as those of modules that are off, so a plain start leaves the file as it is. Sets Space as the leader. Lets lazy.nvim look for plugin updates once an hour, quietly, for the start screen's count. | you, rarely |
| `nimble.json` | Which modules are on or off and your settings, only where they differ from the defaults. `{}` means all defaults. | Nimble Vim, when you change something in the panel (`,m`) or with `:NimbleOn` and `:NimbleOff`; you may edit it while Nimble Vim is closed |
| `lazy-lock.json` | The version of Nimble Vim and of every plugin. A first start installs these versions; `:Lazy restore` goes back to them. | lazy.nvim, when you run `:Lazy update` |
| `lua/user/options.lua` | Your options and autocmds. Runs after Nimble Vim's options, so yours win. Also the place for highlight changes. | you |
| `lua/user/keys.lua` | Your keys, as a list in the same shape as a module's keys. Set last, so they replace Nimble Vim keys. | you |
| `lua/user/plugins/init.lua` | Your own plugins, as lazy.nvim specs. More files in this folder work too. | you |
| `lua/user/presets.lua` | Your presets for the panel's Presets tab. | you |

Each file in `lua/user/` has an example in a comment.

### Make it your own

Your changes live in this folder, so keep it in a git repository you control:

- **Fork it** on GitHub, and clone your fork as `~/.config/nimble`. To take later changes to the starter, pull them from the original into your fork.
- **Or copy it**: copy the folder, run `git init` in it, and commit. You then take changes to the starter by hand. They are rare: most of Nimble Vim lives in the plugin, not here.

Commit `nimble.json` and `lazy-lock.json` along with `lua/user/`, so another machine gets the same modules, settings and plugin versions.

### Where your things go

- An option, such as `vim.opt.relativenumber = false`: `lua/user/options.lua`.
- A key, such as `{ "n", "<leader>xx", "<cmd>echo 'hi'<cr>", desc = "Say hi" }`: `lua/user/keys.lua`. `desc` is required; the panel's Keys tab shows it.
- A plugin Nimble Vim does not ship: a lazy.nvim spec in `lua/user/plugins/`.
- A change to a plugin Nimble Vim ships: a spec with the same name in `lua/user/plugins/`. lazy.nvim merges it with Nimble Vim's. The Intelephense licence example in `lua/user/plugins/init.lua` works this way.
- Colours: `require("nimblevim.theme").add(...)` in `lua/user/options.lua`.
- A set of modules to switch in one go: `lua/user/presets.lua`.
- A whole module of your own: `lua/nimblevim/modules/<group>/<name>.lua` in this folder. See `:help nimblevim-module-format`.

Keep these out of the plugin's folder, so that a Nimble Vim update never clashes with your changes.

## Contributing

Issues and pull requests are welcome: open them at [https://github.com/jeromecoloma/nimblevim-starter/issues](https://github.com/jeromecoloma/nimblevim-starter/issues) and [https://github.com/jeromecoloma/nimblevim-starter/pulls](https://github.com/jeromecoloma/nimblevim-starter/pulls). Changes to Nimble Vim itself go to [nimblevim](https://github.com/jeromecoloma/nimblevim).

The tests live in nimblevim. Clone it beside this repository (or set `NIMBLEVIM_STARTER` to this folder) and run, from the nimblevim checkout:

    make test
    make test-e2e

## Licence

MIT. See [LICENSE](LICENSE).
