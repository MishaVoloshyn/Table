SET SERVEROUTPUT ON;

CREATE OR REPLACE FUNCTION show_uuids
RETURN PLS_INTEGER
AS
    CURSOR c_uuids IS
        SELECT RAWTOHEX(SYS_GUID()) AS col1, RAWTOHEX(SYS_GUID()) AS col2 FROM dual
        UNION ALL
        SELECT RAWTOHEX(SYS_GUID()), RAWTOHEX(SYS_GUID()) FROM dual
        UNION ALL
        SELECT RAWTOHEX(SYS_GUID()), RAWTOHEX(SYS_GUID()) FROM dual;

    v_count PLS_INTEGER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('COL1                             | COL2');
    DBMS_OUTPUT.PUT_LINE('---------------------------------|---------------------------------');

    FOR r IN c_uuids LOOP
        v_count := v_count + 1;
        DBMS_OUTPUT.PUT_LINE(r.col1 || ' | ' || r.col2);
    END LOOP;

    RETURN v_count;
END;
/
-- ← слеш ДОЛЖЕН быть на отдельной строке!!!


-- вызываем функцию
DECLARE
    l_rows PLS_INTEGER;
BEGIN
    l_rows := show_uuids;
    DBMS_OUTPUT.PUT_LINE('Всего строк: ' || l_rows);
END;
/
