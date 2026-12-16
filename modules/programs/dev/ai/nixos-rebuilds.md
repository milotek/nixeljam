# NixOS rebuilds

- Rebuild Milo's NixOS hosts only with `njam rebuild` (or `njam test`), never `nixos-rebuild switch` directly. `njam rebuild` runs `cd ~/.config/nixos && git add . && sudo nixos-rebuild switch --flake .`.
- Without a terminal, feed sudo through a pty: `(sleep 2; printf '<sudo pw>\n'; sleep 900) | script -qec 'njam rebuild' /dev/null`.
- Only exception is the vps: njam there builds nixeljam alone and wipes the tek.rip intranet. Use `cd ~/tek.rip && sudo nixos-rebuild switch --flake ./infra#vps`.
