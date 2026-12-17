SELECT e.empno , e.ename, d.dname
FROM emp e, dept d
WHERE e.deptno = d.deptno;


SELECT s.name "STU_NAME", p.name "PROF_NAME"
FROM student s, professor p
WHERE s.profno = p.profno;

SELECT c.gname "CUST_NAME",
       TO_CHAR(c.point, '999,999') "POINT",
       g.gname "GIFT_NAME"
FROM customer c, gift g
WHERE c.point BETWEEN g.g_start AND g.g_end;

SELECT s.name "STU_NAME",
       p.name "PROF_NAME"
FROM student s,
     professor p
WHERE s.profno = p.profno(+);

SELECT d.deptno, d.dname, d.loc, e.empno, e.ename,e.sal
FROM dept d,
     emp e
WHERE d.deptno = e.deptno(+) AND e.deptno(+) = 20 ORDER BY 1;

--1
SELECT
    s.name, 
    s.deptno1,
    d.dname 
FROM
    student s, 
    department d 
WHERE
    s.deptno1 = d.deptno; 

-- ANSI
SELECT
    s.name, 
    s.deptno1,
    d.dname 
FROM
    student s 
JOIN
    department d 
    ON s.deptno1 = d.deptno; 

--2
SELECT
    e.name, 
    e.position, 
    e.pay, 
    p.s_pay AS low_pay, 
    p.e_pay AS high_pay 
FROM
    emp2 e, 
    p_grade p 
WHERE
    e.position = p.position; 
    
    
    SELECT
    e.name, 
    e.position, 
    e.pay, 
    p.s_pay AS low_pay, 
    p.e_pay AS high_pay 
FROM
    emp2 e 
JOIN
    p_grade p 
    ON e.position = p.position;

--3
SELECT
    e.name, 
    TRUNC(MONTHS_BETWEEN(SYSDATE, e.birthday) / 12) AS age, 
    e.position AS curr_position, 
    p.position AS be_position 
FROM
    emp2 e, 
    p_grade p 
WHERE
    
    TRUNC(MONTHS_BETWEEN(SYSDATE, e.birthday) / 12) BETWEEN p.s_age AND p.e_age;
    
SELECT
    e.name, 
    TRUNC(MONTHS_BETWEEN(SYSDATE, e.birthday) / 12) AS age,
    e.position AS curr_position,
    p.position AS be_position 
FROM
    emp2 e
JOIN
    p_grade p
    
    ON TRUNC(MONTHS_BETWEEN(SYSDATE, e.birthday) / 12) BETWEEN p.s_age AND p.e_age;

--4
SELECT
    c.gname AS cust_name,
    c.point, 
    g.gname AS gift_name
FROM
    customer c, 
    gift g 
WHERE
    c.point > g.g_start 
    AND g.gname = 'Notebook'; 

SELECT
    c.gname AS cust_name, 
    c.point, 
    g.gname AS gift_name 
FROM
    customer c 
JOIN
    gift g 
    
    ON c.point > g.g_start
WHERE
    g.gname = 'Notebook'; 
    
--5
SELECT
    p1.profno,
    p1.name,
    p1.hiredate,
    COUNT(p2.hiredate) AS count
FROM
    professor p1, 
    professor p2 
WHERE
    p1.hiredate > p2.hiredate (+) 
GROUP BY
    p1.profno, p1.name, p1.hiredate 
ORDER BY
    p1.hiredate; 

SELECT
    p1.profno, 
    p1.name, 
    p1.hiredate,
    COUNT(p2.hiredate) AS count 
FROM
    professor p1
LEFT JOIN
    professor p2 
    ON p1.hiredate > p2.hiredate
GROUP BY
    p1.profno, p1.name, p1.hiredate 
ORDER BY
    p1.hiredate; 
--6
SELECT a.empno,
       a.ename,
       TO_CHAR(a.hiredate, 'YY/MM/DD') AS "HIREDATE",
       COUNT(b.empno) AS "COUNT"
FROM emp a, emp b
WHERE b.hiredate(+) < a.hiredate
GROUP BY a.empno, a.ename, a.hiredate
ORDER BY a.hiredate;

SELECT a.empno,
       a.ename,
       TO_CHAR(a.hiredate, 'YY/MM/DD') AS "HIREDATE",
       COUNT(b.empno) AS "COUNT"
FROM emp a
LEFT JOIN emp b
  ON b.hiredate < a.hiredate
GROUP BY a.empno, a.ename, a.hiredate
ORDER BY a.hiredate;
--------

CREATE TABLE  new_table
(no NUMBER(3), name VARCHAR2(10), birth DATE);

CREATE TABLE tt02
(no NUMBER(3,1) DEFAULT 0,
name VARCHAR2(10) DEFAULT 'NO Name',
hiredate DATE DEFAULT SYSDATE);

INSERT INTO tt02(no) VALUES(1);

SELECT * FROM tt02;

CREATE GLOBAL TEMPORARY TABLE temp01
( NO NUMBER ,
name VARCHAR2(10))
 ON COMMIT delete ROWS ;

INSERT INTO temp01 VALUES(1, 'AAAAA');

SELECT * FROM temp01;

SELECT TEMPORARY, duration
FROM user_tables
WHERE table_name = 'TEMP01'


CREATE TABLE dept6
AS
  SELECT dcode, dname
  FROM dept2
  WHERE dcode IN(1000, 1001, 1002);

SELECT * FROM dept6;

ALTER TABLE dept6
ADD (location VARCHAR2(10));

SELECT * FROM dept6;

ALTER TABLE dept6
ADD (location2 VARCHAR2(10) DEFAULT 'SEOUL');

SELECT * FROM dept6;

ALTER TABLE dept6 RENAME COLUMN location2 TO loc;
ALTER TABLE dept6 RENAME TO dept7;

ALTER TABLE dept7
MODIFY(loc VARCHAR2(20));

ALTER TABLE dept7 DROP COLUMN loc;