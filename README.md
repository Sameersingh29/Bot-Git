# Bot-Git

A bot that simulates natural GitHub activity: a random number of commits (1–6) at random times on random days.

## Usage
```sh
./bot.sh [year]   # defaults to the current year
```

## How it works
- Each day of the year has a ~20% chance of being skipped
- Active days get 1–6 commits at random times
- Each commit updates `data.json` with the commit timestamp
- Author/committer dates are backdated so the graph reflects the whole year
- Pushes when finished
