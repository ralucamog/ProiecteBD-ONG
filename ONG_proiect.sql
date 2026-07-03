--  10: Crearea secventei pentru gestionarea ID-urilor ONG-ului
CREATE SEQUENCE seq_id_ong 
START WITH 1 
INCREMENT BY 1;

-- 11: Crearea tabelelor în SQL
DROP TABLE Voluntar_eveniment CASCADE CONSTRAINTS;
DROP TABLE Eveniment CASCADE CONSTRAINTS;
DROP TABLE Proiect CASCADE CONSTRAINTS;
DROP TABLE Donatie CASCADE CONSTRAINTS;
DROP TABLE Donator CASCADE CONSTRAINTS;
DROP TABLE Voluntar CASCADE CONSTRAINTS;
DROP TABLE Membru CASCADE CONSTRAINTS;
CREATE TABLE Membru (
    id_membru NUMBER(10) PRIMARY KEY,
    nume VARCHAR2(50) NOT NULL,
    prenume VARCHAR2(50),
    email VARCHAR2(100) UNIQUE NOT NULL,
    telefon VARCHAR2(15),
    data_aderare DATE DEFAULT SYSDATE
);

CREATE TABLE Donator (
    id_donator NUMBER(10) PRIMARY KEY,
    nume_donator VARCHAR2(100) NOT NULL,
    tip_donator VARCHAR2(20) CHECK (tip_donator IN ('Fizic', 'Juridic')),
    email VARCHAR2(100) UNIQUE
);

CREATE TABLE Donatie (
    id_donatie NUMBER(10) PRIMARY KEY,
    id_donator NUMBER(10) NOT NULL,
    suma NUMBER(10,2) NOT NULL CHECK (suma > 0),
    moneda VARCHAR2(3) DEFAULT 'RON',
    data_plata DATE,
    CONSTRAINT fk_donatie_donator FOREIGN KEY (id_donator) REFERENCES Donator(id_donator)
);

CREATE TABLE Proiect (
    id_proiect NUMBER(10) PRIMARY KEY,
    id_membru NUMBER(10) NOT NULL,
    titlu VARCHAR2(100) NOT NULL,
    descriere CLOB,
    data_start DATE NOT NULL,
    data_final DATE,
    CONSTRAINT fk_proiect_membru FOREIGN KEY (id_membru) REFERENCES Membru(id_membru),
    CONSTRAINT chk_data_proiect CHECK (data_final > data_start)
);

CREATE TABLE Eveniment (
    id_eveniment NUMBER(10) PRIMARY KEY,
    id_proiect NUMBER(10) NOT NULL,
    nume_eveniment VARCHAR2(100) NOT NULL,
    locatie VARCHAR2(100),
    data_ora DATE,
    CONSTRAINT fk_eveniment_proiect FOREIGN KEY (id_proiect) REFERENCES Proiect(id_proiect)
);

CREATE TABLE Voluntar (
    id_voluntar NUMBER(10) PRIMARY KEY,
    nume VARCHAR2(50) NOT NULL,
    email VARCHAR2(100) UNIQUE NOT NULL,
    data_nasterii DATE,
    ocupatie VARCHAR2(50)
);

CREATE TABLE Voluntar_eveniment (
    id_voluntar NUMBER(10),
    id_eveniment NUMBER(10),
    ore_lucrate NUMBER(4,2),
    rol_voluntar VARCHAR2(50),
    PRIMARY KEY (id_voluntar, id_eveniment),
    CONSTRAINT fk_ve_voluntar FOREIGN KEY (id_voluntar) REFERENCES Voluntar(id_voluntar),
    CONSTRAINT fk_ve_eveniment FOREIGN KEY (id_eveniment) REFERENCES Eveniment(id_eveniment)
);

--trigger pentru restrictie de varsta 
CREATE OR REPLACE TRIGGER trg_check_varsta_voluntar
BEFORE INSERT OR UPDATE ON Voluntar
FOR EACH ROW
BEGIN
    IF :NEW.data_nasterii > SYSDATE - INTERVAL '16' YEAR THEN
        RAISE_APPLICATION_ERROR(-20001, 'Eroare: Voluntarul trebuie sa aiba minim 16 ani!');
    END IF;
