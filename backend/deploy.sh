
#docker-compose --context sausage-store pull $ENV 
#docker-compose --context sausage-store up -d --force-recreate $ENV
docker pull ${CI_REGISTRY_IMAGE}/sausage-backend:${VERSION}
docker compose up -d --no-deps --build backend-$ENV



echo "Works container"
