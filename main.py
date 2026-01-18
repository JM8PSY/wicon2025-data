from fastapi import FastAPI, HTTPException
from database import db
from pydantic import BaseModel

app = FastAPI()

class Item(BaseModel):
    name: str
    description: str

@app.post("/items/")
async def create_item(item: Item):
    # Firestoreの 'items' コレクションに保存
    doc_ref = db.collection("items").document()
    doc_ref.set(item.dict())
    return {"id": doc_ref.id, **item.dict()}

@app.get("/items/{item_id}")
async def read_item(item_id: str):
    doc = db.collection("items").document(item_id).get()
    if not doc.exists:
        raise HTTPException(status_code=404, detail="Item not found")
    return doc.to_dict()