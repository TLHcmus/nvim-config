-- Core modules, in order. Files in plugin/ are sourced automatically afterwards.
require('config.options') -- first: sets mapleader before any keymap is defined
require('config.pack') -- before the first vim.pack.add(), so build hooks catch installs
require('config.keymaps')
require('config.autocmds')
