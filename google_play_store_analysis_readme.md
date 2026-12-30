# 📱 Google Play Store: Market, Monetization & App Performance Analysis

![SQL](https://img.shields.io/badge/SQL-Database%20Views-blue?style=flat-square&logo=postgresql)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboards-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![Dataset](https://img.shields.io/badge/Dataset-9%2C659%20Apps-brightgreen?style=flat-square)
![Status](https://img.shields.io/badge/Status-Completed-success?style=flat-square)

An end-to-end **Data Analytics** project using **SQL** and **Power BI** to analyze **9,659 apps** across **33 categories** on the Google Play Store. This project answers **14 core business questions** using modular SQL views and visualizes market dynamics, user engagement, app quality, and monetization strategies through interactive Power BI dashboards.

---

## 🎯 Project Objective

- **Market Landscape:** Understand which categories dominate in app supply, total installs, and user reviews.
- **Monetization Analysis:** Compare Free vs. Paid business models and estimate paid revenue generation across categories.
- **Quality & Reliability:** Evaluate app ratings, content ratings, app sizes, and missing data patterns.
- **SQL & BI Integration:** Answer 14 structured business questions with SQL views and present them in interactive Power BI dashboards.
- **Actionable Insights:** Translate analytical findings into clear, strategic recommendations for app developers and businesses.

---

## 📊 Key Performance Indicators (KPIs)

| Metric | Value |
| :--- | :--- |
| **Total Apps** | 9,659 |
| **Total Categories** | 33 |
| **Total Installs** | 75.32 Billion |
| **Total Reviews** | 2.09 Billion |
| **Average Rating** | 4.17 / 5.0 |
| **Missing Ratings** | 1,463 (15.1%) |
| **Free vs. Paid Split** | 92.2% Free (8,905) / 7.8% Paid (754) |
| **Est. Paid Revenue** | $291.1 Million *(Price × Installs)* |

---

## 🗂️ Dataset & Data Cleaning Summary

- **Source:** Google Play Store Apps Dataset (`googleplaystore.csv`)
- **Timeframe:** Apps last updated between 2010 and 2018
- **Granularity:** One unique row per app (`app_name` is unique)
- **Missing Data:** 1,463 missing ratings (15.1%) and 1,228 missing app sizes (13%)

**Cleaning Steps Performed:**
- Standardized `Installs`, `Price`, and `Reviews` into numeric data types.
- Converted app sizes into a uniform megabyte (`Size_MB`) metric.
- Deduplicated records to ensure one row per unique app.

---

## 🗄️ Database Schema

The project uses a single cleaned fact table: `play_store_apps`

| Column Name | Data Type | Description |
| :--- | :--- | :--- |
| `app_name` | `TEXT` | Unique name of the app |
| `Category` | `TEXT` | App category (33 distinct categories) |
| `Rating` | `DECIMAL` | User rating from 1.0 to 5.0 (contains NULLs) |
| `Reviews` | `INT` | Total number of user reviews |
| `Installs` | `BIGINT` | Minimum install count |
| `app_type` | `TEXT` | Monetization model (`Free` or `Paid`) |
| `Price` | `DECIMAL` | App price in USD |
| `content_rating` | `TEXT` | Target age group (e.g., Everyone, Teen) |
| `Genres` | `TEXT` | Full genre label |
| `Primary_Genre` | `TEXT` | Main genre |
| `Last_Updated` | `DATE` | Date the app was last updated |
| `Current_Ver` | `TEXT` | Current app version |
| `Android_Ver` | `TEXT` | Required Android version |
| `Size_MB` | `DECIMAL` | App size in megabytes (contains NULLs) |
| `Min_Android` | `DECIMAL` | Minimum required Android version |

---

## 🔍 Business Questions Answered (SQL Views)

All 14 business questions were solved by creating dedicated SQL views on top of `play_store_apps`, utilizing aggregations, filtering, subqueries, and window functions (`ROW_NUMBER()`):

1. **Category-wise App Count (`apps_category_wise_1`):** Top 5 categories (Family, Game, Tools, Business, Medical) hold **46.2%** of all apps. Family leads with 1,874 apps (19.4%).
2. **Top 10 Categories by Installs (`category_wise_installs_2`):** Game, Communication, and Tools generate **43.3%** of all 75.3B installs. Top 10 categories account for **84.9%** of total demand.
3. **Top 10 Categories by Reviews (`category_wise_review_3`):** Game leads with 590.8M reviews (28.2% of 2.1B). Top 3 categories hold **52.8%** of all reviews.
4. **Free vs. Paid Distribution (`free_paid_apps_4`):** 8,905 Free apps (**92.2%**) vs. 754 Paid apps (**7.8%**).
5. **Top 5 Apps by Installs, Ranked by Reviews (`appname_wise_installs_5`):** Facebook, WhatsApp Messenger, Instagram, Messenger, and Subway Surfers all exceed 1B+ installs; Facebook leads with 78.2M reviews.
6. **Perfect 5.0 Rated Apps (`apps_rating5_6a`, `apps_rating_review_6b`):** 271 apps hold a 5.0 rating, but the highest has only 141 reviews (median = 4), proving 5.0 ratings on low review counts are unreliable.
7. **Most Expensive Regular Paid Apps Under $50 (`apps_paidless50_7b`):** Regular paid apps top out at **$46.99** (excluding ~$400 novelty *"I Am Rich"* apps). Median paid price is **$2.99**.
8. **Content Rating Breakdown (`content_rating_8`):** `Everyone` accounts for **81.8%** (7,903 apps), followed by `Teen` (10.7%).
9. **Top 5 Categories with Missing Ratings (`missing_rating_category_apps_9`):** 1,463 apps (15.1%) lack ratings, led by Family (225 apps), mostly due to new or low-install listings.
10. **Top 5 Largest Apps by Size (`apps_size_installs_10`):** 14 apps hit the 100 MB cap (mostly games like *Hungry Shark Evolution* and *SimCity BuildIt*). Median app size is **12 MB**.
11. **High-Scale, High-Quality Categories (`Q_11`):** Only 5 categories have 200+ rated apps and an average rating > 4.20: **Personalization, Social, Game, Health & Fitness, and Sports**.
12. **Top 5 Revenue-Generating Paid Categories (`Q_12`):** Family leads with **~$115.7M** estimated revenue (39.7% of $291.1M total). Top 5 categories generate **85.3%** of all paid revenue.
13. **Top 5 Tools Apps Above Average Installs (`Q_13`):** Dominated by major publishers: Google (1B), Clean Master (500M), Security Master (500M), SHAREit (500M), and Google Translate (500M).
14. **Most-Reviewed App per Major Category (`Q_14`):** Uses `ROW_NUMBER() OVER (PARTITION BY Category ORDER BY Reviews DESC)`:
    - **Social:** Facebook (78.2M)
    - **Communication:** WhatsApp Messenger (69.1M)
    - **Game:** Clash of Clans (44.9M)
    - **Tools:** Clean Master (42.9M)
    - **Family:** Minion Rush (10.2M)

---

## 📈 Power BI Dashboards

Two interactive dashboards were built directly from the SQL views:

### 1. Market Overview Dashboard
- Executive KPI cards (Total Apps, Categories, Installs, Reviews, Avg Rating, Missing Ratings).
- Category-wise breakdowns for App Count, Installs, and Reviews.
- Content rating distribution, Free vs. Paid donut chart, and top 5.0-rated apps by review count.

> *Add your dashboard screenshot here:*
> `![Market Overview Dashboard](images/dashboard_market_overview.png)`

### 2. Monetization Dashboard
- Monetization KPIs (Total Apps, Paid Apps, Free Apps, Paid Reviews, Est. Paid Revenue).
- Category-wise estimated paid revenue (Family, Lifestyle, Game, Finance, Photography).
- Paid vs. Free share of Installs (0.08% Paid) and Reviews (0.31% Paid).
- Most expensive novelty apps (~$400) vs. regular paid apps under $50.

> *Add your dashboard screenshot here:*
> `![Monetization Dashboard](images/dashboard_monetization.png)`

---

## 💡 Key Analytical Findings

- **Concentrated Market:** The top 5 categories hold 46% of all apps, while Game, Communication, and Tools capture 43% of total installs.
- **Free Model Dominates:** 92.2% of apps are Free. Paid apps have a median of only 1K installs compared to 100K for Free apps, accounting for just **0.08%** of total installs and **0.31%** of total reviews.
- **Ratings vs. Growth:** Average rating is high (4.17), yet rating alone has almost no correlation with installs. Review volume and installs move closely together.
- **Paid Revenue Concentration:** Family leads estimated paid revenue (~$116M, ~40% of total), even though it is not the #1 category by total installs.

---

## 🚀 Strategic Recommendations

1. **Avoid Saturated Niches Without Differentiation:** New developers should avoid crowded categories like Family and Tools unless offering a clear competitive edge; consider high-rated niches like **Personalization** and **Education**.
2. **Leverage Freemium in High-Volume Categories:** Target Game, Communication, and Social with a Free model monetized via ads or in-app purchases.
3. **Optimize Paid Pricing:** Price paid apps within the **$1 to $5** sweet spot (median is $2.99) and focus on Family, Lifestyle, and Game for paid revenue potential.
4. **Drive Early Reviews:** Prompt users to rate and review early—15% of apps have no rating, which hurts discoverability and user trust.
5. **Evaluate Quality Holistically:** Always assess app performance using **Rating paired with Review Count** rather than rating alone.

---

## 🛠️ Tech Stack

- **SQL:** Data querying, views, aggregations, subqueries, and window functions.
- **Power BI:** Data modeling, DAX measures, and interactive dashboard design.
- **Dataset:** CSV (`googleplaystore.csv`).

---

## ⚙️ How to Use This Repository

1. **Clone the repository:**
   ```bash
   git clone https://github.com/your-username/google-play-store-analysis.git
   ```
2. **Load the data:** Import the cleaned `googleplaystore.csv` dataset into your SQL database as `play_store_apps`.
3. **Run SQL scripts:** Execute the SQL scripts to create all 14 analytical views.
4. **Explore Dashboards:** Open the Power BI (`.pbix`) file and connect it to your SQL database to interact with the Market Overview and Monetization dashboards.