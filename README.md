# surajregmi.com

My personal site, built with [Quarto](https://quarto.org) and published to GitHub Pages automatically on every push to `main`.

## Everyday use

**Write a new post**

1. Copy a folder in `posts/`, rename it like `2027-01-15-my-topic`.
2. Edit `index.qmd` inside it: title, date, description, categories, and `image:` (the picture shown on the Blog grid; put the image file in the same folder). Then write in Markdown. Math works with `$...$` and `$$...$$`. Python code blocks run when the site is built.
3. Preview locally: `quarto preview` (opens in your browser, reloads as you save).
4. Publish: `git add . && git commit -m "New post" && git push`. The site updates in about 2 minutes.

Categories are free text, for example `Mathematics`, `Statistics`, `Data Science`. Add new ones freely; the Blog page picks them up.

**Update the CV**: edit `cv/cv.typ`, then run `quarto typst compile cv/cv.typ files/cv.pdf` and commit both files. Typst comes with Quarto, so there is nothing extra to install.

**Add a publication**: edit `publications.qmd`.

**Posts with heavy code**: run `quarto render` locally first and commit the `_freeze/` folder, so the build reuses your results instead of re-running the code. If a post needs a new Python package, add it to `requirements.txt`.

## Files

| File | What it is |
|---|---|
| `_quarto.yml` | Site settings: title, menu, links, theme |
| `index.qmd` | Home / About page |
| `blog.qmd` | Blog listing with categories and search |
| `_journey.qmd` | My journey draft (files starting with `_` aren't published) |
| `cv.qmd` | CV page (shows the PDF) |
| `cv/cv.typ` | CV source |
| `files/cv.pdf` | CV as a PDF, built from `cv/cv.typ` |
| `publications.qmd` | Publications |
| `posts/` | One folder per post |
| `styles.css` | Small style tweaks (optional) |
| `CNAME` | Custom domain |
| `.github/workflows/publish.yml` | Builds and publishes on every push |

## One-time setup (Mac)

```bash
# 1. Tools
brew install --cask quarto
brew install gh
gh auth login            # choose GitHub.com, HTTPS, log in with browser

# 2. Preview locally (optional)
cd path/to/this/folder
python3 -m venv .venv && source .venv/bin/activate
pip install -r requirements.txt
quarto preview

# 3. Create the public repo and push
git init -b main
git add .
git commit -m "First version of my site"
gh repo create surajregmi.com --public --source=. --push
```

Then on GitHub:

1. Repo → **Settings → Pages → Build and deployment → Source: GitHub Actions**.
2. Repo → **Actions** → wait for "Publish site" to turn green (re-run it if it ran before step 1).
3. Your profile (not the repo) → **Settings → Pages → Add a domain** → `surajregmi.com`. GitHub shows a TXT record; add it in Cloudflare (below), then click **Verify**. This stops anyone else from claiming your domain on GitHub.
4. Repo → **Settings → Pages → Custom domain** → `surajregmi.com` → Save.

In Cloudflare → surajregmi.com → **DNS → Records**, add these, all with **Proxy status: DNS only (grey cloud)**:

| Type | Name | Content |
|---|---|---|
| A | `@` | `185.199.108.153` |
| A | `@` | `185.199.109.153` |
| A | `@` | `185.199.110.153` |
| A | `@` | `185.199.111.153` |
| AAAA | `@` | `2606:50c0:8000::153` |
| AAAA | `@` | `2606:50c0:8001::153` |
| AAAA | `@` | `2606:50c0:8002::153` |
| AAAA | `@` | `2606:50c0:8003::153` |
| CNAME | `www` | `suraj1127.github.io` |
| TXT | (from GitHub step 3) | (from GitHub step 3) |

Delete any old A/AAAA/CNAME records for `@` or `www` that Cloudflare added (for example parking records).

Wait 10 to 60 minutes, then in repo → Settings → Pages, tick **Enforce HTTPS** once it's clickable.

**Why grey cloud:** GitHub issues the HTTPS certificate itself and needs to see its own IPs. If you later want Cloudflare's proxy (orange cloud), first wait until HTTPS works, then set Cloudflare **SSL/TLS mode to Full (strict)**; never use "Flexible", which causes redirect loops.
