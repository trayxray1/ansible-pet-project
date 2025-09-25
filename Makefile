.PHONY: help install test deploy update monitor backup clean

help: ## Показать справку
	@echo "Доступные команды:"
	@grep -E '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) | sort | awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-15s\033[0m %s\n", $$1, $$2}'

install: ## Установить зависимости
	pip install -r requirements.txt

test: ## Тестировать подключение
	./scripts/test-connection.sh

deploy: ## Развернуть инфраструктуру
	./scripts/deploy.sh

update: ## Обновить систему
	ansible-playbook playbooks/update.yml

monitor: ## Настроить мониторинг
	ansible-playbook playbooks/monitor.yml

backup: ## Создать бэкап конфигураций
	./scripts/backup-configs.sh

clean: ## Очистить временные файлы
	find . -name "*.retry" -delete
	find . -name "*.log" -delete
