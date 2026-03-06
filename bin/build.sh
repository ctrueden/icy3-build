#!/bin/sh

#
# This shell script builds icy3!
#

cd "$(dirname "$0")/.."

prefix=https://gitlab.pasteur.fr/bia/icy

repos="
parent-pom-base
maven-extension-properties
icy
extensions/kernel-extensions
extensions/ezplug
extensions/protocols
extensions/script-manager
extensions/script-manager-gui
extensions/appose
"

# Clone needed repositories.
echo "$repos" | while read repo
do
  test "$repo" || continue
  dir=${repo#*/}
done

# Fetch latest code and build.
echo "$repos" | while read repo
do
  test "$repo" || continue
  dir=${repo#*/}

  test ! -e "$dir/done" || continue

  test -d "$dir" || {
    echo "Cloning $repo..."
    git clone "$prefix/$repo" 2>&1 >>build.log || {
      echo "Failed to clone $repo; skipping."
      continue
    }
  }
  cd "$dir"

  echo "Building $repo..."

  {
    git fetch
    git merge --ff --ff-only 'HEAD@{u}'
    git checkout icy-3.0.0 2>/dev/null
  } 2>&1 >>build.log

  # HACKS ᕦ( ͡° ͜ʖ ͡°)ᕤ
  case "$repo" in
    parent-pom-base)
      test -f pom.xml.old || {
        echo "Tweaking $repo"
        mv pom.xml pom.xml.old
        sed 's;^    <version>3.0.0-a.6</version>$;    <version>3.0.0-a.5</version>;' pom.xml.old > pom.xml
      }
      ;;
  esac

  flags="-Dmaven.resolver.transport=wagon -Dmaven.wagon.http.ssl.insecure=true -Dmaven.wagon.http.ssl.allowall=true -Dscijava.jvm.version=21 -Dmaven.javadoc.skip=true"
  mvn $flags 2>&1 >>build.log && touch "done" || {
    echo
    echo "=== BUILD FAILED ==="
    cat build
    exit 1  # But won't actually exit due to subshell...
  }
  cd - >/dev/null
done
