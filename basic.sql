SET SERVEROUTPUT ON;

DECLARE 
   price NUMBER;
   quantity NUMBER;
   discount NUMBER;
   total NUMBER;
-- BEGIN
--     price := &price;
--     quantity := &quantity;
--     total  := price * quantity;
--     IF total >= 2000 THEN
--       discount := total * 0.15;
--     ELSIF total >= 1000 THEN
--       discount := total * 0.1;
--     ELSE 
--       discount := 0;
--     END IF;
--     total := total - discount;
--     DBMS_OUTPUT.PUT_LINE('TOTAL BILL : ' || total);
-- END;

BEGIN

FOR I IN 1..4 LOOP
  price := &price;
  DBMS_OUTPUT.PUT_LINE(price);
END LOOP;

END;
