-- Run once in an empty Oracle schema using SQL Developer Run Script (F5).
SET SERVEROUTPUT ON
WHENEVER SQLERROR EXIT FAILURE ROLLBACK
CREATE TABLE p9_budget (
 month_start DATE PRIMARY KEY CHECK(month_start=TRUNC(month_start,'MM')),
 limit_inr NUMBER(12,2) NOT NULL CHECK(limit_inr>0)
);
CREATE TABLE p9_expense (
 id NUMBER PRIMARY KEY, posted DATE NOT NULL, details VARCHAR2(100) NOT NULL,
 amount NUMBER(12,2) NOT NULL CHECK(amount<>0), category VARCHAR2(40) NOT NULL,
 month_start DATE NOT NULL REFERENCES p9_budget(month_start),
 CHECK(month_start=TRUNC(posted,'MM'))
);
INSERT INTO p9_budget VALUES(DATE '2026-01-01',9000);
INSERT INTO p9_budget VALUES(DATE '2026-02-01',9000);
INSERT INTO p9_budget VALUES(DATE '2026-03-01',9000);
INSERT INTO p9_budget VALUES(DATE '2026-04-01',9000);
INSERT INTO p9_budget VALUES(DATE '2026-05-01',9000);
INSERT INTO p9_budget VALUES(DATE '2026-06-01',9000);
INSERT INTO p9_expense VALUES(1,DATE '2026-01-01','Hostel',4500,'Housing',DATE '2026-01-01');
INSERT INTO p9_expense VALUES(2,DATE '2026-01-06','Canteen',1650,'Food',DATE '2026-01-01');
INSERT INTO p9_expense VALUES(3,DATE '2026-01-10','Metro',1050,'Travel',DATE '2026-01-01');
INSERT INTO p9_expense VALUES(4,DATE '2026-01-15','Mobile',500,'Utilities',DATE '2026-01-01');
INSERT INTO p9_expense VALUES(5,DATE '2026-01-21','Books',350,'Education',DATE '2026-01-01');
INSERT INTO p9_expense VALUES(6,DATE '2026-01-31','Cinema',200,'Leisure',DATE '2026-01-01');
INSERT INTO p9_expense VALUES(7,DATE '2026-02-01','Hostel',4500,'Housing',DATE '2026-02-01');
INSERT INTO p9_expense VALUES(8,DATE '2026-02-06','Canteen',1800,'Food',DATE '2026-02-01');
INSERT INTO p9_expense VALUES(9,DATE '2026-02-10','Metro',950,'Travel',DATE '2026-02-01');
INSERT INTO p9_expense VALUES(10,DATE '2026-02-15','Mobile',400,'Utilities',DATE '2026-02-01');
INSERT INTO p9_expense VALUES(11,DATE '2026-02-21','Books',950,'Education',DATE '2026-02-01');
INSERT INTO p9_expense VALUES(12,DATE '2026-02-28','Cinema',500,'Leisure',DATE '2026-02-01');
INSERT INTO p9_expense VALUES(13,DATE '2026-02-28','Books refund',-200,'Education',DATE '2026-02-01');
INSERT INTO p9_expense VALUES(14,DATE '2026-03-01','Hostel',4500,'Housing',DATE '2026-03-01');
INSERT INTO p9_expense VALUES(15,DATE '2026-03-06','Canteen',1750,'Food',DATE '2026-03-01');
INSERT INTO p9_expense VALUES(16,DATE '2026-03-10','Metro',1100,'Travel',DATE '2026-03-01');
INSERT INTO p9_expense VALUES(17,DATE '2026-03-15','Mobile',600,'Utilities',DATE '2026-03-01');
INSERT INTO p9_expense VALUES(18,DATE '2026-03-21','Books',1400,'Education',DATE '2026-03-01');
INSERT INTO p9_expense VALUES(19,DATE '2026-03-31','Cinema',350,'Leisure',DATE '2026-03-01');
INSERT INTO p9_expense VALUES(20,DATE '2026-03-31','Books refund',-300,'Education',DATE '2026-03-01');
INSERT INTO p9_expense VALUES(21,DATE '2026-04-01','Hostel',4500,'Housing',DATE '2026-04-01');
INSERT INTO p9_expense VALUES(22,DATE '2026-04-06','Canteen',1600,'Food',DATE '2026-04-01');
INSERT INTO p9_expense VALUES(23,DATE '2026-04-10','Metro',900,'Travel',DATE '2026-04-01');
INSERT INTO p9_expense VALUES(24,DATE '2026-04-15','Mobile',450,'Utilities',DATE '2026-04-01');
INSERT INTO p9_expense VALUES(25,DATE '2026-04-21','Books',300,'Education',DATE '2026-04-01');
INSERT INTO p9_expense VALUES(26,DATE '2026-04-30','Cinema',250,'Leisure',DATE '2026-04-01');
INSERT INTO p9_expense VALUES(27,DATE '2026-05-01','Hostel',4500,'Housing',DATE '2026-05-01');
INSERT INTO p9_expense VALUES(28,DATE '2026-05-06','Canteen',1900,'Food',DATE '2026-05-01');
INSERT INTO p9_expense VALUES(29,DATE '2026-05-10','Metro',1250,'Travel',DATE '2026-05-01');
INSERT INTO p9_expense VALUES(30,DATE '2026-05-15','Mobile',500,'Utilities',DATE '2026-05-01');
INSERT INTO p9_expense VALUES(31,DATE '2026-05-21','Books',1600,'Education',DATE '2026-05-01');
INSERT INTO p9_expense VALUES(32,DATE '2026-05-31','Cinema',450,'Leisure',DATE '2026-05-01');
INSERT INTO p9_expense VALUES(33,DATE '2026-05-31','Books refund',-400,'Education',DATE '2026-05-01');
INSERT INTO p9_expense VALUES(34,DATE '2026-06-01','Hostel',4500,'Housing',DATE '2026-06-01');
INSERT INTO p9_expense VALUES(35,DATE '2026-06-06','Canteen',1700,'Food',DATE '2026-06-01');
INSERT INTO p9_expense VALUES(36,DATE '2026-06-10','Metro',1000,'Travel',DATE '2026-06-01');
INSERT INTO p9_expense VALUES(37,DATE '2026-06-15','Mobile',550,'Utilities',DATE '2026-06-01');
INSERT INTO p9_expense VALUES(38,DATE '2026-06-21','Books',500,'Education',DATE '2026-06-01');
INSERT INTO p9_expense VALUES(39,DATE '2026-06-30','UPI 872',750,'Uncategorised',DATE '2026-06-01');