END;
/
-- Inserarea de date
-- 1. MEMBRU (5 rânduri)
INSERT INTO Membru (id_membru, nume, prenume, email, telefon) VALUES (seq_id_ong.NEXTVAL, 'Popescu', 'Ion', 'ion.p@ong.ro', '0722111222');
INSERT INTO Membru (id_membru, nume, prenume, email, telefon) VALUES (seq_id_ong.NEXTVAL, 'Ionescu', 'Elena', 'elena.i@ong.ro', '0733444555');
INSERT INTO Membru (id_membru, nume, prenume, email, telefon) VALUES (seq_id_ong.NEXTVAL, 'Dumitru', 'Andrei', 'andrei.d@ong.ro', '0744555666');
INSERT INTO Membru (id_membru, nume, prenume, email, telefon) VALUES (seq_id_ong.NEXTVAL, 'Stan', 'Maria', 'maria.s@ong.ro', '0755666777');
INSERT INTO Membru (id_membru, nume, prenume, email, telefon) VALUES (seq_id_ong.NEXTVAL, 'Marin', 'Vasile', 'vasile.m@ong.ro', '0766777888');

-- 2. DONATOR (5 rânduri)
INSERT INTO Donator (id_donator, nume_donator, tip_donator, email) VALUES (seq_id_ong.NEXTVAL, 'OMV Petrom', 'Juridic', 'contact@petrom.ro');
INSERT INTO Donator (id_donator, nume_donator, tip_donator, email) VALUES (seq_id_ong.NEXTVAL, 'George Enescu', 'Fizic', 'george.e@email.ro');
INSERT INTO Donator (id_donator, nume_donator, tip_donator, email) VALUES (seq_id_ong.NEXTVAL, 'BCR', 'Juridic', 'csr@bcr.ro');
INSERT INTO Donator (id_donator, nume_donator, tip_donator, email) VALUES (seq_id_ong.NEXTVAL, 'Ana Radu', 'Fizic', 'ana.radu@gmail.ro');
INSERT INTO Donator (id_donator, nume_donator, tip_donator, email) VALUES (seq_id_ong.NEXTVAL, 'Dedeman', 'Juridic', 'sponsor@dedeman.ro');

-- 3. VOLUNTAR (5 rânduri - toți peste 16 ani)
INSERT INTO Voluntar (id_voluntar, nume, email, data_nasterii, ocupatie) VALUES (seq_id_ong.NEXTVAL, 'Mihai G.', 'mihai@ong.ro', TO_DATE('1995-05-20', 'YYYY-MM-DD'), 'Student');
INSERT INTO Voluntar (id_voluntar, nume, email, data_nasterii, ocupatie) VALUES (seq_id_ong.NEXTVAL, 'Andreea L.', 'andreea@ong.ro', TO_DATE('2000-10-10', 'YYYY-MM-DD'), 'Angajat');
INSERT INTO Voluntar (id_voluntar, nume, email, data_nasterii, ocupatie) VALUES (seq_id_ong.NEXTVAL, 'Cosmin B.', 'cosmin@ong.ro', TO_DATE('1988-02-15', 'YYYY-MM-DD'), 'Liber-profesionist');
INSERT INTO Voluntar (id_voluntar, nume, email, data_nasterii, ocupatie) VALUES (seq_id_ong.NEXTVAL, 'Elena P.', 'elena.p@ong.ro', TO_DATE('2005-12-01', 'YYYY-MM-DD'), 'Student');
INSERT INTO Voluntar (id_voluntar, nume, email, data_nasterii, ocupatie) VALUES (seq_id_ong.NEXTVAL, 'Adrian S.', 'adrian@ong.ro', TO_DATE('1992-07-30', 'YYYY-MM-DD'), 'Angajat');

