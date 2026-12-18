# [cb341.dev](https://cb341.dev)

Personal portfolio and blog built with [Jekyll](https://jekyllrb.com/).

## Development

Requires Ruby/Bundler, Node.js 22+, and Chrome 131+.

```sh
bundle install
bin/run     # build and serve at localhost:4000
bin/build   # build the site and article PDFs
```

Both commands install npm dependencies. `bin/run` does not rebuild on changes;
restart it to refresh. Arguments go to `jekyll serve` or `jekyll build`, respectively.
Set `BROWSER_PATH` if Chrome or Chromium is installed in a nonstandard location.

## Writeups

Writeups are maintained and published in [math-writeups](https://github.com/cb341/math-writeups).
Each site build fetches the [published JSON manifest](https://cb341.dev/math-writeups/index.json)
to populate the combined `/writing/` index, homepage, sitemap and RSS feed with
links to the PDFs. The manifest and source URLs are set in `_config.yml`.

`/blog/` serves the same index as `/writing/`, while individual articles keep their `/blog/:slug/`
URLs. Threads remain at `/threads/`.

To preview an unpublished or offline manifest, set `WRITEUPS_MANIFEST_FILE` to
the path of the locally generated `math-writeups/dist/index.json`.

## License

CC-BY-4.0
