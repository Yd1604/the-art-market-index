{\rtf1\ansi\ansicpg1252\cocoartf2822
\cocoatextscaling0\cocoaplatform0{\fonttbl\f0\fnil\fcharset0 Georgia;}
{\colortbl;\red255\green255\blue255;\red0\green0\blue0;}
{\*\expandedcolortbl;;\cssrgb\c0\c0\c0;}
\paperw11900\paperh16840\margl1440\margr1440\vieww28600\viewh18000\viewkind0
\deftab720
\pard\pardeftab720\sa240\partightenfactor0

\f0\fs24 \cf0 \expnd0\expndtw0\kerning0
\outl0\strokewidth0 \strokec2 -- ============================================================\uc0\u8232 -- THE ART MARKET INDEX\u8232 -- Beyond the Masterpiece\u8232 -- ART MARKET DATA ANALYSIS USING GOOGLE BIGQUERY\u8232 -- ============================================================\
-- PROJECT TABLE:\uc0\u8232 -- segmentation-project-503000.art_market_dataset.art_market\
-- ============================================================\uc0\u8232 -- QUERY 01: VIEW THE DATASET\u8232 -- Purpose: Preview the painting records.\u8232 -- ============================================================\
SELECT *\uc0\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 LIMIT 10;\
-- ============================================================\uc0\u8232 -- QUERY 02: COUNT TOTAL PAINTINGS\u8232 -- Purpose: Find the total number of painting records.\u8232 -- ============================================================\
SELECT\uc0\u8232 COUNT(*) AS total_paintings\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 ;\
-- ============================================================\uc0\u8232 -- QUERY 03: COUNT UNIQUE PAINTERS\u8232 -- Purpose: Identify how many different painters\u8232 -- are represented in the dataset.\u8232 -- ============================================================\
SELECT\uc0\u8232 COUNT(DISTINCT name_of_painter) AS unique_painters\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 ;\
-- ============================================================\uc0\u8232 -- QUERY 04: PAINTING PRICE STATISTICS\u8232 -- Purpose: Calculate average, minimum, maximum\u8232 -- and median painting prices.\u8232 -- ============================================================\
SELECT\uc0\u8232 AVG(price_usd) AS average_price,\u8232 MIN(price_usd) AS minimum_price,\u8232 MAX(price_usd) AS maximum_price,\u8232 APPROX_QUANTILES(price_usd, 100)[OFFSET(50)] AS median_price\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 ;\
-- ============================================================\uc0\u8232 -- QUERY 05: AVERAGE PAINTING PRICE BY ARTISTIC STYLE\u8232 -- Purpose: Compare average recorded prices\u8232 -- across different painting styles.\u8232 -- ============================================================\
SELECT\uc0\u8232 style,\u8232 AVG(price_usd) AS average_price\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 GROUP BY style\u8232 ORDER BY average_price DESC;\
-- ============================================================\uc0\u8232 -- QUERY 06: AVERAGE PAINTING PRICE BY PAINTER\u8232 -- Purpose: Compare the average recorded price\u8232 -- associated with each painter.\u8232 -- ============================================================\
SELECT\uc0\u8232 name_of_painter,\u8232 AVG(price_usd) AS average_price\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 GROUP BY name_of_painter\u8232 ORDER BY average_price DESC;\
-- ============================================================\uc0\u8232 -- QUERY 07: AVERAGE PAINTING PRICE BY MEDIUM\u8232 -- Purpose: Explore price differences\u8232 -- across artistic mediums.\u8232 -- ============================================================\
SELECT\uc0\u8232 medium,\u8232 AVG(price_usd) AS average_price\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 GROUP BY medium\u8232 ORDER BY average_price DESC;\
-- ============================================================\uc0\u8232 -- QUERY 08: AVERAGE DELIVERY TIME BY SHIPMENT TYPE\u8232 -- Purpose: Compare delivery performance\u8232 -- across shipment categories.\u8232 -- ============================================================\
SELECT\uc0\u8232 shipment,\u8232 AVG(delivery_days) AS average_delivery_days\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 GROUP BY shipment\u8232 ORDER BY average_delivery_days ASC;\
-- ============================================================\uc0\u8232 -- QUERY 09: TOP 10 MOST EXPENSIVE PAINTINGS\u8232 -- Purpose: Identify the ten paintings\u8232 -- with the highest recorded prices.\u8232 -- ============================================================\
SELECT\uc0\u8232 name_of_painter,\u8232 subject_of_painting,\u8232 style,\u8232 medium,\u8232 price_usd\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 ORDER BY price_usd DESC\u8232 LIMIT 10;\
-- ============================================================\uc0\u8232 -- QUERY 10: FRAMED VS UNFRAMED PAINTINGS\u8232 -- Purpose: Compare painting counts and average prices\u8232 -- according to frame availability.\u8232 -- ============================================================\
SELECT\uc0\u8232 frame,\u8232 COUNT(*) AS total_paintings,\u8232 AVG(price_usd) AS average_price\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 GROUP BY frame\u8232 ORDER BY total_paintings DESC;\
-- ============================================================\uc0\u8232 -- QUERY 11: COUNT UNIQUE ARTISTIC MEDIUMS\u8232 -- Purpose: Identify the number of distinct\u8232 -- artistic mediums in the dataset.\u8232 -- ============================================================\
SELECT\uc0\u8232 COUNT(DISTINCT medium) AS total_unique_mediums\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 ;\
-- ============================================================\uc0\u8232 -- QUERY 12: PAINTING COUNTS BY ARTISTIC STYLE\u8232 -- Purpose: Understand the representation\u8232 -- of different painting styles.\u8232 -- ============================================================\
SELECT\uc0\u8232 style,\u8232 COUNT(*) AS total_paintings\u8232 FROM 
\fs26 segmentation-project-503000.art_market_dataset.art_market
\fs24 \uc0\u8232 GROUP BY style\u8232 ORDER BY total_paintings DESC;\
-- ============================================================\uc0\u8232 -- END OF ART MARKET INDEX SQL ANALYSIS\u8232 -- ============================================================\
}