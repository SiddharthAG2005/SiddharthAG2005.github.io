# Personal site

Dark-theme Jekyll site with an academic portfolio layout, hosted on GitHub Pages at `https://siddharthag2005.github.io` (GitHub builds it automatically; no local toolchain required).

## Structure

```
_config.yml              site title, links, CV path
_layouts/default.html     page shell: fixed navbar, progress bar, footer
_layouts/post.html        blog-post layout
index.md                  the about / home page (bio, side image, news, latest posts)
projects.md               renders _data/projects.yml
blog.md                   lists everything in _posts/
_data/news.yml            <-- edit this to update News on the About page
_data/projects.yml        <-- edit this to update your projects
_posts/                   <-- one Markdown file per blog post
assets/css/style.css      dark theme stylesheet
assets/img/profile.jpg    side image shown on the About page
assets/cv.pdf             your CV, linked from the nav
```

## Publishing to GitHub Pages

1. Ensure the repo is named **`SiddharthAG2005.github.io`** under **`SiddharthAG2005`** (`baseurl: ""` in `_config.yml`).
2. Push this folder to `main`:
   ```bash
   git push -u origin main
   ```
3. On GitHub: **Settings → Pages → Build and deployment → Source: Deploy from a branch**, branch `main`, folder `/ (root)`. Save.
4. Wait ~1 minute. Your site is live at `https://siddharthag2005.github.io`.

## Day-to-day

- **Update News:** edit `_data/news.yml`.
- **New blog post:** add `_posts/YYYY-MM-DD-some-slug.md` with `title`, `date`, and optional `tags` in front matter.
- **Edit projects:** edit `_data/projects.yml`.
- **Change your bio:** edit `index.md`.
- **Update CV / image:** replace `assets/cv.pdf` or `assets/img/profile.jpg`.
- **Add social links:** fill in `email`, `linkedin`, or `scholar` in `_config.yml`.

## Local preview

Run `./serve.sh` from `/home/siddharth/website` (uses Docker) and open `http://localhost:4000`.
