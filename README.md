# Доска

Бесконечная доска с блоками и «нитями» между ними, как Freeform или Obsidian Canvas.
Один файл, без установки и без интернета: просто открой `index.html` в браузере.

## Что умеет

- **Блоки:** текст, код (с подсветкой), список дел, картинки, GIF и видео (mp4)
- **Нити** между блоками: тяни от точки на краю блока к другому блоку
- **Папки** на доске: у каждой своя внутренняя доска, открывается двойным кликом
  с плавной анимацией; на самой папке видна миниатюра содержимого
- **Правая кнопка мыши** — главное меню (создать блок, заготовка кода, дублировать и т.д.)
- **Перетаскивание файлов** в окно: картинки, видео, код, текст
- Боковая панель с досками и папками досок
- **Настройки** (⚙ внизу слева): темы, фон (точки, сетка, линии, своя картинка с затемнением),
  быстрые заготовки кода, копия данных в файл
- Интерфейс на русском и английском (⚙ → Language; по умолчанию английский)
- Всё сохраняется автоматически в браузере

## Запуск

Самый простой способ: открыть `index.html` двойным кликом.

Как отдельное приложение на Linux (Arch / CachyOS):

```bash
bash install.sh
```

Скрипт добавит «Доску» в меню запуска. Нужен Chromium или Firefox.
Окно открывается без вкладок и адресной строки.

## Управление

| Действие | Как |
|---|---|
| Создать блок | ПКМ по пустому месту или двойной клик |
| Протянуть нить | потянуть за точку на краю блока |
| Открыть папку | двойной клик по папке |
| Выйти из папки | клик по пути сверху («Доска › Папка») |
| Масштаб | колесо мыши |
| Двигать доску | тянуть за пустое место |
| Удалить | Delete или ПКМ → Удалить |

## Где хранятся данные

Данные лежат в хранилище браузера на твоём компьютере, а не в этом репозитории.
Сделать копию: ⚙ → «Копия в файл». Восстановить: ⚙ → «Загрузить из файла».

---

# Board (English)

An infinite board with blocks and "threads" between them, like Freeform or Obsidian Canvas.
A single file, no install, works offline: just open `index.html` in a browser.

**Features:** text, code (with highlighting), to-do lists, images, GIFs and mp4 videos;
threads between blocks; folders that open into their own inner board (double-click)
with a live thumbnail of the contents; right-click menu; drag & drop files;
themes, custom background image with dimming, code snippets; automatic saving in the browser
and backup to a file (⚙ → Backup to file). The interface is in English by default and also available in Russian
(⚙ → Language).

**Run as an app on Linux (Arch / CachyOS):** `bash install.sh` (needs Chromium or Firefox).
