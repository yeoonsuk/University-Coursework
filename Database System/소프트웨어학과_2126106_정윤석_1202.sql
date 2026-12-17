SELECT empno, ename, job, mgr
     , PRIOR ENAME AS mgr_name
     , LEVEL
     , LPAD(' ', (LEVEL-1)*2, ' ') || ename AS depth_ename
     , SYS_CONNECT_BY_PATH(ename, '-')      AS ename_list
FROM emp
WHERE ENAME <>'JONES'
START WITH mgr IS NULL
CONNECT BY PRIOR empno = mgr
ORDER SIBLINGS BY empno;

SELECT LPAD(ename, LEVEL*5, '*') ENAME
     , SYS_CONNECT_BY_PATH(ename, '->') "ORDER(LOW -> HIGH)"
FROM emp
WHERE CONNECT_BY_ISLEAF=0
START WITH empno = 7369
CONNECT BY empno = PRIOR mgr;

SELECT LPAD(ename, LEVEL*5, '*') ENAME
     , SYS_CONNECT_BY_PATH(ename, '->') "ORDER(LOW -> HIGH)"
FROM emp
WHERE CONNECT_BY_ISLEAF=1
START WITH empno = 7369
CONNECT BY empno = PRIOR mgr;

SELECT empno, ename, CONNECT_BY_ROOT empno "Root EMPNO"
     , SYS_CONNECT_BY_PATH(ename, '<-') "ROOT <- LEAF "
FROM emp
WHERE LEVEL > 1
AND empno = 7369
CONNECT BY PRIOR empno = mgr;

---- 1 ----
SELECT LPAD('-', (LEVEL-1)*5, '-') || e.name || '-' || d.dname || '-' || NVL(e.position, 'Team-Worker') AS "Name And Position"
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
START WITH e.pempno IS NULL
CONNECT BY PRIOR e.empno = e.pempno;

SELECT LPAD('-', (LEVEL-1)*5, '-') || e.name || '-' || d.dname || '-' || NVL(e.position, 'Team-Worker') AS "Name And Position"
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
START WITH e.pempno IS NULL
CONNECT BY PRIOR e.empno = e.pempno
ORDER SIBLINGS BY e.name ;

---- 2 ----
SELECT LPAD('-', (LEVEL-1)*5, '-') || e.name || '-' || d.dname || '-' || NVL(e.position, 'Team-Worker') AS "Name And Position"
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
START WITH e.name = 'Kevin Bacon'
CONNECT BY PRIOR e.empno = e.pempno;

---- 3 ----
SELECT LPAD('-', (LEVEL-1)*5, '-') || e.name || '-' || d.dname || '-' || e.position AS "Name And Position"
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
START WITH e.name = 'Kevin Costner'
CONNECT BY e.empno = PRIOR e.pempno;

---- 4 ----
SELECT name
     , PRIOR name AS mgr_name
FROM emp2
START WITH pempno IS NULL
CONNECT BY PRIOR empno = pempno;

---- 5 ----
SELECT e.empno
     , e.name || '-' || d.dname || '-' || NVL(e.position, 'Team-Worker') AS ename
     , (SELECT COUNT(*) - 1 
        FROM emp2 s 
        START WITH s.empno = e.empno 
        CONNECT BY PRIOR s.empno = s.pempno) AS "COUNT"
FROM emp2 e, dept2 d
WHERE e.deptno = d.dcode
ORDER BY "COUNT" DESC;

---- 6 ----
SELECT LPAD('-', (LEVEL-2) * 20, '-') || E.NAME || ' ' || D.DNAME || ' ' || E.POSITION AS "Name And Position",
       '|' || SYS_CONNECT_BY_PATH(E.NAME, '-') AS "| PATH"
FROM EMP2 E
JOIN DEPT2 D ON E.DEPTNO = D.DCODE
START WITH E.NAME = 'Kevin Bacon'
CONNECT BY PRIOR E.EMPNO = E.PEMPNO;




