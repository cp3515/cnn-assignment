FROM python:3.12-slim

WORKDIR /app

COPY requirements.txt .
COPY setup.py .
COPY helper_lib/ ./helper_lib/
COPY src/ ./src/
COPY models/ ./models/
COPY data/ ./data/

RUN pip install --no-cache-dir -r requirements.txt
RUN pip install --no-cache-dir -e .

EXPOSE 8000

CMD ["python", "-m", "uvicorn", "src.app:app", "--host", "0.0.0.0", "--port", "8000"]
