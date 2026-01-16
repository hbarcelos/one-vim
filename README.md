# one_dark / one_light for Vim

One is a Vim colorscheme inspired by the Atom One Dark and One Light palettes,
packaged here as `one_dark` and `one_light`.
This repository packages the theme as a Vim colorscheme plus a matching
Lightline theme, with helper scripts for terminal and GTK tweaks.

## Features

- Vim colorschemes: `one_dark`, `one_light`
- Lightline colorschemes: `one_dark`, `one_light`
- Optional Gnome Terminal profile installer
- Optional GTK 3 background tweak

## Installation

Use your favorite plugin manager. The `setup.sh` script ships the terminal
profile helper.

```vimscript
" vim-plug
Plug 'hbarcelos/one-vim', { 'do': './setup.sh' }

" Vundle
Plugin 'hbarcelos/one-vim'
```

## Usage

### Vim colorscheme

```vimscript
colorscheme one_dark
```

Switch to the light variant:

```vimscript
colorscheme one_light
```

### Lightline colorscheme

```vimscript
let g:lightline = {
      \ 'colorscheme': 'one_dark',
      \ }
```

Switch to the light variant:

```vimscript
let g:lightline = {
      \ 'colorscheme': 'one_light',
      \ }
```

## Terminal integration

### Gnome Terminal

Create a `one_dark` or `one_light` terminal profile:

```sh
curl -s https://raw.githubusercontent.com/hbarcelos/one-vim/master/install-scripts/gnome-terminal.sh | bash -s -- "one_dark"
```

Then set the new profile as your default. Use `one_light` if you prefer the
light variant.

### GTK 3

Append a background color tweak for Vim to `~/.config/gtk-3.0/gtk.css`:

```sh
curl -s https://raw.githubusercontent.com/hbarcelos/one-vim/master/install-scripts/gtk3.0.sh | bash -
```

## Uninstall

Remove the plugin from your manager and delete the `one_dark` or `one_light`
terminal profile if you installed it.
