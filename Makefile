include .env
export

export PROJECT_ROOT = $(CURDIR)

env-up:
	docker compose up -d todoapp-postgres

env-down:
	docker compose down todoapp-postgres

env-cleanup:
	chcp 65001 > nul
	powershell -Command "& { \
		$$ans = Read-Host 'Очистить все volume файлы окружения? Опасность утерять данные. [y/N]'; \
		if ($$ans -eq 'y') { \
			docker compose down todoapp-postgres; \
			Remove-Item -Recurse -Force ./out/pgdata; \
			Write-Host 'Файлы окружения удалены'; \
		} else { \
			Write-Host 'Очистка окружения отменена'; \
		} \
	}"

