#!/usr/bin/env bash
set -euo pipefail

root=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
catalog="$root/catalog.yaml"

fail() {
  echo "Invalid catalog: $1" >&2
  exit 1
}

[[ -f $catalog ]] || fail "$catalog not found"
yq '.' "$catalog" >/dev/null
[[ $(yq '.starters | tag' "$catalog") == '!!seq' ]] || fail '"starters" must be a list'

count=$(yq '.starters | length' "$catalog")
for ((i = 0; i < count; i++)); do
  name=$(yq ".starters[$i].name" "$catalog")
  repo=$(yq ".starters[$i].repo" "$catalog")
  version=$(yq ".starters[$i].version" "$catalog")
  type=$(yq ".starters[$i].type" "$catalog")
  description=$(yq ".starters[$i].description" "$catalog")

  [[ $name =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "name \"$name\" must be lowercase kebab-case"
  if [[ ! $repo =~ ^https://github\.com/[A-Za-z0-9-]+/$name$ ]]; then
    fail "$name: repo \"$repo\" must be https://github.com/<owner>/$name"
  fi
  if [[ $version != null && ! $version =~ ^v[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
    fail "$name: version \"$version\" must be vX.Y.Z or null"
  fi
  if [[ $name == *-starter && $type != starter ]] || [[ $name != *-starter && $type != addon ]]; then
    fail "$name: type \"$type\" must be starter for *-starter repos and addon otherwise"
  fi
  if [[ $description == null || ${#description} -lt 10 || ${#description} -gt 120 ]]; then
    fail "$name: description must be 10–120 characters"
  fi

  # Only starters carry these. pik reports them, and tools such as Ferro use them to pick and run one.
  kind=$(yq ".starters[$i].kind" "$catalog")
  language=$(yq ".starters[$i].language" "$catalog")
  install=$(yq ".starters[$i].install" "$catalog")
  dev=$(yq ".starters[$i].dev" "$catalog")
  docker=$(yq ".starters[$i].docker" "$catalog")
  preview=$(yq ".starters[$i].preview" "$catalog")
  if [[ $type == addon ]]; then
    if [[ $kind$language$install$dev$docker$preview != nullnullnullnullnullnull ]]; then
      fail "$name: kind, language, install, dev, docker, and preview are only for starters"
    fi
    continue
  fi
  [[ $kind != null && $name == "$kind"-* ]] || fail "$name: kind \"$kind\" must be the start of the name"
  [[ $language =~ ^(typescript|python|go)$ ]] || fail "$name: language \"$language\" must be typescript, python, or go"
  [[ $install != null && -n $install && $install != *$'\n'* ]] || fail "$name: install must be one command"
  [[ $dev != null && -n $dev && $dev != *$'\n'* ]] || fail "$name: dev must be one command"
  [[ $(yq ".starters[$i].docker | tag" "$catalog") == '!!bool' ]] || fail "$name: docker must be true or false"
  if [[ $preview != null && ! $preview =~ ^https://[^[:space:]]+\.(png|webp)$ ]]; then
    fail "$name: preview must be an https link to a .png or .webp image"
  fi
done

if [[ $(yq '.tools // [] | tag' "$catalog") != '!!seq' ]]; then
  fail '"tools" must be a list'
fi
count=$(yq '.tools // [] | length' "$catalog")
for ((i = 0; i < count; i++)); do
  name=$(yq ".tools[$i].name" "$catalog")
  repo=$(yq ".tools[$i].repo" "$catalog")
  [[ $name =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "tool name \"$name\" must be lowercase kebab-case"
  if [[ ! $repo =~ ^https://github\.com/[A-Za-z0-9-]+/$name$ ]]; then
    fail "$name: repo \"$repo\" must be https://github.com/<owner>/$name"
  fi
done

duplicate=$(yq '(.starters[].name), (.tools // [] | .[].name)' "$catalog" | sort | uniq -d | head -n 1)
[[ -z $duplicate ]] || fail "duplicate name \"$duplicate\""
