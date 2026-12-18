-- https://www.postgresql.org/docs/current/sql-select.html#SQL-FROM
SELECT * FROM ONLY t;

SELECT * FROM ONLY (t);

SELECT * FROM ONLY s.t AS x WHERE x.a = 1;

SELECT * FROM a, ONLY b;

SELECT * FROM a JOIN ONLY b USING (id);

DELETE FROM ONLY t WHERE a = 1;
