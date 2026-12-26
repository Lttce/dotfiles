# レシピの一覧を表示
default:
    @just --list

tmux: (_line 'source-file ~/dotfiles/tmux/tmux.conf' '~/.config/tmux/tmux.conf')

vim: (_line 'source ~/dotfiles/vim/vimrc' '~/.vim/vimrc')

neovim: (_line 'dofile(vim.fn.expand("~/dotfiles/nvim/init.lua"))' '~/.config/nvim/init.lua')

less: (_link '~/dotfiles/less/.lesskey' '~/.lesskey')

# Neovim nightly を /opt に入れる
update_neovim:
    sudo rm -rf /opt/nvim-linux-x86_64
    curl -L https://github.com/neovim/neovim/releases/download/nightly/nvim-linux-x86_64.tar.gz | sudo tar xz -C /opt
    nvim --version | head -1

# 同じ行がなければ追記する
_line line file:
    @mkdir -p {{ parent_directory(file) }}
    @grep -qxF '{{ line }}' {{ file }} 2>/dev/null || echo '{{ line }}' >> {{ file }}

# 同じリンクがなければ作る
_link src dest:
    @mkdir -p {{ parent_directory(dest) }}
    @[ "$(readlink {{ dest }})" = {{ src }} ] || ln -s {{ src }} {{ dest }}