-- 4. PROIECT (5 rânduri - legate de Membri)
INSERT INTO Proiect (id_proiect, id_membru, titlu, descriere, data_start) 
SELECT seq_id_ong.NEXTVAL, id_membru, 'Masa Calda', 'Hrană bătrâni', SYSDATE FROM Membru WHERE email = 'ion.p@ong.ro';
INSERT INTO Proiect (id_proiect, id_membru, titlu, descriere, data_start) 
SELECT seq_id_ong.NEXTVAL, id_membru, 'Eco Delta', 'Curățare maluri', SYSDATE FROM Membru WHERE email = 'elena.i@ong.ro';
INSERT INTO Proiect (id_proiect, id_membru, titlu, descriere, data_start) 
SELECT seq_id_ong.NEXTVAL, id_membru, 'Cod Viitor', 'Cursuri copii', SYSDATE FROM Membru WHERE email = 'andrei.d@ong.ro';
INSERT INTO Proiect (id_proiect, id_membru, titlu, descriere, data_start) 
SELECT seq_id_ong.NEXTVAL, id_membru, 'Padurea Noastra', 'Replantări', SYSDATE FROM Membru WHERE email = 'maria.s@ong.ro';
INSERT INTO Proiect (id_proiect, id_membru, titlu, descriere, data_start) 
SELECT seq_id_ong.NEXTVAL, id_membru, 'Scoli Noi', 'Renovări', SYSDATE FROM Membru WHERE email = 'vasile.m@ong.ro';

-- 5. DONATIE (5 rânduri - legate de Donatori)
INSERT INTO Donatie (id_donatie, id_donator, suma, moneda, data_plata) 
SELECT seq_id_ong.NEXTVAL, id_donator, 5000, 'RON', SYSDATE FROM Donator WHERE nume_donator = 'OMV Petrom';
INSERT INTO Donatie (id_donatie, id_donator, suma, moneda, data_plata) 
SELECT seq_id_ong.NEXTVAL, id_donator, 200, 'EUR', SYSDATE FROM Donator WHERE nume_donator = 'George Enescu';
INSERT INTO Donatie (id_donatie, id_donator, suma, moneda, data_plata) 
SELECT seq_id_ong.NEXTVAL, id_donator, 1000, 'RON', SYSDATE FROM Donator WHERE nume_donator = 'BCR';
INSERT INTO Donatie (id_donatie, id_donator, suma, moneda, data_plata) 
SELECT seq_id_ong.NEXTVAL, id_donator, 50, 'USD', SYSDATE FROM Donator WHERE nume_donator = 'Ana Radu';
INSERT INTO Donatie (id_donatie, id_donator, suma, moneda, data_plata) 
SELECT seq_id_ong.NEXTVAL, id_donator, 3000, 'RON', SYSDATE FROM Donator WHERE nume_donator = 'Dedeman';

-- 6. EVENIMENT (5 rânduri - legate de Proiecte)
INSERT INTO Eveniment (id_eveniment, id_proiect, nume_eveniment, locatie) 
SELECT seq_id_ong.NEXTVAL, id_proiect, 'Distribuție S1', 'București' FROM Proiect WHERE titlu = 'Masa Calda';
INSERT INTO Eveniment (id_eveniment, id_proiect, nume_eveniment, locatie) 
SELECT seq_id_ong.NEXTVAL, id_proiect, 'Colectare Plastic', 'Tulcea' FROM Proiect WHERE titlu = 'Eco Delta';
INSERT INTO Eveniment (id_eveniment, id_proiect, nume_eveniment, locatie) 
SELECT seq_id_ong.NEXTVAL, id_proiect, 'Workshop Python', 'Online' FROM Proiect WHERE titlu = 'Cod Viitor';
INSERT INTO Eveniment (id_eveniment, id_proiect, nume_eveniment, locatie) 
SELECT seq_id_ong.NEXTVAL, id_proiect, 'Plantare Brazi', 'Azuga' FROM Proiect WHERE titlu = 'Padurea Noastra';
INSERT INTO Eveniment (id_eveniment, id_proiect, nume_eveniment, locatie) 
SELECT seq_id_ong.NEXTVAL, id_proiect, 'Vopsire Garduri', 'Slobozia' FROM Proiect WHERE titlu = 'Scoli Noi';

