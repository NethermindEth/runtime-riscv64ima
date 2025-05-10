#!/bin/bash
export TOP_DIR="$(cd "$(dirname "$(which "$0")")" ; pwd -P)"

pushd "${TOP_DIR}" > /dev/null 2> /dev/null

./build.sh -s clr.nativeaotruntime+clr.nativeaotlibs+clr.tools+packs \
           -rc Release \
           -cross \
           -os linux \
           -a riscv64 \
           -c Release \
           -p:StageTwoBuild=true

popd > /dev/null 2> /dev/null


