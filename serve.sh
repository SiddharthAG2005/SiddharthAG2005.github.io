#!/usr/bin/env bash
# Preview the site locally with no Ruby install — just Docker.
# Usage: ./serve.sh   then open http://localhost:4000
# First run installs the GitHub Pages gem set (~2-3 min); it's cached in a
# Docker volume after that, so later runs start in seconds.
set -e
cd "$(dirname "$0")"

docker run --rm -it \
  -v "$PWD:/site" -w /site \
  -v jekyll_bundle:/usr/local/bundle \
  -p 4000:4000 \
  ruby:3.3 bash -c "
    bundle install &&
    bundle exec jekyll serve --host 0.0.0.0 --livereload --force_polling
  "
