# Base Python image
FROM python:3.9-slim

# Set working directory inside container
WORKDIR /app

# Copy dependency list first (use Docker cache)
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy all app files after installing deps
COPY . .

# Expose Flask port
EXPOSE 5000

# Run the Flask app
CMD ["python", "app.py"]

