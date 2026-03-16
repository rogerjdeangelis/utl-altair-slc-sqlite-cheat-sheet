# utl-altair-slc-sqlite-cheat-sheet
Altair slc sqlite cheat sheet
    %let pgm=utl-altair-slc-sqlite-cheat-sheet;

    %stop_submission;

    Altair slc sqlite cheat sheet

    Too long to post on a list see github
    https://github.com/rogerjdeangelis/utl-altair-slc-sqlite-cheat-sheet

    ================================================================================
       COMPLETE SQLITE CHEAT SHEET (WITH EXTENSIONS ON END)
    ================================================================================
                          Core SQLite Commands - Database Operations
    --------------------------------------------------------------------------------

    COMMAND LINE

    -- Create/open database
    sqlite3 database.db

    -- Show databases
    .databases

    -- Show tables
    .tables
    .table_name

    -- Show table schema
    .schema table_name

    -- Show all schemas
    .schema

    -- Exit sqlite3
    .quit
    .exit


    ================================================================================
                             Data Definition Language (DDL)
    ================================================================================

    -- Create table
    CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT UNIQUE,
        age INTEGER,
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP
    );

    -- Create table with constraints
    CREATE TABLE products (
        id INTEGER PRIMARY KEY,
        name TEXT NOT NULL,
        price REAL CHECK(price > 0),
        sku TEXT UNIQUE,
        category TEXT DEFAULT 'general',
        created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
        FOREIGN KEY(category) REFERENCES categories(name)
    );

    -- Create table from SELECT
    CREATE TABLE backup AS SELECT * FROM users;

    -- Create temporary table
    CREATE TEMP TABLE temp_data AS SELECT * FROM users;

    -- Create index
    CREATE INDEX idx_users_name ON users(name);
    CREATE UNIQUE INDEX idx_users_email ON users(email);

    -- Create view
    CREATE VIEW active_users AS
    SELECT * FROM users WHERE age >= 18;

    -- Drop table
    DROP TABLE IF EXISTS users;

    -- Drop index
    DROP INDEX IF EXISTS idx_users_name;

    -- Alter table (limited)
    ALTER TABLE users ADD COLUMN phone TEXT;
    ALTER TABLE users RENAME TO customers;
    ALTER TABLE users RENAME COLUMN name TO full_name;  -- SQLite 3.25+


    ================================================================================
                           Data Manipulation Language (DML)
    ================================================================================

    -- INSERT
    INSERT INTO users (name, email, age) VALUES
        ('Alice', 'alice@email.com', 25),
        ('Bob', 'bob@email.com', 30);

    INSERT INTO users DEFAULT VALUES;
    INSERT INTO users SELECT * FROM old_users;

    -- UPDATE
    UPDATE users SET age = 26 WHERE name = 'Alice';
    UPDATE users SET age = age + 1;

    -- DELETE
    DELETE FROM users WHERE age < 18;
    DELETE FROM users;  -- Delete all rows
    DELETE FROM users RETURNING *;  -- SQLite 3.35+


    ================================================================================
                                  SELECT Queries
    ================================================================================

    -- Basic SELECT
    SELECT * FROM users;
    SELECT name, age FROM users;

    -- Filtering
    SELECT * FROM users WHERE age >= 18;
    SELECT * FROM users WHERE name LIKE 'A%';
    SELECT * FROM users WHERE email IS NOT NULL;
    SELECT * FROM users WHERE age IN (25, 30, 35);

    -- Sorting
    SELECT * FROM users ORDER BY age DESC;
    SELECT * FROM users ORDER BY age ASC, name DESC;

    -- Limiting
    SELECT * FROM users LIMIT 10;
    SELECT * FROM users LIMIT 10 OFFSET 20;
    SELECT * FROM users LIMIT 10, 20;  -- OFFSET 10, LIMIT 20

    -- Aggregation
    SELECT
        COUNT(*) as total,
        AVG(age) as avg_age,
        SUM(age) as sum_age,
        MIN(age) as min_age,
        MAX(age) as max_age
    FROM users;

    -- Group By
    SELECT age, COUNT(*) as count
    FROM users
    GROUP BY age
    HAVING count > 1;

    -- Joins
    SELECT u.name, o.order_date
    FROM users u
    INNER JOIN orders o ON u.id = o.user_id;

    SELECT u.name, o.order_date
    FROM users u
    LEFT JOIN orders o ON u.id = o.user_id;

    -- UNION
    SELECT name FROM users
    UNION
    SELECT name FROM admins;

    SELECT name FROM users
    UNION ALL
    SELECT name FROM guests;


    ================================================================================
                                Built-in Functions
    ================================================================================

    -- String Functions
    SELECT LENGTH('hello');              -- 5
    SELECT UPPER('hello');                -- HELLO
    SELECT LOWER('HELLO');                -- hello
    SELECT SUBSTR('hello', 2, 3);         -- ell
    SELECT TRIM('  hello  ');             -- hello
    SELECT LTRIM('  hello  ');            -- hello
    SELECT RTRIM('  hello  ');            --   hello
    SELECT REPLACE('hello', 'l', 'L');    -- heLLo
    SELECT INSTR('hello', 'll');          -- 3
    SELECT 'Hello' || ' ' || 'World';     -- Hello World
    SELECT CONCAT('Hello', ' ', 'World'); -- Hello World (SQLite 3.44+)

    -- Numeric Functions
    SELECT ABS(-10);                       -- 10
    SELECT ROUND(3.14159, 2);              -- 3.14
    SELECT CEIL(3.14);                      -- 4
    SELECT FLOOR(3.14);                     -- 3
    SELECT RANDOM();                        -- Random integer
    SELECT RANDOM() % 100;                  -- Random 0-99
    SELECT MAX(10, 20, 30);                 -- 30
    SELECT MIN(10, 20, 30);                 -- 10


    ================================================================================
                                Date/Time Functions
    ================================================================================

    -- Current date/time
    SELECT DATE('now');                      -- 2024-01-15
    SELECT TIME('now');                      -- 14:30:00
    SELECT DATETIME('now');                  -- 2024-01-15 14:30:00
    SELECT JULIANDAY('now');                 -- Julian day

    -- Date arithmetic
    SELECT DATE('now', '+1 day');            -- Tomorrow
    SELECT DATE('now', '-1 month');          -- Last month
    SELECT DATE('now', '+1 year');           -- Next year
    SELECT DATE('now', 'start of month');    -- First day of month
    SELECT DATE('now', 'start of year');     -- First day of year

    -- Formatting
    SELECT STRFTIME('%Y-%m-%d', 'now');      -- 2024-01-15
    SELECT STRFTIME('%H:%M:%S', 'now');      -- 14:30:00

    -- Extraction
    SELECT STRFTIME('%Y', 'now');            -- Year
    SELECT STRFTIME('%m', 'now');            -- Month
    SELECT STRFTIME('%d', 'now');            -- Day
    SELECT STRFTIME('%w', 'now');            -- Day of week (0-6, Sunday=0)


    ================================================================================
                               Type Conversion
    ================================================================================

    SELECT CAST('123' AS INTEGER);            -- 123
    SELECT CAST(123 AS TEXT);                 -- '123'
    SELECT CAST('2024-01-15' AS DATE);        -- 2024-01-15
    SELECT 123 || '456';                      -- '123456' (automatic conversion)


    ================================================================================
                               Conditional Logic
    ================================================================================

    -- CASE statement
    SELECT
        name,
        CASE
            WHEN age < 18 THEN 'Minor'
            WHEN age BETWEEN 18 AND 65 THEN 'Adult'
            ELSE 'Senior'
        END as age_group
    FROM users;

    -- IIF (simplified CASE)
    SELECT name, IIF(age >= 18, 'Adult', 'Minor') FROM users;

    -- COALESCE (first non-NULL)
    SELECT COALESCE(phone, email, 'No contact') FROM users;

    -- NULLIF
    SELECT NULLIF(status, 'inactive') FROM users;


    ================================================================================
                             Subqueries and CTEs
    ================================================================================

    -- Subquery in WHERE
    SELECT * FROM users
    WHERE age > (SELECT AVG(age) FROM users);

    -- Subquery in SELECT
    SELECT
        name,
        (SELECT COUNT(*) FROM orders WHERE user_id = users.id) as order_count
    FROM users;

    -- Common Table Expression (CTE)
    WITH user_orders AS (
        SELECT user_id, COUNT(*) as order_count
        FROM orders
        GROUP BY user_id
    )
    SELECT u.name, uo.order_count
    FROM users u
    LEFT JOIN user_orders uo ON u.id = uo.user_id;

    -- Recursive CTE
    WITH RECURSIVE numbers(n) AS (
        SELECT 1
        UNION ALL
        SELECT n + 1 FROM numbers WHERE n < 10
    )
    SELECT * FROM numbers;


    ================================================================================
                                  PRAGMA Commands
    ================================================================================

    -- Database info
    PRAGMA database_list;
    PRAGMA table_info(table_name);
    PRAGMA foreign_key_list(table_name);
    PRAGMA index_list(table_name);

    -- Settings
    PRAGMA foreign_keys = ON;
    PRAGMA journal_mode = WAL;
    PRAGMA synchronous = NORMAL;
    PRAGMA cache_size = 10000;
    PRAGMA encoding = 'UTF-8';

    -- Debug
    PRAGMA integrity_check;
    PRAGMA quick_check;
    PRAGMA compile_options;


    ================================================================================
                                Meta-Commands (.commands)
    ================================================================================

    .mode column                -- Column output
    .mode list                  -- List output
    .mode csv                   -- CSV output
    .mode insert                -- SQL insert statements
    .mode json                  -- JSON output (SQLite 3.33+)
    .mode markdown              -- Markdown tables (SQLite 3.37+)
    .mode box                   -- Box drawing (SQLite 3.40+)

    .headers on                 -- Show headers
    .headers off                -- Hide headers

    .output file.txt            -- Output to file
    .output stdout              -- Output to console

    .import file.csv table_name -- Import CSV
    .export file.csv            -- Export to CSV (SQLite 3.44+)

    .backup main backup.db      -- Backup database
    .restore main backup.db     -- Restore database

    .dump                       -- Dump entire database
    .dump table_name            -- Dump specific table
    .read script.sql            -- Run SQL script


    ================================================================================
                                   Constraints
    ================================================================================

    -- Add trigger for validation (alternative to CHECK constraints)
    CREATE TRIGGER validate_price BEFORE INSERT ON products
    BEGIN
        SELECT CASE
            WHEN NEW.price <= 0 THEN
                RAISE(ABORT, 'Price must be positive')
        END;
    END;


    ================================================================================
                                   Transactions
    ================================================================================

    BEGIN TRANSACTION;
    -- or BEGIN;
    -- or BEGIN DEFERRED;
    -- or BEGIN IMMEDIATE;
    -- or BEGIN EXCLUSIVE;

    -- Your operations here
    INSERT INTO users ...;
    UPDATE users ...;
    DELETE FROM users ...;

    COMMIT;
    -- or END;
    -- or COMMIT TRANSACTION;

    ROLLBACK;
    -- or ROLLBACK TRANSACTION;

    -- Savepoints
    SAVEPOINT sp1;
    -- operations...
    ROLLBACK TO sp1;
    -- or RELEASE sp1;


    ================================================================================
                               Window Functions (SQLite 3.25+)
    ================================================================================

    SELECT
        name,
        age,
        ROW_NUMBER() OVER (ORDER BY age) as row_num,
        RANK() OVER (ORDER BY age) as rank,
        DENSE_RANK() OVER (ORDER BY age) as dense_rank,
        LAG(name, 1) OVER (ORDER BY age) as prev_name,
        LEAD(name, 1) OVER (ORDER BY age) as next_name,
        AVG(age) OVER (PARTITION BY department) as dept_avg_age
    FROM users;


    ================================================================================
                          Quick Reference - Common Patterns
    ================================================================================

    -- Find duplicates
    SELECT email, COUNT(*)
    FROM users
    GROUP BY email
    HAVING COUNT(*) > 1;

    -- Delete duplicates (keeping lowest id)
    DELETE FROM users
    WHERE id NOT IN (
        SELECT MIN(id)
        FROM users
        GROUP BY email
    );

    -- Pagination
    SELECT * FROM users
    ORDER BY id
    LIMIT 10 OFFSET 20;  -- Page 3 with 10 items per page

    -- Random sample
    SELECT * FROM users
    ORDER BY RANDOM()
    LIMIT 5;

    -- Top N per group
    SELECT * FROM (
        SELECT *,
               ROW_NUMBER() OVER (PARTITION BY department ORDER BY salary DESC) as rn
        FROM employees
    ) WHERE rn <= 3;

    -- Running total
    SELECT
        date,
        amount,
        SUM(amount) OVER (ORDER BY date) as running_total
    FROM sales;

    -- Date range queries
    SELECT * FROM orders
    WHERE order_date BETWEEN DATE('now', '-7 days') AND DATE('now');

    -- Fuzzy search
    SELECT * FROM products
    WHERE name LIKE '%search%';

    -- Upsert (INSERT OR REPLACE)
    INSERT OR REPLACE INTO users (id, name, email)
    VALUES (1, 'Alice', 'alice@newemail.com');

    -- Insert if not exists
    INSERT OR IGNORE INTO users (email) VALUES ('test@email.com');


    /**************************************************************************************************************************************/
    /*   NOTE SOME OF THESE FUNCTION ARE ONLY AVAILABLE ON THE SQLITE COMMAND LINE (IE MODE)                                              */
    /*               name          define_free    json_group_array      math_ceil           radians            stddev       time_fmt_iso  */
    /*                 ->              degrees   json_group_object       math_cos            random        stddev_pop      time_fmt_time  */
    /*                ->>           dense_rank         json_insert      math_cosh        randomblob       stddev_samp           time_get  */
    /*                abs           difference         json_object   math_degrees              rank             stdev       time_get_day  */
    /*               acos         dlevenshtein          json_patch       math_exp          readfile         strfilter      time_get_hour  */
    /*              acosh                dur_h         json_pretty     math_floor            regexp          strftime   time_get_isoweek  */
    /*                age                dur_m          json_quote        math_ln    regexp_capture        string_agg   time_get_isoyear  */
    /*               asin               dur_ms         json_remove       math_log       regexp_like            strpos    time_get_minute  */
    /*              asinh               dur_ns        json_replace     math_log10    regexp_replace            substr     time_get_month  */
    /*               atan                dur_s            json_set      math_log2     regexp_substr         substring      time_get_nano  */
    /*              atan2               dur_us           json_type       math_mod            repeat           subtype    time_get_second  */
    /*              atanh        edit_distance          json_valid        math_pi           replace               sum   time_get_weekday  */
    /*               atn2               encode               jsonb       math_pow         replicate           symlink      time_get_year  */
    /*                avg                 eval         jsonb_array   math_radians           reverse               tan   time_get_yearday  */
    /*         bit_length                  exp       jsonb_extract     math_round             right              tanh         time_micro  */
    /*             blake3        fileio_append   jsonb_group_array       math_sin          rightstr      text_bitsize         time_milli  */
    /*               bm25         fileio_mkdir  jsonb_group_object      math_sinh             round     text_casefold          time_nano  */
    /*              btrim          fileio_mode        jsonb_insert      math_sqrt        row_number       text_concat           time_now  */
    /*           casefold          fileio_read        jsonb_object       math_tan              rpad     text_contains         time_parse  */
    /*         caverphone       fileio_symlink         jsonb_patch      math_tanh          rsoundex        text_count         time_round  */
    /*               ceil         fileio_write        jsonb_remove     math_trunc        rtreecheck   text_has_prefix         time_since  */
    /*            ceiling          first_value       jsonb_replace            max        rtreedepth   text_has_suffix           time_sub  */
    /*            changes                floor           jsonb_set            md5         rtreenode        text_index      time_to_micro  */
    /*               char               format           julianday         median             rtrim         text_join      time_to_milli  */
    /*        char_length       fts3_tokenizer                 lag            min       script_code   text_last_index       time_to_nano  */
    /*   character_length                 fts5   last_insert_rowid          mkdir              sha1         text_left       time_to_unix  */
    /*          charindex      fts5_get_locale          last_value            mod            sha256       text_length         time_trunc  */
    /*           coalesce          fts5_locale                lead          .mode            sha384         text_like          time_unix  */
    /*             concat       fts5_source_id                left          nlike            sha512        text_lower         time_until  */
    /*          concat_ws          fuzzy_caver             leftstr         nlower              sign         text_lpad           timediff  */
    /*                cos         fuzzy_damlev              length            now               sin        text_ltrim       to_timestamp  */
    /*               cosh       fuzzy_editdist         levenshtein      nth_value              sinh       text_repeat              total  */
    /*                cot        fuzzy_hamming                like          ntile           snippet      text_replace      total_changes  */
    /*               coth        fuzzy_jarowin          likelihood         nullif           soundex      text_reverse          translate  */
    /*              count          fuzzy_leven              likely         nupper        split_part        text_right           translit  */
    /*      crypto_blake3        fuzzy_osadist                  ln   octet_length    sqlean_version         text_rpad               trim  */
    /*      crypto_decode       fuzzy_phonetic      load_extension        offsets        sqlite_log        text_rtrim              trunc  */
    /*      crypto_encode       fuzzy_rsoundex                 log       optimize  sqlite_source_id         text_size             typeof  */
    /*         crypto_md5         fuzzy_script               log10   osa_distance    sqlite_version        text_slice           unaccent  */
    /*        crypto_sha1        fuzzy_soundex                log2           padc              sqrt        text_split           undefine  */
    /*      crypto_sha256       fuzzy_translit               lower           padl            square    text_substring              unhex  */
    /*      crypto_sha384      gen_random_uuid      lower_quartile           padr       starts_with        text_title            unicode  */
    /*      crypto_sha512                 glob                lpad   percent_rank      stats_median    text_translate    unicode_version  */
    /*          cume_dist         group_concat              lsmode     percentile         stats_p25         text_trim          unixepoch  */
    /*       current_date              hamming               ltrim  percentile_25         stats_p75        text_upper           unlikely  */
    /*       current_time                  hex           make_date  percentile_75         stats_p90              time              upper  */
    /*  current_timestamp            highlight      make_timestamp  percentile_90         stats_p95          time_add     upper_quartile  */
    /*               date               ifnull               match  percentile_95         stats_p99     time_add_date              uuid4  */
    /*           date_add                  iif           matchinfo  percentile_99        stats_perc        time_after              uuid7  */
    /*          date_part                instr           math_acos  phonetic_hash      stats_stddev       time_before         uuid_blob   */
    /*         date_trunc         jaro_winkler          math_acosh             pi  stats_stddev_pop      time_compare          uuid_str   */
    /*           datetime                 json           math_asin            pow stats_stddev_samp         time_date           var_pop   */
    /*             decode           json_array          math_asinh          power         stats_var        time_equal          var_samp   */
    /*             define    json_array_length           math_atan         printf     stats_var_pop     time_fmt_date          variance   */
    /*       define_cache  json_error_position          math_atan2         proper    stats_var_samp time_fmt_datetime         writefile   */
    /*       json_extract           math_atanh          quote                                                                  zeroblob   */
    /**************************************************************************************************************************************/


    ================================================================================
                                  End of Cheat Sheet
    ================================================================================
