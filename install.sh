#!/usr/bin/env bash
# Установка «Доски» как приложения (CachyOS / Arch). Запускать из папки с index.html.
# Работает с Chromium, а если его нет — с Firefox (он у тебя уже стоит).
set -e
DIR="$(cd "$(dirname "$0")" && pwd)"
APP="$HOME/.local/share/doska"
URL="file://$APP/index.html"

if [ ! -f "$DIR/index.html" ]; then
  echo "Положи index.html рядом с этим скриптом."; exit 1
fi

mkdir -p "$APP" "$HOME/.local/share/applications"
cp "$DIR/index.html" "$APP/index.html"

CHROME=""
for b in chromium google-chrome-stable brave chromium-browser vivaldi; do
  if command -v "$b" >/dev/null 2>&1; then CHROME="$b"; break; fi
done

if [ -n "$CHROME" ]; then
  EXEC="$CHROME --app=$URL --user-data-dir=$APP/profile --ozone-platform-hint=auto"
elif command -v firefox >/dev/null 2>&1; then
  PROF="$APP/ff-profile"
  mkdir -p "$PROF/chrome"
  cat > "$PROF/user.js" <<'JS'
user_pref("toolkit.legacyUserProfileCustomizations.stylesheets", true);
user_pref("browser.shell.checkDefaultBrowser", false);
user_pref("browser.aboutwelcome.enabled", false);
user_pref("browser.tabs.warnOnClose", false);
user_pref("browser.startup.homepage_override.mstone", "ignore");
JS
  cat > "$PROF/chrome/userChrome.css" <<'CSS'
#TabsToolbar, #nav-bar, #PersonalToolbar, #sidebar-main { visibility: collapse !important; }
CSS
  EXEC="firefox --no-remote --profile $PROF --new-window $URL"
else
  echo "Не нашёл ни Chromium, ни Firefox."; exit 1
fi

cat > "$HOME/.local/share/applications/doska.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Доска
Comment=Доска с блоками и нитями
Exec=$EXEC
Icon=applications-graphics
Categories=Utility;
Terminal=false
DESK

update-desktop-database "$HOME/.local/share/applications" 2>/dev/null || true
echo "Готово! Найди «Доска» в меню запуска."
echo "Запуск из терминала: gtk-launch doska"
