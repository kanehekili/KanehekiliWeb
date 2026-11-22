---
title: "Make apt-distupgrade silent"
date: 2026-08-14
params:
  gnote_id: "19f62398-4ce1-406e-aa0d-ebf804fe6604"
---

In order to ensure an update that does not need interaction from a user create an alias in your local .[bashrc](/tech/bashrc/)_aliases:

```
alias forcedist='sudo DEBIAN_FRONTEND=noninteractive apt-get -y -o Dpkg::Options::="--force-confdef" -o Dpkg::Options::="--force-confold" dist-upgrade'
```
