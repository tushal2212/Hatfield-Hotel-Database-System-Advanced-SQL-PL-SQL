-- START OF FILE
-- ================================================================================
--
-- ==============================
--
-- HATFIELD HOTEL -- ASSIGNMENT  REF DEF
--
-- ==============================
--

-- TASK TWO - Advance SQL  ( 15 in total )
--
-- PLESE READ THIS DOCUMENT CAREFULLY.
-- -----------------------------------
--
-- BEFORE YOU START you must check you have completed the following:
--  
--  0 Download Hatfield_Hotel_Table_and_Data.sql from CANVAS.
--    It is available from the assignment specification description.
--
--  0 Open the file Hatfield_Hotel_Table_and_Data.sql in SQL Developer and
--    use the Run Script icon (icon with page and small green triangle) or
--    accelerator F5 to run the script.
--    Output may show old versions of tables being removed if run multiple
--    times, before creating clean tables and populating with supplied data.
--    First time through the output should be as follows:
--
--  Dropping Tables ...
--  Create Tables ...
--   ... A2_ROOM_TYPE
--   ... A2_ROOM
--   ... A2_GUEST
--   ... A2_BOOKING
--   ... A2_SHOWING
--   ... A2_EXTRA
--   ... A2_PRICE_LIST
--   ... A2_FIXED_EXTRA
--   ... A2_ADDITIONAL_EXTRA
--   
--  All tables created.
--  
--  Populate Tables ...
--   ... A2_Guest
--   ... A2_Booking
--   ... A2_Room_Type
--   ... A2_Room
--   ... A2_Reservation
--   ... A2_Price_List
--   ... A2_Extra
--   ... A2_Fixed_Extra
--   ... A2_Additional_Extra
--
--     All tables re-created and populated.
--
--
--     PL/SQL procedure successfully completed.
--
--
--  0 Confirm that 9 new tables exist all starting A2_
--	  ( A2_Guest, A2_Booking, A2_Room_Type, A2_Room_Type, A2_Reservation
--      A2_Price_List, A2_Extra, A2_Fixed_Extra, A2_Additional_Extra )
--
--  0 Check each table contains data records in each as follows:
--		SELECT COUNT(*) FROM <table>;
--
--	A2_Guest              37
--  A2_Guide              57
--  A2_Room_Type           4
--  A2_Room               49
--  A2_Reservation       183
--  A2_Price_list       1029
--  A2_Extra              87
--  A2_Fixed_Extra        28
--  A2_Additional_Extra   33
--
--
--  0 Only once you are happy with the tables and data, then progress to the two
--    tasks:


-- QUESTION 1 - Simple view
-- Create a simple VIEW called viewGuest which display all data from A2_GUEST
-- Write your SQL here
CREATE VIEW viewguest As
SELECT guest_id, family_name, given_name, date_of_birth, address
FROM a2_guest;

    
-- Solution TEST
-- run script select * from viewGuest
-- Output will be
-- GUEST_ID    FAMILY_NAME   GIVEN_NAME    DATE_OF_BIRTH   ADDRESS
-- 933458	Robbins	Martha	16-APR-92	74b, Sandley Towers, Sandley
-- 226725	Silver	Richard 	09-SEP-65	298, Christchurch Lane, Lindon
-- 632134	Lance	Abe	27-FEB-59	81, Templemead, Sharpenley
-- 038464	Martins	Rebecca	13-SEP-86	34, Mount Drive, Lindon
-- 826367	Grace	Thomas	16-NOV-00	23, High Street, Lindon
-- .... so on
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-- QUESTION 2 View with Aliases
-- Create a simple view called viewGuestName which displays all guest from A2_GUEST.
-- Your view should display full name, date of birth and address of all guests, order by guests full name.
-- Write your SQL here
CREATE VIEW viewguestname AS
SELECT family_name ||''|| given_name AS full_name, date_of_birth, address
FROM a2_guest
ORDER BY full_name ASC;

