#!/bin/sh

#
# This shell script builds icy3!
#

prefix=git@gitlab.pasteur.fr:bia/icy
repos="
parent-pom-base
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
  test -d "$dir" || git clone "$prefix/$repo"
done

# Fetch latest code and build.
echo "$repos" | while read repo
do
  test "$repo" || continue
  dir=${repo#*/}
  echo "==> $repo <=="
  test -e "$dir/done" || {
    cd "$dir"
    git fetch
    git merge --ff --ff-only 'HEAD@{u}'
    git checkout icy-3.0.0 2>/dev/null
    flags="-Dmaven.resolver.transport=wagon -Dmaven.wagon.http.ssl.insecure=true -Dmaven.wagon.http.ssl.allowall=true -Dscijava.jvm.version=21 -Dmaven.javadoc.skip=true"
    echo "-- BUILDING --"
    mvn $flags && touch "done" || {
      echo "OH NO"
      exit 1
    }
    cd -
  }
done

# Run icy!

