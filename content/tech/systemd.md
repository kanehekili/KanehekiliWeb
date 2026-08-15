---
title: "Systemd"
date: 2024-06-20
params:
  gnote_id: "a1b73348-595b-45de-9c61-c0743d0d4bd4"
---

<span style="font-size:1.3em">Show all running services</span>  
**`systemctl list-units --type=service`**

<span style="font-size:1.3em">Creation of  a failsafe service</span>

[Unit]
```
Description=My App
StartLimitIntervalSec=30
StartLimitBurst=2

[Service]
ExecStart=/usr/local/sbin/my-app.sh
Restart=on-failure
```

The StartLimitBurst=2 and StartLimitIntervalSec=30 settings tell systemd that if the service unsuccessfully tries to restart itself twice within 30 seconds, it should enter a failed state and no longer try to restart.  
hard iron in Service:  
Restart=always  
RestartSec=10 (or more seconds)

<span style="font-size:1.3em">Delay a service:</span>

```
[Service]
ExecStartPre=/bin/sleep 30
```

<span style="font-size:1.3em">Build a timer that runs a script</span>  
[/etc/systemd/system/foo.timer](/etc/systemd/system/foo.timer)

```
[Unit]
Description=Daily autoboot

[Timer]
OnCalendar=*-*-* 06:30:00
Persistent=true

[Install]
WantedBy=timers.target
```

[/etc/systemd/system/foo.service](/etc/systemd/system/foo.service)

```
[Unit]
Description="Reboot device"

[Service]
Type=simple
ExecStart=/usr/bin/systemctl --force reboot
```

<span style="font-size:1.3em">Update changes</span>

**`systemctl daemon-reload`**
