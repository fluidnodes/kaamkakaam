# Base image: Debian 12
FROM debian:12

LABEL maintainer="yourname@example.com"

# Install dependencies
RUN apt-get update && apt-get install -y \
    git \
    curl \
    wget \
    vim \
    tmate \
    python3 \
    python3-pip \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Create a simple index page
RUN echo '<h1>Debian 12 Container on Railway</h1><p>Tmate + Dummy Web Service</p>' > index.html

# Railway provides $PORT automatically
ENV PORT=8080

# Start dummy Python server + tmate session
CMD python3 -m http.server $PORT & \
    echo "Starting tmate session..." && \
    tmate -F
