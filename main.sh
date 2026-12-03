cat << 'EOF' > /root/start-exit.sh
#!/bin/bash

# Убеждаемся, что правило iptables активно
iptables -C OUTPUT -p tcp --tcp-flags RST RST -j DROP 2>/dev/null || \
iptables -I OUTPUT 1 -p tcp --tcp-flags RST RST -j DROP

# Запускаем ноду, пишем лог и параллельно ловим токен комнат для Telegram
/root/openflux-linux-amd64 --role=exit --mode=l3 --transport=cupsonline \
  --encryption-key-file=/root/key.txt 2>&1 | tee /root/exit.log | \
while IFS= read -r line; do
  if [[ "$line" == eyJ2* ]]; then
    curl -s -X POST "https://api.telegram.org/bot8713791218:AAFawNyHDXpkvxDVaZoGBoD1arazQScnW38/sendMessage" \
      -d chat_id="6492531376" \
      --data-urlencode "text=${line}" > /dev/null
  fi
done
EOF

chmod +x /root/start-exit.sh

cat << 'EOF' > /etc/systemd/system/openflux-exit.service
[Unit]
Description=OpenFlux Exit Node (Cups.online)
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
WorkingDirectory=/root
ExecStart=/root/start-exit.sh
Restart=always
RestartSec=5

[Install]
WantedBy=multi-user.target
EOF

systemctl daemon-reload
systemctl enable --now openflux-exit
