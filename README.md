Name: Zhe(Darren) Wang
Course: CS 105.02- Spring 2026 Digital Media
Assignment: Lab 7 (Data Visualization)

Description of Expected Result:
This program visualizes global sugar prices over time using a line graph. The data is loaded from a CSV file, and each data point represents the price at a specific date. The graph includes labeled axes and a title. When the user hovers over a data point, the program highlights that point and displays its corresponding date and price.

Paragraph (Inspiration, Design, Implementation, Experience):
My inspiration for this project comes from my interest in economic data and how prices of important commodities change over time. Sugar is a widely traded agricultural product, and I wanted to explore how its price fluctuates and how those changes can be clearly visualized. To design and implement this visualization, I first loaded the dataset from a CSV file using Processing’s Table function. I stored the data into two arrays for prices and dates. Then I calculated the minimum and maximum values so I could scale the data correctly on the screen. I created the line graph by converting each data point into a proportional position, spreading time evenly along the x-axis and mapping price values onto the y-axis. I connected the points with lines to show the overall trend. For interactivity, I added a hover feature by checking whether the mouse is close to a data point. When the user hovers over a point, it is highlighted and a small box shows the exact date and price. One thing I noticed during this process is how important coordinate scaling is when turning data into a visual form. I also added some color changes to make higher and lower price values easier to see. Working on this assignment helped me better understand how raw data can be turned into meaningful visualizations. One challenge was implementing the hover interaction without using built-in distance functions, which required careful condition checks. Overall, this project improved my understanding of both programming and data visualization. The intrinsic value of working with this data is that it allowed me to connect programming with real-world economic information. Instead of just looking at numbers, I was able to see actual historical trends, which made the project more interesting and meaningful.

References:
Data source: Federal Reserve Economic Data (FRED)
https://fred.stlouisfed.org/series/PSUGAISAUSDM
