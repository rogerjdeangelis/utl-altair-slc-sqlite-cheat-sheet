/* Derived from utl-altair-slc-sqlite-cheat-sheet.sas:
   the users table definition, the Alice/Bob sample rows, and the
   SELECT/filter, aggregation, and CASE patterns documented in the sheet,
   run through SAS PROC SQL. */
proc sql;
  create table users (
    id       integer,
    name     char(20),
    email    char(30),
    age      integer
  );
  insert into users values (1, 'Alice', 'alice@email.com', 25);
  insert into users values (2, 'Bob',   'bob@email.com',   30);

  /* Filtering + sorting */
  select name, age
  from users
  where age >= 18
  order by age desc;

  /* Aggregation */
  select
      count(*)  as total,
      avg(age)  as avg_age,
      sum(age)  as sum_age,
      min(age)  as min_age,
      max(age)  as max_age
  from users;

  /* Conditional logic (CASE) */
  select
      name,
      case
          when age < 18 then 'Minor'
          when age between 18 and 65 then 'Adult'
          else 'Senior'
      end as age_group
  from users;
quit;
