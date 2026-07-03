# Global Sugar Price Visualization

An interactive time-series visualization of global sugar prices built with Processing. This project uses CSV data to display long-term price trends and allows users to view exact date-price information through hover interaction.

## Demo

![Demo Screenshot](demo.jpg)

## Overview

This project visualizes changes in global sugar prices over time using a line graph. The program loads sugar price data from a CSV file, stores date and price values, scales the data to fit the chart area, and renders a connected time-series graph.

The visualization also includes hover tooltips. When users move the cursor near a data point, the program highlights that point and displays its corresponding date and sugar price.

## Features

- Loaded global sugar price data from a CSV file
- Parsed date and price values using Processing's `Table` function
- Stored data in arrays for easier access and visualization
- Calculated minimum and maximum price values for dynamic scaling
- Mapped time values to the x-axis and sugar prices to the y-axis
- Rendered a connected line graph to show long-term price trends
- Added hover interaction to highlight selected points and display exact values
- Used color changes to make higher and lower price values easier to interpret

## Tools Used

- Processing
- CSV data
- Data visualization
- Interactive graphics

## Data Source

The project uses global sugar price data from the Federal Reserve Economic Data database.

Data series: [FRED PSUGAISAUSDM](https://fred.stlouisfed.org/series/PSUGAISAUSDM)

## What I Learned

Through this project, I practiced transforming raw economic data into a visual and interactive format. I learned how to load and parse CSV data, scale numerical values to screen coordinates, draw a time-series graph, and improve readability through hover-based interaction.

This project also helped me better understand the importance of coordinate scaling in data visualization. Instead of only looking at raw numbers, I was able to use programming to reveal historical price trends in a clearer and more meaningful way.
