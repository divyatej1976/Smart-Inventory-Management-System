# Smart Inventory Management
# Smart Inventory Management

A compact Java desktop application to track stock for small stores or demo projects. The app is written with Java Swing for the user interface and uses SQLite (via JDBC) for persistent storage. It is intentionally lightweight and suitable as a demo or interview project.

Key features
- Add, update and remove inventory items (name, quantity, price per unit)
- CSV import with preview and interactive column mapping (handles quoted fields)
- CSV export (Item, Quantity, Price, Total)
- Search and sorting via table UI
- Low-stock highlighting (rows with quantity &lt; 5)
- Simple analytics: unique items, total quantity, low-stock count, total inventory value
- Transactional imports and safe DB updates (prepared statements, transactions)

Tech stack
- Java (JDK 8+; tested with JDK 21)
- Swing (desktop UI)
- SQLite via JDBC (sqlite-jdbc)
- Optional: OpenCSV (for robust CSV parsing) — included in `lib/` if present

Repository layout
- `src/` — Java sources (`DatabaseHelper`, `Item`, `LoginPage`, `InventoryGUI`, etc.)
- `sample_data/` — example CSVs to try the importer
- `lib/` — third-party jars (sqlite-jdbc, opencsv)
- `run.ps1` — helper script to compile/run from PowerShell

Prerequisites
- JDK (java & javac) on PATH
- sqlite-jdbc jar in `lib/` (recommended: org.xerial:sqlite-jdbc:3.50.3.0)

Quick start (PowerShell)
1. Open PowerShell and go to the project root (where `run.ps1` and `src/` live).
2. Compile and run using the helper script:

```powershell
# compile and run (run.ps1 will include all jars under lib\ automatically)
.\run.ps1
```

Manual compile & run (if you prefer):

```powershell
# create output dir and compile
mkdir -Force .\bin
javac -d .\bin .\src\*.java

# run (include sqlite-jdbc and optional opencsv jars)
java -cp ".\bin;lib\sqlite-jdbc-3.50.3.0.jar;lib\opencsv-5.7.1.jar" LoginPage
```

Sample data
- `sample_data/stock_sample.csv` — example CSV to test import. Use `Import CSV` in the app and follow the preview + mapping dialog.

Usage notes
- Default demo credentials: username `admin`, password `1234`.
- Import: choose the CSV file, preview the first rows, map CSV columns to fields (item, quantity, price), confirm to import. The importer runs inside a transaction and will skip malformed rows (they are reported in the import summary).
- Export: use `Export CSV` to save current inventory (includes per-item total = price * quantity).

Testing
- A simple test harness `src/TestImport.java` and a JUnit test `src/test/java/ImportTest.java` are included to validate CSV preview/import behavior. If you use Gradle you can run:

```powershell
./gradlew test
```

Packaging
- A `build.gradle` is included for convenience. Running `./gradlew jar` will build a jar (manifest main-class = `LoginPage`) and download dependencies.

Interview talking points (concise)
- Persistence: used SQLite (JDBC) with prepared statements and transactions for safe, atomic updates.
- Import robustness: preview + interactive column mapping and optional OpenCSV for proper CSV parsing (quoted fields, embedded commas).
- UI & UX: Java Swing table with filters, sorting, low-stock highlighting, and direct edit by double-click (populates input fields).
- Maintainability: clear separation of concerns (`DatabaseHelper` for DB, `InventoryGUI` for UI, `Item` model). Small test coverage for import logic.

Contributing & next steps
- Consider adding Gradle wrapper, CI (GitHub Actions), and additional unit tests.
- Possible future features: role-based login, PDF/Excel export, charts (JFreeChart) for analytics, and REST API backend.

License
- Add a license file if you want to publish this project publicly (MIT is common for demo projects).

Contact
- If you want me to prepare the repository for GitHub (create remote, add CI workflow, push), provide the repository URL or tell me to create one and I'll prepare the push commands.
