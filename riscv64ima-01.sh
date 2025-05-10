#!/bin/bash
export TOP_DIR="$(cd "$(dirname "$(which "$0")")" ; pwd -P)"

pushd "${TOP_DIR}" > /dev/null 2> /dev/null

./build.sh -s clr+clr.aot+libs+host \
           -c Release \
           -rc Release \
           -arch riscv64 \
           -cross \
           -p:StageOneBuild=true

popd > /dev/null 2> /dev/null


