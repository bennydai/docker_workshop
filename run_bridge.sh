xhost +local:docker

docker compose -f bridge_compose.yaml run ros_jazzy
docker compose -f bridge_compose.yaml stop ros_jazzy