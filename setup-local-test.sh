#!/bin/bash

# Miningcore Local Setup Script
# This script automates the setup for local testing

set -e

echo "==================================="
echo "Miningcore Local Setup Script"
echo "==================================="
echo ""

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Configuration
DB_USER="miningcore"
DB_PASSWORD="miningcore123"
DB_NAME="miningcore_test"
API_PORT="4000"
POOL_ID="btc-test"

# Functions
print_success() {
    echo -e "${GREEN}✓${NC} $1"
}

print_error() {
    echo -e "${RED}✗${NC} $1"
}

print_info() {
    echo -e "${YELLOW}ℹ${NC} $1"
}

# Step 1: Check Prerequisites
echo "Step 1: Checking prerequisites..."

if ! command -v dotnet &> /dev/null; then
    print_error ".NET SDK not found. Please install .NET 8 SDK"
    exit 1
fi
print_success ".NET SDK found: $(dotnet --version)"

if ! command -v psql &> /dev/null; then
    print_error "PostgreSQL client not found. Please install PostgreSQL"
    exit 1
fi
print_success "PostgreSQL client found"

if ! command -v curl &> /dev/null; then
    print_error "curl not found. Please install curl"
    exit 1
fi
print_success "curl found"

echo ""

# Step 2: Setup Database
echo "Step 2: Setting up database..."

# Check if PostgreSQL is running
if ! pg_isready -q; then
    print_error "PostgreSQL is not running. Please start PostgreSQL"
    exit 1
fi
print_success "PostgreSQL is running"

# Create database and user
print_info "Creating database and user..."
sudo -u postgres psql -c "DROP DATABASE IF EXISTS $DB_NAME;" 2>/dev/null || true
sudo -u postgres psql -c "DROP ROLE IF EXISTS $DB_USER;" 2>/dev/null || true
sudo -u postgres psql -c "CREATE ROLE $DB_USER WITH LOGIN ENCRYPTED PASSWORD '$DB_PASSWORD';" 2>/dev/null
sudo -u postgres psql -c "CREATE DATABASE $DB_NAME OWNER $DB_USER;" 2>/dev/null
print_success "Database created: $DB_NAME"

# Import schema
print_info "Importing database schema..."
sudo -u postgres psql -d $DB_NAME -f src/Miningcore/Persistence/Postgres/Scripts/createdb.sql > /dev/null 2>&1
print_success "Schema imported"

# Insert test data
print_info "Inserting test data..."
psql -U $DB_USER -d $DB_NAME << EOF > /dev/null 2>&1
-- Pool stats
INSERT INTO poolstats (poolid, connectedminers, poolhashrate, sharespersecond, networkhashrate, networkdifficulty, lastnetworkblocktime, blockheight, connectedpeers, created)
VALUES 
('$POOL_ID', 10, 1000000000, 5, 50000000000000, 25000000000000, NOW(), 800000, 8, NOW()),
('$POOL_ID', 15, 1500000000, 7, 50000000000000, 25000000000000, NOW() - INTERVAL '5 minutes', 800000, 8, NOW() - INTERVAL '5 minutes'),
('$POOL_ID', 12, 1200000000, 6, 50000000000000, 25000000000000, NOW() - INTERVAL '10 minutes', 800000, 8, NOW() - INTERVAL '10 minutes');

-- Shares
INSERT INTO shares (poolid, blockheight, difficulty, networkdifficulty, miner, worker, useragent, ipaddress, source, created)
VALUES 
('$POOL_ID', 800000, 1.0, 25000000000000, 'testminer1', 'worker1', 'cpuminer/1.0', '127.0.0.1', 'test', NOW()),
('$POOL_ID', 800000, 1.5, 25000000000000, 'testminer1', 'worker2', 'cpuminer/1.0', '127.0.0.1', 'test', NOW() - INTERVAL '1 minute'),
('$POOL_ID', 800000, 2.0, 25000000000000, 'testminer2', 'worker1', 'cpuminer/1.0', '127.0.0.2', 'test', NOW() - INTERVAL '2 minutes');

-- Blocks
INSERT INTO blocks (poolid, blockheight, networkdifficulty, status, type, confirmationprogress, effort, transactionconfirmationdata, miner, reward, source, created)
VALUES 
('$POOL_ID', 799999, 25000000000000, 'confirmed', 'block', 1.0, 0.95, '{"txid":"abc123"}', 'testminer1', 6.25, 'test', NOW() - INTERVAL '1 day'),
('$POOL_ID', 799998, 25000000000000, 'confirmed', 'block', 1.0, 1.05, '{"txid":"def456"}', 'testminer2', 6.25, 'test', NOW() - INTERVAL '2 days');

-- Balances
INSERT INTO balances (poolid, address, amount, created, updated)
VALUES 
('$POOL_ID', 'testminer1', 0.5, NOW() - INTERVAL '1 day', NOW()),
('$POOL_ID', 'testminer2', 0.3, NOW() - INTERVAL '1 day', NOW());