-- OUTPUT
-- View VIEWGUESTNAME created.
-- Solution TEST
-- RUN SCRIPT 
-- select * from viewGuestName
-- Output will be

-- FULL_NAME     DATE_OF_BIRTH   ADDRESS
-- Amman Said	26-JUL-83	29, The Roost, Cosset
-- Dixon Mel	04-APR-60	41, Highridge Way, Layburn
-- Fellows Aaron	14-DEC-68	12, Abbey Road, Southlands
-- Fellows John	18-DEC-99	18, Whooper Way, Cosset
-- Gaye Anthony	17-JUL-76	31, Priory Walk, Lyndham
-- Genoa Carrie	16-DEC-76	106, Ridgeway, Sharpenley
-- Grace Terence	30-MAY-61	23, High Street, Lindon
-- ... so on
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
--QUESTON 3 VIEW  WITH CONDITION
-- create view named viewGuestFromLindon which displays all guests from LINDON.
-- Write your SQL here
CREATE VIEW viewGuestfromLindon AS
SELECT *
FROM a2_guest
WHERE UPPER(address) LIKE '%LINDON%';

-- Solution TEST
-- run script select * from viewGuestFromLindon
-- Output will be
-- GUEST_ID    FAMILY_NAME   GIVEN_NAME    DATE_OF_BIRTH   ADDRESS
-- 226725	Silver	Richard 	09-SEP-65	298, Christchurch Lane, Lindon
-- 038464	Martins	Rebecca	13-SEP-86	34, Mount Drive, Lindon
-- 826367	Grace	Thomas	16-NOV-00	23, High Street, Lindon
-- 082164	Marvin	Leon	08-FEB-89	The Marches, Teal Avenue, Lindon
-- 193445	Strettle	George	01-JAN-84	Rose Cottage, Mount Drive, Lindon
-- 838384	Grace	Terence	30-MAY-61	23, High Street, Lindon
-- 485639	Kline	Kevin	07-JUN-91	43, Sandpit Drive, Lindon
-- 835123	Oslovski	Boris	13-OCT-87	108, High Street, Lindon
-- 874902	Wilson	Claire	16-JUN-97	54, The Greenway, Lindon
-- 180558	Leeman	Terence	17-MAY-95	3, Meadow View, Lindon
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
--QUESTION 4 view from Joint
-- The view should display family name and given name of all guests and the total number of booking they placed, 
-- order by family name and given name.
-- Order in alphabetic order of  family name followed by given name
-- WRITE YOUR SQL HERE
CREATE VIEW viewBookingCount AS
SELECT a2_guest.family_name,given_name,
NVL (count (a2_booking.guest), '0') AS booking
FROM a2_guest
LEFT OUTER JOIN a2_booking
ON a2_guest.guest_id = a2_booking.guest
GROUP BY a2_guest.family_name,given_name
ORDER BY family_name ASC, given_name ASC;

-- OUTPUT
-- View VIEWBOOKINGCOUNT created.
---------------------------------------------------------
-- Solution TEST
-- RUN SCRIPT 
-- select * from viewBookingCount
-- OUTPUT will be
-- FAMILY_NAME   GIVEN_NAME  BOOKING
------------------------------------------
-- Amman	Said	1
-- Dixon	Mel	1
-- Fellows	Aaron	2
-- Fellows	John	3
-- Gaye	Anthony	3
-- Genoa	Carrie	2
-- Grace	Terence	0
-- Grace	Thomas	3
-- Holmsworthy	Claire	0
-- Kline	Kevin	0
-- so on...
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-- QUESTION 5 READ ONLY VIEW
-- Create Read only view viewRoomOnly which display all records from A2_ROOM.
-- Write your SQL here
CREATE OR REPLACE VIEW viewRoomOnly AS
SELECT * 
FROM A2_ROOM
WITH READ ONLY;



