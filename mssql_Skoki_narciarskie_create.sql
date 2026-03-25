-- Created by Vertabelo (http://vertabelo.com)
-- Last modification date: 2022-01-26 03:34:00.085

-- tables
-- Table: Dane_konkursy_druzynowe
CREATE TABLE Dane_konkursy_druzynowe (
    ID int  NOT NULL,
    Skoczkowie_ID int  NOT NULL,
    Konkursy_druzynowe_ID int  NOT NULL,
    Waga int  NOT NULL,
    Wzrost int  NOT NULL,
    Dlugosc_nart int  NOT NULL,
    CONSTRAINT Dane_konkursy_druzynowe_pk PRIMARY KEY  (ID)
);

-- Table: Dane_konkursy_indywidualne
CREATE TABLE Dane_konkursy_indywidualne (
    ID int  NOT NULL,
    Skoczkowie_ID int  NOT NULL,
    Konkursy_indywidualne_ID int  NOT NULL,
    Waga int  NOT NULL,
    Wzrost int  NOT NULL,
    Dlugosc_nart int  NOT NULL,
    CONSTRAINT Dane_konkursy_indywidualne_pk PRIMARY KEY  (ID)
);

-- Table: Konkursy_druzynowe
CREATE TABLE Konkursy_druzynowe (
    ID int  NOT NULL,
    Skocznie_ID int  NOT NULL,
    Zwyciezcy varchar(20)  NOT NULL,
    Data date  NOT NULL,
    CONSTRAINT Konkursy_druzynowe_pk PRIMARY KEY  (ID)
);

-- Table: Konkursy_indywidualne
CREATE TABLE Konkursy_indywidualne (
    ID int  NOT NULL,
    Skocznie_ID int  NOT NULL,
    Zwyciezca int  NOT NULL,
    Data date  NOT NULL,
    CONSTRAINT Konkursy_indywidualne_pk PRIMARY KEY  (ID)
);

-- Table: Rekordy_skoczni
CREATE TABLE Rekordy_skoczni (
    Skoczkowie_ID int  NOT NULL,
    Skocznie_ID int  NOT NULL,
    Data date  NOT NULL,
    Odleglosc int  NOT NULL,
    CONSTRAINT Rekordy_skoczni_pk PRIMARY KEY  (Skocznie_ID)
);

-- Table: Skoczkowie
CREATE TABLE Skoczkowie (
    ID int  NOT NULL,
    Imie varchar(30)  NOT NULL,
    Nazwisko varchar(30)  NOT NULL,
    Narodowosc varchar(20)  NOT NULL,
    CONSTRAINT Skoczkowie_pk PRIMARY KEY  (ID)
);

-- Table: Skocznie
CREATE TABLE Skocznie (
    ID int  NOT NULL,
    Kraj varchar(30)  NOT NULL,
    Miejscowosc varchar(30)  NOT NULL,
    Rodzaj varchar(8)  NOT NULL,
    Punkt_konstrukcyjny int  NOT NULL,
    Wielkosc_skoczni int  NOT NULL,
    CONSTRAINT Skocznie_pk PRIMARY KEY  (ID)
);

-- Table: Wyniki_konkursy_druzynowe
CREATE TABLE Wyniki_konkursy_druzynowe (
    Skoczkowie_ID int  NOT NULL,
    Konkursy_druzynowe_ID int  NOT NULL,
    Pierwsza_odleglosc int  NOT NULL,
    Punkty_za_pierwszy_skok int  NOT NULL,
    Druga_odleglosc int  NULL,
    Punkty_za_drugi_skok int  NULL,
    Seria int  NOT NULL,
    Miejsce int  NOT NULL,
    CONSTRAINT Wyniki_konkursy_druzynowe_pk PRIMARY KEY  (Skoczkowie_ID,Konkursy_druzynowe_ID)
);

-- Table: Wyniki_konkursy_indywidualne
CREATE TABLE Wyniki_konkursy_indywidualne (
    Skoczkowie_ID int  NOT NULL,
    Konkursy_indywidualne_ID int  NOT NULL,
    Pierwsza_odleglosc int  NOT NULL,
    Punkty_za_pierwszy_skok int  NOT NULL,
    Druga_odleglosc int  NULL,
    Punkty_za_drugi_skok int  NULL,
    Suma_punktow int  NOT NULL,
    Miejsce int  NOT NULL,
    CONSTRAINT Wyniki_konkursy_indywidualne_pk PRIMARY KEY  (Skoczkowie_ID,Konkursy_indywidualne_ID)
);

-- foreign keys
-- Reference: Dane_Konkursy_indywidualne (table: Dane_konkursy_indywidualne)
ALTER TABLE Dane_konkursy_indywidualne ADD CONSTRAINT Dane_Konkursy_indywidualne
    FOREIGN KEY (Konkursy_indywidualne_ID)
    REFERENCES Konkursy_indywidualne (ID);

-- Reference: Dane_Skoczkowie (table: Dane_konkursy_indywidualne)
ALTER TABLE Dane_konkursy_indywidualne ADD CONSTRAINT Dane_Skoczkowie
    FOREIGN KEY (Skoczkowie_ID)
    REFERENCES Skoczkowie (ID);

-- Reference: Dane_konkursy_druzynowe_Konkursy_druzynowe (table: Dane_konkursy_druzynowe)
ALTER TABLE Dane_konkursy_druzynowe ADD CONSTRAINT Dane_konkursy_druzynowe_Konkursy_druzynowe
    FOREIGN KEY (Konkursy_druzynowe_ID)
    REFERENCES Konkursy_druzynowe (ID);

-- Reference: Dane_konkursy_druzynowe_Skoczkowie (table: Dane_konkursy_druzynowe)
ALTER TABLE Dane_konkursy_druzynowe ADD CONSTRAINT Dane_konkursy_druzynowe_Skoczkowie
    FOREIGN KEY (Skoczkowie_ID)
    REFERENCES Skoczkowie (ID);

-- Reference: Konkursy_druzynowe_Skocznie (table: Konkursy_druzynowe)
ALTER TABLE Konkursy_druzynowe ADD CONSTRAINT Konkursy_druzynowe_Skocznie
    FOREIGN KEY (Skocznie_ID)
    REFERENCES Skocznie (ID);

-- Reference: Konkursy_indywidualne_Skoczkowie (table: Konkursy_indywidualne)
ALTER TABLE Konkursy_indywidualne ADD CONSTRAINT Konkursy_indywidualne_Skoczkowie
    FOREIGN KEY (Zwyciezca)
    REFERENCES Skoczkowie (ID);

-- Reference: Konkursy_indywidualne_Skocznie (table: Konkursy_indywidualne)
ALTER TABLE Konkursy_indywidualne ADD CONSTRAINT Konkursy_indywidualne_Skocznie
    FOREIGN KEY (Skocznie_ID)
    REFERENCES Skocznie (ID);

-- Reference: Rekordy_skoczni_Skoczkowie (table: Rekordy_skoczni)
ALTER TABLE Rekordy_skoczni ADD CONSTRAINT Rekordy_skoczni_Skoczkowie
    FOREIGN KEY (Skoczkowie_ID)
    REFERENCES Skoczkowie (ID);

-- Reference: Rekordy_skoczni_Skocznie (table: Rekordy_skoczni)
ALTER TABLE Rekordy_skoczni ADD CONSTRAINT Rekordy_skoczni_Skocznie
    FOREIGN KEY (Skocznie_ID)
    REFERENCES Skocznie (ID);

-- Reference: Table_8_Konkursy_indywidualne (table: Wyniki_konkursy_indywidualne)
ALTER TABLE Wyniki_konkursy_indywidualne ADD CONSTRAINT Table_8_Konkursy_indywidualne
    FOREIGN KEY (Konkursy_indywidualne_ID)
    REFERENCES Konkursy_indywidualne (ID);

-- Reference: Table_8_Skoczkowie (table: Wyniki_konkursy_indywidualne)
ALTER TABLE Wyniki_konkursy_indywidualne ADD CONSTRAINT Table_8_Skoczkowie
    FOREIGN KEY (Skoczkowie_ID)
    REFERENCES Skoczkowie (ID);

-- Reference: Wyniki_konkursy_druzynowe_Konkursy_druzynowe (table: Wyniki_konkursy_druzynowe)
ALTER TABLE Wyniki_konkursy_druzynowe ADD CONSTRAINT Wyniki_konkursy_druzynowe_Konkursy_druzynowe
    FOREIGN KEY (Konkursy_druzynowe_ID)
    REFERENCES Konkursy_druzynowe (ID);

-- Reference: Wyniki_konkursy_druzynowe_Skoczkowie (table: Wyniki_konkursy_druzynowe)
ALTER TABLE Wyniki_konkursy_druzynowe ADD CONSTRAINT Wyniki_konkursy_druzynowe_Skoczkowie
    FOREIGN KEY (Skoczkowie_ID)
    REFERENCES Skoczkowie (ID);

-- End of file.

