FROM python:3.10-slim

# Install system dependencies
RUN apt-get update && apt-get upgrade -y && \
    apt-get install -y git ffmpeg && \
    rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Copy and install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -U pip && \
    pip install --no-cache-dir -r requirements.txt

# Copy the rest of the application
COPY . .

# Expose the port
EXPOSE 7860

# Run the bot
CMD ["python3", "bot.py"]
