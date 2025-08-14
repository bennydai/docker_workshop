FROM --platform=linux/amd64 python:3.11.13

# Install prerequisites
RUN apt-get update && apt-get install -y build-essential

RUN apt-get update && apt-get install -y vim wget

# Create temp directory
WORKDIR /opt/

# Install pip
RUN pip install --upgrade pip setuptools wheel

# Install ffmpeg libraries for opencv
RUN apt-get update && apt-get install -y ffmpeg libsm6 libxext6 \
    libjpeg-dev libpng-dev

# Install requirements for h5
RUN apt-get update && apt-get install -y libhdf5-serial-dev hdf5-tools \
    libhdf5-dev zlib1g-dev zip liblapack-dev libblas-dev gfortran

# Install requirements for kaleido
RUN apt-get update && apt-get install -y libnss3 libatk-bridge2.0-0 \
    libcups2 libxcomposite1 libxdamage1 libxfixes3 \
    libxrandr2 libgbm1 libxkbcommon0 libpango-1.0-0 libcairo2 libasound2

# Upgrade pip
RUN pip install --upgrade pip

# Install requirements.txt
COPY requirements.txt .
RUN pip install -r requirements.txt

WORKDIR /app/
SHELL ["/bin/bash", "-c"]