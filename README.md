# 🚀 Ansible Pet Project

[![Ansible](https://img.shields.io/badge/Ansible-2.19.2-red.svg)](https://www.ansible.com/)
[![Ubuntu](https://img.shields.io/badge/Ubuntu-24.04%20LTS-orange.svg)](https://ubuntu.com/)
[![Python](https://img.shields.io/badge/Python-3.12+-blue.svg)](https://python.org/)
[![License](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

Полноценный Ansible pet проект для управления Ubuntu 24.04 LTS серверами. Включает автоматизацию настройки веб-серверов, баз данных, мониторинга и безопасности.

## ✨ Возможности

- 🔧 **Автоматизация настройки серверов** - полная конфигурация Ubuntu 24.04 LTS
- �� **Веб-серверы** - автоматическая настройка Nginx с SSL
- 🗄️ **Базы данных** - настройка PostgreSQL с оптимизацией
- �� **Безопасность** - UFW, fail2ban, автоматические обновления
- 📊 **Мониторинг** - инструменты для отслеживания системы
- 🚀 **CI/CD готовность** - структура для интеграции с GitHub Actions

## 🚀 Быстрый старт

### 1. Клонирование репозитория

```bash
git clone https://github.com/yourusername/ansible-pet-project.git
cd ansible-pet-project
```

### 2. Настройка окружения

```bash
# Создание виртуального окружения
python3 -m venv ansible-env
source ansible-env/bin/activate

# Установка зависимостей
pip install -r requirements.txt
```

### 3. Настройка инвентаря

Отредактируйте `inventory/hosts` с IP адресами ваших серверов:

```ini
[webservers]
web1 ansible_host=192.168.1.10 ansible_user=ubuntu
web2 ansible_host=192.168.1.11 ansible_user=ubuntu

[databases]
db1 ansible_host=192.168.1.20 ansible_user=ubuntu

[all:vars]
ansible_ssh_private_key_file=~/.ssh/id_rsa
ansible_python_interpreter=/usr/bin/python3
```

### 4. Настройка SSH ключей

```bash
# Генерация SSH ключа (если нет)
ssh-keygen -t rsa -b 4096 -C "ansible@yourdomain.com"

# Копирование ключа на серверы
ssh-copy-id ubuntu@192.168.1.10
ssh-copy-id ubuntu@192.168.1.11
ssh-copy-id ubuntu@192.168.1.20
```

### 5. Тестирование и развертывание

```bash
# Тестирование подключения
./scripts/test-connection.sh

# Развертывание инфраструктуры
./scripts/deploy.sh
```

## 🎯 Использование

### Основные команды

```bash
# Просмотр справки
make help

# Тестирование подключения
make test

# Развертывание инфраструктуры
make deploy

# Обновление системы
make update

# Настройка мониторинга
make monitor

# Создание бэкапа конфигураций
make backup
```

## 🎭 Роли

- **common** - Общие настройки (пользователи, безопасность, пакеты)
- **webserver** - Настройка Nginx веб-сервера
- **database** - Настройка PostgreSQL базы данных

## 📜 Playbook'и

- `site.yml` - Основной playbook для настройки всех серверов
- `update.yml` - Обновление системы
- `monitor.yml` - Настройка мониторинга

## �� Скрипты

- `test-connection.sh` - Тест подключения
- `deploy.sh` - Развертывание
- `backup-configs.sh` - Бэкап конфигураций

## �� Требования

- Ubuntu 24.04 LTS на целевых серверах
- Python 3.8+
- Ansible 2.9+
- SSH доступ к целевым серверам

## �� Лицензия

Этот проект распространяется под лицензией MIT. См. файл [LICENSE](LICENSE) для подробностей.

---

⭐ **Если проект был полезен, поставьте звезду!** ⭐
