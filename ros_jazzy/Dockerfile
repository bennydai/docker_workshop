FROM ros:jazzy-perception-noble

# Install graphical drivers
RUN apt-get update && apt-get install -y xorg-dev libglu1-mesa-dev

# Install git and software properties
RUN apt-get update && apt-get install -y software-properties-common git

# Install full desktop
RUN apt-get update && apt-get install -y ros-jazzy-desktop-full

WORKDIR /root/
SHELL ["/bin/bash", "-c"]