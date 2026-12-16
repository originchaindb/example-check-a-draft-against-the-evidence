# Check a draft against the evidence

**Luggage storage** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3610) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#check-a-draft-against-the-evidence)

**Can we catch an invented locker fee?** A travel assistant writes a fee in a sentence. A final comparison with a trusted price table can catch a changed number before the reply goes out.

Imagine putting the source receipt under the draft. Compare the amount for the same locker size in both places.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-check-a-draft-against-the-evidence.git
cd example-check-a-draft-against-the-evidence
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | size | units | draft |
| --- | --- | --- | --- |
| A | small | 2 | 2 |
| B | medium | 4 | 6 |
| C | large | 8 | 8 |

## Connect OriginChainDB

1. Create or choose a **development** database in [OriginChainDB](https://originchaindb.com/). Open **Connect** and copy its complete HTTPS database URL. Use a database access token that can create, insert into and read the sample table. Leave production data out of the exercise.
2. In a Bash or Zsh terminal, install the [Python SDK](https://github.com/originchaindb/originchaindb-python) and set the connection for this session. Paste the token at the hidden prompt. Keep it out of files and source control.

```sh
python -m pip install -r requirements.txt
export OC_URL='https://replace-with-the-database-address-from-Connect'
printf 'Database token > '
read -rs OC_TOKEN
echo
export OC_TOKEN
python run.py --live --load --check
```

3. The first load creates `unishop.fees` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT id, size, units, draft
FROM unishop.fees
ORDER BY id;
```

Read down the rows. Small and large agree. The middle draft sounds ordinary, but take a closer look.

### 2. Answer the question

```sql
SELECT id, units, draft
FROM unishop.fees
WHERE units <> draft;
```

Keep the unequal pair. B shows four units in the source and six in the draft. Our project holds that answer for review.

```json
[
  {
    "id": "B",
    "units": 4,
    "draft": 6
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.

## Take it further

Inspect how this project handles evidence before presenting an answer. The demonstration uses only the records in your practice table.

After the connected sample run, leave the environment variables set and run `python explore.py`.

## Try a change

Change only the draft to four. This numeric check can pass even if the wording is poor, so read the full reply too.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
