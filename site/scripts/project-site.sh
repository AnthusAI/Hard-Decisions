#!/usr/bin/env bash
# Runs Papyrus over the staged static directory. Usage: project-site.sh CONTENT_DIR STATIC_DIR OUT_DIR
# The production origin comes from web/projection.json (site.productionUrl); set PAPYRUS_SITE_PUBLIC_URL to build for
# another origin, which Papyrus then treats as a non-production site (noindex, its own canonical URLs).
set -euo pipefail
source "$(dirname "${BASH_SOURCE[0]}")/markus-environment.sh"
# papyrus.site_build is Papyrus's entry point for unattended site builds (Papyrus 6+).
# The site has no knowledge pages, so the task gets an empty knowledge directory.
knowledge_dir="$site_root/.build/knowledge"
mkdir -p "$knowledge_dir"
"$(dirname "$papyrus_bin")/python" -m papyrus.site_build project-fixture --from-dir "$1" --static-dir "$2" --knowledge-dir "$knowledge_dir" --out "$3"
