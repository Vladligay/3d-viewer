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
