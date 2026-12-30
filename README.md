# The Art Market Index - Beyond the Masterpiece

## About the Project

I wanted to explore how data could help us understand the prices of paintings, the artists behind them and the different details that may affect the art market.

This project brings together my interest in art and data analysis. I used a painting dataset to explore prices, artists, locations, subjects, styles, materials and delivery details.

## About the Dataset

I sourced the dataset from Kaggle: **Art Market Dataset: Selling Paintings Prediction**.

It contains:
- 2,500 painting records
- 10 columns of information
- Details about artists, painting subjects, styles and materials
- Painting sizes, frames and locations
- Prices in US dollars
- Delivery times and shipment details

The analysis in this project is based on the records available in this dataset. It does not represent the entire art market.

## Tools Used

| Tool | How I used it |
|---|---|
| Python | To explore and prepare the data |
| Pandas | To check, clean and work with the dataset |
| Google Colab | To write and run Python code |
| Google BigQuery | To store the data and work with SQL queries |
| SQL | To compare artists, prices, locations and other details |
| Tableau Desktop | To create six dashboards and present the results |
| Scikit-learn | To test different models for painting price prediction |

## What I Did

I followed these steps throughout the project:

1. Loaded the dataset into Google Colab.
2. Used Python and Pandas to inspect and prepare the data.
3. Checked the information and explored the different painting details.
4. Uploaded the prepared data into Google BigQuery.
5. Used SQL queries to answer questions about artists, prices, locations, subjects, materials and delivery.
6. Created six Tableau dashboards to show the findings.
7. Tested three models to see whether the available painting details could help estimate painting prices.

## Machine Learning

I tested three models:

- Dummy Regressor
- Linear Regression
- Random Forest

I also created extra details from painting dimensions, including width, height and area, to see whether they would improve the results.

The Dummy Regressor performed better than the other two models in the cross-validation results. However, the results from all three models showed that the available information was not enough to make reliable painting price predictions.

Adding the extra painting dimensions did not improve the results in a meaningful way.

## What I Learned

This project helped me understand how data can be used to explore the art market from different angles.

I learned how to prepare a dataset, write SQL queries, compare information and present findings through Tableau dashboards. I also learned that predicting painting prices is difficult when important details about artists, previous sales and the history of a painting are not available.

## What Could Be Explored Next

The project could be taken further by:
- Adding more painting records from different artists and locations.
- Including previous sale prices and auction history.
- Adding more information about artists and their exhibition history.
- Exploring how painting size, material and condition relate to price.
- Testing the prediction models again with more detailed information.

## Research Brief

The full research brief explains the project, the steps I followed, the findings from the analysis and the machine learning results in more detail.

[Read the full research brief](./THE%20ART%20MARKET%20INDEX%282%29.pdf)
