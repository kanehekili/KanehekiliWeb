---
title: "Arch / Manjaro update quirks"
date: 2026-09-16
params:
  gnote_id: "b27eff69-761f-4305-ae7c-cd7a94917c48"
---

<span style="font-size:1.3em"><u>The biggest blunders documented here:</u></span>

<span style="font-size:1.3em">lib32-audit</span>:

sudo pacman -Rdd lib32-audit  
 then update your stuff. Background - that lib went into AUR, but had a back reference. (Manjaro only)

<span style="font-size:1.3em">The infamous invalid pgp message </span>  
(mostly Manjaro, did not observe that at ARch or EndevourOS)

Manjaro - First try

```
sudo pacman -Syy
sudo pacman -S manjaro-keyring archlinux-keyring
```

**IF THAT fails  DO:**

```
sudo rm -rf /etc/pacman.d/gnupg /var/lib/pacman/sync
sudo pacman-key --init 
sudo pacman-key --populate archlinux manjaro 
sudo pacman -Syyu
```

On real Arch Linux do:  
pacman
```
 -Sy archlinux-keyring
Try update
```

Else:

```
sudo rm -rf /etc/pacman.d/gnupg /var/lib/pacman/sync
sudo pacman -S archlinux-keyring && sudo pacman -Syuu
```
