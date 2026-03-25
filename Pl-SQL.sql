Create or replace procedure Ilu_z_kraju (kraj VARCHAR, Ilu OUT Int)
AS
BEGIN
SELECT COUNT(*) INTO Ilu
FROM MZ_Skoczkowie
Where narodowosc = kraj;
END;


CREATE OR REPLACE PROCEDURE narty (p_zmiana FLOAT)
AS
v_id int;
CURSOR Skoczkowie IS SELECT Skoczkowie_Id from mz_dane_konkursy_druzynowe;
BEGIN
OPEN Skoczkowie;
LOOP
FETCH Skoczkowie into v_id;
EXIT WHEN Skoczkowie%Notfound;
UPDATE mz_dane_konkursy_druzynowe SET Dlugosc_nart = CAST(240 * p_zmiana AS INTEGER);
END LOOP;
CLOSE Skoczkowie;
END;




Create or replace trigger NoDelSkoczkowie
BEFORE Delete
ON MZ_Skoczkowie
BEGIN
raise_application_error(-20325,'Nie wolno usuwać rekordów z tabeli Skoczkowie');
END;



create or replace Trigger IDSkoczkowie
BEFORE INSERT ON MZ_Skoczkowie
FOR EACH ROW
DECLARE
v_ID INTEGER := 0;
BEGIN
IF :new.id IS NULL THEN
SELECT Cast(Max(id) + 1 as Integer)
INTO v_ID FROM MZ_Skoczkowie;
 :new.id := v_ID;
 dbms_output.put_line('Wygenerowano nowe id skoczka ' || v_ID);
END IF;
END;