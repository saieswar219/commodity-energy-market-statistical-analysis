-- Database Verification
SELECT * FROM commodity_energy_prices LIMIT 5;

-- Dataset Overview

-- Total Number of Records
select count(*) as total_records
from commodity_energy_prices;

-- Total Number of Columns
select count(*) as total_columns
from information_schema.columns
where table_name='commodity_energy_prices';

-- Display Column Names and Data Types
select column_name, data_type 
from information_schema.columns
where table_name='commodity_energy_prices'
order by ordinal_position;

-- Data Understanding

-- Check Missing Values
SELECT
    COUNT(*) AS total_records,
    COUNT(*) - COUNT("Date") AS missing_date,
    COUNT(*) - COUNT("Coal_RB_4800_FOB_London_Close_USD") AS missing_coal_rb_4800,
    COUNT(*) - COUNT("Coal_RB_5500_FOB_London_Close_USD") AS missing_coal_rb_5500,
    COUNT(*) - COUNT("Coal_RB_5700_FOB_London_Close_USD") AS missing_coal_rb_5700,
    COUNT(*) - COUNT("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS missing_coal_rb_6000,
    COUNT(*) - COUNT("Coal_India_5500_CFR_London_Close_USD") AS missing_coal_india_5500,
    COUNT(*) - COUNT("Price_WTI") AS missing_price_wti,
    COUNT(*) - COUNT("Price_Brent_Oil") AS missing_price_brent,
    COUNT(*) - COUNT("Price_Dubai_Brent_Oil") AS missing_price_dubai_brent,
    COUNT(*) - COUNT("Price_ExxonMobil") AS missing_price_exxonmobil,
    COUNT(*) - COUNT("Price_Shenhua") AS missing_price_shenhua,
    COUNT(*) - COUNT("Price_All_Share") AS missing_price_all_share,
    COUNT(*) - COUNT("Price_Mining") AS missing_price_mining,
    COUNT(*) - COUNT("Price_LNG_Japan_Korea_Marker_PLATTS") AS missing_price_lng,
    COUNT(*) - COUNT("Price_ZAR_USD") AS missing_price_zar_usd,
    COUNT(*) - COUNT("Price_Natural_Gas") AS missing_price_natural_gas,
    COUNT(*) - COUNT("Price_ICE") AS missing_price_ice,
    COUNT(*) - COUNT("Price_Dutch_TTF") AS missing_price_dutch_ttf,
    COUNT(*) - COUNT("Price_Indian_en_exg_rate") AS missing_price_indian_exchange_rate
FROM commodity_energy_prices;

--Check Duplicate Records
SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT (
        "Date",
        "Coal_RB_4800_FOB_London_Close_USD",
        "Coal_RB_5500_FOB_London_Close_USD",
        "Coal_RB_5700_FOB_London_Close_USD",
        "Coal_RB_6000_FOB_CurrentWeek_Avg_USD",
        "Coal_India_5500_CFR_London_Close_USD",
        "Price_WTI",
        "Price_Brent_Oil",
        "Price_Dubai_Brent_Oil",
        "Price_ExxonMobil",
        "Price_Shenhua",
        "Price_All_Share",
        "Price_Mining",
        "Price_LNG_Japan_Korea_Marker_PLATTS",
        "Price_ZAR_USD",
        "Price_Natural_Gas",
        "Price_ICE",
        "Price_Dutch_TTF",
        "Price_Indian_en_exg_rate"
    )) AS unique_records,
    COUNT(*) -
    COUNT(DISTINCT (
        "Date",
        "Coal_RB_4800_FOB_London_Close_USD",
        "Coal_RB_5500_FOB_London_Close_USD",
        "Coal_RB_5700_FOB_London_Close_USD",
        "Coal_RB_6000_FOB_CurrentWeek_Avg_USD",
        "Coal_India_5500_CFR_London_Close_USD",
        "Price_WTI",
        "Price_Brent_Oil",
        "Price_Dubai_Brent_Oil",
        "Price_ExxonMobil",
        "Price_Shenhua",
        "Price_All_Share",
        "Price_Mining",
        "Price_LNG_Japan_Korea_Marker_PLATTS",
        "Price_ZAR_USD",
        "Price_Natural_Gas",
        "Price_ICE",
        "Price_Dutch_TTF",
        "Price_Indian_en_exg_rate"
    )) AS duplicate_records
FROM commodity_energy_prices;

-- Statistical Analysis

