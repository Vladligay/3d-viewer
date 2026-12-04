#!/data/data/com.termux/files/usr/bin/bash
pkill -f "http.server"
pkill -f "cloudflared"
pkill -f "bot.py"
sleep 1

python -m http.server 8080 > /dev/null 2>&1 &
cloudflared tunnel --url http://localhost:8080 > tunnel.log 2>&1 &
sleep 8

URL=$(grep -o 'https://[a-zA-Z0-9-]*\.trycloudflare\.com' tunnel.log | head -n 1)

if [ -z "$URL" ]; then
    echo "Ошибка: ссылка не найдена. Запустите еще раз."
    exit 1
fi

echo "ссылка: $URL"
sed -i "s|WEBAPP_URL = \".*\"|WEBAPP_URL = \"$URL\"|" bot.py

python bot.py