-- 7. VOLUNTAR_EVENIMENT (10 rânduri - Tabel Asociativ)
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='mihai@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Distribuție S1'), 4, 'Logistică' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='andreea@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Distribuție S1'), 4, 'Distribuție' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='cosmin@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Colectare Plastic'), 6, 'Coordonator' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='elena.p@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Colectare Plastic'), 5, 'Voluntar' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='adrian@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Workshop Python'), 3, 'Mentor' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='mihai@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Workshop Python'), 2, 'Suport IT' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='andreea@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Plantare Brazi'), 8, 'Plantator' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='cosmin@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Plantare Brazi'), 8, 'Supraveghetor' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='elena.p@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Vopsire Garduri'), 5, 'Pictor' FROM DUAL;
INSERT INTO Voluntar_eveniment (id_voluntar, id_eveniment, ore_lucrate, rol_voluntar)
SELECT (SELECT id_voluntar FROM Voluntar WHERE email='adrian@ong.ro'), (SELECT id_eveniment FROM Eveniment WHERE nume_eveniment='Vopsire Garduri'), 5, 'Logistică' FROM DUAL;

COMMIT;

--test trigger

INSERT INTO Voluntar (id_voluntar, nume, email, data_nasterii) 
VALUES (seq_id_ong.NEXTVAL, 'Andrei Mic', 'bebe@test.ro', TO_DATE('2020-01-01', 'YYYY-MM-DD'));

-- 12. Cereri  SQL complexe
/*Cererea 1: (a și e)
Să se afișeze numele coordonatorilor (cu majuscule) și o clasificare a acestora printr-o expresie CASE („Senior” pentru cei aderați înainte de 2024, „Junior” în rest). Se vor selecta doar acei membri care coordonează proiecte ce au cel puțin un eveniment programat, 
folosind o subcerere sincronizată ce implică tabelele Membru, Proiect și Eveniment.*/
SELECT UPPER(m.nume) AS Nume_Coordonator, 
       m.email,
       CASE 
         WHEN m.data_aderare < TO_DATE('2024-01-01', 'YYYY-MM-DD') THEN 'Senior'
         ELSE 'Junior'
       END AS Statut_Vechime,
       EXTRACT(YEAR FROM m.data_aderare) AS An_Aderare -- Functie data 1
FROM Membru m
WHERE EXISTS ( -- Subcerere sincronizata (a)
    SELECT 1 
    FROM Proiect p 
    JOIN Eveniment e ON p.id_proiect = e.id_proiect -- Implica 3 tabele: m, p, e
    WHERE p.id_membru = m.id_membru
      AND LENGTH(e.nume_eveniment) > 5 -- Functie sir 1
)
AND INSTR(m.email, '@') > 0; -- Functie sir 2
/*Cererea 2: (b și d)
Să se afișeze numele donatorilor, email-ul (înlocuit cu 'Fara Email' dacă lipsește) și tipul acestora transformat („Individual” pentru 'Fizic' 
și „Corporate” pentru 'Juridic'). Datele despre sumele totale donate vor fi extrase dintr-o subcerere nesincronizată în clauza FROM, 
iar rezultatele vor fi ordonate descrescător după suma totală.*/
SELECT d.nume_donator, 
       NVL(d.email, 'Fara Email') AS Contact, -- NVL (d)
       DECODE(d.tip_donator, 'Fizic', 'Individual', 'Juridic', 'Corporate') AS Categorie, -- DECODE (d)
       sume_donatii.total_donat
FROM Donator d, 
     (SELECT id_donator, SUM(suma) AS total_donat -- Subcerere nesincronizata in FROM (b)
      FROM Donatie 
      GROUP BY id_donator) sume_donatii
WHERE d.id_donator = sume_donatii.id_donator
ORDER BY sume_donatii.total_donat DESC; -- Ordonare (d)
/*Cererea 3: (c)
Să se afișeze titlul proiectelor și media orelor de voluntariat investite 
în evenimentele acestora, selectând doar acele proiecte a căror medie este 
mai mare sau egală cu media tuturor orelor de voluntariat din sistem*/
SELECT p.titlu, 
       AVG(ve.ore_lucrate) AS Medie_Ore_Voluntariat -- Funcție grup (c)