--OUTPUT
-- View VIEWROOMONLY created.
-- Solution TEST
-- RUN SCRIPT
-- insert into viewRoomOnly values (504,'Single','Y','N','N')
-- You will get error
-- Error report -
-- SQL Error: ORA-42399: cannot perform a DML operation on a read-only view
-- 42399.0000 - "cannot perform a DML operation on a read-only view"
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
--QUESTION 6 PL/SQL  BLOCK WITH  CURSOR  
-- Write a PL/SQL block that uses a cursor to list all guests and their addresses who live in High Street.
-- Guest name should have family name and given name.
-- WRITE YOUR PL/SQL block HERE
SET SERVEROUTPUT ON;

DECLARE
 v_family_name varchar(30);
 v_given_name  varchar(30);
 v_address     varchar(50);
 CURSOR high_street_cursor IS
    SELECT family_name, given_name, address
    FROM a2_guest
    WHERE UPPER(address) LIKE '%HIGH STREET%';
BEGIN
    OPEN high_street_cursor;
    LOOP
      FETCH high_street_cursor INTO v_family_name, v_given_name, v_address;
      EXIT WHEN high_street_cursor%NOTFOUND;
      DBMS_OUTPUT.PUT_LINE('Guest Name: ' || v_family_name || ' ' || v_given_name || 'ADDRESS: ' || v_address);
      
     END LOOP;
     CLOSE high_street_cursor;
END;
/
-- OUTPUT
-- PL/SQL procedure successfully completed.
-- Dbms Output
-- Guest Name :Grace Thomas  ADDRESS: 23, High Street, Lindon
-- Guest Name :Grace Terence  ADDRESS: 23, High Street, Lindon
-- Guest Name :Oslovski Boris  ADDRESS: 108, High Street, Lindon
-- Guest Name :Oslovski Boris  ADDRESS: 108, High Street, Lindon
-- PL/SQL procedure successfully completed.
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-- QUESTION 7 PL/SQL FUNCTION [simple function]
-- Write a PL/SQL function named 'getDiscountPrice' which takes original price and percentage discount as argument and return the discounted price
-- Note: discounted price = original Price * (1-perDiscount)
-- WRITE YOUR PL/SQL block HERE
CREATE OR REPLACE FUNCTION getDiscountPrice(
    p_original_price NUMBER,
    p_percentage_discount NUMBER
) RETURN NUMBER
IS
    v_discounted_price NUMBER;
BEGIN
    v_discounted_price := p_original_price * (1 - p_percentage_discount / 100);
    RETURN v_discounted_price;
END getDiscountPrice;
/
-- OUTPUT
-- Function GETDISCOUNTPRICE compiled
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-- QUESTION 8 Calling function from SQL Clause
-- call the function 'getDiscountPrice()' defined in question 7 to find the discounted price of the item whose original price was 120 . 
-- 55% discount is applied in the item.
-- Hint: use dual for calling function
-- Write your SQL here
DECLARE
    v_original_price NUMBER := 120;
    v_percentage_discount NUMBER := 55;
    v_final_price NUMBER;
BEGIN
    v_final_price := getDiscountPrice(v_original_price, v_percentage_discount);
    DBMS_OUTPUT.PUT_LINE('DISCOUNTPRICE ');
    DBMS_OUTPUT.PUT_LINE(v_final_price);
END;
/

-- OUTPUT
-- DISCOUNTPRICE
-- 54
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-- QUESTION 9 Calling the function inside SQL Clause
-- Write a query that displays the original price and discounted Price of all items from A2_PRICE_List
-- Your query should display ROOM_NUMBER, SEASON, weekday, original price as �oldPrice� and discounted price as �new Price�.
-- Write your SQL here
SELECT 
    ROOM_NUMBER,
    SEASON,
    WEEKDAY,
    price AS oldPrice,
    getDiscountPrice(price, 20) AS newPrice
