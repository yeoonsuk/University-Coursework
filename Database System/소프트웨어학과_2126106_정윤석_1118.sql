CREATE UNIQUE INDEX IDX_DEPT2_DNAME
ON dept2(dname);

INSERT INTO dept2
VALUES(9100,'temp01', 1006,'Seoul Branch');

INSERT INTO dept2
VALUES(9101,'temp01',1006,'Busan Branch');

CREATE INDEX idx_dept2_area
ON dept2(area);


CREATE INDEX idx_prof_pay
ON professor(pay DESC );

SELECT ename, sal
FROM emp
WHERE ename = 'SMITH'
AND sex = 'M'

CREATE INDEX idx_emp_comp
ON emp( ename, sex);

CREATE BITMAP INDEX IDX_EMP_SEX_BIT
ON EMP(SEX);

CREATE TABLE inx_test
(no NUMBER);

BEGIN
    FOR i IN 1..10000 LOOP
        INSERT INTO inx_test VALUES(i);
    END LOOP;
    COMMIT;
END;

CREATE INDEX IDX_INXTEST_NO ON inx_test(no);

ANALYZE INDEX idx_inxtest_no VALIDATE STRUCTURE;

SELECT (del_lf_rows_len / lf_rows_len) * 100 BALANCE
FROM index_stats
WHERE name = 'IDX_INXTEST_NO';

DELETE FROM inx_test
WHERE no BETWEEN 1 AND 4000;

SELECT COUNT(*) FROM inx_test;

SELECT (del_lf_rows_len / lf_rows_len) * 100 BALANCE
FROM index_stats
WHERE name = 'IDX_INXTEST_NO';

ANALYZE INDEX idx_inxtest_no VALIDATE STRUCTURE;

SELECT (del_lf_rows_len / lf_rows_len) * 100 BALANCE
FROM index_stats
WHERE name = 'IDX_INXTEST_NO';

ALTER INDEX idx_inxtest_no REBUILD;

ANALYZE INDEX idx_inxtest_no VALIDATE STRUCTURE;

SELECT (del_lf_rows_len / lf_rows_len) * 100 BALANCE
FROM index_stats
WHERE name = 'IDX_INXTEST_NO';

CREATE INDEX idx_emp_sal ON emp(sal);

SELECT table_name, index_name, visibility
FROM user_indexes
WHERE table_name = 'EMP';

ALTER INDEX idx_emp_sal INVISIBLE;

SELECT table_name, index_name, visibility
FROM user_indexes
WHERE table_name = 'EMP';

ALTER INDEX idx_emp_sal VISIBLE;

SELECT table_name, index_name, visibility
FROM user_indexes
WHERE table_name = 'EMP';

SELECT /*+ index (emp idx_emp_sal) */ ename
FROM emp
WHERE ename >'0';

CREATE OR REPLACE VIEW v_emp1
AS
SELECT empno, ename, hiredate
FROM emp;

SELECT * FROM v_emp1;

CREATE TABLE o_table ( a NUMBER, b NUMBER);

CREATE VIEW view1 AS SELECT a,b FROM o_table;

INSERT INTO view1 VALUES(1,2);

SELECT * FROM view1;

SELECT * FROM o_table;

ROLLBACK;

SELECT * FROM view1;

SELECT decode(deptno , ndeptno , null , deptno) deptno , profno , name
FROM (SELECT LAG(deptno) OVER (order by deptno) ndeptno , deptno, profno , name
FROM professor);


-- 1 --

CREATE OR REPLACE VIEW v_prof_dept2 AS
SELECT p.profno, p.name, d.dname
FROM professor p
JOIN department d ON p.deptno = d.deptno;

-- 2 --
SELECT d.dname, s.max_height, s.max_weight
FROM (
    SELECT deptno1, MAX(height) max_height, MAX(weight) max_weight
    FROM student
    GROUP BY deptno1
) s
JOIN department d ON s.deptno1 = d.deptno
ORDER BY d.dname;

-- 3 --
SELECT d.dname, s.max_height, st.name, st.height
FROM (
    SELECT deptno1, MAX(height) max_height
    FROM student
    GROUP BY deptno1
) s
JOIN student st ON s.deptno1 = st.deptno1 AND s.max_height = st.height
JOIN department d ON st.deptno1 = d.deptno
ORDER BY  d.dname;

-- 4 --
SELECT s.grade, s.name, s.height, a.avg_height
FROM student s
JOIN (
    SELECT grade, AVG(height) avg_height
    FROM student
    GROUP BY grade
) a ON s.grade = a.grade
WHERE s.height > a.avg_height
ORDER BY s.grade;

-- 5 --
SELECT ROWNUM AS "Ranking", name, pay
FROM (
    SELECT name, pay
    FROM professor
    ORDER BY pay DESC
)
WHERE ROWNUM <= 5;

-- 6 --
SELECT 
    DECODE(GROUPING(profno), 0, rn) AS num,
    DECODE(GROUPING(profno), 0, profno) AS profno,
    DECODE(GROUPING(profno), 0, name) AS name,
    DECODE(GROUPING(profno), 0, pay) AS pay,
    DECODE(GROUPING(profno), 1, SUM(pay)) AS "SUM(PAY)",
    DECODE(GROUPING(profno), 1, ROUND(AVG(pay), 1)) AS "ROUND(AVG(PAY),1)"
FROM (
    SELECT profno, name, pay, ROWNUM rn, CEIL(ROWNUM/3) as grp
    FROM (SELECT profno, name, pay FROM professor ORDER BY profno)
)
GROUP BY ROLLUP(grp, (rn, profno, name, pay))
HAVING GROUPING(grp) = 0
ORDER BY grp, num;






