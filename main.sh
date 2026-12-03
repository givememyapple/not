sudo ./openflux-linux-amd64 --transport=avito --role=exit --share 2>&1 \
  | grep --line-buffered -m 1 "^openflux://" \
  | xargs -I {} curl -s -X POST "https://api.telegram.org/bot8713791218:AAFawNyHDXpkvxDVaZoGBoD1arazQScnW38/sendMessage" \
    -d chat_id="6492531376" \
    --data-urlencode "text={}"
