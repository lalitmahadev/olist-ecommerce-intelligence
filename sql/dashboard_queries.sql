# Monthly Revenue Trend 
  
CREATE OR REPLACE TEMPORARY VIEW `temp_mv__01f1f24ee7441655be639a044b29e87d` WITH METRICS
LANGUAGE YAML AS
$$
version: '1.1'
source: "---monthly_sales\r\nSELECT year_month, revenue, orders\r\nFROM workspace.gold.agg_monthly_sales\r\nWHERE year_month BETWEEN '2017-01' AND '2018-08'\r\nORDER BY year_month"
dimensions:
  - expr: source.*
measures:
  - name: count
    expr: COUNT(*)
    comment: Represents the total number of rows in the dataset. Use this measure to count all
    display_name: Count
$$;

SELECT
  `year_month` `year_month`,
  SUM(`revenue`) `sum(revenue)`
FROM
  temp_mv__01f1f24ee7441655be639a044b29e87d
GROUP BY
  `year_month`
  

# Revenue By product Category 
# category_name, COUNT(DISTINCT revenue) (Top Revenue Generating Categories Summary)
CREATE OR REPLACE TEMPORARY VIEW `temp_mv__01f1f24f012e1450b0ceb879f5cfa5d7` WITH METRICS
LANGUAGE YAML AS
$$
version: '1.1'
source: "---top_catogies\r\nSELECT category_name, revenue\r\nFROM workspace.gold.agg_category_performance\r\nORDER BY revenue DESC\r\nLIMIT 10"
dimensions:
  - expr: source.*
measures:
  - name: count
    expr: COUNT(*)
    comment: Represents the total number of rows in the dataset. Use this measure to count all
    display_name: Count
$$;

SELECT
  `category_name` `category_name`,
  COUNT(DISTINCT `revenue`) `countdistinct(revenue)`
FROM
  temp_mv__01f1f24f012e1450b0ceb879f5cfa5d7
GROUP BY
  `category_name`

# lowest rated seller 
# seller_id, seller_state, orders, avg_review_score, late_pct (Lowest Rated Sellers With Minimum Orders)
CREATE OR REPLACE TEMPORARY VIEW `temp_mv__01f1f24f3c981b2b95f169a346ab8170` WITH METRICS
LANGUAGE YAML AS
$$
version: '1.1'
source: "---worst_sellers\r\nSELECT seller_id, seller_state, orders, avg_review_score, late_pct\r\nFROM workspace.gold.agg_seller_scorecard\r\nWHERE orders >= 30\r\nORDER BY avg_review_score\r\nLIMIT 15"
dimensions:
  - expr: source.*
measures:
  - name: count
    expr: COUNT(*)
    comment: Represents the total number of rows in the dataset. Use this measure to count all
    display_name: Count
$$;

SELECT
  `seller_id` `seller_id`,
  `seller_state` `seller_state`,
  `orders` `orders`,
  `avg_review_score` `avg_review_score`,
  `late_pct` `late_pct`
FROM
  temp_mv__01f1f24f3c981b2b95f169a346ab8170
ORDER BY
  `orders` ASC

# Segments 
# segment, SUM(customers) (Customer Segment Summary with Spend and Revenue Metrics)
CREATE OR REPLACE TEMPORARY VIEW `temp_mv__01f1f24f2363157e91c9448a09a8abe8` WITH METRICS
LANGUAGE YAML AS
$$
version: '1.1'
source: "---segment\r\nSELECT segment, COUNT(*) AS customers, ROUND(AVG(monetary),1) AS avg_spend, ROUND(SUM(monetary)) AS revenue\r\nFROM workspace.gold.customer_segments\r\nGROUP BY segment"
dimensions:
  - expr: source.*
measures:
  - name: count
    expr: COUNT(*)
    comment: Represents the total number of rows in the dataset. Use this measure to count all
    display_name: Count
$$;

SELECT
  `segment` `segment`,
  SUM(`customers`) `sum(customers)`
FROM
  temp_mv__01f1f24f2363157e91c9448a09a8abe8
GROUP BY
  `segment`

# Revenue by cutomer state 
# customer_state, SUM(revenue) (State Level Revenue Delivery And Review Metrics Dataset)
CREATE OR REPLACE TEMPORARY VIEW `temp_mv__01f1f24f173f17b5b593eaa930500d56` WITH METRICS
LANGUAGE YAML AS
$$
version: '1.1'
source: "---state_performance\r\nSELECT customer_state, revenue, avg_delivery_days, late_pct, avg_review_score\r\nFROM workspace.gold.agg_state_performance\r\nORDER BY revenue DESC"
dimensions:
  - expr: source.*
measures:
  - name: count
    expr: COUNT(*)
    comment: Represents the total number of rows in the dataset. Use this measure to count all
    display_name: Count
$$;

SELECT
  `customer_state` `customer_state`,
  SUM(`revenue`) `sum(revenue)`
FROM
  temp_mv__01f1f24f173f17b5b593eaa930500d56
GROUP BY
  `customer_state`
