# TTC Ridership

A minimal repo showcasing a handful of SQL queries.

**Dataset:** [TTC Ridership — All-Day Weekday for Surface Routes](https://open.toronto.ca/dataset/ttc-ridership-all-day-weekday-for-surface-routes/)
from the City of Toronto Open Data Portal — typical weekday boardings for
every TTC bus and streetcar route.

## Layout

```
data/
  ranking-surface-routes.xlsx
  ttc\_ridership.csv
queries/
  01\_top\_10\_routes.sql
  02\_ridership\_by\_type.sql
  03\_streetcar\_vs\_bus.sql
  04\_above\_average\_routes.sql
  05\_top\_route\_per\_type.sql
analysis.ipynb
```

## setup

```sh
pip install -r requirements.txt
```

The notebook expects the data at `data/ttc\_ridership.csv` directly.

