/* Derived from utl-altair-slc-sqlite-cheat-sheet.sas:
   the "Find duplicates" GROUP BY/HAVING pattern and the UNION pattern
   from the Quick Reference and SELECT sections, run through SAS PROC SQL. */
proc sql;
  create table users (id integer, name char(20), email char(30));
  insert into users values (1,'Alice','alice@email.com');
  insert into users values (2,'Bob',  'bob@email.com');
  insert into users values (3,'Al',   'alice@email.com');

  /* Find duplicate emails */
  select email, count(*) as n
  from users
  group by email
  having count(*) > 1;
quit;

proc sql;
  create table admins (name char(20));
  create table guests (name char(20));
  insert into admins values ('Root');
  insert into admins values ('Alice');
  insert into guests values ('Alice');
  insert into guests values ('Bob');

  /* UNION of two name lists (distinct), ordered for a stable listing */
  select name from guests
  union
  select name from admins
  order by name;
quit;
