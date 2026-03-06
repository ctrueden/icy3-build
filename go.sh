#!/bin/sh

#
# This shell script builds icy3!
#

prefix=git@gitlab.pasteur.fr:bia/icy
repos="
parent-pom-base
libraries/icy-apache-commons
libraries/icy-apache-http
libraries/icy-poi
libraries/icy-batik
libraries/icy-jai
libraries/icy-log4j
libraries/icy-snakeyaml
libraries/icy-ehcache
libraries/icy-flatlaf
libraries/icy-bioformats
libraries/icy-jogamp
libraries/icy-vtk-macos-arm64
libraries/icy-vtk-macos-x64
libraries/icy-vtk-linux-x64
libraries/icy-vtk-windows-x64
libraries/icy-vtk-all
icy
extensions/kernel-extensions
extensions/ezplug
extensions/protocols
"

# Clone needed repositories.
echo "$repos" | while read repo
do
  test "$repo" || continue
  dir=${repo#*/}
  test -d "$dir" || git clone "$prefix/$repo"
done

echo "$repos" | while read repo
do
  test "$repo" || continue
  case "$repo" in
    extensions/*) profile=-Dnull ;;
    libraries/*) profile=-Plibrary ;;
    *) profile=-Pkernel ;;
  esac
  dir=${repo#*/}
  echo "==> $repo"
  test -e "$dir/done" || {
    cd "$dir"
    git fetch
    git merge --ff --ff-only 'HEAD@{u}'
    git checkout icy-3.0.0 2>/dev/null
    git checkout vtk-9.4 2>/dev/null
    echo "==> mvn $profile"
    mvn $profile && touch "done" || {
      echo "OH NO"
      exit 1
    }
    cd -
  }
done

# Install the extensions to .icy folder.
mkdir -p ~/.icy/extensions/org/bioimageanalysis/icy
cd ~/.icy/extensions/org/bioimageanalysis/icy
ln -s ~/code/icy3/kernel-extensions/target/kernel-extension-1.0.0-a.5.jar
ln -s ~/code/icy3/ezplug/target/ezplug-4.0.0-a.5.jar
ln -s ~/code/icy3/protocols/target/protocols-4.0.0-a.5.jar

# Create extensions config file.
cfgFile="$HOME/.icy/extensions/extensions.yaml"
echo '- path: `org/bioimageanalysis/icy/kernel-extension.jar`' > "$cfgFile"
echo '- path: `org/bioimageanalysis/icy/ezplug.jar`' >> "$cfgFile"
echo '- path: `org/bioimageanalysis/icy/protocols.jar`' >> "$cfgFile"

# Run icy!

