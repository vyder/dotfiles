#======

# -ENV

# --Editor
export EDITOR="nano"

# --Bind Keys
bindkey -e
bindkey '^[[1;5C' forward-word
bindkey '^[[1;5D' backward-word

# My binaries
export PATH=$HOME/bin:$PATH

local_bin=/usr/local/bin
if [ -d $local_bin ]; then
    export PATH=$local_bin:$PATH
fi

s_bin=/sbin
if [ -d $s_bin ]; then
    export PATH=$PATH:$s_bin
fi

export PATH=$PATH:/usr/sbin
if [ -d /usr/local/sbin ]; then
    export PATH=$PATH:/usr/local/sbin
fi

# Mongodb
export PATH=/usr/local/mongodb/bin:$PATH

# --RBENV
if [ -d $HOME/.rbenv/bin ]; then
    export PATH=$PATH:$HOME/.rbenv/bin
fi
type rbenv > /dev/null
if [ "$?" = "0" ]; then
    eval "$(rbenv init -)"
fi

# --PYENV
type pyenv > /dev/null
if [ "$?" = "0" ]; then
    eval "$(pyenv init -)"
fi

# --JENV
type jenv > /dev/null
if [ "$?" = "0" ]; then
    eval "$(jenv init -)"
fi

# --NODENV
type nodenv > /dev/null
if [ "$?" = "0" ]; then
    eval "$(nodenv init -)"
fi

# --Composer
if [ -d $HOME/.composer/vendor/bin ]; then
    export PATH=$PATH:$HOME/.composer/vendor/bin
fi

# --Aliases
source $ZSH/aliases/colors.zsh
source $ZSH/aliases/git.zsh
source $ZSH/aliases/navigation.zsh
source $ZSH/aliases/util.zsh

#===========

# -OVERRIDES

# Add OS specific config
if [[ $(uname -s | grep -i "Darwin") == "Darwin" ]]; then
    source $ZSH/os/osx.zsh
fi

if [[ $(uname -s | grep -i "Linux") == "Linux" ]]; then
    source $ZSH/os/linux.zsh
fi

# Finally override with host specific config
#
# --------          -----------------------------
# HostName          Expected Host Config Filename
# --------          -----------------------------
# Example.local     Example.zsh
# example.io        example-io.zsh
# example           example.zsh
#
#

# Standardize hostname
host=$(hostname | sed 's/\./-/g' | sed 's/-local$//' )

# Ensure that hostname is not an IP
rx='[a-zA-Z]+'

type scutil > /dev/null
if [[ "$?" = "0" && ! $host =~ $rx  ]]; then
    host="$(scutil --get ComputerName)"
fi

host_config="$ZSH/host/$host.zsh"

# Source config if file exists
if [[ -f $host_config ]]; then
    source $host_config
fi


# bun completions
[ -s "/Users/Vidur/.bun/_bun" ] && source "/Users/Vidur/.bun/_bun"

# bun
export BUN_INSTALL="$HOME/.bun"
export PATH="$BUN_INSTALL/bin:$PATH"

