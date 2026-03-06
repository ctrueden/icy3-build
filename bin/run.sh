#!/bin/sh

#
# This shell script launches icy3!
#

cd "$(dirname "$0")/.."
java -Xmx8g -jar icy/build/icy/icy.jar "$@"
