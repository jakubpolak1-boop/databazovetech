import psycopg2
import matplotlib.pyplot as plt

conn = psycopg2.connect(
    dbname="amazonbooks_dbt",
    user="postgres",
    password="Student",
    host="localhost",
    port="5432"
)
cur = conn.cursor()

# 1. Top 10 najhodnotenejších kníh
cur.execute("""
    SELECT LEFT(b.title, 35) AS title, COUNT(*) AS cnt
    FROM dbt_gold.fact_rating f
    JOIN dbt_gold.dim_book b ON f.isbn = b.isbn
    WHERE b.title IS NOT NULL
    GROUP BY b.title
    ORDER BY cnt DESC
    LIMIT 10;
""")
books_data = cur.fetchall()
books_data.reverse()

# 2. Počet hodnotení podľa vzdelania
cur.execute("""
    SELECT COALESCE(u.education_level, 'Neznáme') AS edu,
           COUNT(*) AS cnt
    FROM dbt_gold.fact_rating f
    LEFT JOIN dbt_gold.dim_user u ON f.user_id = u.user_id
    GROUP BY 1
    ORDER BY cnt DESC;
""")
edu_data = cur.fetchall()

# 3. Vývoj hodnotení v čase po mesiacoch
cur.execute("""
    SELECT TO_CHAR(d.full_date, 'YYYY-MM') AS ym, COUNT(*) AS cnt
    FROM dbt_gold.fact_rating f
    JOIN dbt_gold.dim_date d ON f.date_id = d.date_id
    GROUP BY 1
    ORDER BY 1;
""")
date_data = cur.fetchall()

cur.close()
conn.close()

plt.figure(figsize=(15, 10))

# Graf 1
plt.subplot(2, 2, 1)
titles = []
book_counts = []
for row in books_data:
    titles.append(row[0])
    book_counts.append(row[1])
plt.barh(titles, book_counts, color="steelblue")
plt.title("Top 10 najčastejšie hodnotených kníh")
plt.xlabel("Počet hodnotení")
plt.grid(axis="x", linestyle="--", alpha=0.6)

# Graf 2
plt.subplot(2, 2, 2)
edus = []
edu_counts = []
for row in edu_data:
    edus.append(row[0])
    edu_counts.append(row[1])
plt.bar(edus, edu_counts, color="teal")
plt.title("Počet hodnotení podľa vzdelania")
plt.ylabel("Počet hodnotení")
plt.xticks(rotation=20)
plt.grid(axis="y", linestyle="--", alpha=0.6)

# Graf 3
plt.subplot(2, 1, 2)
months = []
month_counts = []
for row in date_data:
    months.append(row[0])
    month_counts.append(row[1])
plt.plot(months, month_counts, marker="o", color="darkorange")
plt.title("Vývoj počtu hodnotení v čase (po mesiacoch)")
plt.ylabel("Počet hodnotení")
plt.xticks(rotation=45)
plt.grid(True, linestyle="--", alpha=0.6)

plt.tight_layout()
plt.savefig("dashboard_amazonbooks.png", dpi=200)
print("Hotovo!")