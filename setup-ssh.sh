#!/bin/bash

# Скрипт для настройки SSH ключа для GitHub Actions деплоя

echo "🔑 Настройка SSH ключа для GitHub Actions"
echo ""

# Проверка существования ключа
KEY_PATH="$HOME/.ssh/github_actions_deploy"
if [ -f "$KEY_PATH" ]; then
    echo "⚠️  Ключ уже существует: $KEY_PATH"
    read -p "Перезаписать? (y/n): " -n 1 -r
    echo
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        echo "Отменено"
        exit 1
    fi
fi

# Создание ключа
echo "📝 Создание SSH ключа..."
ssh-keygen -t ed25519 -C "github-actions-deploy" -f "$KEY_PATH" -N ""

echo ""
echo "✅ Ключ создан!"
echo ""
echo "📋 Следующие шаги:"
echo ""
echo "1. Скопируйте публичный ключ на сервер:"
echo "   ssh-copy-id -i $KEY_PATH.pub user@273.73.73.73"
echo ""
echo "   Или вручную добавьте содержимое файла:"
echo "   $KEY_PATH.pub"
echo "   в ~/.ssh/authorized_keys на сервере"
echo ""
echo "2. Добавьте секреты в GitHub:"
echo "   Settings → Secrets and variables → Actions"
echo ""
echo "   SERVER_HOST = 273.73.73.73"
echo "   SERVER_USER = ваш_пользователь"
echo "   SSH_PRIVATE_KEY = (содержимое файла $KEY_PATH)"
echo "   SERVER_PORT = 22"
echo "   SERVER_PATH = /var/www/html"
echo ""
echo "3. Приватный ключ для GitHub Secrets:"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
cat "$KEY_PATH"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
