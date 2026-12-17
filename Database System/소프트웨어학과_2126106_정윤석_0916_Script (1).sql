SELECT '서진수' "NAME" , LENGTH('서진수') "LENGTH",
LENGTHB('서진수') "LENGTHB"
FROM dual ;


SELECT name,
       SUBSTR(jumin, 3, 4) AS Birthday,
       TO_CHAR(TO_DATE(SUBSTR(jumin, 3, 4), 'MMDD') - 1, 'MMDD') AS "생일 하루 전"
FROM student
WHERE deptno1 = 101;

SELECT name,
       tel,
       INSTR(tel, ')') AS ")위치"
FROM student
WHERE deptno1 = 201;

SELECT name,
       tel,
       INSTR(tel, '3') AS "3이 나오는 위치번호"
FROM student
WHERE deptno1 = 101;

SELECT name,
       tel,
       SUBSTR(tel, 1, INSTR(tel, ')') - 1) AS "AREA CODE"
FROM student
WHERE deptno1 = 201;


SELECT LPAD(ename,9,'123456789') AS lpad 
FROM  emp
WHERE deptno = 10;


SELECT ename,
       ename ||
       SUBSTR('123456789',
              LENGTH(ename) + 1,
              9 - LENGTH(ename)) AS result
FROM emp
WHERE deptno = 10;

SELECT ename, REPLACE(ename, SUBSTR(ename, 2,2), '--') "REPLACE"
FROM emp
WHERE deptno = 20;

SELECT name,
       JUMIN,
       SUBSTR(JUMIN, 1, 6) || '-/-/-/-/-/-/-' AS replace
FROM student
WHERE deptno1 = 101;

SELECT name,
       tel,
       SUBSTR(tel, 1, 4) || '***' || SUBSTR(tel, INSTR(tel, '-') )
           AS replace
FROM student
WHERE deptno1 = 102;

SELECT
    name AS "NAME",
    tel AS "TEL",
    SUBSTR(tel, 1, LENGTH(tel) - 4) || '****' AS "REPLACE"
FROM
    student
WHERE
    deptno1 = 101;

