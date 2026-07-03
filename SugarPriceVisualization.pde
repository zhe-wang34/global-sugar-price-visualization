/**
 * Lab7: Data Visualization
 * This program visualizes global sugar prices over time using a line graph. Users can hover over a data point to see its date and price.
 * by Zhe Wang
 * wanzhe@lafayette.edu
 * 4/11/2026
 */

Table table;
float[] prices;
String[] dates;
float minPrice;
float maxPrice;
int hoveredIndex = -1;

void setup() {
  size(1000, 600);
  // load the CSV file
  table = loadTable("SugarPrice.csv", "header");

  int n = table.getRowCount();
  // create arrays to store price and date data
  prices = new float[n];
  dates = new String[n];

  for (int i = 0; i < n; i++) {
    prices[i] = table.getFloat(i, "Price");
    dates[i] = table.getString(i, "Date");
  }

  minPrice = prices[0];
  maxPrice = prices[0];
  // find the minimum and maximum price in the dataset
  for (int i = 1; i < prices.length; i++) {
    if (prices[i] < minPrice) {
      minPrice = prices[i];
    }
    if (prices[i] > maxPrice) {
      maxPrice = prices[i];
    }
  }
  println("Min price: " + minPrice);
  println("Max price: " + maxPrice);
}

void draw() {
  background(255);
  drawAxes();
  drawLabels();
  drawLineGraph();
  findHoveredPoint();
  drawHoverInfo();
}

void drawAxes() {
  stroke(0);
  strokeWeight(2);
  // draw x-axis
  line(80, height - 80, width - 80, height - 80);
  // draw y-axis
  line(80, 80, 80, height - 80);
}

void drawLabels() {
  fill(0);

  // draw chart title
  textSize(27);
  stroke(10);
  textAlign(CENTER);
  text("Global Sugar Prices Over Time", width / 2, 65);

  // draw x-axis label
  textSize(25);
  text("Time", width / 2, height - 30);

  // draw y-axis label
  textSize(25);
  pushMatrix();
  translate(30, height / 2);
  text("Price", 10, 0);
  popMatrix();
}

void drawLineGraph() {
  stroke(50, 100, 200);
  strokeWeight(2);
  noFill();
  // line graph
  for (int i = 1; i < prices.length; i++) {
    float proportionX1 = (float)(i - 1) / (prices.length - 1);
    float x1 = 80 + proportionX1 * (width - 160);
    
    float proportionX2 = (float)i / (prices.length - 1);
    float x2 = 80 + proportionX2 * (width - 160);
    
    float proportionY1 = (prices[i - 1] - minPrice) / (maxPrice - minPrice);
    float y1 = (height - 80) - proportionY1 * (height - 160);
    
    float proportionY2 = (prices[i] - minPrice) / (maxPrice - minPrice);
    float y2 = (height - 80) - proportionY2 * (height - 160);
    
    // color higher-price segments red and lower-price segments blue
    if (prices[i] > (minPrice + maxPrice) / 2) {
      stroke(200, 50, 50);
    } else {
      stroke(50, 100, 200);
    }
    
    line(x1, y1, x2, y2);
  }
  // data point
  fill(50, 100, 200);
  noStroke();
  for (int i = 0; i < prices.length; i++) {
    float proportionX = (float)i / (prices.length - 1);
    float x = 80 + proportionX * (width - 160);
    
    float proportionY = (prices[i] - minPrice) / (maxPrice - minPrice);
    float y = (height - 80) - proportionY * (height - 160);
    
    ellipse(x, y, 3, 3);
  }
}

void findHoveredPoint() {
  hoveredIndex = -1;
  
  // check each point to see whether the mouse is near it
  for (int i = 0; i < prices.length; i++) {
    float proportionX = (float)i / (prices.length - 1);
    float x = 80 + proportionX * (width - 160);
    
    float proportionY = (prices[i] - minPrice) / (maxPrice - minPrice);
    float y = (height - 80) - proportionY * (height - 160);
    
    if (mouseX > x - 8 && mouseX < x + 8 &&
        mouseY > y - 8 && mouseY < y + 8) {
      hoveredIndex = i;
      break;
    }
  }
}

void drawHoverInfo() {
    // point's screen position
  if (hoveredIndex != -1) {
    float proportionX = (float)hoveredIndex / (prices.length - 1);
    float x = 80 + proportionX * (width - 160);
    
    float proportionY = (prices[hoveredIndex] - minPrice) / (maxPrice - minPrice);
    float y = (height - 80) - proportionY * (height - 160);
    
    // highlight the hovered point
    fill(255, 100, 100);
    noStroke();
    ellipse(x, y, 10, 10);
    
    // point text
    fill(0);
    textAlign(LEFT);
    textSize(14);
    
    // prepare the information to display
    String info1 = "Date: " + dates[hoveredIndex];
    String info2 = "Price: " + nf(prices[hoveredIndex], 0, 2);
    float boxX = x + 10;
    float boxY = y - 30;
    
    // draw the information box
    fill(255, 240);
    stroke(0);
    rect(boxX, boxY, 140, 45, 5);
    
    // draw the text inside the box
    fill(0);
    text(info1, boxX + 8, boxY + 15);
    text(info2, boxX + 8, boxY + 30);
  }
}
