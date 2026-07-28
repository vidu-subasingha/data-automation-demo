FROM python:3.13-slim

WORKDIR /app

# Copy dependency list and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy Python script and data folder
COPY prepare_data.py .
COPY data/ data/

# Default command when container runs
CMD ["python", "prepare_data.py"]