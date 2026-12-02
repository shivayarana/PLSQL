DECLARE
 CURSOR C IS
    SELECT salesman_no
    FROM salesman_master
    ORDER BY salesman_no;
 v_salesman_no salesman_master.salesman_no%TYPE;
BEGIN
    OPEN C;
    LOOP 
        FETCH C into v_salesman_no;
        EXIT WHEN C%NOTFOUND;
        DBMS_OUTPUT.PUT_LINE('Row ' || C%ROWCOUNT || ':' || v_salesman_NO);
        EXIT WHEN C%ROWCOUNT = 2;
    END LOOP;
    CLOSE C;
END;