-- Mean
SELECT
    AVG("Coal_RB_4800_FOB_London_Close_USD") AS mean_coal_rb_4800,
    AVG("Coal_RB_5500_FOB_London_Close_USD") AS mean_coal_rb_5500,
    AVG("Coal_RB_5700_FOB_London_Close_USD") AS mean_coal_rb_5700,
    AVG("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS mean_coal_rb_6000,
    AVG("Coal_India_5500_CFR_London_Close_USD") AS mean_coal_india_5500,
    AVG("Price_WTI") AS mean_price_wti,
    AVG("Price_Brent_Oil") AS mean_price_brent,
    AVG("Price_Dubai_Brent_Oil") AS mean_price_dubai_brent,
    AVG("Price_ExxonMobil") AS mean_price_exxonmobil,
    AVG("Price_Shenhua") AS mean_price_shenhua,
    AVG("Price_All_Share") AS mean_price_all_share,
    AVG("Price_Mining") AS mean_price_mining,
    AVG("Price_LNG_Japan_Korea_Marker_PLATTS") AS mean_price_lng,
    AVG("Price_ZAR_USD") AS mean_price_zar_usd,
    AVG("Price_Natural_Gas") AS mean_price_natural_gas,
    AVG("Price_ICE") AS mean_price_ice,
    AVG("Price_Dutch_TTF") AS mean_price_dutch_ttf,
    AVG("Price_Indian_en_exg_rate") AS mean_price_indian_exchange_rate
FROM commodity_energy_prices;

-- Median
SELECT
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Coal_RB_4800_FOB_London_Close_USD") AS median_coal_rb_4800,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Coal_RB_5500_FOB_London_Close_USD") AS median_coal_rb_5500,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Coal_RB_5700_FOB_London_Close_USD") AS median_coal_rb_5700,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS median_coal_rb_6000,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Coal_India_5500_CFR_London_Close_USD") AS median_coal_india_5500,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_WTI") AS median_price_wti,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_Brent_Oil") AS median_price_brent,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_Dubai_Brent_Oil") AS median_price_dubai_brent,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_ExxonMobil") AS median_price_exxonmobil,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_Shenhua") AS median_price_shenhua,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_All_Share") AS median_price_all_share,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_Mining") AS median_price_mining,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_LNG_Japan_Korea_Marker_PLATTS") AS median_price_lng,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_ZAR_USD") AS median_price_zar_usd,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_Natural_Gas") AS median_price_natural_gas,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_ICE") AS median_price_ice,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_Dutch_TTF") AS median_price_dutch_ttf,
    PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY "Price_Indian_en_exg_rate") AS median_price_indian_exchange_rate
FROM commodity_energy_prices;

-- Mode  
SELECT
    'Coal_RB_4800_FOB_London_Close_USD' AS variable,
    MODE() WITHIN GROUP (ORDER BY "Coal_RB_4800_FOB_London_Close_USD") AS mode
FROM commodity_energy_prices
UNION ALL

SELECT
    'Coal_RB_5500_FOB_London_Close_USD',
    MODE() WITHIN GROUP (ORDER BY "Coal_RB_5500_FOB_London_Close_USD")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Coal_RB_5700_FOB_London_Close_USD',
    MODE() WITHIN GROUP (ORDER BY "Coal_RB_5700_FOB_London_Close_USD")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Coal_RB_6000_FOB_CurrentWeek_Avg_USD',
    MODE() WITHIN GROUP (ORDER BY "Coal_RB_6000_FOB_CurrentWeek_Avg_USD")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Coal_India_5500_CFR_London_Close_USD',
    MODE() WITHIN GROUP (ORDER BY "Coal_India_5500_CFR_London_Close_USD")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_WTI',
    MODE() WITHIN GROUP (ORDER BY "Price_WTI")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_Brent_Oil',
    MODE() WITHIN GROUP (ORDER BY "Price_Brent_Oil")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_Dubai_Brent_Oil',
    MODE() WITHIN GROUP (ORDER BY "Price_Dubai_Brent_Oil")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_ExxonMobil',
    MODE() WITHIN GROUP (ORDER BY "Price_ExxonMobil")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_Shenhua',
    MODE() WITHIN GROUP (ORDER BY "Price_Shenhua")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_All_Share',
    MODE() WITHIN GROUP (ORDER BY "Price_All_Share")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_Mining',
    MODE() WITHIN GROUP (ORDER BY "Price_Mining")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_LNG_Japan_Korea_Marker_PLATTS',
    MODE() WITHIN GROUP (ORDER BY "Price_LNG_Japan_Korea_Marker_PLATTS")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_ZAR_USD',
    MODE() WITHIN GROUP (ORDER BY "Price_ZAR_USD")
