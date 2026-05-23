create database airline_flights;
use airline_flights;
-- 1. Define the filename and table name variables
SET @filename = 'airlines_flights_data.csv';
SET @filepath = CONCAT('C:\Users\Moin\Downloads\Airline Analysis', @filename);

-- 2. Extract the table name (removes the '.csv' extension)
SET @table_name = SUBSTRING_INDEX(@filename, '.', 1);

-- 3. Construct the full SQL query string dynamically
SET @sql_query = CONCAT(
    'LOAD DATA INFILE "', @filepath, '" ',
    'INTO TABLE ', @table_name, ' ',
    'FIELDS TERMINATED BY "," ',
    'OPTIONALLY ENCLOSED BY \'"\' ',
    'LINES TERMINATED BY "\n" ',
    'IGNORE 1 ROWS;'
);

-- 4. Prepare and execute the dynamic query
PREPARE stmt FROM @sql_query;
EXECUTE stmt;
DEALLOCATE PREPARE stmt;

show airline_flights;
