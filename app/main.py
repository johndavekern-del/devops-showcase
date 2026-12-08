import os
from fastapi import FastAPI
from prometheus_fastapi_instrumentator import Instrumentator

app = FastAPI(title="Liora DevOps Showcase API")
Instrumentator().instrument(app).expose(app)

APP_ENV = os.getenv("APP_ENV", "local")
APP_MESSAGE = os.getenv("APP_MESSAGE", "Hello from Showcase!")

@app.get("/")
def read_root():
    return {
        "status": "running",
        "environment": APP_ENV,
        "message": APP_MESSAGE
    }

@app.get("/health")
def health_check():
    return {"status": "healthy"}
