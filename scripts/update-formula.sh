#!/usr/bin/env bash
set -euo pipefail

update_formula() {
    local repo="$1"
    local formula="$2"
    local latest current url sha

    latest="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
    if [[ -z "$latest" ]]; then
        echo "could not determine the latest release for $repo"
        return 1
    fi

    current="$(sed -n 's|.*/tags/\([^/]*\)\.tar\.gz.*|\1|p' "$formula" | head -n 1)"
    if [[ "$latest" == "$current" ]]; then
        echo "$(basename "$formula" .rb) is already at $latest"
        return 0
    fi

    url="https://github.com/${repo}/archive/refs/tags/${latest}.tar.gz"
    sha="$(curl -fsSL "$url" | sha256sum | awk '{print $1}')"

    perl -0pi -e "s{url \"[^\"]+\"}{url \"$url\"}; s{sha256 \"[a-f0-9]+\"}{sha256 \"$sha\"}" "$formula"
    echo "updated $(basename "$formula" .rb) to $latest"
}

update_release_asset_formula() {
    local repo="$1"
    local formula="$2"
    local asset_name="$3"
    local latest current url sha

    latest="$(gh release view --repo "$repo" --json tagName --jq .tagName)"
    if [[ -z "$latest" ]]; then
        echo "could not determine the latest release for $repo"
        return 1
    fi

    current="$(sed -n 's|.*/releases/download/\([^/]*\)/.*|\1|p' "$formula" | head -n 1)"
    if [[ "$latest" == "$current" ]]; then
        echo "$(basename "$formula" .rb) is already at $latest"
        return 0
    fi

    url="https://github.com/${repo}/releases/download/${latest}/${asset_name}-${latest}.tgz"
    sha="$(curl -fsSL "$url" | sha256sum | awk '{print $1}')"

    perl -0pi -e "s{url \"[^\"]+\"}{url \"$url\"}; s{sha256 \"[a-f0-9]+\"}{sha256 \"$sha\"}" "$formula"
    echo "updated $(basename "$formula" .rb) to $latest"
}

update_formula ryanpcmcquen/flint Formula/flint-ai.rb
update_formula ryanpcmcquen/alleyuup Formula/alleyuup.rb
update_release_asset_formula ryanpcmcquen/scribe Formula/scribe.rb scribe

git add Formula
if git diff --cached --quiet; then
    echo "formulas already up to date"
    exit 0
fi

git config user.name "github-actions[bot]"
git config user.email "41898282+github-actions[bot]@users.noreply.github.com"
git commit -m "Update formulas"
git push
