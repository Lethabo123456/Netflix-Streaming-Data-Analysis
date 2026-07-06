# Netflix Streaming Data Analysis

## Project Overview

This project explores the Netflix Titles dataset using **SQL**, **MySQL**, **Python**, **Pandas**, and **Matplotlib** to uncover insights about Netflix's content library.

The analysis focuses on content distribution, genre popularity, production countries, release trends, ratings, directors, actors, and other key characteristics of Netflix's catalog.

---

## Objectives

This project answers the following business questions:

- What is the ratio of Movies to TV Shows?
- Which genres dominate Netflix?
- Which countries produce the most content?
- How has Netflix's catalog grown over time?
- What are the most common content ratings?
- Which directors have the most titles?
- Which actors appear most frequently?
- What are the longest movies and TV shows?
- What is the average movie duration and TV show length?

---

## Tools & Technologies

- MySQL Workbench 8.0 CE
- SQL
- Python
- Pandas
- SQLAlchemy
- PyMySQL
- Matplotlib
- Jupyter Notebook

---

## Dataset

Netflix Titles Dataset

- **Source:** Kaggle
- **Records:** 8,807
- **Columns:** 12

---

## Project Structure

```text
Netflix-Streaming-Data-Analysis/
│
├── data/
│   └── netflix_titles.csv
│
├── images/
│   ├── movie_vs_tv.png
│   ├── top_genres.png
│   ├── top_countries.png
│   ├── titles_added.png
│   └── ratings.png
│
├── notebook/
│   └── Netflix_Streaming_Analysis.ipynb
│
├── sql/
│   ├── 01_database_setup.sql
│   ├── 02_data_cleaning.sql
│   ├── 03_exploratory_analysis.sql
│   └── 04_advanced_analysis.sql
│
├── README.md
├── requirements.txt
└── .gitignore
```

---

## Data Cleaning

The dataset was cleaned before analysis by:

- Removing duplicate records
- Trimming whitespace
- Handling missing values
- Standardizing text fields
- Validating imported records in MySQL

---

## Key Insights

- Movies account for approximately **69.6%** of Netflix's catalog.
- TV Shows make up approximately **30.4%** of the catalog.
- The United States produces the largest amount of Netflix content.
- India ranks as the second-largest content producer.
- International Movies and Drama are among the most common genres.
- Netflix experienced rapid content growth between **2016 and 2020**.
- TV-MA is the most common content rating.
- Rajiv Chilaka is the director with the highest number of titles in the dataset.

---

## Visualizations

### Movie vs TV Show Distribution

![Movie vs TV](images/movie_vs_tv.png)

---

### Top Netflix Genres

![Top Genres](images/top_genres.png)

---

### Top Producing Countries

![Countries](images/top_countries.png)

---

### Titles Added by Year

![Titles Added](images/titles_added.png)

---

### Ratings Distribution

![Ratings](images/ratings.png)

---

## How to Run

1. Clone the repository.

```bash
git clone https://github.com/yourusername/Netflix-Streaming-Data-Analysis.git
```

2. Install the required packages.

```bash
pip install -r requirements.txt
```

3. Import the dataset into MySQL.

4. Update the database connection inside the notebook with your own MySQL credentials.

5. Run the notebook from top to bottom.

---

## SQL Scripts

The SQL folder is organized into four scripts:

- **01_database_setup.sql** – Database creation and setup
- **02_data_cleaning.sql** – Data quality checks and cleaning
- **03_exploratory_analysis.sql** – Exploratory SQL queries
- **04_advanced_analysis.sql** – Advanced SQL analysis and business insights

---

## Skills Demonstrated

- SQL
- Database Design
- Data Cleaning
- Exploratory Data Analysis (EDA)
- Data Visualization
- Business Insight Generation
- Python Programming
- Pandas
- MySQL
- Git & GitHub

---

## Author

**Lethabo Ledwaba**

Aspiring Data Analyst

LinkedIn: *https://www.linkedin.com/in/lethabo-ledwaba-104980370/*

GitHub: *https://github.com/Lethabo123456/Netflix-Streaming-Data-Analysis*
