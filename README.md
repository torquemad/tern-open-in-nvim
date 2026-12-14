# tern-open-in-nvim

A [Tern](https://docs.stencil.so/tern/) plugin: clicking a file link in terminal output (for example `rg` results) opens the file in Neovim, or Vim if you choose it, at the clicked line and column, in a new tab.

Uses Neovim by default. To switch, run **Choose editor for file links** from the command palette and pick `nvim` or `vim`. 

## Install

```sh
tern plugin install github.com/torquemad/tern-open-in-nvim
```

Needs `nvim` (or `vim`) on the login-shell `PATH`


## Use Tern's viewer again

Turn the plugin off in Preferences › Plugins, or add it to `settings.json`:

```json
"plugins_disabled": ["open-in-nvim"]
```

then run **Reload settings** and **Reload plugins** from the command palette.

## Update

```sh
tern plugin install github.com/torquemad/tern-open-in-nvim  --force
```

## Remove

```sh
tern plugin remove open-in-nvim
```
