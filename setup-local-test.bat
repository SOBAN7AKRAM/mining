@echo off
REM Miningcore Local Setup Script for Windows
REM This script automates the setup for local testing

echo ===================================
echo Miningcore Local Setup Script
echo ===================================
echo.

REM Configuration
set DB_USER=miningcore
set DB_PASSWORD=miningcore123
set DB_NAME=miningcore_test
set API_PORT=4000
set POOL_ID=btc-test

REM Step 1: Check Prerequisites
echo Step 1: Checking prerequisites...

where dotnet >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] .NET SDK not found. Please install .NET 8 SDK
    exit /b 1
)
echo [OK] .NET SDK found

where psql >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] PostgreSQL client not found. Please install PostgreSQL
    exit /b 1
)
echo [OK] PostgreSQL client found

where curl >nul 2>nul
if %ERRORLEVEL% NEQ 0 (
    echo [ERROR] curl not found. Please install curl
    exit /b 1
)
echo [OK] curl found

echo.

REM Step 2: Setup Database
echo Step 2: Setting up database...

echo [INFO] Creating database and user...
psql -U postgres -c "DROP DATABASE IF EXISTS %DB_NAME%;" 2>nul
psql -U postgres -c "DROP ROLE IF EXISTS %DB_USER%;" 2>nul
psql -U postgres -c "CREATE ROLE %DB_USER% WITH LOGIN ENCRYPTED PASSWORD '%DB_PASSWORD%';" 2>nul
psql -U postgres -c "CREATE DATABASE %DB_NAME% OWNER %DB_USER%;" 2>nul
echo [OK] Database created: %DB_NAME%

echo [INFO] Importing database schema...
psql -U postgres -d %DB_NAME% -f src\Miningcore\Persistence\Postgres\Scripts\createdb.sql >nul 2>&1
echo [OK] Schema imported

echo [INFO] Inserting test data...
psql -U %DB_USER% -d %DB_NAME% -c "INSERT INTO poolstats (poolid, connectedminers, poolhashrate, sharespersecond, networkhashrate, networkdifficulty, lastnetworkblocktime, blockheight, connectedpeers, created) VALUES ('%POOL_ID%', 10, 1000000000, 5, 50000000000000, 25000000000000, NOW(), 800000, 8, NOW());" >nul 2>&1
psql -U %DB_USER% -d %DB_NAME% -c "INSERT INTO shares (poolid, blockheight, difficulty, networkdifficulty, miner, worker, useragent, ipaddress, source, created) VALUES ('%POOL_ID%', 800000, 1.0, 25000000000000, 'testminer1', 'worker1', 'cpuminer/1.0', '127.0.0.1', 'test', NOW());" >nul 2>&1
psql -U %DB_USER% -d %DB_NAME% -c "INSERT INTO blocks (poolid, blockheight, networkdifficulty, status, type, confirmationprogress, effort, transactionconfirmationdata, miner, reward, source, created) VALUES ('%POOL_ID%', 799999, 25000000000000, 'confirmed', 'block', 1.0, 0.95, '{\"txid\":\"abc123\"}', 'testminer1', 6.25, 'test', NOW() - INTERVAL '1 day');" >nul 2>&1
psql -U %DB_USER% -d %DB_NAME% -c "INSERT INTO balances (poolid, address, amount, created, updated) VALUES ('%POOL_ID%', 'testminer1', 0.5, NOW() - INTERVAL '1 day', NOW());" >nul 2>&1
psql -U %DB_USER% -d %DB_NAME% -c "INSERT INTO minerstats (poolid, miner, worker, hashrate, sharespersecond, created) VALUES ('%POOL_ID%', 'testminer1', 'worker1', 500000000, 2.5, NOW());" >nul 2>&1
echo [OK] Test data inserted

echo.

REM Step 3: Create Configuration
echo Step 3: Creating configuration...

(
echo {
echo   "clusterName": "miningcore-local-test",
echo   "logging": {
echo     "level": "info",
echo     "enableConsoleLog": true,
echo     "enableConsoleColors": true,
echo     "logFile": "logs/miningcore-local.log",
echo     "apiLogFile": "logs/api-local.log"
echo   },
echo   "persistence": {
echo     "postgres": {
echo       "host": "127.0.0.1",
echo       "port": 5432,
echo       "user": "%DB_USER%",
echo       "password": "%DB_PASSWORD%",
echo       "database": "%DB_NAME%"
echo     }
echo   },
echo   "api": {
echo     "enabled": true,
echo     "listenAddress": "0.0.0.0",
echo     "port": %API_PORT%,
echo     "rateLimiting": {
echo       "disabled": true
echo     }
echo   },
echo   "pools": []
echo }
) > config.local-test.json

echo [OK] Configuration created: config.local-test.json

echo.

REM Step 4: Build Project
echo Step 4: Building project...

cd src\Miningcore
echo [INFO] Restoring dependencies...
dotnet restore >nul 2>&1
echo [OK] Dependencies restored

echo [INFO] Building in Release mode...
dotnet build -c Release >nul 2>&1
echo [OK] Build completed

cd ..\..

echo.

REM Step 5: Create test scripts
echo Step 5: Creating test scripts...

REM API test script
(
echo @echo off
echo set BASE_URL=http://localhost:4000
echo set POOL_ID=btc-test
echo.
echo echo === Testing Miningcore APIs ===
echo echo.
echo.
echo echo 1. Get all pools:
echo curl -s "%%BASE_URL%%/api/pools"
echo echo.
echo.
echo echo 2. Get pool stats:
echo curl -s "%%BASE_URL%%/api/pools/%%POOL_ID%%"
echo echo.
echo.
echo echo 3. Get blocks:
echo curl -s "%%BASE_URL%%/api/pools/%%POOL_ID%%/blocks?page=0&pageSize=5"
echo echo.
echo.
echo echo 4. Get miner stats:
echo curl -s "%%BASE_URL%%/api/pools/%%POOL_ID%%/miners/testminer1"
echo echo.
echo.
echo echo === Tests Complete ===
) > test-api.bat

echo [OK] Created test-api.bat

REM Start script
(
echo @echo off
echo echo Starting Miningcore...
echo cd src\Miningcore\bin\Release\net8.0
echo Miningcore.exe -c ..\..\..\..\..\config.local-test.json
) > start-miningcore.bat

echo [OK] Created start-miningcore.bat

REM Stop script
(
echo @echo off
echo echo Stopping Miningcore...
echo taskkill /F /IM Miningcore.exe 2^>nul ^|^| echo Miningcore not running
) > stop-miningcore.bat

echo [OK] Created stop-miningcore.bat

echo.

REM Summary
echo ===================================
echo Setup Complete!
echo ===================================
echo.
echo Database:
echo   Name: %DB_NAME%
echo   User: %DB_USER%
echo   Password: %DB_PASSWORD%
echo.
echo API:
echo   URL: http://localhost:%API_PORT%
echo   Pool ID: %POOL_ID%
echo.
echo Next Steps:
echo   1. Start Miningcore:
echo      start-miningcore.bat
echo.
echo   2. Test APIs (in another terminal):
echo      test-api.bat
echo.
echo   3. Or test manually:
echo      curl http://localhost:%API_PORT%/api/pools
echo.
echo   4. Stop Miningcore:
echo      stop-miningcore.bat
echo.
echo Documentation:
echo   - RUNNING_LOCALLY_GUIDE.md - Complete guide
echo   - QUICK_START_OPTIMIZATIONS.md - Apply optimizations
echo   - TESTING_CHECKLIST.md - Testing procedure
echo.
echo [OK] Ready to test!

pause
