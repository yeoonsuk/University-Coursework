CREATE TABLE new_emp1
(
    no NUMBER(4)
        CONSTRAINT emp1_no_pk PRIMARY KEY,

    name VARCHAR2(20)
        CONSTRAINT emp1_name_nn NOT NULL,

    jumin VARCHAR2(13)
        CONSTRAINT emp1_jumin_nn NOT NULL
        CONSTRAINT emp1_jumin_uk UNIQUE,

    loc_code NUMBER(1)
        CONSTRAINT emp1_area_ck CHECK (loc_code < 5),

    deptno VARCHAR2(6)
        CONSTRAINT emp1_deptno_fk REFERENCES dept2(dcode)
);

CREATE TABLE new_emp2
(   no       NUMBER(4) PRIMARY KEY,
    name     VARCHAR2(20) NOT NULL,
    jumin    VARCHAR2(13) NOT NULL UNIQUE,
    loc_code NUMBER(1) CHECK ( loc_code < 5 ),
    deptno   VARCHAR2(6) REFERENCES dept2(dcode)
);

ALTER TABLE new_emp2
ADD CONSTRAINT emp2_name_uk UNIQUE(name);

ALTER TABLE new_emp2
MODIFY (loc_code CONSTRAINT emp2_loccode_nn NOT NULL);

ALTER TABLE new_emp2
ADD CONSTRAINT emp2_no_fk FOREIGN KEY(no)
REFERENCES emp2(empno);

CREATE TABLE c_test1(
NO	NUMBER,
name	VARCHAR2(6),
deptno	NUMBER);

CREATE TABLE c_test2(
NO	NUMBER,
name	VARCHAR2(10));

INSERT INTO t_novalidate VALUES(1,'DDD');

ALTER TABLE t_novalidate
DISABLE NOVALIDATE CONSTRAINT SYS_C008338;

INSERT INTO t_novalidate VALUES(1,'DDD');

INSERT INTO t_validate VALUES(4, NULL);

ALTER TABLE t_validate
DISABLE VALIDATE CONSTRAINT tv_name_nn;

INSERT INTO t_validate VALUES(4, 'DDD');

INSERT INTO t_validate VALUES(4, NULL);

INSERT INTO t_validate(no)
VALUES(4);

INSERT INTO t_enable VALUES(1,'AAA');

INSERT INTO t_enable VALUES(2,'BBB');

INSERT INTO t_enable VALUES(3,'NULL');

ALTER TABLE t_enable
DISABLE CONSTRAINT te_name_nn;

INSERT INTO t_enable VALUES(3,NULL);

ALTER TABLE t_enable
ENABLE NOVALIDATE CONSTRAINT te_name_nn;

SELECT * FROM t_enable;

INSERT INTO t_enable VALUES(4,NULL);

ALTER TABLE t_enable
DISABLE CONSTRAINT te_name_nn;

ALTER TABLE  t_enable
ENABLE VALIDATE CONSTRAINT te_name_nn;

ALTER TABLE scott.tt500 DISABLE CONSTRAINT tt500_ck;

INSERT INTO scott.tt500 VALUES(1);

INSERT INTO scott.tt500 VALUES(6);

INSERT INTO scott.tt500 VALUES(7);

COMMIT;

SELECT * FROM scott.tt500;

ALTER TABLE scott.tt500 ENABLE VALIDATE CONSTRAINT tt500_ck
EXCEPTIONS INTO sys.exceptions;

SELECT rowid, NO
FROM scott.tt500
WHERE rowid IN (SELECT row_id FROM exceptions);

UPDATE scott.tt500
SET no = 8
WHERE rowid = 'AAATUiAAHAAAAGXAAA';

COMMIT;

TRUNCATE TABLE sys.exceptions;

ALTER TABLE scott.tt500 ENABLE VALIDATE CONSTRAINT tt500_ck
EXCEPTIONS INTO sys.exceptions;

SELECT * FROM scott.tt500;

--1--
CREATE TABLE tcons
(
    no      NUMBER(5),
    name    VARCHAR2(20),
    jumin   VARCHAR2(13),
    area    NUMBER(1),
    deptno  VARCHAR2(6),

    CONSTRAINT tcons_no_pk     PRIMARY KEY (no),
    CONSTRAINT tcons_name_nn   CHECK (name IS NOT NULL),
    CONSTRAINT tcons_jumin_nn  CHECK (jumin IS NOT NULL),
    CONSTRAINT tcons_jumin_uk  UNIQUE (jumin),
    CONSTRAINT tcons_area_ck   CHECK (area BETWEEN 1 AND 4),
    CONSTRAINT tcons_deptno_fk FOREIGN KEY (deptno) REFERENCES dept2(dcode)
);

--2--
ALTER TABLE emp2
ADD CONSTRAINT emp2_name_uk2 UNIQUE(name);


ALTER TABLE tcons
ADD CONSTRAINT tcons_name_fk
FOREIGN KEY (name)
REFERENCES emp2(name);

--3--
CREATE TABLE test10 (
    no NUMBER(5),
    name VARCHAR2(20),
    CONSTRAINT test10_name_uk UNIQUE(name)
);

ALTER TABLE test10
DISABLE VALIDATE CONSTRAINT test10_name_uk;

--4--
ALTER TABLE test10
ENABLE VALIDATE CONSTRAINT test10_name_uk
EXCEPTIONS INTO sys.exceptions;

--5--
SELECT
    A.TABLE_NAME,
    B.COLUMN_NAME,
    A.CONSTRAINT_NAME
FROM
    USER_CONSTRAINTS A
JOIN
    USER_CONS_COLUMNS B ON A.CONSTRAINT_NAME = B.CONSTRAINT_NAME
WHERE
    A.TABLE_NAME = 'EMP'
    AND A.CONSTRAINT_TYPE <> 'R';


