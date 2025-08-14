xhost +local:docker

docker compose -f orb_compose.yaml up
docker compose -f orb_compose.yaml down