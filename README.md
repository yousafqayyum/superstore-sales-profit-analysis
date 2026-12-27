# Superstore Sales & Profit Leakage Analysis

An analysis of retail sales performance using PostgreSQL (SQL) for analysis and Power BI for visualisation.

## Research question

What are the primary drivers of profit leakage and low sales performance across Superstore's regions, products, and customer categories?

## Dataset

- 9,994 retail order records covering regions, states, cities, product categories and sub-categories, customer segments, ship modes, sales, quantity, discount and profit.
- The dataset is included at `data/Superstore.csv`.

## Tools

- **PostgreSQL** — table creation, data loading and SQL analysis
- **Power BI** — bar charts, scatter plots and dashboards

## Analysis questions and findings

1. **Which season has the most sales?**
   Autumn is the strongest season (about $856K in sales); Summer is the weakest (about $456K).

2. **Which region, state or city has fewer consumers?**
   Consumer counts were compared across region, state and city to find under-served locations.

3. **Which ship mode is used the most?**
   Standard Class is used most; Same Day is used least.

4. **What is the impact of discounts on sales and profit?**
   This is the key profit-leakage finding:
   - At 0% discount, average sales are $226.7 and average profit is **+$66.9**.
   - At 80% discount, average sales fall to $56.5 and average profit is **-$101.7**.
   - Deep discounting destroys profit instead of growing sales.

5. **Which category and sub-category sell the most and the least?**
   - Most: Technology — Phones, about $330K in sales.
   - Least: Office Supplies — Fasteners, about $3K in sales.

6. **How does unit price affect quantity demanded and overall sales?**
   Unit price (sales divided by quantity) was compared with average quantity demanded and average sales.

7. **Which customer segment is the largest?**
   Consumer is the largest segment (5,191 records), followed by Corporate (3,020) and Home Office (1,783) — so Consumer is the main segment to target.

## Conclusion

Profit leakage is driven mainly by deep discounting: heavily discounted orders lose money on average. Protecting margin means limiting extreme discounts, while Autumn demand, Phones, and the Consumer segment are the strongest areas to build on.

## SQL

Table creation, data loading and the seven analysis queries are in `sql/analysis_queries.sql`.

## Author

Yousaf Qayyum — BS Economics, International Islamic University Islamabad. Aspiring Junior Data Analyst and Research Assistant.
