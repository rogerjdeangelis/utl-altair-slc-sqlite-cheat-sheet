/* Derived from utl-altair-slc-sqlite-cheat-sheet.sas:
   the "Window Functions" section (ROW_NUMBER, LAG, LEAD over an ORDER BY),
   run through SAS PROC SQL. */
proc sql;
  create table users (name char(20), age integer);
  insert into users values ('Alice',25);
  insert into users values ('Bob',30);
  insert into users values ('Carol',17);
  insert into users values ('Dave',52);

  select
      name,
      age,
      row_number() over (order by age) as row_num,
      lag(name, 1) over (order by age) as prev_name,
      lead(name, 1) over (order by age) as next_name
  from users;
quit;
