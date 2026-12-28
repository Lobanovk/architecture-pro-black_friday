#!/bin/bash

###
# Инициализируем Шарды
###

SHARD_NAME="$1"
SHARD_PORT="$2"

docker compose exec -T "${SHARD_NAME}-1" mongosh --port "$SHARD_PORT" <<EOF
rs.initiate({
    _id: '${SHARD_NAME}',
    members: [
        {_id: 0, host: '${SHARD_NAME}-1:${SHARD_PORT}'},
        {_id: 1, host: '${SHARD_NAME}-2:${SHARD_PORT}'},
        {_id: 2, host: '${SHARD_NAME}-3:${SHARD_PORT}'}
    ]
})
EOF