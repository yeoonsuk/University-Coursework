SELECT
    profno,
    name,
    pay,
    NVL(bonus, 0) AS bonus,
    pay * 12 + NVL(bonus, 0) AS total
FROM
    professor
WHERE
    deptno = 201;

SELECT
    empno,
    ename,
    comm,
    NVL2(comm, 'Exist', 'NULL') AS "NVL2"
FROM
    emp
WHERE
    deptno = 30;


SELECT
    name,
    jumin,
    DECODE(SUBSTR(jumin, 7, 1), '1', 'MAN', '2', 'WOMAN') AS "Gender"
FROM
    student
WHERE
    deptno1 = 101;


SELECT
    name,
    tel,
    DECODE(SUBSTR(tel, INSTR(tel, '(') + 1, INSTR(tel, ')') - INSTR(tel, '(') - 1),
           '02', 'SEOUL',
           '031', 'GYEONGGI',
           '051', 'BUSAN',
           '052', 'ULSAN',
           '055', 'GYEONGNAM') AS "LOC"
FROM
    student
WHERE
    deptno1 = 101;


SELECT
    empno,
    ename,
    sal,
    CASE
        WHEN sal BETWEEN 1 AND 1000 THEN 'Level 1'
        WHEN sal BETWEEN 1001 AND 2000 THEN 'Level 2'
        WHEN sal BETWEEN 2001 AND 3000 THEN 'Level 3'
        WHEN sal BETWEEN 3001 AND 4000 THEN 'Level 4'
        ELSE 'Level 5'
    END AS "LEVEL"
FROM
    emp ORDER BY sal desc;

SELECT 	* FROM t_reg;


SELECT *  FROM t_reg
WHERE REGEXP_LIKE(text, '^[^0-9a-z]');

SELECT * FROM t_reg
WHERE REGEXP_LIKE(text, '^[a-z]+$');

SELECT name, id
FROM student
WHERE regexp_like(id,'^...r.');


SELECT * FROM t_reg2 ;

SELECT * FROM t_reg2 
WHERE REGEXP_LIKE(ip, '^[10]{2}\.[10]{2}\.[10]{2}');

SELECT * FROM t_reg2
WHERE REGEXP_LIKE(ip, '^10\.10\.10\.1$');


SELECT
    text,
    REGEXP_REPLACE(text, '([0-9])', '\1-*') AS "Add Char"
FROM
    t_reg;



SELECT NO , ip ,
REGEXP_REPLACE(ip, '\.','') "Dot Remove"
FROM t_reg2 ;

SELECT REGEXP_REPLACE('aaa   bbb','( ){1,}','')
FROM dual;

SELECT
    REGEXP_REPLACE('aaa    bbb', '( ){3,}', '*'),  
    REGEXP_REPLACE('aaa    bbb', '( ){1,3}', '*') 
FROM
    dual;

SELECT studno, name, id
FROM student
WHERE id=REGEXP_REPLACE('${id}','( ){1,}','');



SELECT HPAGE FROM professor;
SELECT
    name,
    LTRIM(REGEXP_SUBSTR(hpage, '/([[:alnum:]]+\.?){3,4}?'), '/') AS "URL"
FROM
    professor
WHERE
    hpage IS NOT NULL;
    

SELECT REGEXP_SUBSTR('sys/oracle@racdb:1521:racdb', '[^:]+', 1, 3) result
FROM dual;