---
title: "SSH / rsync cheetSheet"
date: 2026-09-16
params:
  gnote_id: "6601a201-2928-494f-9049-66916917edfb"
---

<span style="font-size:1.3em">Basic</span>  
 ssh user@host

<span style="font-size:1.3em">Copy local -&gt; remote</span>

```
scp /local/file user@dest:/remote/name/dir
scp -rp sourcedirectory user@dest:/path
```

<span style="font-size:1.3em">Copy remote -&gt; local</span>

```
scp user@dest:/remote/name/dir/file /local/dir
scp -rp user@dest:/dir /local/dir
```

<span style="font-size:1.3em">RSync</span><span style="font-size:1.3em"> alternative: (n= dry run)</span>  
rsync` -avn --progress local/dir/ /remote/dir  (check the slashes)`
