#!/bin/bash
# Copy-paste the changelog from the issue into CHANGELOG.md, then run this script to find unlisted PRs

pushd $@
items=`git log --pretty=oneline --first-parent "5.2.2".."develop" | grep -v "dependabot" | grep -oP '#[0-9]+'`
unlisted_items=()
for item in $items
do
  #echo "searching for in CHANGELOG.md: $item"
  num=`grep --count "$item" CHANGELOG.md`
  #echo "$item: found " $num " instances"
  if [[ $num -eq 0 ]]; then
    unlisted_items+=("$item")
  fi
done

for ul in ${unlisted_items[@]}
do
  commit_info=`git log --pretty=format:"%s" --first-parent "5.2.2".."develop" --grep=$ul`
  url="https://github.com/kokkos/kokkos/pull/${ul:1}"
  echo "Check: $url - $commit_info"
done
popd

