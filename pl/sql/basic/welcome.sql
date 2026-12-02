SET SERVEROUTPUT ON;
BEGIN
    DBMS_OUTPUT.PUT_LINE('Hello World!');
END;
/

--  CALCULATE TOTAL SALARY
DECLARE
  v_salary NUMBER := 50000;
  v_bonus NUMBER := 5000;
  v_total NUMBER;
BEGIN
    v_total := v_salary + v_bonus;
    DBMS_OUTPUT.PUT_LINE('Total Salary := ' || v_total);
END;
/

--  CALCULATE AREA OF CIRCLE
DECLARE
   PI CONSTANT NUMBER := 3.14150;
   v_radius NUMBER;
   v_area NUMBER;
BEGIN
    v_radius := &v_radius;
    v_area := PI * v_radius ** 2;
    DBMS_OUTPUT.PUT_LINE('Area Of Circle With radius ' || v_radius || ' is : ' || v_area);
END;
/

--  CALCULATE SIMPLE INTREST USING PL/SQL PROGRAM
DECLARE
  v_ammount NUMBER;
  v_rate NUMBER;
  v_time NUMBER;
  v_simple_interest NUMBER;
BEGIN
    v_ammount := &v_ammount;
    v_rate := &v_rate;
    v_time := &v_time;

    v_simple_interest := v_ammount * v_rate * v_time;

    DBMS_OUTPUT.PUT_LINE('total simple interest on ' || v_ammount || ' : '|| v_simple_interest);
END;
/


--  Calculate emnployee salary after a 15% increase
DECLARE
   v_salary NUMBER;
   v_total_salary NUMBER;
BEGIN
    v_salary := &v_salary;
    v_total_salary := v_salary + v_salary * 0.15;
    DBMS_OUTPUT.PUT_LINE('Salary After 15% Increase: ' || v_total_salary);
END;
/

-- SWAPPING
DECLARE
   v_num1 NUMBER;
   v_num2 NUMBER;
BEGIN
   v_num1 := &v_num1;
   v_num2 := &v_num2;

   v_num1 := v_num1 + v_num2;
   v_num2 := v_num1 - v_num2;
   v_num1 := v_num1 - v_num2;
   DBMS_OUTPUT.PUT_LINE('AFTER SWAPPING.....');
   DBMS_OUTPUT.PUT_LINE('v_num1:' || v_num1);
   DBMS_OUTPUT.PUT_LINE('v_num2:' || v_num2);
END;
/

	-- Retrieve an employee's salary who has maximum salary using SELECT INTO and calculate annual salary.

DECLARE
   emp_salary EMPLOYEE.salary%TYPE;
   emp_name EMPLOYEE.emp_name%TYPE;

BEGIN
    SELECT emp_name,MAX(salary) INTO emp_name,emp_salary FROM EMPLOYEE;
    annual_salary := emp_salary * 12;
    DBMS_OUTPUT.PUT_LINE('Annual Salary: ' || annual_salary);
END;
/



