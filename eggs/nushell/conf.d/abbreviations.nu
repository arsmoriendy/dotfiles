$env.config.abbreviations = {
  sctl: "sudo systemctl"
  la: "ls -al"
  lam: "ls -al | sort-by modified"
  che: "chezmoi"
  ches: "chezmoi --path-style=absolute status . | detect columns -n"
  cheu: "chezmoi --path-style=absolute unmanaged ."
  chema: "chezmoi merge-all ."
  # fzf modified file in current directory and merge it
  chemf: "chezmoi merge (chezmoi --path-style=absolute status . | detect columns -n | get column1 | str join (char newline) | fzf)"
  cherf: "chezmoi re-add (chezmoi --path-style=absolute status . | detect columns -n | get column1 | str join (char newline) | fzf)"
  cheaf: "chezmoi add (chezmoi --path-style=absolute unmanaged . | fzf)"
  ip: "ip -c=always"
  snaproot: 'sudo btrfs subvolume snapshot -r / $"/.btrfs-snapshots/@_$(^date -Iseconds)"'
  subdel: "sudo btrfs subvolume delete"
  less: "less -RIS"
  lg: "lazygit"
  g: "git"
  v: "nvim"
  t: "tmux"
  pn: "pnpm"
  j: "just"
}
