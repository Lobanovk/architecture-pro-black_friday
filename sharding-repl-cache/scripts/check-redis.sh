#!/bin/bash


###
# Проверка на производительность
###


for i in 1 2 3 4 5; do
    curl -sS -o /dev/null \
        -w "Запрос $i: HTTP %{http_code}, %{time_total} сек.\n" \
        http://localhost:8080/helloDoc/users
done