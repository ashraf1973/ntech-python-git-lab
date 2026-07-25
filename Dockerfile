FROM python:3.11-slim

# Set the working directory inside the container
WORKDIR /app

# Copy dependency list
COPY requirements.txt .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy application source code
COPY app.py .

# The application listens on port 8000
EXPOSE 8000

# Start the application
CMD ["python", "app.py"]