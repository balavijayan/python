
# Intentionally outdated base image for Wiz testing
FROM ubuntu:20.04

# Install application dependencies
RUN apt-get update && \
    apt-get install -y \
    python3 \
    python3-pip \
    curl \
    nginx

# Install an outdated Python package for testing
RUN pip3 install Flask==1.0

# Create application directory
WORKDIR /app

# Sample vulnerable test application
COPY app.py .

EXPOSE 5000

CMD ["python3", "app.py"]