-- Payments
INSERT INTO payments (poolid, coin, address, amount, transactionconfirmationdata, created)
VALUES 
('$POOL_ID', 'BTC', 'testminer1', 0.1, '{"txid":"payment123"}', NOW() - INTERVAL '12 hours');

-- Miner stats
INSERT INTO minerstats (poolid, miner, worker, hashrate, sharespersecond, created)
VALUES 
('$POOL_ID', 'testminer1', 'worker1', 500000000, 2.5, NOW()),
('$POOL_ID', 'testminer1', 'worker2', 300000000, 1.5, NOW()),
('$POOL_ID', 'testminer2', 'worker1', 700000000, 3.5, NOW());
EOF

print_success "Test data inserted"

echo ""

# Step 3: Create Configuration
echo "Step 3: Creating configuration..."

cat > config.local-test.json << EOF
{
  "clusterName": "miningcore-local-test",
  
  "logging": {
    "level": "info",
    "enableConsoleLog": true,
    "enableConsoleColors": true,
    "logFile": "logs/miningcore-local.log",
    "apiLogFile": "logs/api-local.log"
  },

  "persistence": {
    "postgres": {
      "host": "127.0.0.1",
      "port": 5432,
      "user": "$DB_USER",
      "password": "$DB_PASSWORD",
      "database": "$DB_NAME"
    }
  },

  "api": {
    "enabled": true,
    "listenAddress": "0.0.0.0",
    "port": $API_PORT,
    "rateLimiting": {
      "disabled": true
    }
  },

  "pools": []
}
EOF

print_success "Configuration created: config.local-test.json"

echo ""

# Step 4: Build Project
echo "Step 4: Building project..."

cd src/Miningcore
print_info "Restoring dependencies..."
dotnet restore > /dev/null 2>&1
print_success "Dependencies restored"

print_info "Building in Release mode..."
dotnet build -c Release > /dev/null 2>&1
print_success "Build completed"

cd ../..

echo ""

# Step 5: Create test scripts
echo "Step 5: Creating test scripts..."

# API test script
cat > test-api.sh << 'EOF'
#!/bin/bash

BASE_URL="http://localhost:4000"
POOL_ID="btc-test"

echo "=== Testing Miningcore APIs ==="
echo ""

echo "1. Get all pools:"
curl -s "$BASE_URL/api/pools" | jq '.' 2>/dev/null || curl -s "$BASE_URL/api/pools"
echo ""

echo "2. Get pool stats:"
curl -s "$BASE_URL/api/pools/$POOL_ID" | jq '.' 2>/dev/null || curl -s "$BASE_URL/api/pools/$POOL_ID"
echo ""

echo "3. Get blocks:"
curl -s "$BASE_URL/api/pools/$POOL_ID/blocks?page=0&pageSize=5" | jq '.' 2>/dev/null || curl -s "$BASE_URL/api/pools/$POOL_ID/blocks?page=0&pageSize=5"
echo ""

echo "4. Get miner stats:"
curl -s "$BASE_URL/api/pools/$POOL_ID/miners/testminer1" | jq '.' 2>/dev/null || curl -s "$BASE_URL/api/pools/$POOL_ID/miners/testminer1"
echo ""

echo "=== Tests Complete ==="
EOF

chmod +x test-api.sh
print_success "Created test-api.sh"

# Start script
cat > start-miningcore.sh << 'EOF'
#!/bin/bash

echo "Starting Miningcore..."
cd src/Miningcore/bin/Release/net8.0
./Miningcore -c ../../../../../config.local-test.json
EOF

chmod +x start-miningcore.sh
print_success "Created start-miningcore.sh"

# Stop script
cat > stop-miningcore.sh << 'EOF'
#!/bin/bash

echo "Stopping Miningcore..."
killall Miningcore 2>/dev/null || echo "Miningcore not running"
EOF

chmod +x stop-miningcore.sh
print_success "Created stop-miningcore.sh"

echo ""

# Summary
echo "==================================="
echo "Setup Complete!"
echo "==================================="
echo ""
echo "Database:"
echo "  Name: $DB_NAME"
echo "  User: $DB_USER"
echo "  Password: $DB_PASSWORD"
echo ""
echo "API:"
echo "  URL: http://localhost:$API_PORT"
echo "  Pool ID: $POOL_ID"
echo ""
echo "Next Steps:"
echo "  1. Start Miningcore:"
echo "     ./start-miningcore.sh"
echo ""
echo "  2. Test APIs (in another terminal):"
echo "     ./test-api.sh"
echo ""
echo "  3. Or test manually:"
echo "     curl http://localhost:$API_PORT/api/pools"
echo ""
echo "  4. Stop Miningcore:"
echo "     ./stop-miningcore.sh"
echo ""
echo "Documentation:"
echo "  - RUNNING_LOCALLY_GUIDE.md - Complete guide"
echo "  - QUICK_START_OPTIMIZATIONS.md - Apply optimizations"
echo "  - TESTING_CHECKLIST.md - Testing procedure"
echo ""
print_success "Ready to test!"
