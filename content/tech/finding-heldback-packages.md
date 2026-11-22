---
title: "Finding heldback packages"
date: 2026-09-21
params:
  gnote_id: "015637ff-2120-47eb-9a57-24c19c9f34cf"
---

<span style="font-size:1.3em">pacman</span>

pacman
```
 -Si <package> | grep Version    # version in the repo
pacman -Qi <package> | grep Version    # version installed
```

Or for all ignored packages at once:  
pacman` -Qu`

This lists everything with a newer repo version, and packages in IgnorePkg are still shown, marked with [ignored] at the end of the line. A plain pacman -Syu also prints a warning per ignored package with the old and new version before it lists the rest.

To confirm what you actually froze (and how):  
`grep -E '^(IgnorePkg|IgnoreGroup)' /etc/pacman.conf`

<span style="font-size:1.3em">apt package manager</span>

```
apt-mark showhold                # which packages are on hold
apt list --upgradable              # held ones appear as well, with the new version
apt policy <package>          # Installed vs Candidate version
```

To release it once you have checked the changelog:  
`apt-mark unhold <package>`

If you want to read the upstream fix first:  
`apt changelog <package>`  
shows the candidate's changelog.
