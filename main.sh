sudo nohup ./openflux-linux-amd64 --transport=avito --role=exit --share > exit.log 2>&1 &
# 2. Через 3-5 секунд отправляем чистую ссылку в Telegram
curl -s -X POST "https://api.telegram.org/bot8713791218:AAFawNyHDXpkvxDVaZoGBoD1arazQScnW38/sendMessage" \
  -d chat_id="6492531376" \
  --data-urlencode "text=$(grep '^openflux://' exit.log)"
