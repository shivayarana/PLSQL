--Billing System
-- Write a PL/SQL program to calculate the final bill after applying a discount and GST.
-- Requirements:
-- - Take product name, price and quantity as user input.
-- - Declare discount rate as a constant 0.10.
-- - Declare GST rate as a constant 0.18.
-- - Calculate subtotal, discount amount, taxable amount, GST amount and final bill.
-- - Apply GST after deducting the discount.
   

--  ========== INVOICE ==========
-- Product Name   : Keyboard
-- Unit Price     : 1000
-- Quantity       : 5
-- Subtotal       : 5000
-- Discount (10%) : 500
-- Taxable Amount : 4500
-- GST (18%)      : 810
-- -----------------------------
-- Final Bill     : 5310
-- =============================

DECLARE
    product_name VARCHAR2(20);
    product_quantity NUMBER;
    product_price NUMBER;
    discount_rate CONSTANT NUMBER := 0.10;
    gst_rate CONSTANT NUMBER:= 0.18;
    subtotal NUMBER;
    discount_ammount NUMBER;
    taxable_ammount NUMBER;
    gst_ammount NUMBER;
    final_bill NUMBER;

BEGIN
    product_name := '&product_name';
    product_price := &product_price;
    product_quantity := &product_quantity;
    subtotal := product_price * product_quantity;
    discount_ammount := subtotal * discount_rate;
    taxable_ammount := subtotal - discount_ammount;
    gst_ammount := taxable_ammount * gst_rate;
    final_bill := taxable_ammount + gst_ammount;

    DBMS_OUTPUT.PUT_LINE('============INVOICE==============');
    DBMS_OUTPUT.PUT_LINE('Product Name    :  '|| product_name);
    DBMS_OUTPUT.PUT_LINE('Unit Price      :  '|| product_quantity);
    DBMS_OUTPUT.PUT_LINE('Quanitity       :  '|| product_quantity);
    DBMS_OUTPUT.PUT_LINE('Subtotal        :  '|| subtotal);
    DBMS_OUTPUT.PUT_LINE('Discount(10%)   :  '|| Discount_ammount);
    DBMS_OUTPUT.PUT_LINE('Taxable ammount :  '|| taxable_ammount);
    DBMS_OUTPUT.PUT_LINE('GST (18%)       :  '|| gst_ammount);
    DBMS_OUTPUT.PUT_LINE('--------------------------------');
    DBMS_OUTPUT.PUT_LINE('Final Bill      :  '|| final_bill);
    DBMS_OUTPUT.PUT_LINE('================================');

END;
/
