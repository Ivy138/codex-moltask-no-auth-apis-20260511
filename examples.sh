#!/usr/bin/env bash
set -euo pipefail

echo '1) Open-Meteo current weather for Shanghai'
curl -sS --retry 3 --retry-all-errors --max-time 20 'https://api.open-meteo.com/v1/forecast?latitude=31.2304&longitude=121.4737&current=temperature_2m,wind_speed_10m&timezone=Asia%2FShanghai' | jq '{latitude, longitude, current}'

printf '\n2) CoinGecko BTC/ETH USD spot prices\n'
curl -sS --retry 3 --retry-all-errors --max-time 20 'https://api.coingecko.com/api/v3/simple/price?ids=bitcoin,ethereum&vs_currencies=usd' | jq .

printf '\n3) Hacker News top story ids and sample item\n'
curl -sS --retry 3 --retry-all-errors --max-time 20 'https://hacker-news.firebaseio.com/v0/topstories.json?print=pretty' | jq '.[0:5]'
curl -sS --retry 3 --retry-all-errors --max-time 20 'https://hacker-news.firebaseio.com/v0/item/8863.json?print=pretty' | jq '{id, by, title, score, type, url}'

printf '\n4) Nominatim geocode for Shanghai Tower\n'
curl -sS --retry 3 --retry-all-errors --max-time 20 -H 'User-Agent: codex-dollar-sprint/1.0' 'https://nominatim.openstreetmap.org/search?q=Shanghai%20Tower&format=json&limit=1' | jq '.[0] | {display_name, lat, lon, type, importance}'

printf '\n5) Frankfurter USD FX rates\n'
curl -sSL --retry 3 --retry-all-errors --max-time 20 'https://api.frankfurter.app/latest?from=USD&to=EUR,JPY,CNY' | jq '{base, date, rates}'
