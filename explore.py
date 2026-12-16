from originchain import Client
from run import QUESTIONS

with Client.from_env() as db:
    first, facts = [db.sql.run(q).rows for q in QUESTIONS]
print("Hold for review", [r["id"] for r in facts])
