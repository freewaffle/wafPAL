#!/usr/bin/bash
# Piximake for WafPAL
# Version 2

pixic=./pixilang/linux_x64

clean() {
    echo "-> removing boot.pixicode"
    rm -v boot.pixicode
}

compile() {
    echo "-> running gpp"
    ./gpp -C -o boot.pixi wafpal.pixi
    if [ $? -ne 0 ]; then
        echo "!! gpp failed"
        exit 1
    fi

    echo "-> compiling boot.pixi via Pixilang"
    $pixic -cfg "nowin" -c boot.pixi
    if [ ! -f boot.pixicode ]; then
        echo "!! compilation failed"
        exit 1
    fi
}

if [ -f boot.pixicode ]; then
    clean
fi

compile

echo "-> compilation succeed"

# is additional command provided?
if [ -n "$1" ]; then
    if test $1 == "run"; then
        echo "-> starting boot.pixicode"
        $pixic boot.pixicode
        exit
    fi

    echo "!! unrecognized command '$1'"
fi