FROM Proiect p
JOIN Eveniment e ON p.id_proiect = e.id_proiect
JOIN Voluntar_eveniment ve ON e.id_eveniment = ve.id_eveniment
GROUP BY p.titlu -- Grupare (c)
HAVING AVG(ve.ore_lucrate) >= (SELECT AVG(ore_lucrate) FROM Voluntar_eveniment); -- Subcerere nesincronizată (c)
/*Cererea 4: (f și e)
Utilizând o clauză WITH, să se calculeze totalul orelor lucrate de fiecare voluntar. 
Din acest rezultat, să se afișeze numele voluntarului formatat (Prima literă mare), vârsta acestuia exprimată 
în luni și data la care va împlini 10 ani de activitate (estimat prin funcții pe date).*/
WITH Ore_Voluntari AS ( -- Clauza WITH (f)
    SELECT id_voluntar, SUM(ore_lucrate) AS total_ore
    FROM Voluntar_eveniment
    GROUP BY id_voluntar
)
SELECT INITCAP(v.nume) AS Nume_Voluntar, -- Functie sir 1 (e)
       ROUND(MONTHS_BETWEEN(SYSDATE, v.data_nasterii)) AS Varsta_Luni, -- Functie date 1 (e)
       ADD_MONTHS(SYSDATE, 120) AS Data_Revizuire_10_Ani, -- Functie date 2 (e)
       ov.total_ore
FROM Voluntar v
JOIN Ore_Voluntari ov ON v.id_voluntar = ov.id_voluntar
WHERE v.ocupatie IS NOT NULL;
/*Cererea 5: (Mix de elemente)
Să se afișeze evenimentele desfășurate în locații ce conțin litera 'u' (de la București) și 
care aparțin unor proiecte coordonate de membri al căror nume începe cu litera 'P', 
utilizând o subcerere sincronizată.*/
SELECT e.nume_eveniment, 
       e.locatie,
       (SELECT p.titlu FROM Proiect p WHERE p.id_proiect = e.id_proiect) AS Proiect_Parinte
FROM Eveniment e
WHERE UPPER(e.locatie) LIKE '%U%' -- Functie sir
AND EXISTS (
    SELECT 1 FROM Proiect p1
    JOIN Membru m ON p1.id_membru = m.id_membru
    WHERE p1.id_proiect = e.id_proiect
    AND UPPER(m.nume) LIKE 'P%' -- Functie sir
);

--13. Implementarea a 3 operații de actualizare și de suprimare
/* 
   OPERAȚII DE ACTUALIZARE (UPDATE)
 */

-- 1. Actualizarea descrierii proiectelor bazată pe numele coordonatorului
--  Adaugă textul ' (PRIORITAR)' la descrierea proiectelor coordonate de membrul 'Popescu'.
UPDATE Proiect
SET descriere = descriere || ' (PRIORITAR)'
WHERE id_membru = (
    SELECT id_membru 
    FROM Membru 
    WHERE UPPER(nume) = 'POPESCU'
);

-- 2. Modificarea orelor de voluntariat în funcție de numele evenimentului
-- Suplimentează cu o oră activitatea tuturor voluntarilor care au participat la evenimentul 'Distribuție S1'.
UPDATE Voluntar_eveniment
SET ore_lucrate = ore_lucrate + 1
WHERE id_eveniment = (
    SELECT id_eveniment 
    FROM Eveniment 
    WHERE nume_eveniment = 'Distribuție S1'
);

-- 3. Schimbarea monedei pentru donațiile venite de la companii (persoane juridice)
-- Modifică moneda în 'EUR' pentru toate donațiile oferite de donatori de tip 'Juridic'.
UPDATE Donatie
SET moneda = 'EUR'
WHERE id_donator IN (
    SELECT id_donator 
    FROM Donator 
    WHERE tip_donator = 'Juridic'
);

COMMIT; -- Salvează modificările de la UPDATE


/*
   OPERAȚII DE SUPRIMARE (DELETE)
 */

-- 1. Ștergerea participărilor unui anumit voluntar din tabelul asociativ
-- Șterge toate înregistrările de activitate pentru voluntarul cu email-ul 'mihai@ong.ro'.
DELETE FROM Voluntar_eveniment
WHERE id_voluntar = (
    SELECT id_voluntar 
    FROM Voluntar 
    WHERE email = 'mihai@ong.ro'
);

