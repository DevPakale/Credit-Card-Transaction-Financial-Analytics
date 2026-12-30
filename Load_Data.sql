use finance;
LOAD DATA LOCAL INFILE
'E:/Project/project/Credit_Cards_Financial_Analytics/Data/Cleaned/credit_card_transactions_cleaned.csv'
INTO TABLE credit_card_translation
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\r\n'
IGNORE 1 ROWS;