#!/usr/bin/env bash
CMD=$1
shift

if [ "$CMD" = "install" ]; then
    apt-get install -y "$@"
elif [ "$CMD" = "search" ]; then
    apt-cache search "$@"
elif [ "$CMD" = "recommend" ]; then
    echo "AI suggests: gimp, libreoffice, vscode"
else
    echo "Usage: pkgmgr {install|search|recommend}"
fi
