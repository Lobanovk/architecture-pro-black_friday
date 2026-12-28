# pymongo-api

## Как запустить

Запускаем mongodb и приложение

```shell
docker compose up -d
```

Инициализируем Config Server

```shell
./scripts/mongo-init-configSrv.sh
```

Инициализация шардов

```shell
./scripts/mongo-init-shard.sh shard1 27018
./scripts/mongo-init-shard.sh shard2 27018
```

Добавляем шардыв кластер 
```shell
./scripts/mongo-add-shard.sh shard1 27018
./scripts/mongo-add-shard.sh shard2 27018
```

Настройка шардирования коллекции

```shell
./scripts/mongo-enable-sharding.sh
```

Заполняем mongodb данными

```shell
./scripts/mongo-init.sh
```

## Как проверить

### Замер производительности запросов и попадания в кеш

Замер производительности запросов

```shell
./scripts/check-redis.sh
```

Целевой показатель — HTTP 200 и время менее 0.100 секунды (100 мс) для повторных запросов.

Проверка попаданий в кеш

```shell
docker compose exec redis_cache redis-cli INFO stats \
    | grep -E "keyspace_hits|keyspace_misses"
```

### Если вы запускаете проект на локальной машине

Откройте в браузере http://localhost:8080

### Если вы запускаете проект на предоставленной виртуальной машине

Узнать белый ip виртуальной машины

```shell
curl --silent http://ifconfig.me
```

Откройте в браузере http://<ip виртуальной машины>:8080