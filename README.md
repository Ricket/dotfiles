# Installation
* Clone the repo into ~/.dotfiles `git clone git@github.com:Ricket/dotfiles.git ~/.dotfiles`
* Symlink the files `ln -s /Users/Ricket/.dotfiles/foo foo`
* After vim is symlinked, run vim and call `:PlugInstall`
* Go into the command-t plugin `cd vim/plugged/command-t/ruby/command-t/ext/command-t`
* Configure and make it `ruby extconf.rb && make`
  * Might need the `ruby-devel` package first (`sudo yum install ruby rubygems ruby-devel`)

## Neovim on Bazzite

* Install Neovim as a user-space CLI with `brew install neovim`.
* Link the configuration with `ln -s ~/.dotfiles/nvim ~/.config/nvim`.
* Link the shell integration with
  `ln -s ~/.dotfiles/bashrc.d/15-neovim.sh ~/.bashrc.d/15-neovim.sh`.
* Start `nvim` and run `:PlugInstall`.
* Command-T's vim-plug hook compiles its native library inside the shared-home
  `dev` Distrobox. That container must exist and provide GCC and Make.
* After plugin updates, run `:checkhealth wincent.commandt` to verify that the
  native library was rebuilt and can be loaded.

# Misc. utilities to install

## Windows
* [Ninite](https://ninite.com/)
* [Greenshot](http://getgreenshot.org/)
* [Ditto](http://ditto-cp.sourceforge.net/)
* [f.lux](https://justgetflux.com/)

## OSX
* BetterTouchTool -- to allow normal scrolling on mouse but natural scrolling on touchpad
* [Muzzle](https://muzzleapp.com/)
* [KeepingYouAwake](https://github.com/newmarcel/KeepingYouAwake)
* [iStat Menus](https://bjango.com/mac/istatmenus/)
* [Clipy](https://github.com/Clipy/Clipy)
* [f.lux](https://justgetflux.com/)
