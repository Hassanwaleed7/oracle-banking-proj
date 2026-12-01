SELECT fn_avg_amount_by_city('Cairo')  AS avg_cairo      FROM dual;
SELECT fn_avg_amount_by_city('Giza')   AS avg_giza       FROM dual;
SELECT fn_avg_amount_by_city('Dubai')  AS avg_no_rows    FROM dual;

SELECT fn_total_by_customer(2)         AS total_sara     FROM dual;
SELECT fn_total_by_customer(1)         AS total_ahmed    FROM dual;
SELECT fn_total_by_customer(99)        AS total_no_rows  FROM dual;

SELECT fn_top_customer                 AS top_customer   FROM dual;
