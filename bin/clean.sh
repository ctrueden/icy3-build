#!/bin/sh

#
# This shell script deletes previous build output.
#

cd "$(dirname "$0")/.."
rm -rfv */target/ */done
