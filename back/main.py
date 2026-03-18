from fastapi import FastAPI
from pydantic import BaseModel

app = FastAPI()

class StudyTask(BaseModel):
    id: int
    title: str
    completed: bool

@app.get("/tasks", response_model=list[StudyTask])
def get_tasks():
    # 실제로는 PostgreSQL 등의 DB에서 데이터를 가져올 것.
    return [
        {"id": 1, "title": "FastAPI REST API 복습하기.", "completed": False},
        {"id": 2, "title": "Riverpod FutureProvider", "completed": True},
    ]