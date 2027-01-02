# AdventureWorks Försäljningsanalys
Analys mot databasen `AdventureWorks2025` där SQL används för att hämta och aggregera data och Python används för kontroll, visualisering och periodjämförelser.

## Struktur

adventureworks-analys/
 notebooks/
    adventureworks.ipynb   # Huvudnotebook med analyser
    data/                  # Separata SQL-frågor
    .gitignore
    README.md

## Förutsättningar

- En körande SQL Server-instans med databasen `AdventureWorks2025`
- `ODBC Driver 18 for SQL Server`installerad
- Python 3.14 
- Behörighet att läsa från `Sales.SalesOrderHeader`, `Sales.SalesOrderDetail`, `Sales.SalesTerritory`, `Production.Product`, `Production.ProductSubcategory` och `Production.ProductCategory`.

## Kör notebooken

1. Öppna `notebooks/adventureworks.ipynb` i VSCode
2. Kontrollera anslutningsvariablerna i den första kodcellen. Standardupplägget använder `localhost`, port `1433` och SQL-inloggning mot `AdventureWorks2025`.
3. Kör notebooken uppifrån och ner. Vid SQL-inloggning ska du ange lösenordet dolt via `getpass`.
4. Verifiera att anslutningstestet skriver ut `Ansluten till databasen AdventureWorks2025` och att samtliga tabeller, diagram och kontrollutskrifter körs utan fel.

## Innehåll i analysen

- Analys 1 - Försäljning per produktkategori:** Summerar `LineTotal` per kategori med `LEFT JOIN` och stapeldiagram.
- Analys 2 – Försäljning per månad:** Grupperar försäljning på år och månad kronologiskt med linjediagram.
- Analys 3 – Försäljning och kunder per region:** Jämför `SUM(LineTotal)` och `COUNT(DISTINCT CustomerID)` per region.
- Kontroller:** Korskontrollerar totalsumman mot `Sales.SalesOrderDetail` samt verifierar kundantal och orderrader i ett stickprov (t.ex. Canada).
- ** VG-del:** Återanvändbar parametriserad rapportfunktion, jämförelse mellan två perioder (inklusive körfall med tom period) samt samlade kontroller mot total försäljning.

## Säkerhet och versionshantering
- `.venv/`, `__pycache__/` och eventuella `.env`-filer exkluderas via `.gitignore`.