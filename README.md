# pymongo-api

## Как запустить

Перейти в директорию mongo-sharding-repl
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

Добавляем шарды в кластер 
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

### Если вы запускаете проект на локальной машине

Откройте в браузере http://localhost:8080

### Если вы запускаете проект на предоставленной виртуальной машине

Узнать белый ip виртуальной машины

```shell
curl --silent http://ifconfig.me
```

Откройте в браузере http://<ip виртуальной машины>:8080

## Доступные эндпоинты

Список доступных эндпоинтов, swagger http://<ip виртуальной машины>:8080/docs