FROM commodity_energy_prices

UNION ALL
SELECT
    'Price_Natural_Gas',
    MODE() WITHIN GROUP (ORDER BY "Price_Natural_Gas")
FROM commodity_energy_prices
UNION ALL

SELECT
    'Price_ICE',
    MODE() WITHIN GROUP (ORDER BY "Price_ICE")
FROM commodity_energy_prices

UNION ALL
SELECT
    'Price_Dutch_TTF',
    MODE() WITHIN GROUP (ORDER BY "Price_Dutch_TTF")
FROM commodity_energy_prices

UNION ALL
SELECT
    'Price_Indian_en_exg_rate',
    MODE() WITHIN GROUP (ORDER BY "Price_Indian_en_exg_rate")
FROM commodity_energy_prices;

-- Variance
SELECT
    VAR_SAMP("Coal_RB_4800_FOB_London_Close_USD") AS variance_coal_rb_4800,
    VAR_SAMP("Coal_RB_5500_FOB_London_Close_USD") AS variance_coal_rb_5500,
    VAR_SAMP("Coal_RB_5700_FOB_London_Close_USD") AS variance_coal_rb_5700,
    VAR_SAMP("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS variance_coal_rb_6000,
    VAR_SAMP("Coal_India_5500_CFR_London_Close_USD") AS variance_coal_india_5500,
    VAR_SAMP("Price_WTI") AS variance_price_wti,
    VAR_SAMP("Price_Brent_Oil") AS variance_price_brent,
    VAR_SAMP("Price_Dubai_Brent_Oil") AS variance_price_dubai_brent,
    VAR_SAMP("Price_ExxonMobil") AS variance_price_exxonmobil,
    VAR_SAMP("Price_Shenhua") AS variance_price_shenhua,
    VAR_SAMP("Price_All_Share") AS variance_price_all_share,
    VAR_SAMP("Price_Mining") AS variance_price_mining,
    VAR_SAMP("Price_LNG_Japan_Korea_Marker_PLATTS") AS variance_price_lng,
    VAR_SAMP("Price_ZAR_USD") AS variance_price_zar_usd,
    VAR_SAMP("Price_Natural_Gas") AS variance_price_natural_gas,
    VAR_SAMP("Price_ICE") AS variance_price_ice,
    VAR_SAMP("Price_Dutch_TTF") AS variance_price_dutch_ttf,
    VAR_SAMP("Price_Indian_en_exg_rate") AS variance_price_indian_exchange_rate
FROM commodity_energy_prices;

-- Standard Deviation
SELECT
    STDDEV_SAMP("Coal_RB_4800_FOB_London_Close_USD") AS stddev_coal_rb_4800,
    STDDEV_SAMP("Coal_RB_5500_FOB_London_Close_USD") AS stddev_coal_rb_5500,
    STDDEV_SAMP("Coal_RB_5700_FOB_London_Close_USD") AS stddev_coal_rb_5700,
    STDDEV_SAMP("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS stddev_coal_rb_6000,
    STDDEV_SAMP("Coal_India_5500_CFR_London_Close_USD") AS stddev_coal_india_5500,
    STDDEV_SAMP("Price_WTI") AS stddev_price_wti,
    STDDEV_SAMP("Price_Brent_Oil") AS stddev_price_brent,
    STDDEV_SAMP("Price_Dubai_Brent_Oil") AS stddev_price_dubai_brent,
    STDDEV_SAMP("Price_ExxonMobil") AS stddev_price_exxonmobil,
    STDDEV_SAMP("Price_Shenhua") AS stddev_price_shenhua,

    STDDEV_SAMP("Price_All_Share") AS stddev_price_all_share,
    STDDEV_SAMP("Price_Mining") AS stddev_price_mining,
    STDDEV_SAMP("Price_LNG_Japan_Korea_Marker_PLATTS") AS stddev_price_lng,
    STDDEV_SAMP("Price_ZAR_USD") AS stddev_price_zar_usd,
    STDDEV_SAMP("Price_Natural_Gas") AS stddev_price_natural_gas,
    STDDEV_SAMP("Price_ICE") AS stddev_price_ice,
    STDDEV_SAMP("Price_Dutch_TTF") AS stddev_price_dutch_ttf,
    STDDEV_SAMP("Price_Indian_en_exg_rate") AS stddev_price_indian_exchange_rate
FROM commodity_energy_prices;

-- Skewness	
WITH stats AS (
    SELECT
        COUNT("Coal_RB_4800_FOB_London_Close_USD") AS n_1,
        AVG("Coal_RB_4800_FOB_London_Close_USD") AS mean_1,
        STDDEV_SAMP("Coal_RB_4800_FOB_London_Close_USD") AS sd_1,

        COUNT("Coal_RB_5500_FOB_London_Close_USD") AS n_2,
        AVG("Coal_RB_5500_FOB_London_Close_USD") AS mean_2,
        STDDEV_SAMP("Coal_RB_5500_FOB_London_Close_USD") AS sd_2,

        COUNT("Coal_RB_5700_FOB_London_Close_USD") AS n_3,
        AVG("Coal_RB_5700_FOB_London_Close_USD") AS mean_3,
        STDDEV_SAMP("Coal_RB_5700_FOB_London_Close_USD") AS sd_3,

        COUNT("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS n_4,
        AVG("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS mean_4,
        STDDEV_SAMP("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS sd_4,

        COUNT("Coal_India_5500_CFR_London_Close_USD") AS n_5,
        AVG("Coal_India_5500_CFR_London_Close_USD") AS mean_5,
        STDDEV_SAMP("Coal_India_5500_CFR_London_Close_USD") AS sd_5,

        COUNT("Price_WTI") AS n_6,
        AVG("Price_WTI") AS mean_6,
        STDDEV_SAMP("Price_WTI") AS sd_6,

        COUNT("Price_Brent_Oil") AS n_7,
        AVG("Price_Brent_Oil") AS mean_7,
        STDDEV_SAMP("Price_Brent_Oil") AS sd_7,

        COUNT("Price_Dubai_Brent_Oil") AS n_8,
        AVG("Price_Dubai_Brent_Oil") AS mean_8,
        STDDEV_SAMP("Price_Dubai_Brent_Oil") AS sd_8,

        COUNT("Price_ExxonMobil") AS n_9,
        AVG("Price_ExxonMobil") AS mean_9,
        STDDEV_SAMP("Price_ExxonMobil") AS sd_9,

        COUNT("Price_Shenhua") AS n_10,
        AVG("Price_Shenhua") AS mean_10,
        STDDEV_SAMP("Price_Shenhua") AS sd_10,

        COUNT("Price_All_Share") AS n_11,
        AVG("Price_All_Share") AS mean_11,
        STDDEV_SAMP("Price_All_Share") AS sd_11,

        COUNT("Price_Mining") AS n_12,
        AVG("Price_Mining") AS mean_12,
        STDDEV_SAMP("Price_Mining") AS sd_12,

        COUNT("Price_LNG_Japan_Korea_Marker_PLATTS") AS n_13,
        AVG("Price_LNG_Japan_Korea_Marker_PLATTS") AS mean_13,
        STDDEV_SAMP("Price_LNG_Japan_Korea_Marker_PLATTS") AS sd_13,

        COUNT("Price_ZAR_USD") AS n_14,
        AVG("Price_ZAR_USD") AS mean_14,
        STDDEV_SAMP("Price_ZAR_USD") AS sd_14,

        COUNT("Price_Natural_Gas") AS n_15,
        AVG("Price_Natural_Gas") AS mean_15,
        STDDEV_SAMP("Price_Natural_Gas") AS sd_15,

        COUNT("Price_ICE") AS n_16,
        AVG("Price_ICE") AS mean_16,
        STDDEV_SAMP("Price_ICE") AS sd_16,

        COUNT("Price_Dutch_TTF") AS n_17,
        AVG("Price_Dutch_TTF") AS mean_17,
        STDDEV_SAMP("Price_Dutch_TTF") AS sd_17,

        COUNT("Price_Indian_en_exg_rate") AS n_18,
        AVG("Price_Indian_en_exg_rate") AS mean_18,
        STDDEV_SAMP("Price_Indian_en_exg_rate") AS sd_18
    FROM commodity_energy_prices
)

SELECT
    'Coal_RB_4800_FOB_London_Close_USD' AS variable,
    (n_1 / ((n_1 - 1.0) * (n_1 - 2.0)))
    * SUM(POWER(
        (t."Coal_RB_4800_FOB_London_Close_USD" - mean_1) / sd_1, 3
    )) AS skewness
FROM commodity_energy_prices t, stats
GROUP BY n_1, mean_1, sd_1
UNION ALL

SELECT
    'Coal_RB_5500_FOB_London_Close_USD',
    (n_2 / ((n_2 - 1.0) * (n_2 - 2.0)))
    * SUM(POWER(
        (t."Coal_RB_5500_FOB_London_Close_USD" - mean_2) / sd_2, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_2, mean_2, sd_2
UNION ALL

SELECT
    'Coal_RB_5700_FOB_London_Close_USD',
    (n_3 / ((n_3 - 1.0) * (n_3 - 2.0)))
    * SUM(POWER(
        (t."Coal_RB_5700_FOB_London_Close_USD" - mean_3) / sd_3, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_3, mean_3, sd_3
UNION ALL

SELECT
    'Coal_RB_6000_FOB_CurrentWeek_Avg_USD',
    (n_4 / ((n_4 - 1.0) * (n_4 - 2.0)))
    * SUM(POWER(
        (t."Coal_RB_6000_FOB_CurrentWeek_Avg_USD" - mean_4) / sd_4, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_4, mean_4, sd_4
UNION ALL

SELECT
    'Coal_India_5500_CFR_London_Close_USD',
    (n_5 / ((n_5 - 1.0) * (n_5 - 2.0)))
    * SUM(POWER(
        (t."Coal_India_5500_CFR_London_Close_USD" - mean_5) / sd_5, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_5, mean_5, sd_5
UNION ALL

SELECT
    'Price_WTI',
    (n_6 / ((n_6 - 1.0) * (n_6 - 2.0)))
    * SUM(POWER(
        (t."Price_WTI" - mean_6) / sd_6, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_6, mean_6, sd_6
UNION ALL

SELECT
    'Price_Brent_Oil',
    (n_7 / ((n_7 - 1.0) * (n_7 - 2.0)))
    * SUM(POWER(
        (t."Price_Brent_Oil" - mean_7) / sd_7, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_7, mean_7, sd_7
UNION ALL

SELECT
    'Price_Dubai_Brent_Oil',
    (n_8 / ((n_8 - 1.0) * (n_8 - 2.0)))
    * SUM(POWER(
        (t."Price_Dubai_Brent_Oil" - mean_8) / sd_8, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_8, mean_8, sd_8
UNION ALL

SELECT
    'Price_ExxonMobil',
    (n_9 / ((n_9 - 1.0) * (n_9 - 2.0)))
    * SUM(POWER(
        (t."Price_ExxonMobil" - mean_9) / sd_9, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_9, mean_9, sd_9
UNION ALL

SELECT
    'Price_Shenhua',
    (n_10 / ((n_10 - 1.0) * (n_10 - 2.0)))
    * SUM(POWER(
        (t."Price_Shenhua" - mean_10) / sd_10, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_10, mean_10, sd_10
UNION ALL

SELECT
    'Price_All_Share',
    (n_11 / ((n_11 - 1.0) * (n_11 - 2.0)))
    * SUM(POWER(
        (t."Price_All_Share" - mean_11) / sd_11, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_11, mean_11, sd_11
UNION ALL

SELECT
    'Price_Mining',
    (n_12 / ((n_12 - 1.0) * (n_12 - 2.0)))
    * SUM(POWER(
        (t."Price_Mining" - mean_12) / sd_12, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_12, mean_12, sd_12
UNION ALL

SELECT
    'Price_LNG_Japan_Korea_Marker_PLATTS',
    (n_13 / ((n_13 - 1.0) * (n_13 - 2.0)))
    * SUM(POWER(
        (t."Price_LNG_Japan_Korea_Marker_PLATTS" - mean_13) / sd_13, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_13, mean_13, sd_13
UNION ALL

SELECT
    'Price_ZAR_USD',
    (n_14 / ((n_14 - 1.0) * (n_14 - 2.0)))
    * SUM(POWER(
        (t."Price_ZAR_USD" - mean_14) / sd_14, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_14, mean_14, sd_14
UNION ALL

SELECT
    'Price_Natural_Gas',
    (n_15 / ((n_15 - 1.0) * (n_15 - 2.0)))
    * SUM(POWER(
        (t."Price_Natural_Gas" - mean_15) / sd_15, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_15, mean_15, sd_15
UNION ALL

SELECT
    'Price_ICE',
    (n_16 / ((n_16 - 1.0) * (n_16 - 2.0)))
    * SUM(POWER(
        (t."Price_ICE" - mean_16) / sd_16, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_16, mean_16, sd_16
UNION ALL

SELECT
    'Price_Dutch_TTF',
    (n_17 / ((n_17 - 1.0) * (n_17 - 2.0)))
    * SUM(POWER(
        (t."Price_Dutch_TTF" - mean_17) / sd_17, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_17, mean_17, sd_17
UNION ALL

SELECT
    'Price_Indian_en_exg_rate',
    (n_18 / ((n_18 - 1.0) * (n_18 - 2.0)))
    * SUM(POWER(
        (t."Price_Indian_en_exg_rate" - mean_18) / sd_18, 3
    ))
FROM commodity_energy_prices t, stats
GROUP BY n_18, mean_18, sd_18
ORDER BY variable;

-- Kurtosis
WITH stats AS (
    SELECT
        COUNT("Coal_RB_4800_FOB_London_Close_USD") AS n_1,
        AVG("Coal_RB_4800_FOB_London_Close_USD") AS mean_1,
        STDDEV_SAMP("Coal_RB_4800_FOB_London_Close_USD") AS sd_1,

        COUNT("Coal_RB_5500_FOB_London_Close_USD") AS n_2,
        AVG("Coal_RB_5500_FOB_London_Close_USD") AS mean_2,
        STDDEV_SAMP("Coal_RB_5500_FOB_London_Close_USD") AS sd_2,

        COUNT("Coal_RB_5700_FOB_London_Close_USD") AS n_3,
        AVG("Coal_RB_5700_FOB_London_Close_USD") AS mean_3,
        STDDEV_SAMP("Coal_RB_5700_FOB_London_Close_USD") AS sd_3,

        COUNT("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS n_4,
        AVG("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS mean_4,
        STDDEV_SAMP("Coal_RB_6000_FOB_CurrentWeek_Avg_USD") AS sd_4,

        COUNT("Coal_India_5500_CFR_London_Close_USD") AS n_5,
        AVG("Coal_India_5500_CFR_London_Close_USD") AS mean_5,
        STDDEV_SAMP("Coal_India_5500_CFR_London_Close_USD") AS sd_5,

        COUNT("Price_WTI") AS n_6,
        AVG("Price_WTI") AS mean_6,
        STDDEV_SAMP("Price_WTI") AS sd_6,

        COUNT("Price_Brent_Oil") AS n_7,
        AVG("Price_Brent_Oil") AS mean_7,
        STDDEV_SAMP("Price_Brent_Oil") AS sd_7,

        COUNT("Price_Dubai_Brent_Oil") AS n_8,
        AVG("Price_Dubai_Brent_Oil") AS mean_8,
        STDDEV_SAMP("Price_Dubai_Brent_Oil") AS sd_8,

        COUNT("Price_ExxonMobil") AS n_9,
        AVG("Price_ExxonMobil") AS mean_9,
        STDDEV_SAMP("Price_ExxonMobil") AS sd_9,

        COUNT("Price_Shenhua") AS n_10,
        AVG("Price_Shenhua") AS mean_10,
        STDDEV_SAMP("Price_Shenhua") AS sd_10,

        COUNT("Price_All_Share") AS n_11,
        AVG("Price_All_Share") AS mean_11,
        STDDEV_SAMP("Price_All_Share") AS sd_11,

        COUNT("Price_Mining") AS n_12,
        AVG("Price_Mining") AS mean_12,
        STDDEV_SAMP("Price_Mining") AS sd_12,

        COUNT("Price_LNG_Japan_Korea_Marker_PLATTS") AS n_13,
        AVG("Price_LNG_Japan_Korea_Marker_PLATTS") AS mean_13,
        STDDEV_SAMP("Price_LNG_Japan_Korea_Marker_PLATTS") AS sd_13,

        COUNT("Price_ZAR_USD") AS n_14,
        AVG("Price_ZAR_USD") AS mean_14,
        STDDEV_SAMP("Price_ZAR_USD") AS sd_14,

        COUNT("Price_Natural_Gas") AS n_15,
        AVG("Price_Natural_Gas") AS mean_15,
        STDDEV_SAMP("Price_Natural_Gas") AS sd_15,

        COUNT("Price_ICE") AS n_16,
        AVG("Price_ICE") AS mean_16,
        STDDEV_SAMP("Price_ICE") AS sd_16,

        COUNT("Price_Dutch_TTF") AS n_17,
        AVG("Price_Dutch_TTF") AS mean_17,
        STDDEV_SAMP("Price_Dutch_TTF") AS sd_17,

        COUNT("Price_Indian_en_exg_rate") AS n_18,
        AVG("Price_Indian_en_exg_rate") AS mean_18,
        STDDEV_SAMP("Price_Indian_en_exg_rate") AS sd_18
    FROM commodity_energy_prices
)

SELECT
    'Coal_RB_4800_FOB_London_Close_USD' AS variable,
    (
        (
            n_1 * (n_1 + 1.0)
            / ((n_1 - 1.0) * (n_1 - 2.0) * (n_1 - 3.0))
        )
        * SUM(
            POWER(
                ("Coal_RB_4800_FOB_London_Close_USD" - mean_1) / sd_1,
                4
            )
        )
        - (3.0 * POWER(n_1 - 1.0, 2))
        / ((n_1 - 2.0) * (n_1 - 3.0))
    ) AS excess_kurtosis
FROM commodity_energy_prices, stats
GROUP BY n_1, mean_1, sd_1
UNION ALL

SELECT
    'Coal_RB_5500_FOB_London_Close_USD',
    (
        (
            n_2 * (n_2 + 1.0)
            / ((n_2 - 1.0) * (n_2 - 2.0) * (n_2 - 3.0))
        )
        * SUM(
            POWER(
                ("Coal_RB_5500_FOB_London_Close_USD" - mean_2) / sd_2,
                4
            )
        )
        - (3.0 * POWER(n_2 - 1.0, 2))
        / ((n_2 - 2.0) * (n_2 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_2, mean_2, sd_2
UNION ALL

SELECT
    'Coal_RB_5700_FOB_London_Close_USD',
    (
        (
            n_3 * (n_3 + 1.0)
            / ((n_3 - 1.0) * (n_3 - 2.0) * (n_3 - 3.0))
        )
        * SUM(
            POWER(
                ("Coal_RB_5700_FOB_London_Close_USD" - mean_3) / sd_3,
                4
            )
        )
        - (3.0 * POWER(n_3 - 1.0, 2))
        / ((n_3 - 2.0) * (n_3 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_3, mean_3, sd_3
UNION ALL

SELECT
    'Coal_RB_6000_FOB_CurrentWeek_Avg_USD',
    (
        (
            n_4 * (n_4 + 1.0)
            / ((n_4 - 1.0) * (n_4 - 2.0) * (n_4 - 3.0))
        )
        * SUM(
            POWER(
                ("Coal_RB_6000_FOB_CurrentWeek_Avg_USD" - mean_4) / sd_4,
                4
            )
        )
        - (3.0 * POWER(n_4 - 1.0, 2))
        / ((n_4 - 2.0) * (n_4 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_4, mean_4, sd_4
UNION ALL

SELECT
    'Coal_India_5500_CFR_London_Close_USD',
    (
        (
            n_5 * (n_5 + 1.0)
            / ((n_5 - 1.0) * (n_5 - 2.0) * (n_5 - 3.0))
        )
        * SUM(
            POWER(
                ("Coal_India_5500_CFR_London_Close_USD" - mean_5) / sd_5,
                4
            )
        )
        - (3.0 * POWER(n_5 - 1.0, 2))
        / ((n_5 - 2.0) * (n_5 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_5, mean_5, sd_5
UNION ALL

SELECT
    'Price_WTI',
    (
        (
            n_6 * (n_6 + 1.0)
            / ((n_6 - 1.0) * (n_6 - 2.0) * (n_6 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_WTI" - mean_6) / sd_6,
                4
            )
        )
        - (3.0 * POWER(n_6 - 1.0, 2))
        / ((n_6 - 2.0) * (n_6 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_6, mean_6, sd_6
UNION ALL

SELECT
    'Price_Brent_Oil',
    (
        (
            n_7 * (n_7 + 1.0)
            / ((n_7 - 1.0) * (n_7 - 2.0) * (n_7 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_Brent_Oil" - mean_7) / sd_7,
                4
            )
        )
        - (3.0 * POWER(n_7 - 1.0, 2))
        / ((n_7 - 2.0) * (n_7 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_7, mean_7, sd_7
UNION ALL

SELECT
    'Price_Dubai_Brent_Oil',
    (
        (
            n_8 * (n_8 + 1.0)
            / ((n_8 - 1.0) * (n_8 - 2.0) * (n_8 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_Dubai_Brent_Oil" - mean_8) / sd_8,
                4
            )
        )
        - (3.0 * POWER(n_8 - 1.0, 2))
        / ((n_8 - 2.0) * (n_8 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_8, mean_8, sd_8
UNION ALL

SELECT
    'Price_ExxonMobil',
    (
        (
            n_9 * (n_9 + 1.0)
            / ((n_9 - 1.0) * (n_9 - 2.0) * (n_9 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_ExxonMobil" - mean_9) / sd_9,
                4
            )
        )
        - (3.0 * POWER(n_9 - 1.0, 2))
        / ((n_9 - 2.0) * (n_9 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_9, mean_9, sd_9
UNION ALL

SELECT
    'Price_Shenhua',
    (
        (
            n_10 * (n_10 + 1.0)
            / ((n_10 - 1.0) * (n_10 - 2.0) * (n_10 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_Shenhua" - mean_10) / sd_10,
                4
            )
        )
        - (3.0 * POWER(n_10 - 1.0, 2))
        / ((n_10 - 2.0) * (n_10 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_10, mean_10, sd_10
UNION ALL

SELECT
    'Price_All_Share',
    (
        (
            n_11 * (n_11 + 1.0)
            / ((n_11 - 1.0) * (n_11 - 2.0) * (n_11 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_All_Share" - mean_11) / sd_11,
                4
            )
        )
        - (3.0 * POWER(n_11 - 1.0, 2))
        / ((n_11 - 2.0) * (n_11 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_11, mean_11, sd_11
UNION ALL

SELECT
    'Price_Mining',
    (
        (
            n_12 * (n_12 + 1.0)
            / ((n_12 - 1.0) * (n_12 - 2.0) * (n_12 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_Mining" - mean_12) / sd_12,
                4
            )
        )
        - (3.0 * POWER(n_12 - 1.0, 2))
        / ((n_12 - 2.0) * (n_12 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_12, mean_12, sd_12
UNION ALL

SELECT
    'Price_LNG_Japan_Korea_Marker_PLATTS',
    (
        (
            n_13 * (n_13 + 1.0)
            / ((n_13 - 1.0) * (n_13 - 2.0) * (n_13 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_LNG_Japan_Korea_Marker_PLATTS" - mean_13) / sd_13,
                4
            )
        )
        - (3.0 * POWER(n_13 - 1.0, 2))
        / ((n_13 - 2.0) * (n_13 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_13, mean_13, sd_13
UNION ALL

SELECT
    'Price_ZAR_USD',
    (
        (
            n_14 * (n_14 + 1.0)
            / ((n_14 - 1.0) * (n_14 - 2.0) * (n_14 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_ZAR_USD" - mean_14) / sd_14,
                4
            )
        )
        - (3.0 * POWER(n_14 - 1.0, 2))
        / ((n_14 - 2.0) * (n_14 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_14, mean_14, sd_14
UNION ALL

SELECT
    'Price_Natural_Gas',
    (
        (
            n_15 * (n_15 + 1.0)
            / ((n_15 - 1.0) * (n_15 - 2.0) * (n_15 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_Natural_Gas" - mean_15) / sd_15,
                4
            )
        )
        - (3.0 * POWER(n_15 - 1.0, 2))
        / ((n_15 - 2.0) * (n_15 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_15, mean_15, sd_15
UNION ALL

SELECT
    'Price_ICE',
    (
        (
            n_16 * (n_16 + 1.0)
            / ((n_16 - 1.0) * (n_16 - 2.0) * (n_16 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_ICE" - mean_16) / sd_16,
                4
            )
        )
        - (3.0 * POWER(n_16 - 1.0, 2))
        / ((n_16 - 2.0) * (n_16 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_16, mean_16, sd_16
UNION ALL

SELECT
    'Price_Dutch_TTF',
    (
        (
            n_17 * (n_17 + 1.0)
            / ((n_17 - 1.0) * (n_17 - 2.0) * (n_17 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_Dutch_TTF" - mean_17) / sd_17,
                4
            )
        )
        - (3.0 * POWER(n_17 - 1.0, 2))
        / ((n_17 - 2.0) * (n_17 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_17, mean_17, sd_17
UNION ALL

SELECT
    'Price_Indian_en_exg_rate',
    (
        (
            n_18 * (n_18 + 1.0)
            / ((n_18 - 1.0) * (n_18 - 2.0) * (n_18 - 3.0))
        )
        * SUM(
            POWER(
                ("Price_Indian_en_exg_rate" - mean_18) / sd_18,
                4
            )
        )
        - (3.0 * POWER(n_18 - 1.0, 2))
        / ((n_18 - 2.0) * (n_18 - 3.0))
    )
FROM commodity_energy_prices, stats
GROUP BY n_18, mean_18, sd_18
ORDER BY variable;


