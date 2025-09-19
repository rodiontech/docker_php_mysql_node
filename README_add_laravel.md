https://itelmenko.ru/devops/docker-laravel-vue-app-on-signle-domain/


1 Laravel install into backend container:

	docker compose exec backend /bin/bash

		composer create-project --prefer-dist laravel/laravel tmp
		mv tmp/* ./
		mv tmp/.e/ ./
		mv tmp/.g ./
	exit
	
	We need tmp folder because Composer won't create a project in a folder that already contains files (Docker-related folders and files)



