SELECT s.name AS STUD_NAME, d.dname AS DEPT_NAME
FROM student s, department d
WHERE s.deptno1 = d.deptno
  AND s.deptno1 = (SELECT deptno1
                   FROM student
                   WHERE name = 'Anthony Hopkins');

SELECT p.name AS PROF_NAME, p.hiredate, d.dname AS DEPT_NAME
FROM professor p
JOIN department d ON p.deptno = d.deptno
WHERE p.hiredate > (SELECT hiredate 
                    FROM professor 
                    WHERE name = 'Meg Ryan');

SELECT name, weight
FROM student
WHERE weight > ( 
                 SELECT AVG(weight) 
                 FROM student 
                 WHERE deptno1 = 201 
               );

SELECT name, position, TO_CHAR(pay, '$999,999,999') AS SALARY
FROM emp2
WHERE pay > ANY (SELECT pay 
                 FROM emp2 
                 WHERE position = 'Section head');

SELECT name, grade, weight
FROM student
WHERE weight < ALL (SELECT weight 
                    FROM student 
                    WHERE grade = 2);

SELECT d.dname, 
       e.name, 
       TO_CHAR(e.pay, '$99,999,999') AS SALARY
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
  AND e.pay < ALL (SELECT (AVG(pay))
               FROM emp2
               GROUP BY deptno)
ORDER BY 3;

SELECT p.profno, 
       p.name AS PROF_NAME, 
       p.hiredate, 
       d.dname AS DEPT_NAME
FROM professor p, department d
WHERE p.deptno = d.deptno
  AND (p.deptno, p.hiredate) IN (SELECT deptno, MIN(hiredate)
                                 FROM professor
                                 GROUP BY deptno)
ORDER BY 3;

SELECT name, 
       position, 
       TO_CHAR(pay, '$999,999,999') AS SALARY
FROM emp2
WHERE (position, pay) IN (SELECT position, MAX(pay)
                          FROM emp2
                          GROUP BY position)
ORDER BY pay ASC;

SELECT e.name, d.dname
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode(+) ;

CREATE SEQUENCE jno_seq
 INCREMENT BY 1
 START WITH 100
 MAXVALUE 110
 MINVALUE 90
 CYCLE
 CACHE 2;

CREATE TABLE s_order
( ord_no      NUMBER(4),
  ord_name    VARCHAR2(10),
  p_name      VARCHAR2(20),
  p_qty       NUMBER);

INSERT INTO s_order VALUES(jno_seq.NEXTVAL, 'James', 'apple', 5);

INSERT INTO s_order VALUES(jno_seq.NEXTVAL, 'Ford', 'berry', 3);

SELECT * FROM s_order;

SELECT jno_seq.CURRVAL FROM dual;

BEGIN
    FOR i in 1..9 LOOP
        INSERT INTO s_order VALUES(jno_seq.NEXTVAL, 'Allen', 'Banana', 5);
    END LOOP;
    COMMIT; 
END;

SELECT * FROM s_order;

INSERT INTO s_order VALUES(jno_seq.NEXTVAL, 'SMITH', 'Grape', 3);

SELECT * FROM s_order;

CREATE SEQUENCE jno_seq_rev
INCREMENT BY -2
MINVALUE 0
MAXVALUE 20
START WITH 10;

CREATE TABLE s_rev1(no NUMBER);

CREATE OR REPLACE PROCEDURE re_seq
(
    sname IN varchar2
)
IS
    val NUMBER;
BEGIN
    EXECUTE IMMEDIATE 'select ' || sname || '.nextval from dual ' INTO val;
    EXECUTE IMMEDIATE 'alter sequence ' || sname || ' increment by -' || val || ' minvalue 0';
    EXECUTE IMMEDIATE 'select ' || sname || '.nextval from dual ' INTO val;
    EXECUTE IMMEDIATE 'alter sequence ' || sname || ' increment by 1 minvalue 0';
END;

create sequence seq_test;

SELECT seq_test.nextval FROM dual;

SELECT seq_test.nextval FROM dual;

CALL re_seq('SEQ_TEST')

SELECT seq_test.currval FROM dual;

CREATE SYNONYM e FOR emp;

CREATE PUBLIC SYNONYM d2 FOR dept;