sudo pkill -9 -f openflux
printf '%s\n' 'tBL14OLp8tEvbCqWlZw5y3wIESgCiKVIy9cRYW7ggx4=' > /root/key.txt

sudo nohup ./openflux-linux-amd64 --role=exit --mode=l3 --transport=cupsonline \
  --url="eyJ2IjoyLCJyb29tcyI6WyJkYzg1N2E5ZC01ZDJmLTQ4NzEtYmRmYy0zYmUzNDg3OTdiOWMiLCJlOGQ0M2YzMi1kZDQ5LTRkYjMtYjBkYi1hNjI4NmJhNWEwOTciLCI5MmM4OWM3OS1iZTYwLTRlMTUtOTdjNy01OWQ1YjhlZTRlMmMiLCI2YzcyNDQ4MC1hYjI2LTRmODItYTg1ZC05MDdkNTY5ZTU5NjEiLCJkNmZjZmMyZi00N2FhLTRkMTktYmVkMS1iYTA0ZTFlMmQ3NjEiLCJjZjAwZTQwYS1mNDJjLTRkNjItYmQ5NS0wNzQ4ODE0NmEzZTAiLCI1ZmE1NTIyMC0zMjc3LTQwOWQtODFhYy1kNTQzYjRhODg2N2IiLCJiYjkwNDllZC00MGZkLTRjYTMtYTI0OC0zNGRmMzc1MzVlZGQiXX0" \
  --encryption-key-file=/root/key.txt \
  --session-context="cupsonline" > /dev/null 2>&1 &
