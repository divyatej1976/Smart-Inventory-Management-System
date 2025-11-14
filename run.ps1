<#
Simple PowerShell helper to compile and run the InventorySystem.
Usage: Open PowerShell in the InventorySystem folder and run: .\run.ps1
#>

# create bin
New-Item -ItemType Directory -Force -Path .\bin | Out-Null

Write-Host "Compiling sources..."
if (-not (Get-Command javac -ErrorAction SilentlyContinue)) {
    Write-Host "javac not found on PATH. Please install JDK and ensure javac is on PATH." -ForegroundColor Red
    exit 1
}

javac -d .\bin .\src\*.java
if ($LASTEXITCODE -ne 0) {
    Write-Host "Compilation failed." -ForegroundColor Red
    exit $LASTEXITCODE
}

# locate sqlite jdbc jar in lib
$jar = Get-ChildItem -Path .\lib -Filter "sqlite-jdbc*.jar" -Recurse -ErrorAction SilentlyContinue | Select-Object -First 1
    Write-Host "sqlite-jdbc jar not found in .\lib. Please download sqlite-jdbc and place it in the lib folder." -ForegroundColor Yellow
    Write-Host "Proceeding to run without external driver (may fail if driver missing)."
    # Build classpath including all jars in lib\
    $jars = Get-ChildItem -Path .\lib -Filter *.jar -Name -ErrorAction SilentlyContinue | ForEach-Object { "lib\\$_" } -join ";"
    if ([string]::IsNullOrEmpty($jars)) { $cp = ".\bin" } else { $cp = ".\bin;" + $jars }
    java -cp $cp LoginPage
}
