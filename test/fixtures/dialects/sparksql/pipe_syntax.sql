-- https://spark.apache.org/docs/latest/sql-pipe-syntax.html
FROM customer;

FROM customer
|> SELECT c_custkey, c_name;

FROM customer
|> WHERE c_acctbal > 0
|> EXTEND c_acctbal * 2 AS double_bal, upper(c_name) AS upper_name
|> SET c_acctbal = c_acctbal + 1
|> DROP c_comment
|> AS cust
|> ORDER BY cust.c_acctbal DESC
|> LIMIT 10 OFFSET 5;

FROM orders
|> AGGREGATE COUNT(*) AS num_orders, SUM(o_totalprice) AS total
   GROUP BY o_custkey, o_orderstatus
|> WHERE total > 1000;

FROM orders
|> AGGREGATE SUM(o_totalprice);

SELECT c_custkey, c_name FROM customer
|> WHERE c_custkey < 100
|> SELECT c_name;

(SELECT 1 AS x)
|> EXTEND x + 1 AS y;

FROM customer
|> JOIN orders ON c_custkey = o_custkey
|> LEFT JOIN lineitem AS l ON o_orderkey = l.l_orderkey;

FROM customer
|> UNION ALL (SELECT * FROM customer_archive)
|> EXCEPT (SELECT * FROM blocked);

FROM customer
|> TABLESAMPLE (10 PERCENT);

FROM sales
|> PIVOT (SUM(amount) FOR quarter IN ('Q1', 'Q2'));

FROM sales_wide
|> UNPIVOT (amount FOR quarter IN (q1, q2));

FROM (FROM customer |> WHERE c_acctbal > 0) AS t
|> SELECT t.c_name;

SELECT * FROM (FROM customer |> SELECT c_name);

WITH c AS (FROM customer |> WHERE c_acctbal > 0)
SELECT * FROM c;

-- `extend` and `aggregate` are still usable as plain identifiers
SELECT extend, aggregate FROM t;
