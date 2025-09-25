# �� Руководство по вкладу в проект

Спасибо за интерес к проекту Ansible Pet Project! Мы приветствуем вклад от сообщества.

## �� Как внести вклад

### 1. Fork и клонирование

```bash
# Fork репозитория на GitHub, затем клонируйте
git clone https://github.com/YOUR_USERNAME/ansible-pet-project.git
cd ansible-pet-project

# Добавьте upstream remote
git remote add upstream https://github.com/ORIGINAL_OWNER/ansible-pet-project.git
```

### 2. Создание feature branch

```bash
# Создайте новую ветку для вашей функции
git checkout -b feature/your-feature-name

# Или для исправления бага
git checkout -b fix/your-bug-fix
```

### 3. Настройка окружения

```bash
# Создайте виртуальное окружение
python3 -m venv ansible-env
source ansible-env/bin/activate

# Установите зависимости
pip install -r requirements.txt

# Установите дополнительные инструменты для разработки
pip install ansible-lint molecule
```

## �� Стандарты кода

### Ansible

- Используйте **YAML** синтаксис
- Отступы: **2 пробела**
- Имена переменных: **snake_case**
- Имена ролей: **lowercase**
- Комментарии на **английском языке**

```yaml
# ✅ Хорошо
- name: Install nginx package
  apt:
    name: nginx
    state: present
  when: nginx_install | default(true)

# ❌ Плохо
- name: install nginx
  apt: name=nginx state=present
```

## 🧪 Тестирование

### Проверка синтаксиса

```bash
# Проверка всех playbook'ов
ansible-playbook --syntax-check site.yml
ansible-playbook --syntax-check update.yml
ansible-playbook --syntax-check monitor.yml

# Проверка с ansible-lint
ansible-lint site.yml
ansible-lint roles/
```

### Dry-run тестирование

```bash
# Тест без изменений
ansible-playbook --check site.yml

# Тест с подробным выводом
ansible-playbook --check -v site.yml
```

## 📋 Процесс разработки

### 1. Планирование

- Создайте **Issue** для обсуждения новой функции
- Опишите проблему или предложение
- Дождитесь обратной связи от maintainers

### 2. Разработка

- Создайте feature branch
- Делайте небольшие, логические коммиты
- Пишите понятные commit сообщения

```bash
# ✅ Хорошие commit сообщения
git commit -m "feat: add monitoring role for system metrics"
git commit -m "fix: resolve nginx configuration template issue"
git commit -m "docs: update README with installation instructions"

# ❌ Плохие commit сообщения
git commit -m "fix"
git commit -m "update stuff"
git commit -m "WIP"
```

### 3. Тестирование

- Проверьте синтаксис всех файлов
- Запустите dry-run тесты
- Убедитесь, что документация обновлена

### 4. Pull Request

- Создайте **Pull Request** с описанием изменений
- Укажите связанные Issues
- Добавьте скриншоты, если применимо

---

Спасибо за ваш вклад! 🙏
