# User Journey Funnel Analysis
A full-stack data analytics project that tracks how users move from website visit to purchase — and identifies exactly where they drop off.

## Overview

Companies lose potential customers at every stage of the buying journey. This project analyzes a 10,000-user dataset to map the complete user funnel, find drop-off points, and surface actionable business recommendations.

**Business Question:** Why are only 1 in 10 visitors converting to buyers — and what can be done about it?

## Dataset

| Field | Description |
|---|---|
| `user_id` | Unique user identifier |
| `event_type` | Stage: visit, signup, add_to_cart, purchase |
| `event_time` | Timestamp of the event |
| `device` | Desktop or mobile |
| `location` | City (Delhi, Mumbai, Kolkata, Chennai, Bangalore) |
| `traffic_source` | Organic, Ads, Social, Referral |
| `session_id` | Unique session per user |
| `time_spent_sec` | Time spent on site in seconds |
| `conversion` | 1 = converted, 0 = did not convert |

- **Total records:** ~20,000+ rows (multiple events per user)
- **Users tracked:** 10,000
- **Time period:** 2024

## Tools Used

| Tool | Purpose |
|---|---|
| Python (Pandas, NumPy) | Data loading, cleaning, EDA |
| Matplotlib, Plotly | Data visualization |
| MySQL | Querying and aggregating funnel data |
| SQLAlchemy | Connecting Python to MySQL |
| Power BI | Interactive dashboard |

## Project Steps

### 1. Data Loading & Cleaning (Python)
- Loaded the CSV dataset into a Pandas DataFrame
- Checked for nulls, duplicates, and incorrect data types
- Standardized column formats and removed inconsistencies

### 2. Exploratory Data Analysis (Python)
- Funnel stage distribution (how many users at each step)
- Drop-off rate calculation between each stage
- Conversion breakdown by device, traffic source, and location
- Time-spent analysis across user segments

### 3. SQL Analysis (MySQL)
- Connected Python to MySQL via SQLAlchemy
- Loaded the cleaned dataset into the `funnel_analysis` database
- Ran 7 business queries covering stage counts, conversion rates, traffic source performance, and location-wise breakdowns

### 4. Power BI Dashboard
- Built an interactive dashboard on top of the MySQL data
- Visualizes the full funnel, drop-offs, and segment-level conversion rates

## Dashboard

> **File:** `funnel_dashboard.pbit`

Open in Power BI Desktop. Connect it to your local MySQL `funnel_analysis` database when prompted.

**Dashboard includes:**
- Funnel chart (visit → signup → add to cart → purchase)
- Conversion rate by traffic source
- Device-wise user split
- Location-wise conversion comparison

## Key Results

| Funnel Stage | Users | Conversion Rate | Drop-off |
|---|---|---|---|
| Visit | 10,000 | 100% | — |
| Signup | 5,988 | 59.88% | 40.12% |
| Add to Cart | 3,026 | 50.53% | 49.47% |
| Purchase | 1,033 | 34.14% | 65.86% |

**Overall conversion rate: 10.33%** — only 1 in 10 visitors becomes a buyer.

### Top Findings

- **Biggest leak:** Add to Cart → Purchase (66% drop-off). Cart abandonment is the #1 problem.
- **Traffic:** Organic brings the most conversions (541), making it the highest-ROI channel.
- **Device:** 70% of users are on mobile — mobile UX is the highest-priority fix.
- **Location:** All 5 cities convert at ~10%. No geo-specific problem; nationwide campaigns apply equally.
- **Avg. time on site:** 302.67 seconds (~5 minutes).

### Business Recommendations

1. **Visit → Signup drop (40%):** Add Google/OTP login and a first-visit discount to reduce friction.
2. **Signup → Cart drop (49%):** Send personalized product recommendations immediately after signup.
3. **Cart → Purchase drop (66%):** Add trust badges, cut checkout steps, and trigger exit-intent offers.

> If cart-to-purchase rate improves from 34% to 50%, overall revenue nearly doubles — without acquiring a single new user.

---

## How to Run

### Prerequisites
- Python 3.8+
- MySQL Server running locally
- Power BI Desktop

### Setup

**1. Install Python dependencies**
```bash
pip install pandas numpy matplotlib plotly sqlalchemy mysql-connector-python
```

**2. Set up MySQL database**
```sql
CREATE DATABASE funnel_analysis;
USE funnel_analysis;
```

**3. Set environment variables** (do not hardcode credentials)
```bash
export DB_USER=your_mysql_username
export DB_PASSWORD=your_mysql_password
export DB_HOST=localhost
```

**4. Run the notebook**
```bash
jupyter notebook funnel_analysis.ipynb
```
The notebook will load the dataset, perform EDA, and push the cleaned data to MySQL.

**5. Run SQL queries**

Open `funnel_sql_queries.sql` in MySQL Workbench or any SQL client and execute against the `funnel_analysis` database.

**6. Open the Power BI dashboard**

Open `funnel_dashboard.pbit` in Power BI Desktop and connect to your local MySQL instance when prompted.

---

## Project Structure

```
user-journey-funnel-analysis/
│
├── funnel_analysis.ipynb        # Python EDA and data cleaning
├── funnel_sql_queries.sql       # MySQL queries with documented results
├── funnel_dashboard.pbit        # Power BI dashboard template
└── README.md                    # Project documentation
```

---

## Author

**[Your Name]**  
[LinkedIn](#) | [GitHub](#) | [Email](#)
