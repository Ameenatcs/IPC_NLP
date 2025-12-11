FROM python:3.11-slim

# System packages for Camelot & PDF rendering
RUN apt-get update && apt-get install -y \
    ghostscript \
    libglib2.0-0 \
    libsm6 \
    libxext6 \
    libxrender1 \
    && rm -rf /var/lib/apt/lists/*

# Inside the container, work in /app
WORKDIR /app

# Copy everything from IPC_Trail8 into /app
COPY . /app/

# Install Python dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Download common NLTK data your scripts may use
RUN python -m nltk.downloader punkt stopwords wordnet

# Streamlit port
EXPOSE 8501

# Run your Streamlit app
CMD ["streamlit", "run", "app.py", "--server.port=8501", "--server.address=0.0.0.0"]
