#!/bin/bash

# Список названий приложений, которые хотим найти
APPS=("Freeform" "Raycast" "Preview" "Safari" "VLC" "Microsoft Excel" "Microsoft Word" "Telegram" "Calendar" "Finder" "zoom.us" "Alacritty")

echo "📦 Bundle IDs для заданных приложений:"
echo

for app in "${APPS[@]}"; do
  bundle_id=$(osascript -e "id of app \"$app\"" 2>/dev/null)
  if [ -n "$bundle_id" ]; then
    printf "✅ %-15s → %s\n" "$app" "$bundle_id"
  else
    printf "⚠️  %-15s → не найдено (возможно, не установлено)\n" "$app"
  fi
done

