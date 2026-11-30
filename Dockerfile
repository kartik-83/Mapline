# Use a Node 20 base image
FROM node:20-slim

# Install Python 3, pip, and venv setup
RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    && rm -rf /var/lib/apt/lists/*

# Set working directory to app root
WORKDIR /app

# Copy dependency files first to leverage Docker layer caching
COPY server/package*.json ./server/
COPY worker/requirements.txt ./worker/

# Install Node dependencies
RUN cd server && npm install

# Set up virtual environment and install Python dependencies
RUN python3 -m venv /app/worker/venv && \
    /app/worker/venv/bin/pip install --no-cache-dir -r worker/requirements.txt

# Copy the rest of the application files
COPY . .

# Set production environment variables
ENV NODE_ENV=production
ENV PORT=4000
ENV PYTHON_PATH=/app/worker/venv/bin/python

# Expose API port
EXPOSE 4000

# Start Express server
CMD ["node", "server/src/index.js"]
