# KanehekiliWeb

Source for [kanehekili.de](https://kanehekili.de/) — a [Hugo](https://gohugo.io/) static site using the **PaperMod** theme. The homepage shows one "tile" (card) per project, generated from Markdown files in `content/projects/`.

## Requirements

- Hugo (extended) — check with `hugo version`
- SSH access to the deploy target, host alias `mycloud` (see `~/.ssh/config`)

## Adding a project tile

1. Copy an existing project file as a template:
   ```bash
   cp content/projects/audiocut.md content/projects/mynewproject.md
   ```
2. Edit the front matter:
   ```yaml
   ---
   title: "MyNewProject"
   date: 2026-08-05
   tags: ["Python", "Linux"]
   params:
     repo: "https://github.com/kanehekili/MyNewProject"
     language: "Python"
     stars: 3
   cover:
     image: "images/projects/mynewproject.png"
     alt: "MyNewProject screenshot"
   ---
   Short one-line description of the project.
   ```
3. Add the screenshot referenced by `cover.image` to `static/images/projects/mynewproject.png`.

## Removing a project tile

Delete the project's Markdown file and its screenshot:
```bash
rm content/projects/pdfmaker.md
rm static/images/projects/pdfmaker.png
```
Hugo builds the homepage from whatever files exist in `content/projects/` — nothing else references the file, so deleting it is enough on the content side. Remember to deploy with `--cleanDestinationDir` (see below) so the old generated page is removed from `public/` and the remote server too.

## Changing tile order

Tiles are sorted by `Params.stars` (descending). The sort lives in exactly **one** file — `layouts/_partials/sorted-projects.html`:
```go
{{- $pages := sort (where site.RegularPages "Type" "in" site.Params.mainSections) "Params.stars" "desc" }}
```
Both the homepage grid (`layouts/index.html`) and each project page's prev/next links (`layouts/_partials/post_nav_links.html`) call this same partial, so they always agree — no need to touch more than this one file.

Higher `stars` = shown earlier. To reorder, edit the `stars:` value in a project's front matter relative to the others — it does not have to reflect real GitHub stars, it's just the sort key.

Check current values across all projects:
```bash
grep -H "stars:" content/projects/*.md
```

If you'd rather order tiles manually instead of by a "stars" number, change the sort key in `layouts/_partials/sorted-projects.html` to a dedicated field, e.g.:
```go
{{- $pages := sort (where site.RegularPages "Type" "in" site.Params.mainSections) "Params.weight" "asc" }}
```
and add `weight: 1`, `weight: 2`, … to each project (lower = earlier).

## Key files

| Purpose | Location |
|---|---|
| One tile per project | `content/projects/*.md` |
| Project screenshot for a tile | `static/images/projects/*.png` |
| Tile layout (title, stars, GitHub icon, screenshot) | `layouts/_partials/project-card.html` |
| Tile order (used by homepage AND prev/next links) | `layouts/_partials/sorted-projects.html` |
| Homepage layout | `layouts/index.html` |
| Prev/next links on each project page | `layouts/_partials/post_nav_links.html` |
| Custom CSS | `assets/css/extended/gradient.css` |
| Site-wide settings (menu, homepage intro text, theme) | `hugo.toml` |
| Generated output — **never hand-edit** | `public/` |

## Testing locally

Start the Hugo dev server from the project root:
```bash
hugo server -D
```
Then open **http://localhost:1313**. This live-reloads as you edit content/layouts/CSS.

- `-D` includes drafts (`draft: true` front matter) — drop it to preview exactly what production shows.
- Stop the server with `Ctrl+C`, or if it's running in the background: `pkill -f "hugo server"`.

**Warning:** `hugo server` writes its dev build (with `http://localhost:1313` baked into every URL) into `public/`, overwriting any production build that was there. **Always run `hugo --cleanDestinationDir` again right before deploying**, even if you already built once earlier in the session — never deploy straight after `hugo server` without rebuilding.

## Deploying

Run the deploy script from the project root:
```bash
./deploy.sh             # build + sync to the live server
./deploy.sh --dry-run   # build, then show what WOULD change remotely, without changing anything
```

It rebuilds with `hugo --cleanDestinationDir` and syncs `public/` to the remote web root over SSH (host alias `mycloud`, path `/var/www/kanehekili.de`) with `rsync --delete`, so files removed locally (e.g. a deleted project) are also removed remotely.

It also refuses to run while a `hugo server` process is active — see the caveat below.

Server details: nginx config at `/etc/nginx/sites-available/kanehekili.de` on `mycloud`, TLS via Let's Encrypt/certbot.

### Manual equivalent (what the script does)
```bash
hugo --cleanDestinationDir
rsync -avz --delete public/ mycloud:/var/www/kanehekili.de/
```

## Publishing Tech Page articles from Gnote

Tech Page articles (`content/tech/*.md`) are written as normal [Gnote](https://wiki.gnome.org/Apps/Gnote) notes and published with the `publish-tech` command:

```bash
publish-tech             # convert + build + deploy
publish-tech --dry-run   # convert only, skip build/deploy — inspect content/tech/ before publishing
```

- Tag a note with the Gnote notebook `techpages` to publish it; remove it from that notebook (or delete the note) and re-run to unpublish.
- The script itself lives outside this repo, at `~/bin/publish-tech` (so it's on `PATH` and usable from any directory) — **not** under `tools/` in this project.
- It reads which project/deploy target to use from a config file at `~/.config/publish-tech.ini` (or `$XDG_CONFIG_HOME/publish-tech.ini`):
  ```ini
  [publish-tech]
  project_dir = /home/matze/JWSP/python/KanehekiliWeb
  deploy_target = mycloud:/var/www/kanehekili.de/
  ```
  This keeps the script itself generic (no hardcoded paths/hosts) — see `publish-tech --help` for all config keys and CLI overrides.
