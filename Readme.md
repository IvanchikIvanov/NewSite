# Sunlight - Солнечная энергия будущего

Статический сайт компании Sunlight.

## Локальный запуск

```bash
# Установка зависимостей
npm install

# Запуск сервера на http://localhost:8080
npm start

# Или с автоматическим открытием браузера
npm run dev
```

## Автоматический деплой через GitHub Actions

Проект настроен на автоматический деплой через GitHub Actions:

1. **При пуше в main** - автоматически деплоится на GitHub Pages
2. **При создании PR** - запускаются тесты сервера

### Настройка GitHub Pages

1. Перейдите в Settings → Pages вашего репозитория
2. Выберите Source: "GitHub Actions"
3. После первого пуша в main сайт будет доступен по адресу:
   `https://ваш-username.github.io/название-репозитория/`

### Workflow файлы

- `.github/workflows/deploy.yml` - деплой на GitHub Pages
- `.github/workflows/test.yml` - тестирование сервера

## Структура проекта

- `index.html` - главная страница
- `styles.css` - стили
- `script.js` - JavaScript функциональность