COMMIT;
CREATE OR REPLACE VIEW p9_monthly AS
SELECT b.month_start,b.limit_inr,NVL(SUM(e.amount),0) net_inr,
       b.limit_inr-NVL(SUM(e.amount),0) remaining
FROM p9_budget b LEFT JOIN p9_expense e ON e.month_start=b.month_start
GROUP BY b.month_start,b.limit_inr;

CREATE OR REPLACE PROCEDURE p9_check(p_date IN DATE,p_flag OUT VARCHAR2) AS
  balance NUMBER;
BEGIN
  SELECT remaining INTO balance FROM p9_monthly
  WHERE month_start=TRUNC(p_date,'MM');
  IF balance<0 THEN p_flag:='BREACH'; ELSE p_flag:='OK'; END IF;
  DBMS_OUTPUT.PUT_LINE(TO_CHAR(p_date,'YYYY-MM')||' '||p_flag||' remaining '||balance);
EXCEPTION WHEN NO_DATA_FOUND THEN
  RAISE_APPLICATION_ERROR(-20009,'Missing monthly budget');
END;
/
DECLARE
  flag VARCHAR2(10);
  targets SYS.ODCINUMBERLIST := SYS.ODCINUMBERLIST(8250,8900,9400,8000,9800,9000);
  actual NUMBER;
  dt DATE;
BEGIN
  FOR i IN 1..6 LOOP
    dt:=ADD_MONTHS(DATE '2026-01-01',i-1);
    p9_check(dt,flag);
    SELECT net_inr INTO actual FROM p9_monthly WHERE month_start=dt;
    IF actual<>targets(i) OR flag<> (CASE WHEN i IN (3,5) THEN 'BREACH' ELSE 'OK' END)
    THEN RAISE_APPLICATION_ERROR(-20010,'Mismatch in month '||i); END IF;
  END LOOP;
END;
/
SELECT * FROM p9_monthly ORDER BY month_start;
SELECT category,SUM(amount) net_inr FROM p9_expense GROUP BY category ORDER BY 2 DESC;
SELECT * FROM p9_expense WHERE amount<0 OR category='Uncategorised';
