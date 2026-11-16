import os
from pathlib import Path

from bson.json_util import loads
from pymongo import MongoClient, ReplaceOne


seed_file = Path("/seed/analysisData.json")
documents = loads(seed_file.read_text(encoding="utf-8"))
if not isinstance(documents, list) or not documents:
    raise ValueError(f"{seed_file} must contain a non-empty JSON array")

client = MongoClient(
    host=os.environ.get("MONGO_HOST", "mongodb"),
    port=int(os.environ.get("MONGO_PORT", "27017")),
    username=os.environ["MONGO_ROOT_USERNAME"],
    password=os.environ["MONGO_ROOT_PASSWORD"],
    authSource="admin",
    serverSelectionTimeoutMS=30000,
)

database = client[os.environ.get("MONGO_DATABASE", "gym_analysis")]
collection = database["analysisData"]
client.admin.command("ping")

operations = [
    ReplaceOne({"_id": document["_id"]}, document, upsert=True)
    for document in documents
]
result = collection.bulk_write(operations, ordered=True)
print(
    "Seeded analysisData: "
    f"{result.upserted_count} inserted, {result.modified_count} updated."
)
client.close()
