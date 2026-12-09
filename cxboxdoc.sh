#!/bin/sh
# Local run of the documentation: takes code snippets from CX-Box/cxbox-code-samples
# (branch from GITHUB_BRANCH, default main), cleans them and starts mkdocs.
#
# mkdocs serve starts right away, reusing snippets left over from the previous run
# (if any) so the docs text is browsable immediately. Fresh snippets are cloned and
# cleaned in the background on the container's own fast storage, then swapped into
# /docs/demo/documentation with a single mv; mkdocs.yml's `watch: [demo]` makes
# mkdocs serve notice the swap and live-reload. A first-ever run (nothing to reuse)
# waits for the snippets, as before, since there is nothing to show yet.
set -e
SAMPLES_REF="${GITHUB_BRANCH:-main}"

refresh_snippets() (
  set -e
  TMP_DIR="$(mktemp -d)"
  trap 'rm -rf "$TMP_DIR"' EXIT

  echo "[snippets] sparse clone of code samples ($SAMPLES_REF)"
  git clone --quiet --depth 1 --filter=blob:none --sparse --branch "$SAMPLES_REF" \
    https://github.com/CX-Box/cxbox-code-samples.git "$TMP_DIR/code-samples"
  git -C "$TMP_DIR/code-samples" sparse-checkout set --cone src/main/java/org/demo/documentation

  echo '[snippets] prepare snippets'
  bash /docs/scripts/prepare-snippets.sh "$TMP_DIR/code-samples" "$TMP_DIR/out"
  chmod -R 777 "$TMP_DIR/out/documentation"

  echo '[snippets] swap in'
  rm -rf /docs/demo/documentation.prev
  [ -d /docs/demo/documentation ] && mv /docs/demo/documentation /docs/demo/documentation.prev
  mv "$TMP_DIR/out/documentation" /docs/demo/documentation
  rm -rf /docs/demo/documentation.prev
  echo '[snippets] ready'
)

if [ -d /docs/demo/documentation ]; then
  echo 'Reusing snippets from the previous run; refreshing them in the background'
  refresh_snippets &
else
  echo 'First run: no cached snippets, waiting for them before starting mkdocs'
  refresh_snippets
fi

echo 'Starting mkdocs'
mkdocs serve --dev-addr=0.0.0.0:8000
