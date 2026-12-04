cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>3D Просмотрщик</title>
    <style>
        body { margin: 0; overflow: hidden; background-color: #f0f0f0; }
        canvas { display: block; }
    </style>
    <script src="https://telegram.org/js/telegram-web-app.js"></script>
</head>
<body>
    <script type="importmap">
        {
            "imports": {
                "three": "https://unpkg.com/three@0.160.0/build/three.module.js",
                "three/addons/": "https://unpkg.com/three@0.160.0/examples/jsm/"
            }
        }
    </script>
    <script type="module">
        import * as THREE from 'three';
        import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
        import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';

        const tg = window.Telegram.WebApp;
        tg.expand();

        const scene = new THREE.Scene();
        scene.background = new THREE.Color(0xeeeeee);

        const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
        camera.position.set(0, 0, 5);

        const renderer = new THREE.WebGLRenderer({ antialias: true });
        renderer.setSize(window.innerWidth, window.innerHeight);
        document.body.appendChild(renderer.domElement);

        const ambientLight = new THREE.AmbientLight(0xffffff, 1.5);
        scene.add(ambientLight);
        const directionalLight = new THREE.DirectionalLight(0xffffff, 2);
        directionalLight.position.set(5, 10, 7);
        scene.add(directionalLight);

        const loader = new GLTFLoader();
        loader.load('https://threejs.org/examples/models/gltf/Duck/glTF/Duck.gltf', (gltf) => {
            const model = gltf.scene;
            model.scale.set(0.01, 0.01, 0.01);
            scene.add(model);
        });

        const controls = new OrbitControls(camera, renderer.domElement);
        controls.enableDamping = true;
        controls.dampingFactor = 0.05;

        function animate() {
            requestAnimationFrame(animate);
            controls.update();
            renderer.render(scene, camera);
        }
        animate();

        window.addEventListener('resize', () => {
            camera.aspect = window.innerWidth / window.innerHeight;
            camera.updateProjectionMatrix();
            renderer.setSize(window.innerWidth, window.innerHeight);
        });
    </script>
</body>
</html>
EOF

Is
python -m http.server 8080
ls
python -m http.server 8080
python bot.py
python -m http.server 8080
cloudflared tunnel --url http://localhost:8080
pkg install cloudflared -y
cloudflared tunnel --url http://localhost:8080
nano bot.py
cat > bot.py << 'EOF'
‎from aiogram import Bot, Dispatcher, types
‎from aiogram.types import WebAppInfo
‎from aiogram.filters import Command
‎import asyncio
‎
‎# ТОКЕН ОТ BOTFATHER
‎BOT_TOKEN = "9253891300:AAHRiUQS9zwUa6FPxkgnOELs347uY5zU5nQ"
‎
‎# ССЫЛКА ОТ CLOUDFLARE ИЗ ОКНА 2
‎WEBAPP_URL = "https://administered-teach-alliance-webshots.trycloudflare.com"
‎
‎bot = Bot(token=BOT_TOKEN)
‎dp = Dispatcher()
‎
‎@dp.message(Command("start"))
‎async def cmd_start(message: types.Message):
‎    webapp_button = types.KeyboardButton(
‎        text="🎨 Открыть 3D-модель",
‎        web_app=WebAppInfo(url=WEBAPP_URL)
‎    )
‎    keyboard = types.ReplyKeyboardMarkup(
‎        keyboard=[[webapp_button]], 
‎        resize_keyboard=True
‎    )
‎    await message.answer("Нажми на кнопку ниже, чтобы открыть 3D:", reply_markup=keyboard)
‎
‎async def main():
‎    print("Бот запущен...")
‎    await dp.start_polling(bot)
‎
‎if __name__ == "__main__":
‎    asyncio.run(main())
‎EOF

cat > bot.py << 'EOF'
from aiogram import Bot, Dispatcher, types
from aiogram.types import WebAppInfo
from aiogram.filters import Command
import asyncio

BOT_TOKEN = "ВАШ_ТОКЕН" # <--- ВСТАВЬТЕ ТОКЕН СЮДА
WEBAPP_URL = "ЗАГЛУШКА" # Скрипт сам заменит это на ссылку

bot = Bot(token=BOT_TOKEN)
dp = Dispatcher()

@dp.message(Command("start"))
async def cmd_start(message: types.Message):
    webapp_button = types.KeyboardButton(
        text="🎨 Открыть 3D-модель",
        web_app=WebAppInfo(url=WEBAPP_URL)
    )
    keyboard = types.ReplyKeyboardMarkup(
        keyboard=[[webapp_button]], 
        resize_keyboard=True
    )
    await message.answer("Нажми на кнопку ниже, чтобы открыть 3D:", reply_markup=keyboard)

async def main():
    print("Бот запущен...")
    await dp.start_polling(bot)

if __name__ == "__main__":
    asyncio.run(main())

cat > bot.py << 'EOF'
from aiogram import Bot, Dispatcher, types
from aiogram.types import WebAppInfo
from aiogram.filters import Command
import asyncio

BOT_TOKEN = "ВАШ_ТОКЕН" # <--- ВСТАВЬТЕ ТОКЕН СЮДА
WEBAPP_URL = "ЗАГЛУШКА" # Скрипт сам заменит это на ссылку

bot = Bot(token=BOT_TOKEN)
dp = Dispatcher()

@dp.message(Command("start"))
async def cmd_start(message: types.Message):
    webapp_button = types.KeyboardButton(
        text="🎨 Открыть 3D-модель",
        web_app=WebAppInfo(url=WEBAPP_URL)
    )
    keyboard = types.ReplyKeyboardMarkup(
        keyboard=[[webapp_button]], 
        resize_keyboard=True
    )
    await message.answer("Нажми на кнопку ниже, чтобы открыть 3D:", reply_markup=keyboard)

async def main():
    print("Бот запущен...")
    await dp.start_polling(bot)

if __name__ == "__main__":
    asyncio.run(main())

‎cat > bot.py << 'EOF'
‎from aiogram import Bot, Dispatcher, types
‎from aiogram.types import WebAppInfo
‎from aiogram.filters import Command
‎import asyncio
‎
‎BOT_TOKEN = "9253891300:AAHRiUQS9zwUa6FPxkgnOELs347uY5zU5nQ" # <--- ВСТАВЬТЕ ТОКЕН СЮДА
‎WEBAPP_URL = "ЗАГЛУШКА" # Скрипт сам заменит это на ссылку
‎
‎bot = Bot(token=BOT_TOKEN)
‎dp = Dispatcher()
‎
‎@dp.message(Command("start"))
‎async def cmd_start(message: types.Message):
‎    webapp_button = types.KeyboardButton(
‎        text="🎨 Открыть 3D-модель",
‎        web_app=WebAppInfo(url=WEBAPP_URL)
‎    )
‎    keyboard = types.ReplyKeyboardMarkup(
‎        keyboard=[[webapp_button]], 
‎        resize_keyboard=True
‎    )
‎    await message.answer("Нажми на кнопку ниже, чтобы открыть 3D:", reply_markup=keyboard)
‎
‎async def main():
‎    print("Бот запущен...")
‎    await dp.start_polling(bot)
‎
‎if __name__ == "__main__":
‎    asyncio.run(main())
‎EOF
‎
cat > start.sh << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
echo "Очистка старых процессов..."
pkill -f "http.server"
pkill -f "cloudflared"
pkill -f "bot.py"
sleep 2

echo "Запуск сайта..."
python -m http.server 8080 > /dev/null 2>&1 &

echo "Запуск туннеля (ждем ссылку)..."
cloudflared tunnel --url http://localhost:8080 > tunnel.log 2>&1 &
sleep 8

URL=$(grep -o 'https://[a-zA-Z0-9-]*\.trycloudflare\.com' tunnel.log | head -n 1)

if [ -z "$URL" ]; then
    echo "Ошибка: не удалось получить ссылку от Cloudflare."
    echo "Попробуйте запустить скрипт еще раз."
    exit 1
fi

echo "Ссылка получена: $URL"
echo "Обновляем бота..."
sed -i "s|WEBAPP_URL = \".*\"|WEBAPP_URL = \"$URL\"|" bot.py

echo "Запуск бота..."
python bot.py
EOF

chmod +x start.sh
./start.sh
cat > bot.py << 'EOF'
‎from aiogram import Bot, Dispatcher, types
‎from aiogram.types import WebAppInfo
‎from aiogram.filters import Command
‎import asyncio
‎
‎BOT_TOKEN = "9253891300:AAHRiUQS9zwUa6FPxkgnOELs347uY5zU5nQ" # <--- ВСТАВЬТЕ ТОКЕН СЮДА
‎WEBAPP_URL = "ЗАГЛУШКА" # Скрипт сам заменит это на ссылку
‎
‎bot = Bot(token=BOT_TOKEN)
‎dp = Dispatcher()
‎
‎@dp.message(Command("start"))
‎async def cmd_start(message: types.Message):
‎    webapp_button = types.KeyboardButton(
‎        text="🎨 Открыть 3D-модель",
‎        web_app=WebAppInfo(url=WEBAPP_URL)
‎    )
‎    keyboard = types.ReplyKeyboardMarkup(
‎        keyboard=[[webapp_button]], 
‎        resize_keyboard=True
‎    )
‎    await message.answer("Нажми на кнопку ниже, чтобы открыть 3D:", reply_markup=keyboard)
‎
‎async def main():
‎    print("Бот запущен...")
‎    await dp.start_polling(bot)
‎
‎if __name__ == "__main__":
‎    asyncio.run(main())
‎EOF
cat > start.sh << 'EOF'
#!/data/data/com.termux/files/usr/bin/bash
echo "Очистка старых процессов..."
pkill -f "http.server"
pkill -f "cloudflared"
pkill -f "bot.py"
sleep 2

echo "Запуск сайта..."
python -m http.server 8080 > /dev/null 2>&1 &

echo "Запуск туннеля (ждем ссылку)..."
cloudflared tunnel --url http://localhost:8080 > tunnel.log 2>&1 &
sleep 8

URL=$(grep -o 'https://[a-zA-Z0-9-]*\.trycloudflare\.com' tunnel.log | head -n 1)

if [ -z "$URL" ]; then
    echo "Ошибка: не удалось получить ссылку от Cloudflare."
    echo "Попробуйте запустить скрипт еще раз."
    exit 1
fi

echo "Ссылка получена: $URL"
echo "Обновляем бота..."
sed -i "s|WEBAPP_URL = \".*\"|WEBAPP_URL = \"$URL\"|" bot.py

echo "Запуск бота..."
python bot.py
EOF

chmod +x start.sh
./start.sh
rm -f bot.py start.sh tunnel.log
cat > bot.py << 'EOF'
‎from aiogram import Bot, Dispatcher, types
‎from aiogram.types import WebAppInfo
‎from aiogram.filters import Command
‎import asyncio
‎
‎BOT_TOKEN = "9253891300:AAHRiUQS9zwUa6FPxkgnOELs347uY5zU5nQ"
‎WEBAPP_URL = "https://example.com"
‎
‎bot = Bot(token=BOT_TOKEN)
‎dp = Dispatcher()
‎
‎@dp.message(Command("start"))
‎async def cmd_start(message: types.Message):
‎    webapp_button = types.KeyboardButton(
‎        text="🎨 Открыть 3D-модель",
‎        web_app=WebAppInfo(url=WEBAPP_URL)
‎    )
‎    keyboard = types.ReplyKeyboardMarkup(
‎        keyboard=[[webapp_button]], 
‎        resize_keyboard=True
‎    )
‎    await message.answer("Нажми на кнопку ниже:", reply_markup=keyboard)
‎
‎async def main():
‎    print("Бот запущен...")
‎    await dp.start_polling(bot)
‎
‎if __name__ == "__main__":
‎    asyncio.run(main())
‎EOF



echo "ZnJvbSBhaW9ncmFtIGltcG9ydCBCb3QsIERpc3BhdGNoZXIsIHR5cGVzCmZyb20gYWlvZ3JhbS50eXBlcyBpbXBvcnQgV2ViQXBwSW5mbwpmcm9tIGFpb2dyYW0uZmlsdGVycyBpbXBvcnQgQ29tbWFuZAppbXBvcnQgYXN5bmNpbwoKQk9UX1RPS0VOID0gIjkyNTM4OTEzMDA6QUFIcmlVUVM5endVYTZGUFhrZ25PRUxzMzQ3dVk1elU1blEiCldFQkFQUF9VUkwgPSAiaHR0cHM6Ly9leGFtcGxlLmNvbSIKCmJvdCA9IEJvdCh0b2tlbj1CT1RfVE9LRU4pCmRwID0gRGlzcGF0Y2hlcigpCgpAZHAubWVzc2FnZShDb21tYW5kKCJzdGFydCIpKQphc3luYyBkZWYgY21kX3N0YXJ0KG1lc3NhZ2U6IHR5cGVzLk1lc3NhZ2UpOgogICAgd2ViYXBwX2J1dHRvbiA9IHR5cGVzLktleWJvYXJkQnV0dG9uKAogICAgICAgIHRleHQ9IvCfjqgg0J7RgtC60YDRi9GC0YwgM0Qt0LzQvtC00LXQu9GMIiwKICAgICAgICB3ZWJfYXBwPVdlYkFwcEluZm8odXJsPVdFQkFQUF9VUkwpCiAgICApCiAgICBrZXlib2FyZCA9IHR5cGVzLlJlcGx5S2V5Ym9hcmRNYXJrdXAoCiAgICAgICAga2V5Ym9hcmQ9W1t3ZWJhcHBfYnV0dG9uXV0sIAogICAgICAgIHJlc2l6ZV9rZXlib2FyZD1UcnVlCiAgICApCiAgICBhd2FpdCBtZXNzYWdlLmFuc3dlcigi0J3QsNC20LzQuCDQvdCwINC60L3QvtC/0LrRgyDQvdC40LbQtToiLCByZXBseV9tYXJrdXA9a2V5Ym9hcmQpCgphc3luYyBkZWYgbWFpbigpOgogICAgcHJpbnQoItCR0L7RgiDQt9Cw0L/Rg9GJ0LXQvS4uLiIpCiAgICBhd2FpdCBkcC5zdGFydF9wb2xsaW5nKGJvdCkKCmlmIF9fbmFtZV9fID09ICJfX21haW5fXyI6CiAgICBhc3luY2lvLnJ1bihtYWluKCkp" | base64 -d > bot.py
echo "IyEvZGF0YS9kYXRhL2NvbS50ZXJtdXgvZmlsZXMvdXNyL2Jpbi9iYXNoCnBraWxsIC1mICJodHRwLnNlcnZlciIKcGtpbGwgLWYgImNsb3VkZmxhcmVkIgpwa2lsbCAtZiAiYm90LnB5IgpzbGVlcCAxCgpweXRob24gLW0gaHR0cC5zZXJ2ZXIgODA4MCA+IC9kZXYvbnVsbCAyPiYxICYKY2xvdWRmbGFyZWQgdHVubmVsIC0tdXJsIGh0dHA6Ly9sb2NhbGhvc3Q6ODA4MCA+IHR1bm5lbC5sb2cgMj4mMSAmCnNsZWVwIDgKClVSTD0kKGdyZXAgLW8gJ2h0dHBzOi8vW2EtekEtWjAtOS1dKlwudHJ5Y2xvdWRmbGFyZVwuY29tJyB0dW5uZWwubG9nIHwgaGVhZCAtbiAxKQoKaWYgWyAteiAiJFVSTCIgXTsgdGhlbgogICAgZWNobyAi0J7RiNC40LHQutCwOiDRgdGB0YvQu9C60LAg0L3QtSDQvdCw0LnQtNC10L3QsC4g0JfQsNC/0YPRgdGC0LjRgtC1INC10YnQtSDRgNCw0LcuIgogICAgZXhpdCAxCmZpCgplY2hvICLRgdGB0YvQu9C60LA6ICRVUkwiCnNlZCAtaSAic3xXRUJBUFBfVVJMID0gXCIuKlwifFdFQkFQUF9VUkwgPSBcIiRVUkxcInwiIGJvdC5weQoKcHl0aG9uIGJvdC5weQ==" | base64 -d > start.sh
chmod +x start.sh
./start.sh
curl -I http://localhost:8080
./start.sh
sed -i 's/BOT_TOKEN = ".*"/BOT_TOKEN = "9253891300:AAHRiUQS9zwUa6FPxkgnOELs347uY5zU5nQ"/' bot.py
./start.sh
pkg install nodejs-lts -y
is
Is
cat > index.html << 'EOF'
<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>3D Просмотрщик</title>
    <style>
        body { margin: 0; overflow: hidden; background-color: #f0f0f0; }
        canvas { display: block; }
    </style>
    <script src="https://telegram.org/js/telegram-web-app.js"></script>
</head>
<body>
    <script type="importmap">
        {
            "imports": {
                "three": "https://unpkg.com/three@0.160.0/build/three.module.js",
                "three/addons/": "https://unpkg.com/three@0.160.0/examples/jsm/"
            }
        }
    </script>
    <script type="module">
        import * as THREE from 'three';
        import { OrbitControls } from 'three/addons/controls/OrbitControls.js';
        import { GLTFLoader } from 'three/addons/loaders/GLTFLoader.js';

        const tg = window.Telegram.WebApp;
        tg.expand();

        const scene = new THREE.Scene();
        scene.background = new THREE.Color(0xeeeeee);

        const camera = new THREE.PerspectiveCamera(75, window.innerWidth / window.innerHeight, 0.1, 1000);
        camera.position.set(0, 0, 5);

        const renderer = new THREE.WebGLRenderer({ antialias: true });
        renderer.setSize(window.innerWidth, window.innerHeight);
        document.body.appendChild(renderer.domElement);

        const ambientLight = new THREE.AmbientLight(0xffffff, 1.5);
        scene.add(ambientLight);
        const directionalLight = new THREE.DirectionalLight(0xffffff, 2);
        directionalLight.position.set(5, 10, 7);
        scene.add(directionalLight);

        const loader = new GLTFLoader();
        loader.load('https://threejs.org/examples/models/gltf/Duck/glTF/Duck.gltf', (gltf) => {
            const model = gltf.scene;
            model.scale.set(0.01, 0.01, 0.01);
            scene.add(model);
        });

        const controls = new OrbitControls(camera, renderer.domElement);
        controls.enableDamping = true;
        controls.dampingFactor = 0.05;

        function animate() {
            requestAnimationFrame(animate);
            controls.update();
            renderer.render(scene, camera);
        }
        animate();

        window.addEventListener('resize', () => {
            camera.aspect = window.innerWidth / window.innerHeight;
            camera.updateProjectionMatrix();
            renderer.setSize(window.innerWidth, window.innerHeight);
        });
    </script>
</body>
</html>
EOF

cat > bot.py << 'EOF'
from aiogram import Bot, Dispatcher, types
from aiogram.types import WebAppInfo
from aiogram.filters import Command
import asyncio

BOT_TOKEN = "9253891300:AAHRiUQS9zwUa6FPxkgnOELs347uY5zU5nQ"
WEBAPP_URL = "ССЫЛКА_НА_GITHUB_СТРАНИЦУ"

bot = Bot(token=BOT_TOKEN)
dp = Dispatcher()

@dp.message(Command("start"))
async def cmd_start(message: types.Message):
    webapp_button = types.KeyboardButton(
        text="🎨 Открыть 3D-модель",
        web_app=WebAppInfo(url=WEBAPP_URL)
    )
    keyboard = types.ReplyKeyboardMarkup(
        keyboard=[[webapp_button]], 
        resize_keyboard=True
    )
    await message.answer("Привет! Нажми на кнопку ниже:", reply_markup=keyboard)

async def main():
    print("Бот запущен...")
    await dp.start_polling(bot)

if __name__ == "__main__":
    asyncio.run(main())
EOF

echo "aiogram" > requirements.txt
echo "web: python bot.py" > Procfile
https://github.com/Vladligay/3d-viewer.git
ls
pkg install git -y
git init
git add .
git commit -m "first commit"
git branch -M main
