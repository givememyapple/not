killall -9 openflux-linux-amd64
rm -f cookies-cupsonline.json exit.log
echo -n "clean_key_2026_cupsonline_999" > /root/key.txt

nohup ./openflux-linux-amd64 --role=exit --mode=l4 --transport=cupsonline \
  --encryption-key-file=/root/key.txt \
  --session-context="cupsonline" > exit.log 2>&1 &

sleep 5

curl -s -X POST "https://api.telegram.org/bot8713791218:AAFawNyHDXpkvxDVaZoGBoD1arazQScnW38/sendMessage" \
  -d chat_id="6492531376" \
  --data-urlencode "text=$(cat exit.log | grep '^eyJ')"
