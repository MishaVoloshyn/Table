SET SERVEROUTPUT ON;

DECLARE
    l_rows PLS_INTEGER;
BEGIN
    l_rows := show_uuids;
    DBMS_OUTPUT.PUT_LINE('Всего строк: ' || l_rows);
END;
/
