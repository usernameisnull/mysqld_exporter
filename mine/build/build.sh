#!/usr/bin/env bash

set -e
BASE_PATH='/root/daocloud/mcamel/mysqld_exporter'
BUILD_PATH=${BASE_PATH}/mine/build
BIN_FILE=${BUILD_PATH}/mysqld_exporter_linux

rm -rf ${BIN_FILE}
CGO_ENABLED=0 go build -o ${BIN_FILE} ${BASE_PATH}/mysqld_exporter.go
chmod +x ${BIN_FILE}
cd ${BUILD_PATH}
docker buildx build --push -t 10.6.178.178:5000/mysqld_exporter:mabing0221 .