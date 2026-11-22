---
title: "Add a new  PiPy project"
date: 2026-06-21
params:
  gnote_id: "0afe084d-9d80-44d7-b59a-42d12a7e0dc0"
---

  ---  
  Publishing to PyPI

  First time only:  
  1. Create an account at [https://pypi.org](https://pypi.org)  
  2. Create an API token under Account Settings → API tokens  
  3. Install twine: pip install twine  
  4. Save your token in <span class="localpath">~/.pypirc</span>:

```
  [pypi]
  username = __token__
  password = pypi-YOUR-TOKEN-HERE
```

  Every release:  
  1. Run gradle build_all  
  2. Build the wheel and tarball:  
  cd dist/pypi &amp;&amp; python -m build  
  3. Upload:  
  twine upload dist/*

  ---  
  The GitHub Release upload (step 2 for AUR) is the only manual step that ties  
  the two together — the AUR PKGBUILD's source URL points to that release asset  
  for its MD5 check.
