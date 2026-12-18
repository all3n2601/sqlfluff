SELECT * FROM ROWS FROM (generate_series(1, 3), generate_series(1, 2));

SELECT * FROM ROWS FROM (generate_series(1, 3)) AS t (a);

SELECT * FROM ROWS FROM (generate_series(1, 3), unnest(ARRAY['a', 'b'])) WITH ORDINALITY AS t (a, b, n);

SELECT * FROM ROWS FROM (
    json_to_recordset('[{"a": 1}]') AS (a integer, b text),
    generate_series(1, 2)
) AS t;

SELECT * FROM rows;

SELECT * FROM rows AS r;
