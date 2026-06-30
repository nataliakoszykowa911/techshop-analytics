# TechShop Analytics

Projekt analityczny SQL dla sklepu internetowego **TechShop Polska**. Zawiera schemat bazy danych e-commerce, dane testowe oraz 5 zapytań KPI przygotowanych na spotkanie zarządu — od Customer Lifetime Value po segmentację RFM klientów.

## Struktura repozytorium

```
techshop-analytics/
├── README.md
├── schema/
│   ├── 01_ddl.sql          # Schemat tabel + widok rfm_summary (bonus)
│   └── 02_seed_data.sql    # Dane testowe (63 zamówienia)
└── queries/
    ├── 01_customer_clv.sql
    ├── 02_monthly_trend.sql
    ├── 03_basket_analysis.sql
    ├── 04_at_risk_products.sql
    └── 05_rfm_segmentation.sql
```

## Wymagania

- **PostgreSQL 14+** (zalecane)
- **DBeaver** (lub inny klient SQL)

## Instrukcja uruchomienia w DBeaver

### Krok 1 — Utwórz bazę danych

1. Otwórz DBeaver i połącz się z serwerem PostgreSQL.
2. Kliknij prawym na **Databases** → **Create New Database**.
3. Nazwa: `techshop` → **OK**.

### Krok 2 — Załaduj schemat

1. Kliknij prawym na bazę `techshop` → **SQL Editor** → **New SQL Script**.
2. Otwórz plik `schema/01_ddl.sql` i wklej całą zawartość (lub **File → Open**).
3. Zaznacz cały skrypt i naciśnij **Ctrl+Enter** (Execute).

### Krok 3 — Załaduj dane testowe

1. W nowym skrypcie SQL otwórz `schema/02_seed_data.sql`.
2. Zaznacz całość i wykonaj (**Ctrl+Enter**).

### Krok 4 — Uruchom zapytania analityczne

1. Otwórz każdy plik z folderu `queries/` (od `01` do `05`).
2. Wykonaj zapytanie (**Ctrl+Enter**).
3. Wyniki pojawią się w panelu **Data** na dole.

### Krok 5 — Weryfikacja danych

```sql
SELECT COUNT(*) FROM customers;   -- 12
SELECT COUNT(*) FROM products;   -- 18
SELECT COUNT(*) FROM orders;     -- 63
SELECT COUNT(*) FROM order_items;
```

## Opis zapytań

### 1. `01_customer_clv.sql` — Customer Lifetime Value

Identyfikuje **top-10 klientów** wg łącznej wartości zamówień (`clv`). Mierzy lojalność: liczbę zamówień, średnią wartość koszyka, okres aktywności (dni między pierwszym a ostatnim zakupem) oraz ranking `RANK()`.

**KPI:** CLV, AOV, customer ranking

### 2. `02_monthly_trend.sql` — Miesięczny trend przychodów

Pokazuje **miesięczny przychód** z wzrostem MoM (`LAG`) i **średnią kroczącą 3-miesięczną** (`AVG() OVER`). Umożliwia ocenę sezonowości i dynamiki sprzedaży.

**KPI:** revenue, MoM growth %, 3-month moving average

### 3. `03_basket_analysis.sql` — Analiza koszyka

Analizuje **strukturę koszyka per kategoria produktu**: średnia liczba sztuk, średnia wartość zamówienia, udział % w przychodzie i ranking kategorii.

**KPI:** revenue share %, category rank, avg items per order

### 4. `04_at_risk_products.sql` — Produkty zagrożone

Wykrywa produkty ze **spadkiem przychodu >30%** w porównaniu do poprzedniego kwartału. Klasyfikuje je jako `URGENT` (>50%) lub `WARNING` (30–50%).

**KPI:** quarter-over-quarter decline %, product alerts

### 5. `05_rfm_segmentation.sql` — Segmentacja RFM

**Część A:** scoring RFM per klient (`NTILE(5)` dla Recency, Frequency, Monetary) z przypisaniem segmentu (Champions, Loyal Customers, Potential Loyalists, At Risk, Lost).

**Część B:** podsumowanie segmentów — liczba klientów, średni CLV, średnia liczba zamówień i łączny przychód.

**KPI:** RFM scores, customer segments, segment revenue

## Zrzut ekranu — Zadanie 5 (RFM, Część B)

![Podsumowanie segmentów RFM](rfm_segment_summary.png)

Wynik zapytania Części B — podsumowanie segmentów klientów:

| segment             | customers_count | avg_clv   | avg_orders | total_revenue |
|---------------------|-----------------|-----------|------------|---------------|
| Potential Loyalists | 4               | 29,868.25 | 5.8        | 119,473       |
| Lost                | 4               | 24,218.25 | 5.5        | 96,873        |
| At Risk             | 2               | 11,496.00 | 4.0        | 22,992        |
| Loyal Customers     | 2               | 8,245.00  | 4.0        | 16,490        |

## Użyte techniki SQL

| Technika          | Pliki                                      |
|-------------------|--------------------------------------------|
| CTE               | wszystkie 5 zapytań                        |
| `RANK()`          | 01, 03                                     |
| `LAG()`           | 02                                         |
| `AVG() OVER`      | 02                                         |
| `NTILE()`         | 05                                         |
| `DATE_TRUNC`      | 02, 04                                     |
| `TO_CHAR`         | 02                                         |
| `NULLIF`          | 02, 04                                     |
| `CASE WHEN`       | 04, 05                                     |
| `GROUP BY/HAVING` | 01                                         |
| `CROSS JOIN`      | 03                                         |
| `CREATE VIEW`     | 01 (bonus: `rfm_summary`)                  |

## Autor

Zadanie zaliczeniowe — Kurs Data Engineering, Miesiąc 1: SQL
