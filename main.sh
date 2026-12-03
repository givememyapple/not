echo "tBL14OLp8tEvbCqWlZw5y3wIESgCiKVIy9cRYW7ggx4=" > key.txt

sudo iptables -C OUTPUT -p tcp --tcp-flags RST RST -j DROP 2>/dev/null || \
sudo iptables -A OUTPUT -p tcp --tcp-flags RST RST -j DROP

sudo nohup ./openflux-linux-amd64 --role=exit --mode=l3 --transport=cupsonline \
  --url="eyJ2IjoyLCJyb29tcyI6WyJkYzg1N2E5ZC01ZDJmLTQ4NzEtYmRmYy0zYmUzNDg3OTdiOWMiLCJlOGQ0M2YzMi1kZDQ5LTRkYjMtYjBkYi1hNjI4NmJhNWEwOTciLCI5MmM4OWM3OS1iZTYwLTRlMTUtOTdjNy01OWQ1YjhlZTRlMmMiLCI2YzcyNDQ4MC1hYjI2LTRmODItYTg1ZC05MDdkNTY5ZTU5NjEiLCJkNmZjZmMyZi00N2FhLTRkMTktYmVkMS1iYTA0ZTFlMmQ3NjEiLCJjZjAwZTQwYS1mNDJjLTRkNjItYmQ5NS0wNzQ4ODE0NmEzZTAiLCI1ZmE1NTIyMC0zMjc3LTQwOWQtODFhYy1kNTQzYjRhODg2N2IiLCJiYjkwNDllZC00MGZkLTRjYTMtYTI0OC0zNGRmMzc1MzVlZGQiXX0" \
  --encryption-key-file=key.txt > exit.log 2>&1 &

sleep 5

curl -s -X POST "https://api.telegram.org/bot8713791218:AAFawNyHDXpkvxDVaZoGBoD1arazQScnW38/sendMessage" \
  -d chat_id="6492531376" \
  --data-urlencode "text=$(cat exit.log)"
