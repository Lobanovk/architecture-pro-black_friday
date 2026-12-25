# pymongo-api

## Как запустить

Запускаем mongodb и приложение

```shell
docker compose up -d
```

Инициализируем Config Server

```shell
docker exec -it configSrv mongosh --port 27019

> rs.initiate({_id: "config_server", configsvr: true, members: [{_id: 0, host: "configSrv:27019"}]})
> exit()
```

Инициализация шарды

```shell
docker exec -it shard1 mongosh --port 27018

> rs.initiate({_id: "shard1", members: [{ _id: 0, host: "shard1:27018"}]})
> exit()

docker exec -it shard2 mongosh --port 27018
> rs.initiate({_id: "shard2", members: [{ _id: 0, host: "shard2:27018"}]})
> exit()
```

Добавленяем шарды в кластер и 
```shell
docker exec -it mongos_router mongosh --port 27017

> sh.addShard("shard1/shard1:27018")
> sh.addShard("shard2/shard2:27018")

// Настройка шардирования коллекции.

> sh.enableSharding("somedb");
> sh.shardCollection("somedb.helloDoc", { "name" : "hashed" } )
> exit()
```

Заполняем mongodb данными

```shell
./scripts/mongo-init.sh
```

## Как проверить

### Если вы запускаете проект на локальной машине

Откройте в браузере http://localhost:8080

### Если вы запускаете проект на предоставленной виртуальной машине

Узнать белый ip виртуальной машины

```shell
curl --silent http://ifconfig.me
```

Откройте в браузере http://<ip виртуальной машины>:8080