use finance;

SELECT 
    *
FROM
    credit_card_translation
LIMIT 10;

SELECT 
    is_fraud, COUNT(*) AS count
FROM
    credit_card_translation
GROUP BY is_fraud;

SELECT 
    gender, COUNT(*) AS gender
FROM
    credit_card_translation
GROUP BY gender;

SELECT 
    SUM(amt) AS amount, city AS city
FROM
    credit_card_translation
GROUP BY city;

SELECT 
    SUM(amt) AS amount, state AS state
FROM
    credit_card_translation
GROUP BY state;

SELECT 
    SUM(amt) AS amount, category AS category
FROM
    credit_card_translation
GROUP BY category;

SELECT 
    COUNT(trans_num) AS amount, category AS category
FROM
    credit_card_translation
GROUP BY category;

SELECT 
    ROUND(SUM(amt), 2) AS amount, category AS category
FROM
    credit_card_translation
GROUP BY category
ORDER BY amount DESC;
 
SELECT 
    COUNT(trans_num) AS translations, city AS city
FROM
    credit_card_translation
GROUP BY city
ORDER BY translations DESC
LIMIT 10;

SELECT 
    AVG(amt) AS avg_amount, gender AS gender
FROM
    credit_card_translation
GROUP BY gender;

SELECT 
    COUNT(CASE
        WHEN is_fraud = 'Yes' THEN 1
    END) * 100 / COUNT(*) AS percentage
FROM
    credit_card_translation;

SELECT 
    category,
    COUNT(CASE
        WHEN is_fraud = 'Yes' THEN 1
    END) * 100 / COUNT(*) AS percentage
FROM
    credit_card_translation
GROUP BY category;

SELECT 
    SUM(amt) AS amount, merchant AS merchant
FROM
    credit_card_translation
GROUP BY merchant
ORDER BY amount DESC;


SELECT 
    customer_full_name AS customer,
    ROUND(SUM(amt), 2) AS spending,
    COUNT(trans_num) AS nos_of_transactions,
    AVG(amt) AS avg_transaction_value,
    COUNT(CASE
        WHEN is_fraud = 'Yes' THEN 1 else 0
    END) AS nos_of_fraud
FROM
    credit_card_translation
GROUP BY customer
ORDER BY nos_of_transactions DESC
limit 10;

SELECT 
    customer_full_name AS customer,
    ROUND(SUM(amt), 2) AS spending,
    COUNT(trans_num) AS nos_of_transactions,
    AVG(amt) AS avg_transaction_value,
    COUNT(CASE
        WHEN is_fraud = 'Yes' THEN 1 else 0
    END) AS nos_of_fraud
FROM
    credit_card_translation
GROUP BY customer
ORDER BY avg_transaction_value DESC
limit 5;

