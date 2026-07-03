# Gestiunea unui ONG cu Voluntari - Proiect Baze de Date (Oracle SQL)

Acest repository conține proiectul final pentru disciplina **Baze de Date** (Anul II, Informatică ID). Proiectul presupune proiectarea, modelarea și implementarea unei baze de date relaționale pentru gestionarea completă a resurselor unei Organizații Non-Guvernamentale (ONG).

## Descrierea Proiectului
Baza de date este concepută pentru a eficientiza și automatiza fluxul de informații din cadrul unui ONG. Sistemul permite evidența:
* **Membrilor** asociației și a **Proiectelor** pe care aceștia le coordonează.
* **Evenimentelor** organizate în cadrul fiecărui proiect.
* **Voluntarilor** și a participării acestora la evenimente (inclusiv orele lucrate și rolul asumat).
* **Donatorilor** (persoane fizice și juridice) și a **Donațiilor** financiare oferite de aceștia.

## Structura Bazei de Date (Entități)
Proiectul respectă Forma Normală 3 (3NF) și este alcătuit din 7 tabele interconectate:
1. `Membru` - Detalii despre membrii oficiali ai ONG-ului.
2. `Proiect` - Proiectele inițiate de membri.
3. `Eveniment` - Activitățile punctuale din cadrul proiectelor.
4. `Voluntar` - Persoanele care se înscriu pentru a ajuta (fără a fi membri cu drepturi depline).
5. `Voluntar_eveniment` - Tabel asociativ ce rezolvă relația Many-to-Many dintre voluntari și evenimente, stocând orele lucrate.
6. `Donator` - Sponsorii ONG-ului.
7. `Donatie` - Tranzacțiile financiare, cu reguli stricte (ex: suma > 0).

## Tehnologii și Concepte Utilizate
* **Limbaj:** SQL (dialectul Oracle SQL)
* **Design & Modelare:** Diagrame Entitate-Relație (ERD), Diagrame Conceptuale (realizate cu Draw.io / Data Modeler).
* **Operații implementate:**
  * **DDL** (Data Definition Language): `CREATE`, `ALTER`, `DROP`, restricții de integritate (`PRIMARY KEY`, `FOREIGN KEY`, `CHECK`, `UNIQUE`), secvențe.
  * **DML** (Data Manipulation Language): `INSERT`, `UPDATE`, `DELETE` cu și fără subcereri.
  * **LMD / Interogări Complexe:** * `JOIN`-uri (Inner, Outer).
    * Grupări și funcții de agregare (`GROUP BY`, `HAVING`).
    * Expresii condiționale (`CASE`).
    * Funcții de sistem (pe șiruri de caractere, de dată - `EXTRACT`, `SYSDATE`, `NVL`).
    * Subcereri sincronizate și nesincronizate.
  * **View-uri:** Vizualizări complexe bazate pe tabele „Key-Preserved”.
  * **Optimizare:** Optimizarea interogărilor folosind regulile algebrei relaționale (arbori algebrici).

## Structura Repository-ului
*  `Grupa1_Info_ID_An2_Mogildea_Raluca_Maria_proiect.pdf` - Documentația completă a proiectului (descrierea regulilor de business, normalizarea 1NF-3NF, explicația interogărilor și arborilor algebrici).
*  `Grupa1_Info_ID_An2_Mogildea_Raluca_Maria_creare(10-11).txt` - Scripturile SQL pentru crearea secvențelor, a tabelelor și inserarea setului inițial de date.
*  `Grupa1_Info_ID_An2_Mogildea_Raluca_Maria_cereriSQL-operatii(12-13).txt` - Operații DML complexe și rezolvarea a 5 cereri SQL avansate (care implică minim 3 tabele, funcții, grupări și subcereri).
*  `Grupa1_Info_ID_An2_Mogildea_Raluca_Maria_cerinte_suplimentare(14-16).txt` - Scripturi pentru crearea View-urilor și implementarea optimizărilor algebrice.
* imaginile cu diagrama ERD, diagrama conceptuală și arborele algebric.

##  Instrucțiuni de rulare (Cum să testezi scripturile)
Pentru a testa baza de date într-un mediu precum Oracle SQL Developer sau Oracle Live SQL, rulează scripturile exact în următoarea ordine:
1. Rulează codul din fișierul `creare(10-11)` pentru a construi structura (tabelele și constrângerile) și pentru a popula baza de date (INSERT-uri).
2. Rulează codul din fișierul `cereriSQL-operatii(12-13)` pentru a testa interogările de extragere a datelor și funcțiile de actualizare/ștergere.
3. Rulează codul din `cerinte_suplimentare(14-16)` pentru a construi vizualizările și a testa diferența de execuție dintre interogările neoptimizate și cele optimizate.
