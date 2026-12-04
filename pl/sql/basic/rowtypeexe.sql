
DECLARE
   emp_id1 NUMBER;
   emp_id2 NUMBER;
   difference NUMBER;
   record1 EMPLOYEE%ROWTYPE;
   record2 EMPLOYEE%ROWTYPE;
BEGIN
    emp_id1 := &emp_id1;
    emp_id2  := &emp_id2;
    SELECT * INTO record1 FROM EMPLOYEE WHERE emp_id = emp_id1;
    SELECT * INTO record2 FROM EMPLOYEE WHERE emp_id = emp_id2;
    difference := ABS(record1.salary - record2.salary);
    DBMS_OUTPUT.PUT_LINE('DIFFERENCE: ' || difference);
    
    --  before 10% increase
    DBMS_OUTPUT.PUT_LINE('****************Before increase*******************');
    DBMS_OUTPUT.PUT_LINE(
        record1.emp_id || '    ' ||
        record1.emp_name || '    ' ||
        record1.dept_id || '     ' ||
        record1.salary
    );
    
    --   increasing salary of first employee by 10%
    record1.salary := record1.salary * 1.1;

    DBMS_OUTPUT.PUT_LINE('****************After increase*******************');
    DBMS_OUTPUT.PUT_LINE(
        record1.emp_id || '    ' ||
        record1.emp_name || '    ' ||
        record1.dept_id || '     ' ||
        record1.salary
    );

    --  database verification
    SELECT * INTO record1 FROM EMPLOYEE WHERE emp_id = emp_id1;
     DBMS_OUTPUT.PUT_LINE('****************Actual Database Data*******************');
    DBMS_OUTPUT.PUT_LINE(
        record1.emp_id || '    ' ||
        record1.emp_name || '    ' ||
        record1.dept_id || '     ' ||
        record1.salary
    );
END;
/