FROM
    A2_PRICE_List
WHERE SEASON = 'Low' AND WEEKDAY = 'Mon'
ORDER BY ROOM_NUMBER ASC;
-- OUTPUT
-- ROOM_NUMBER SEASON WEEKDAY OldPrice  newPrice
--  001	        Low	    Mon	    75.5	60.4
--  002	        Low	    Mon	    75.5	60.4
--  003     	Low	    Mon	    75.5	60.4
--  004	        Low	    Mon	    75.5	60.4
--  005	        Low	    Mon	    75.5	60.4
--  101	        Low	    Mon	    75.5	60.4
-- ... so on  
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------


    
-- Question 10  PL/SQL FUNCTION [simple function]
-- Create a simple PL/SQL function 'getTotalGuest' that returns total number of guests.
-- Hint: Total Number is guest is the count of items in A2_GUEST
-- WRITE YOUR PL/SQL block HERE
CREATE OR REPLACE FUNCTION getTotalGuest RETURN NUMBER IS
totalGuests NUMBER;
BEGIN
SELECT COUNT(*) INTO totalGuests
FROM A2_GUEST;
RETURN totalGuests;
END getTotalGuest;
/
-- OUTPUT
-- Function GETTOTALGUEST compiled

-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-- Question 11 Calling PL/SQL function as normal function
-- Write a PL/SQL block that call the function 'getTotalGuest()' as a normal function
-- Your PL/SQL block should display the total number of guest in the Dbms Output
-- Note:
-- use DBMS_OUTPUT.put_line for display 
-- !! call the function getTotalGuest() inside PL/SQL block not in SQL clause !!
-- WRITE YOUR PL/SQL block HERE
SET SERVEROUTPUT ON;

DECLARE
totalGuests NUMBER;
BEGIN
totalGuests := getTotalGuest();
DBMS_OUTPUT.put_line('Total Guest: ' || totalGuests);
END;



-- OUTPUT
-- PL/SQL procedure successfully completed.
-- Dbms Output
-- Total Guest :38
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
-- QUESTION 12 Simple Tigger
-- Create a trigger named 'displayPriceChange' that displays old price, new price and price difference in Dbms Output whenever price of room (item from A2_PRICE_List) is updated.
-- WRITE YOUR PL/SQL block HERE
SET SERVEROUTPUT ON;

CREATE OR REPLACE TRIGGER displayPriceChange
BEFORE   
UPDATE
OF PRICE
ON A2_PRICE_LIST
FOR EACH ROW
DECLARE
    priceDifference NUMBER;
BEGIN
    priceDifference := :NEW.Price - :OLD.Price;
    dbms_output.put_line('old Price:' || ' ' || :OLD.Price);
    dbms_output.put_line('New Price;' || ' ' || :NEW.Price);
    dbms_output.put_line('Price Difference:' || ' ' || priceDifference);
END;
/



-- OUTPUT
-- Trigger DISPLAYPRICECHANGE compiled
-- Dbms Output will be
-- Old Price: 100
-- New Price: 120
-- Price difference: 20
-------------------------------------------------------------------------------------------------
DROP TRIGGER displayPriceChange;
-------------------------------------------------------------------------------------------------
-- QUESTION 13 CONDITIONAL TIGGER
-- Write a trigger that overwrite the change in room price if new price is less than previous price
-- Your tigger must displays 'Business ERROR !! you can not decrease room price !!' and alter the change if user tried to decrease room price
-- Write your SQL here
CREATE OR REPLACE TRIGGER stoprecession
BEFORE UPDATE ON A2_PRICE_LIST
FOR EACH ROW
DECLARE
BEGIN
    IF :NEW.price < :OLD.price THEN
    
       :NEW.price := :OLD.price;
       
       dbms_output.put_line('Business ERROR !! You cannot decrease room price !!');
      END IF;
