#!/usr/bin/env bash
# Builds and pushes the images referenced by apps' docker-compose.json:
#   apps/<id>/Dockerfile          -> ghcr.io/<owner>/<id>:<version>
#   apps/<id>/terminal/Dockerfile -> ghcr.io/<owner>/<id>-ttyd:<version>
# Usage: scripts/build-app-images.sh [app-id...]   (no arguments = every app)
set -euo pipefail

OWNER="${GITHUB_REPOSITORY_OWNER:?GITHUB_REPOSITORY_OWNER is not set}"
PLATFORMS=linux/amd64,linux/arm64
BUILT=0

build() {
  local context="$1" name="$2"
  [ -f "$context/Dockerfile" ] || return 0
  local image="ghcr.io/$OWNER/$name:$version"
  echo "Building $image from $context"
  docker buildx build --platform "$PLATFORMS" -t "$image" --push "$context"
  BUILT=1
}

apps=("$@")
[ ${#apps[@]} -eq 0 ] && apps=(apps/*/)

for entry in "${apps[@]}"; do
  app_dir="${entry%/}"
  [ -d "$app_dir" ] || app_dir="apps/$app_dir"
  [ -f "$app_dir/config.json" ] || continue
  app_id=$(basename "$app_dir")
  version=$(jq -r '.version' "$app_dir/config.json")

  build "$app_dir" "$app_id"
  build "$app_dir/terminal" "$app_id-ttyd"
done

[ "$BUILT" = "1" ] || echo "No app images to build"
