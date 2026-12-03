#!/bin/sh
# Builds the static site that Vercel serves: the app (web/) at the root, lessons under /content.
# Cloud sync is optional: set SUPABASE_URL and SUPABASE_PUBLISHABLE_KEY in the Vercel project's
# environment variables (publishable key only, never the service_role key).
set -eu
rm -rf public && mkdir -p public
cp -r web/. public/
cp -r content public/content && find public/content -name '*.md' -delete
if [ -n "${SUPABASE_URL:-}" ] && [ -n "${SUPABASE_PUBLISHABLE_KEY:-}" ]; then
  printf 'window.MIND30_CLOUD = { url: "%s", key: "%s" };\n' "$SUPABASE_URL" "$SUPABASE_PUBLISHABLE_KEY" > public/config.js
elif [ ! -f public/config.js ]; then
  echo 'window.MIND30_CLOUD = null; // no cloud sync configured: progress stays on this device' > public/config.js
fi
echo "Built public/ for Vercel"
