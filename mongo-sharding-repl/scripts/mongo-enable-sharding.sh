#!/bin/bash


###
# Настройка шардирования коллекции
###

docker compose exec -T mongos_router mongosh --port 27017 <<'EOF'
sh.enableSharding("somedb");
sh.shardCollection("somedb.helloDoc", { "name" : "hashed" } )
EOF
