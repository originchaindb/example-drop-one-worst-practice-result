# Drop one worst practice result

**Sailing regattas** · [Watch the animated Workbench lesson](https://originchaindb.com/university/#3706) · [Market Store](https://originchaindb.com/university/animated/market-store/index.html#drop-one-worst-practice-result)

**What if one bad race can be discarded?** Our practice regatta awards fewer points for better finishes. Each team gets to drop its worst place once, so the overall order might change.

Write the three finishes on cards. Remove exactly one card carrying the largest number in each pile.

## Get the project

Use Python 3.12. The included sample is fictional. You can start with the offline preview without credentials.

```sh
git clone https://github.com/originchaindb/example-drop-one-worst-practice-result.git
cd example-drop-one-worst-practice-result
python3 -m venv .venv
source .venv/bin/activate
python run.py --check
```

On Windows activate the environment with `.venv\Scripts\Activate.ps1`. The preview uses SQLite in memory. For the actual OriginChainDB exercise, continue below.

## Sample data

The editable input is [sample.json](sample.json). Each row has a unique `id`.

| id | team | place |
| --- | --- | --- |
| A | Coral | 2 |
| B | Coral | 6 |
| C | Coral | 1 |
| D | Bay | 3 |
| E | Bay | 2 |
| F | Bay | 3 |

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

3. The first load creates `unishop.races` and inserts the sample. Rerun with `python run.py --live --check` to read it without loading again. If a load fails partway, inspect that table first and start the exercise in a fresh sandbox. The script never drops an existing table.
4. To follow along in Workbench instead, open SQL and run [workbench.sql](workbench.sql) one statement at a time. Skip CREATE and INSERT if the sample already exists.

## Read the results

### 1. Inspect the data

```sql
SELECT team, SUM(place) AS raw_score
FROM unishop.races
GROUP BY team
ORDER BY team;
```

Add every place first. Bay has eight points and Coral has nine. Bay leads on the raw totals.

### 2. Answer the question

```sql
SELECT team, SUM(place) - MAX(place) AS adjusted
FROM unishop.races
GROUP BY team
ORDER BY adjusted;
```

Subtract the largest place per team. Coral drops six and finishes on three. Bay finishes on five, so Coral moves ahead.

```json
[
  {
    "team": "Coral",
    "adjusted": 3
  },
  {
    "team": "Bay",
    "adjusted": 5
  }
]
```

[expected.json](expected.json) contains both results captured on OriginChainDB. The check compares row values and counts without requiring a particular display order.


## Try a change

Bay had two threes. Subtracting one maximum removes one result, even when there is a tie.

Edit a local copy of `sample.json` and run `python run.py`. Leave off `--check` when you change the input. For a new connected run, use a fresh development database. Clear the terminal variables when you finish with `unset OC_TOKEN OC_URL`.
