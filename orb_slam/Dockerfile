# From melodic
FROM ros:melodic-perception-bionic

# Install base libraries and software
RUN apt-get update && apt-get install -y --no-install-recommends apt-utils
RUN apt-get update && apt-get upgrade -y && apt-get install -y --no-install-recommends \
        software-properties-common \
        && apt-get autoremove -y \
        && rm -r /var/lib/apt/lists/*

# Installing Software for Rendering and Editing, and Git
RUN apt-get update && apt-get install -y vim git
RUN apt-get install -y --reinstall libcanberra-gtk-module libsm6 libxext6 libxrender-dev

# Instantiate a working directory
WORKDIR /root/

# Upgrade Python Packages, cmake and catkin tools
RUN apt-get install -y python-pip
RUN pip install --upgrade pip
RUN pip install cmake --upgrade
RUN pip install catkin-tools
RUN pip install catkin_pkg
RUN apt-get install -y python-catkin-tools
RUN rosdep update

# Install rviz
RUN apt-get install -y ros-melodic-rviz ros-melodic-rqt-image-view

# Python GUI tools
RUN echo "debconf debconf/frontend select Noninteractive" | debconf-set-selections && \
        apt-get install -y python-tk python-gtk2 python-gtk2-dev

# Setup catkin_ws
RUN mkdir -p /root/catkin_ws/src

WORKDIR /root/catkin_ws/

# Create workspace
RUN /bin/bash -c "/opt/ros/melodic/setup.bash; catkin config \
        --init --mkdirs --extend /opt/ros/melodic --merge-devel \
        --cmake-args -DCMAKE_BUILD_TYPE=Release"

# Update any dependencies
RUN rosdep update

# Change to src
WORKDIR /root/catkin_ws/src

# Run git clone
RUN git clone https://github.com/appliedAI-Initiative/orb_slam_2_ros.git

WORKDIR /root/catkin_ws/

# Copy davis launch
COPY davis.launch /root/catkin_ws/src/orb_slam_2_ros/ros/launch/davis.launch

# Run build
RUN /bin/bash -c "/opt/ros/melodic/setup.bash; catkin build"

# Set up the bashrc
RUN echo "source /root/catkin_ws/devel/setup.bash" >> /root/.bashrc

WORKDIR /root/
SHELL ["/bin/bash", "-c"]