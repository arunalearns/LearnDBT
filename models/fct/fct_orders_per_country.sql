SELECT
    orders.*,
    countries.country_name
FROM  orders
JOIN {{ ref('country_codes') }} countries ON orders.country_code = countries.country_code