
FROM python:3.12-slim

WORKDIR /app

# Copy dependency configuration
COPY pyproject.toml poetry.lock ./

# Install Poetry and project dependencies
RUN pip install --no-cache-dir poetry && \
    poetry config virtualenvs.create false && \
    poetry install --only main --no-root --no-interaction

# Copy application source code and trained model
COPY ./src ./src
COPY ./models ./models

# Configure model location
ENV MODEL_PATH=/app/models/model.pkl

# Application port
EXPOSE 8000

# Start FastAPI
CMD ["uvicorn", "src.core.server:app", "--host", "0.0.0.0", "--port", "8000"]