-- 2. Eliminarea donațiilor mici făcute de persoane fizice
-- Șterge din baza de date donațiile mai mici de 300 de unități efectuate de persoane fizice.
DELETE FROM Donatie
WHERE suma < 300 
AND id_donator IN (
    SELECT id_donator 
    FROM Donator 
    WHERE tip_donator = 'Fizic'
);

-- 3. Ștergerea alocărilor de voluntari pentru evenimentele dintr-o anumită locație
-- Elimină din tabelul asociativ înregistrările voluntarilor care au lucrat la evenimente din locația 'Slobozia'.
DELETE FROM Voluntar_eveniment
WHERE id_eveniment IN (
    SELECT id_eveniment 
    FROM Eveniment 
    WHERE locatie = 'Slobozia'
);

COMMIT; -- Salvează modificările de la DELETE

--14. Crearea unei vizualizări complexe.
/*
    Definiție: O vizualizare complexă extrage date din mai multe tabele (prin joncțiune).
   Operațiile LMD (DML) sunt permise doar pe coloane ce aparțin tabelului care își
   păstrează cheia unică în vizualizare (Key-Preserved Table).
*/
-- Pasul 1: Crearea vizualizării complexe între Eveniment și Proiect
-- Tabelul 'Eveniment' este key-preserved deoarece id_eveniment rămâne cheie unică.
CREATE OR REPLACE VIEW v_evenimente_proiecte AS
SELECT e.id_eveniment, 
       e.nume_eveniment, 
       e.locatie,
       p.id_proiect, 
       p.titlu AS titlu_proiect
FROM Eveniment e
JOIN Proiect p ON e.id_proiect = p.id_proiect;


/*
   A) EXEMPLU DE OPERAȚIE LMD PERMISĂ
   
   Explicație: Modificarea coloanei 'locatie' este permisă deoarece această coloană 
   aparține tabelului 'Eveniment' (tabelul key-preserved). Oracle știe exact ce 
   rând din tabela de bază trebuie să actualizeze.
*/
UPDATE v_evenimente_proiecte
SET locatie = 'București Central'
WHERE id_eveniment = (SELECT MIN(id_eveniment) FROM Eveniment);

COMMIT; -- Salvarea modificării permise


/* 
  B) EXEMPLU DE OPERAȚIE LMD NEPERMISĂ
   
   Explicație: Încercarea de a insera un rând nou care modifică ambele tabele de bază 
   (atât Eveniment, cât și Proiect) în același timp va fi oprită de Oracle. */
INSERT INTO v_evenimente_proiecte (id_eveniment, nume_eveniment, locatie, id_proiect, titlu_proiect)
VALUES (999, 'Eveniment Test Eroare', 'Online', 999, 'Proiect Fantoma');

--15. Formulați în limbaj natural și implementați în SQL: o cerere ce utilizează operația outer-join pe minimum 4 tabele, o cerere ce utilizează operația division și o cerere care implementează analiza top-n. 
/*
   CEREREA 1: Operația OUTER-JOIN pe minimum 4 tabele
   
   Să se afișeze o situație completă a resurselor umane și de 
   activitate din cadrul ONG-ului. Raportul va include toți membrii asociației, 
   titlurile proiectelor pe care le coordonează (dacă există), numele evenimentelor 
   organizate sub umbrela acelor proiecte (dacă există) și numărul de ore 
   lucrate de voluntari la fiecare eveniment în parte (dacă s-au înregistrat). 
   Se folosește LEFT OUTER JOIN pe 4 tabele pentru a nu pierde din raport membrii 
   fără proiecte, proiectele fără evenimente sau evenimentele noi fără voluntari.
 */
SELECT m.nume AS Coordonator,
       p.titlu AS Titlu_Proiect,
       e.nume_eveniment AS Eveniment,
       ve.ore_lucrate AS Ore_Voluntar
FROM Membru m
LEFT OUTER JOIN Proiect p ON m.id_membru = p.id_membru
LEFT OUTER JOIN Eveniment e ON p.id_proiect = e.id_proiect
LEFT OUTER JOIN Voluntar_eveniment ve ON e.id_eveniment = ve.id_eveniment;


