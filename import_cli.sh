DB_NAME = "word_population"
CSV_PATH ="./word_population.csv"
MYSQL_BIN ="/Applications/XAMPP/xamppfiles/bin/mysql"

$MYSQL_BIN --local-infile=1 -u root -e "
USE $DB_NAME;
LOAD DATA LOCAL INFILE '$CSV_PATH'
INTO TABLE population_data
FIELDS TERMINATED BY ','
ENCLOSED BY '\"'
LINES TERMINATED BY '\n'
IGNORE 1 LINES;"

echo "Import via CLI voltooid."
