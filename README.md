# Layoffs Data Cleaning & Exploratory Data Analysis

A SQL project focused on cleaning and analyzing a messy real-world layoffs dataset using MySQL.

## Project Overview

The dataset contained inconsistent values, duplicate records, missing information, and dates stored in different formats. The project involved cleaning and transforming the data before performing exploratory analysis to identify meaningful layoff trends.

## Data Cleaning

- Identified and removed duplicate records using `ROW_NUMBER()`
- Standardized company, industry, and country values
- Handled missing and blank values
- Used self-joins to populate missing industry information
- Converted date values from text to `DATE` format
- Created a cleaned dataset for analysis

## Exploratory Data Analysis

- Analyzed layoffs by company, industry, country, and year
- Identified top companies by layoffs using `DENSE_RANK()`
- Calculated rolling monthly layoff totals using window functions
- Identified countries and industries with the highest layoffs
- Analyzed yearly layoff trends
- Compared company and country-level layoffs across years

## SQL Techniques

`CTEs` · `Window Functions` · `DENSE_RANK()` · `ROW_NUMBER()` · `JOINs` · `GROUP BY` · `Aggregations` · `Data Cleaning` · `Date Functions`

## Files

- `layoffs-data-cleaning.sql` — Data cleaning and transformation queries
- `layoffs-eda.sql` — Exploratory data analysis queries

## Tools

**MySQL | SQL**
