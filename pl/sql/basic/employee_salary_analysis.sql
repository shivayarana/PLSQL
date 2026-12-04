-- Employee Salary Analysis

-- Difficulty: Medium

-- Apni existing Employee table ka use karke PL/SQL program banao.
-- Requirements
-- - Employee ID user se input lo.
-- - SELECT INTO se employee name aur salary retrieve karo.
-- - Annual salary calculate karo.
-- - Annual salary par 10% bonus calculate karo.
-- - Total annual compensation calculate karo.
-- - Database mein koi modification nahi karna hai.

-- Expected Output

-- Enter Employee ID: 101

-- ======= EMPLOYEE SALARY REPORT =======
-- Employee ID         : 101
-- Employee Name       : Aman
-- Monthly Salary      : 40000
-- Annual Salary       : 480000
-- Annual Bonus        : 48000
-- Total Compensation  : 528000
-- ======================================
DECLARE
   e_id Employee.emp_id%type;
   emp_name EMPLOYEE.emp_name%TYPE;
   emp_salary EMPLOYEE.salary%TYPE := 0;
   annual_salary NUMBER;
   bonus_rate CONSTANT NUMBER := 0.1;
   annual_bonus NUMBER;
   total NUMBER;
BEGIN
    e_id := &e_id;
    SELECT e.emp_name,e.salary INTO emp_name,emp_salary FROM employee e where e.emp_id = e_id;
    annual_salary := emp_salary * 12;
    annual_bonus := annual_salary * bonus_rate;
    total := annual_salary + annual_bonus;
    DBMS_OUTPUT.PUT_LINE('====== EMPLOYEE SALARY ANALYSIS ======');
    DBMS_OUTPUT.PUT_LINE('Employee ID         :   '||e_id);
    DBMS_OUTPUT.PUT_LINE('Employee Name       :   '||emp_name);
    DBMS_OUTPUT.PUT_LINE('Monthly Salary      :   '||emp_salary);
    DBMS_OUTPUT.PUT_LINE('Annual Salary       :   '||annual_salary);
    DBMS_OUTPUT.PUT_LINE('Annual_bonus        :   '|| annual_bonus);
    DBMS_OUTPUT.PUT_LINE('Total Compensation  :   '|| total);
    DBMS_OUTPUT.PUT_LINE('======================================');
END;
/

SELECT * from employee WHERE employee.emp_id = 102;
