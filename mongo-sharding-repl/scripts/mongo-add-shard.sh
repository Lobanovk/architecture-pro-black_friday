#!/bin/bash


###
# Добавление шарда в кластер
###

SHARD_NAME="$1"
SHARD_PORT="$2"

docker compose exec -T mongos_router mongosh --port 27017 <<EOF
sh.addShard("${SHARD_NAME}/${SHARD_NAME}-1:${SHARD_PORT},${SHARD_NAME}-2:${SHARD_PORT},${SHARD_NAME}-3:${SHARD_PORT}")
EOF
