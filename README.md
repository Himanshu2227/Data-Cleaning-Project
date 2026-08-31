# Data-Cleaning-Project
Project Overview

This project focuses on cleaning a layoffs dataset using MySQL.

The data cleaning process includes:
Removing duplicate records
Standardizing data
Handling null and missing values
Removing unnecessary rows and columns

Tools Used:
MySQL
SQL

Data Cleaning Steps:
Created a staging table to protect the original data.
Identified and removed duplicate records using ROW_NUMBER() and CTEs.
Standardized company, industry, and country names.
Converted the date column to the correct format.
Handled missing industry values.
Removed rows with unnecessary or insufficient data.
Removed the temporary id column.

Project Files:
Data_Cleaning_project.sql — Contains all SQL queries used for data cleaning.
Layoffs — csv file of raw data

Final Result
The dataset is cleaned and ready for further Exploratory Data Analysis (EDA) in SQL
