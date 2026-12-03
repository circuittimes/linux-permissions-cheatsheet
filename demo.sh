#!/usr/bin/env bash
#
# Prints the octal and symbolic mode after each chmod call,
# so you can see what every change does. Runs in a temporary
# directory and removes it at the end.

set -Eeuo pipefail

workdir=$(mktemp -d)
trap 'rm -rf -- "$workdir"' EXIT
cd "$workdir"
umask 022

show() {
  stat -c '%a %A %n' "$1"
}

touch notes.txt deploy.sh
mkdir site shared

echo "# new file with umask 022"
show notes.txt

for mode in 600 640 644 664 700 750 755; do
  chmod "$mode" notes.txt
  show notes.txt
done

echo "# symbolic changes"
chmod 644 deploy.sh
chmod u+x deploy.sh;  show deploy.sh
chmod go-rwx deploy.sh; show deploy.sh
chmod a+r deploy.sh;  show deploy.sh

echo "# directories"
show site
chmod 2775 shared; show shared
chmod 1777 shared; show shared