/* 
   CEREREA 2: Operația de Diviziune Relațională (Division)
   
   Să se găsească ID-ul și numele acelor voluntari extrem de dedicați 
   care au participat la TOATE evenimentele organizate de către asociație. 
   Această cerere implementează diviziunea clasică din algebra relațională prin 
   tehnica dublei negații (clauze NOT EXISTS corelate): „selectează voluntarii 
   pentru care NU există niciun eveniment în baza de date la care ei să NU fi participat”.
*/
SELECT v.id_voluntar, 
       v.nume AS Voluntar_Dedicat
FROM Voluntar v
WHERE NOT EXISTS (
    SELECT e.id_eveniment
    FROM Eveniment e
    WHERE NOT EXISTS (
        SELECT 1
        FROM Voluntar_eveniment ve
        WHERE ve.id_voluntar = v.id_voluntar
          AND ve.id_eveniment = e.id_eveniment
    )
);


/*
   CEREREA 3: Analiza TOP-N
   
   Să se determine un „Top 3” al celor mai mari donații individuale 
   înregistrate în sistem. Raportul va afișa poziția în clasament (1, 2, 3), 
   numele donatorului și valoarea donației respective. Spre deosebire de Cererea 2 
   de la exercițiul 12 (care calcula sume totale cumulate pe donator), această 
   analiză extrage cele mai mari valori unice brute folosind ordonarea descrescătoare 
   într-o subcerere și limitarea rândurilor prin pseudocoloana ROWNUM.
 */
SELECT ROWNUM AS Pozitie_Top, 
       Nume_Donator, 
       Valoare_Donatie
FROM (
    SELECT d.nume_donator AS Nume_Donator, 
           dn.suma AS Valoare_Donatie
    FROM Donator d
    JOIN Donatie dn ON d.id_donator = dn.id_donator
    ORDER BY dn.suma DESC -- Ordonare descrescătoare obligatorie pentru analiza Top-N
)
WHERE ROWNUM <= 3;
--16. a)Optimizarea unei cereri, aplicând regulile de optimizare ce derivă din proprietățile operatorilor algebrei relaționale. Cererea va fi exprimată prin expresie algebrică, arbore algebric și limbaj (SQL), atât anterior cât și ulterior optimizării. 
/*
Să se afișeze numele și emailul voluntarilor născuți înainte de 1 ianuarie 2000 care au participat la evenimente 
desfășurate în locația 'București'.
*/
/*
   Interogare anterioară optimizării (Neoptimizată)
   Explicație: Baza de date realizează mai întâi produsul cartezian între toate 
   tabelele implicate, generând o cantitate mare de date temporare în memorie, 
   urmând ca abia la final să aplice filtrele WHERE.
 */
SELECT v.nume, v.email
FROM Voluntar v, Voluntar_eveniment ve, Eveniment e
WHERE v.id_voluntar = ve.id_voluntar
  AND ve.id_eveniment = e.id_eveniment
  AND v.data_nasterii < TO_DATE('2000-01-01', 'YYYY-MM-DD')
  AND e.locatie = 'București';


/*
   Interogare ulterioară optimizării (Optimizată)
   Reguli aplicate din algebra relațională: 
   1. Coborârea selecției: Filtrarea rândurilor (după data nașterii și locație) 
      se face direct pe tabelele de bază, înainte de a le uni.
   2. Coborârea proiecției: Se păstrează în memorie doar coloanele strict necesare 
      pentru joncțiuni sau afișare.
*/
SELECT v.nume, v.email
FROM (
    SELECT id_voluntar, nume, email 
    FROM Voluntar 
    WHERE data_nasterii < TO_DATE('2000-01-01', 'YYYY-MM-DD')
) v
JOIN Voluntar_eveniment ve ON v.id_voluntar = ve.id_voluntar
JOIN (
    SELECT id_eveniment 
    FROM Eveniment 
    WHERE locatie = 'București'
) e ON ve.id_eveniment = e.id_eveniment;


SELECT p.titlu, COUNT(v.id_voluntar)AS Nr_voluntar
FROM Proiect p
JOIN Eveniment e ON e.id_proiect=p.id_proiect
JOIN Voluntar_eveniment v ON v.id_eveniment = e.id_eveniment
GROUP BY p.titlu;

