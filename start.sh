#!/usr/bin/env sh
# Telegram в цифрах: открывает статистику в браузере по умолчанию (macOS / Linux)
cd "$(dirname "$0")" || exit 1
if [ ! -f index.html ]; then
  echo "Не найден index.html. Распакуй архив целиком и запусти start.sh из папки."
  exit 1
fi
echo "Telegram в цифрах: открываю статистику в браузере..."
echo "Перетащи туда result.json из экспорта Telegram Desktop. Файл никуда не отправляется."
if command -v open >/dev/null 2>&1; then
  open index.html
elif command -v xdg-open >/dev/null 2>&1; then
  xdg-open index.html >/dev/null 2>&1 &
else
  echo "Не нашёл, чем открыть браузер. Открой файл вручную: $(pwd)/index.html"
fi
