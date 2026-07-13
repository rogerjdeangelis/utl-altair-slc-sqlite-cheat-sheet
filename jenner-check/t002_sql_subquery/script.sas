/* Derived from utl-altair-slc-sqlite-cheat-sheet.sas:
   the "Subqueries and CTEs" section's subquery-in-WHERE pattern
   (rows above the average age), run through SAS PROC SQL. */
proc sql;
  create table users (id integer, name char(20), age integer);
  insert into users values (1,'Alice',25);
  insert into users values (2,'Bob',30);
  insert into users values (3,'Carol',17);
  insert into users values (4,'Dave',52);

  select name, age
  from users
  where age > (select avg(age) from users);
quit;
