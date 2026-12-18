fish_add_path $HOME/.cargo/bin
fish_add_path $HOME/.pixi/bin
fish_add_path $HOME/.local/bin
fish_add_path $HOME/.bun/bin
fish_add_path $HOME/.opencode/bin
fish_add_path $HOME/.pixi/envs/google-cloud-sdk/bin
fish_add_path $HOME/Documents/packages/fish-shell/install/bin/
fish_add_path $HOME/Documents/packages/nvim-macos-arm64/bin/
fish_add_path $HOME/Documents/packages/air-aarch64-apple-darwin/
fish_add_path /opt/podman/bin
fish_add_path /opt/homebrew/bin

set -gx EDITOR /Users/ss19980/.pixi/bin/hx
#set -gx PAGER /Users/ss19980/.pixi/bin/moor
set -gx MANPAGER nvim +Man!

alias l="eza"

alias torch="kitten ssh -t login.torch.hpc.nyu.edu 'fish -l'"
alias dev="kitten ssh -t login.dev.hpc.nyu.edu 'fish -l'"

alias spack_="source /Users/ss19980/Documents/packages/spack/share/spack/setup-env.fish"
alias s_="source /Users/ss19980/Documents/packages/spack/share/spack/setup-env.fish && spack load llvm"

alias code="/Users/ss19980/Documents/packages/Visual\ Studio\ Code.app/Contents/MacOS/Electron"

source "$HOME/.cargo/env.fish"

set -gx CLOUDSDK_PYTHON "$HOME/.pixi/envs/google-cloud-sdk/bin/python3"
set -gx CLOUDSDK_PYTHON_SITEPACKAGES 1

if status is-interactive
    # Commands to run in interactive sessions can go here
    atuin init fish | source
    zoxide init fish | source

    # mise-en-place
    ~/.local/bin/mise activate fish | source

    # Set up fzf key bindings and kubectl completions
    fzf --fish | source
    kubectl completion fish | source
    #zellij setup --generate-auto-start fish | source
    #starship init fish | source
end

# krew
fish_add_path --append "$HOME/.krew/bin"

# adds alias for "kubectl" to "kubecolor" with completions
function kubectl --wraps kubectl
    command kubecolor $argv
end

# adds alias for "k" to "kubecolor" with completions
function k --wraps kubectl
    command kubecolor $argv
end

# reuse "kubectl" completions on "kubecolor"
function kubecolor --wraps kubectl
    command kubecolor $argv
end

if not contains /opt/homebrew/share/fish/vendor_completions.d $fish_complete_path
    set -a fish_complete_path /opt/homebrew/share/fish/vendor_completions.d
end

# Added by Antigravity CLI installer
source ~/.config/fish/agy.fish # Load Antigravity (agy) LLM gateway env vars

# LLM API key
source ~/.config/fish/llm.fish