END;
/




-- OUTPUT
-- Trigger STOPRECESSION compiled
-- Solution Test
-- After the tigger is complied RUN the SQL script below
-- update A2_PRICE_LIST set price = price - 10 where ROOM_NUMBER = '001' and SEASON ='High' and WEEKDAY = 'Mon'
-- Dbms Output
-- Business ERROR !! you can not  decrease room price !!
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
--QUESTION 14 PL/SQL EXCEPTION [ type 1 ]
DECLARE
   vRoomType  A2_ROOM_TYPE%ROWTYPE;
BEGIN
   SELECT * INTO vRoomType FROM A2_ROOM_TYPE WHERE A2_ROOM_TYPE.ROOM_TYPE='Duplex';
   dbms_output.put_line('Number of Sleeps is :'||vRoomType.sleeps);
END;
-- PLSQL block above throws error as:
-- Error report -
-- ORA-01403: no data found
-- ORA-06512: at line 4
-- 01403. 00000 -  "no data found"
-- *Cause:    No data was found from the objects.
-- *Action:   There was no data from the objects which may be due to end of fetch.
-- List the Name of the error
<NO_DATA_FOUND>
-- Identify the type of the error, and rewrite the PL/SQL block such that the error is traped.
-- Display appropriate error message for the error
-- WRITE YOUR PL/SQL block HERE
DECLARE
vRoomType A2_ROOM_TYPE%ROWTYPE;
BEGIN
SELECT * INTO vRoomType FROM A2_ROOM_TYPE WHERE A2_ROOM_TYPE.ROOM_TYPE = 'Duplex';
dbms_output.put_line('Number of Sleeps is: ' || vRoomType.sleeps);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        dbms_output.put_line( ' No DATA FOUND');
    WHEN OTHERS THEN
        dbms_output.put_line('An error occurred: ' || SQLERRM);
END;
/

-- OUTPUT
-- PL/SQL procedure successfully completed.
-- Dbms Output
-- << Error message>>


-- Write your SQL here
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
--QUESTION 15 PL/SQL EXCEPTION [type 2]
-- Write your SQL here

DECLARE
   vRoom  A2_ROOM%ROWTYPE;
BEGIN
   SELECT * INTO vRoom FROM A2_ROOM WHERE A2_ROOM.ROOM_TYPE='Family';
   dbms_output.put_line('ROOM_NUMBER  :'||vRoom.ROOM_NUMBER);
END;

-- PL/SQL block above throw the error:
-- Error report -
-- ORA-01422: exact fetch returns more than requested number of rows
-- ORA-06512: at line 4
-- 01422. 00000 -  "exact fetch returns more than requested number of rows"
-- *Cause:    The number specified in exact fetch is less than the rows returned.
-- *Action:   Rewrite the query or change number of rows requested

-- Identify the type of the error, and rewrite the PL/SQL block such that the exception is traped.
-- Display appropriate error message
-- WRITE YOUR PL/SQL block HERE
DECLARE
    VRoom A2_ROOM%ROWTYPE;
BEGIN
    SELECT * INTO vRoom FROM A2_ROOM WHERE A2_ROOM.ROOM_TYPE = 'Family';
    
    dbms_output.put_line('ROOM_NUMBER :' || vRoom.ROOM_NUMBER);
    
EXCEPTION
    WHEN TOO_MANY_ROWS THEN
        dbms_output.put_line('More than one row returned for room_type');
    WHEN NO_DATA_FOUND THEN
        dbms_output.put_line('No rows found for ROOM_TYPE = ''Family''.');
    WHEN OTHERS THEN
        dbms_output.put_line('An error occured: ' || SQLERRM);
END;
/

-- OUTPUT
-- PL/SQL procedure successfully completed.
-- Dbms Output
-- << Error message>>
-------------------------------------------------------------------------------------------------
-------------------------------------------------------------------------------------------------
--END


