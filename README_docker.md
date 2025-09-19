https://itelmenko.ru/devops/docker-laravel-vue-app-on-signle-domain/

docker compose build --no-cache

docker compose exec backend /bin/bash

composer create-project --prefer-dist laravel/laravel tmp
или
git clone ... tmp
mv tmp/* ./
mv tmp/.e/ ./
mv tmp/.g ./

К промежуточной папке tmp пришлось прибегнуть, так как composer не создаст проект в папке, где уже есть файлы. А у нас там папки и файлы связанные с docker.
docker compose stop


