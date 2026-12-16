# arvynd.github.io

Personal blog built with [Zola](https://www.getzola.org/) v0.23.6 and deployed to GitHub Pages.

## Run locally

```sh
zola serve --drafts    # http://127.0.0.1:1111, live reload, shows drafts
zola build             # outputs to public/
```

## Write a post

```sh
./new-post.sh "My post title" tech forecasting
```

This creates `content/blog/my-post-title.md` as a draft and opens it in `$EDITOR`.
Set `draft = false` when it's ready, then commit and push. The site redeploys automatically.

Suggested tags: `tech`, `hobbies`, `views`, plus topic tags like `rust`, `forecasting`, `linux`.

## Layout

```
config.toml              site settings (title, base_url, highlighting)
content/_index.md        home page intro
content/about.md         about page
content/blog/            posts
templates/               HTML templates (Tera 2)
static/style.css         all styling, light and dark mode
.github/workflows/       build and deploy to GitHub Pages
```
