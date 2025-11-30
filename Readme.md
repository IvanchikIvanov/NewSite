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

## Автоматический деплой через GitHub Actions на сервер

Проект настроен на автоматический деплой на ваш сервер через SSH.

### Настройка SSH ключа в GitHub Secrets

**Важно:** GitHub Actions не может использовать пароль для подключения, нужен SSH ключ.

#### Быстрая настройка (автоматический скрипт):

```bash
./setup-ssh.sh
```

Скрипт создаст ключ и покажет инструкции.

#### Ручная настройка:

1. **Создайте SSH ключ**:
   ```bash
   ssh-keygen -t ed25519 -C "github-actions" -f ~/.ssh/github_actions_deploy
   ```
   Нажмите Enter для пустого пароля (GitHub Actions не поддерживает пароли для ключей)

2. **Скопируйте публичный ключ на сервер**:
   ```bash
   ssh-copy-id -i ~/.ssh/github_actions_deploy.pub user@273.73.73.73
   ```
   
   Или вручную:
   ```bash
   # На вашем компьютере
   cat ~/.ssh/github_actions_deploy.pub
   
   # На сервере (зайдите по SSH)
   echo "содержимое_публичного_ключа" >> ~/.ssh/authorized_keys
   chmod 600 ~/.ssh/authorized_keys
   ```

3. **Проверьте подключение**:
   ```bash
   ssh -i ~/.ssh/github_actions_deploy user@273.73.73.73
   ```

4. **Добавьте секреты в GitHub**:
   - Перейдите: `https://github.com/ваш-username/ваш-репозиторий/settings/secrets/actions`
   - Нажмите "New repository secret"
   - Добавьте следующие секреты:
     - **`SERVER_HOST`** = `273.73.73.73`
     - **`SERVER_USER`** = ваш пользователь (например, `root`, `ubuntu`, `deploy`)
     - **`SSH_PRIVATE_KEY`** = скопируйте весь текст из файла `~/.ssh/github_actions_deploy` (включая `-----BEGIN OPENSSH PRIVATE KEY-----` и `-----END OPENSSH PRIVATE KEY-----`)
     - **`SERVER_PORT`** = `22` (или другой порт SSH)
     - **`SERVER_PATH`** = путь на сервере (например, `/var/www/html`, `/home/user/www`, `/var/www/sunlight`)

5. **После первого пуша в main** - файлы автоматически задеплоятся на сервер!

### Workflow файлы

- `.github/workflows/deploy.yml` - деплой основных файлов на сервер
- `.github/workflows/deploy-full.yml` - деплой всех файлов проекта
- `.github/workflows/test.yml` - тестирование сервера

## Структура проекта

- `index.html` - главная страница
- `styles.css` - стили
- `script.js` - JavaScript функциональность
