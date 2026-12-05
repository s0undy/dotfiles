# dotfiles

Managed by [mise](https://mise.jdx.dev/dotfiles.html).

- `mise.toml` - shared config and `[dotfiles]` map; symlinked to `~/.config/mise/config.toml`.
- `mise.<machine>.toml` - per-machine overlay (`linux`, `wsl`): tools, packages, `machine` var.
- `home/` - sources. `home/config` mirrors `~/.config`; `*.tmpl` are rendered.

## Bootstrap

Homebrew provides all CLI tools (including fish); mise is installed with its
own installer and only manages dotfiles. The only apt packages are brew's
prerequisites.

```sh
sudo apt-get install -y build-essential procps curl file git
NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
curl https://mise.run | sh
git clone https://github.com/s0undy/dotfiles ~/.dotfiles && cd ~/.dotfiles
mise trust
mkdir -p ~/.config/mise
printf 'env = ["linux"]
auto_env = false
' > ~/.config/mise/miserc.toml   # or "wsl"
mise bootstrap --yes
chmod 600 ~/.ssh/config   # git does not track the 0600 mode
```

The post-dotfiles hook runs `brew bundle --no-upgrade` on `~/.config/homebrew/brewfile`.
Then make brew's fish the login shell:

```sh
echo /home/linuxbrew/.linuxbrew/bin/fish | sudo tee -a /etc/shells
chsh -s /home/linuxbrew/.linuxbrew/bin/fish
```

Set git identity in `[vars]` of `mise.toml`, or per host in an untracked `mise.local.toml`.
`mise dotfiles status` shows drift.

## Commit signing

Commits and tags are signed with the SSH key `~/.ssh/id_ecdsa_p384` (set in
`home/gitconfig.tmpl`). The key is not in this repo: copy or generate it on each
machine, load it into the agent (`ssh-add ~/.ssh/id_ecdsa_p384`), and register
the public key on GitHub as both an authentication key and a signing key.
`home/ssh/allowed_signers.tmpl` lists the trusted public keys so
`git log --show-signature` can verify locally; add each machine's key there.
