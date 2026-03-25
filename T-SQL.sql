Create Procedure SkoczkowieKraje @Narodowosc Varchar
AS
BEGIN
SELECT ID, Imie, Nazwisko, Narodowosc
FROM MZ_Skoczkowie
WHERE Narodowosc = @Narodowosc;
END;

CREATE PROCEDURE SkoczkowieIleKraje @Narodowosc Varchar
AS
BEGIN
DECLARE @Ile INT;
SELECT @Ile = COUNT(*) from MZ_Skoczkowie where Narodowosc = @Narodowosc;
Select 'Aktualnie jest ' + CAST(@Ile as Varchar) + ' skoczków z kraju ' + @Narodowosc;
END;

CREATE TRIGGER uwaga on MZ_Skoczkowie
AFTER UPDATE
AS RAISERROR ('Zmieniasz dane skoczkow!',1,1);
GO

CREATE TRIGGER noDel on MZ_Skoczkowie
FOR DELETE
AS 
ROLLBACK