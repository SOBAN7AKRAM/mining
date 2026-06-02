# Quick Reference - Testing Optimizations

## 🚀 Quick Start (5 Minutes)

### 1. Setup Test Environment
```bash
# Create test database
sudo -u postgres psql -c "CREATE DATABASE miningcore_test OWNER miningcore;"
sudo -u postgres psql -d miningcore_test -f src/Miningcore/Persistence/Postgres/Scripts/createdb.sql

# Copy config
cp config.json config.test.json
# Edit config.test.json: change database to "miningcore_test" and ports
```

### 2. Build & Run
```bash
cd src/Miningcore
dotnet build -c Release
cd bin/Release/net8.0
./Miningcore -c ../../../../../config.test.json
```

### 3. Quick Load Test (Python)
```bash
# Install if needed: pip3 install socket json
python3 -c "
import socket, json, time, threading

def miner(i):
    s = socket.socket()
    s.connect(('localhost', 3032))
    s.send(json.dumps({'id':1,'method':'mining.subscribe','params':['test']}).encode()+b'\n')
    s.recv(1024)
    s.send(json.dumps({'id':2,'method':'mining.authorize','params':[f'test.w{i}','x']}).encode()+b'\n')
    for j in range(100):
        s.send(json.dumps({'id':j+3,'method':'mining.submit','params':[f'test.w{i}','1','0',hex(int(time.time())),'0']}).encode()+b'\n')
        time.sleep(0.1)

[threading.Thread(target=miner, args=(i,)).start() for i in range(50)]
time.sleep(15)
"
```

---

## 📊 Essential Monitoring Commands

### Check Miningcore Status
```bash
# Process info
ps aux | grep Miningcore | grep -v grep

# CPU & Memory
top -p $(pgrep Miningcore)

# Thread count
ps -eLf | grep Miningcore | wc -l
```

### Check Database
```bash
# Connection count
psql -U miningcore -d miningcore_test -c "SELECT count(*) FROM pg_stat_activity;"

# Recent shares
psql -U miningcore -d miningcore_test -c "SELECT COUNT(*) FROM shares WHERE created > NOW() - INTERVAL '1 minute';"

# Shares per second (last minute)
psql -U miningcore -d miningcore_test -c "SELECT COUNT(*)/60.0 as shares_per_sec FROM shares WHERE created > NOW() - INTERVAL '1 minute';"
```

### Check Network
```bash
# Active connections
netstat -an | grep :3032 | grep ESTABLISHED | wc -l

# Connection rate
watch -n 1 "netstat -an | grep :3032 | grep ESTABLISHED | wc -l"
```

### Check Logs
```bash
# Tail logs
tail -f logs/miningcore.log

# Error count
grep -i error logs/miningcore.log | wc -l

# Recent errors
grep -i error logs/miningcore.log | tail -20
```

---

## 🧪 Load Testing Tools

### Option 1: Simple Bash Loop
```bash
# Start 100 cpuminer instances
for i in {1..100}; do
    cpuminer -a sha256d -o stratum+tcp://localhost:3032 -u test.w$i -p x --benchmark &
done

# Kill all
killall cpuminer
```

### Option 2: Python Script (Recommended)
Save as `quick_test.py`:
```python
#!/usr/bin/env python3
import socket, json, time, threading, sys

miners = int(sys.argv[1]) if len(sys.argv) > 1 else 50

def miner(i):
    try:
        s = socket.socket()
        s.connect(('localhost', 3032))
        s.send(json.dumps({'id':1,'method':'mining.subscribe','params':['test']}).encode()+b'\n')
        s.recv(1024)
        s.send(json.dumps({'id':2,'method':'mining.authorize','params':[f'test.w{i}','x']}).encode()+b'\n')
        s.recv(1024)
        for j in range(1000):
            s.send(json.dumps({'id':j+3,'method':'mining.submit','params':[f'test.w{i}','1','0',hex(int(time.time())),'0']}).encode()+b'\n')
            time.sleep(0.1)
    except Exception as e:
        print(f"Miner {i} error: {e}")

print(f"Starting {miners} miners...")
[threading.Thread(target=miner, args=(i,), daemon=True).start() for i in range(miners)]
time.sleep(120)
print("Done")
```

Run:
```bash
python3 quick_test.py 100  # 100 miners
```

---

## 📈 Performance Metrics

### Before/After Comparison Template
```bash
# Run this BEFORE optimizations
echo "=== BASELINE ===" > metrics.txt
echo "Date: $(date)" >> metrics.txt
echo "Miners: $(netstat -an | grep :3032 | grep ESTABLISHED | wc -l)" >> metrics.txt
echo "CPU: $(ps aux | grep Miningcore | grep -v grep | awk '{print $3}')" >> metrics.txt
echo "Memory: $(ps aux | grep Miningcore | grep -v grep | awk '{print $4}')" >> metrics.txt
psql -U miningcore -d miningcore_test -t -c "SELECT COUNT(*)/60.0 FROM shares WHERE created > NOW() - INTERVAL '1 minute';" | xargs echo "Shares/sec:" >> metrics.txt
echo "" >> metrics.txt

# Run this AFTER optimizations
echo "=== OPTIMIZED ===" >> metrics.txt
echo "Date: $(date)" >> metrics.txt
echo "Miners: $(netstat -an | grep :3032 | grep ESTABLISHED | wc -l)" >> metrics.txt
echo "CPU: $(ps aux | grep Miningcore | grep -v grep | awk '{print $3}')" >> metrics.txt
echo "Memory: $(ps aux | grep Miningcore | grep -v grep | awk '{print $4}')" >> metrics.txt
psql -U miningcore -d miningcore_test -t -c "SELECT COUNT(*)/60.0 FROM shares WHERE created > NOW() - INTERVAL '1 minute';" | xargs echo "Shares/sec:" >> metrics.txt

cat metrics.txt
```

---

## 🔍 Validation Queries

### Share Integrity
```sql
-- Check for recent shares
SELECT COUNT(*), MIN(created), MAX(created) 
FROM shares 
WHERE created > NOW() - INTERVAL '5 minutes';

-- Check for duplicates
SELECT miner, worker, COUNT(*) 
FROM shares 
WHERE created > NOW() - INTERVAL '1 hour'
GROUP BY miner, worker, blockheight, difficulty
HAVING COUNT(*) > 1;

-- Top miners
SELECT miner, COUNT(*) as shares, SUM(difficulty) as total_diff
FROM shares
WHERE created > NOW() - INTERVAL '1 hour'
GROUP BY miner
ORDER BY shares DESC
LIMIT 10;
```

### Database Performance
```sql
-- Write rate
SELECT 
    schemaname,
    tablename,
    n_tup_ins as inserts,
    n_tup_upd as updates
FROM pg_stat_user_tables 
WHERE tablename = 'shares';

-- Connection pool
SELECT state, COUNT(*) 
FROM pg_stat_activity 
WHERE datname = 'miningcore_test'
GROUP BY state;

-- Slow queries
SELECT pid, now() - query_start as duration, query
FROM pg_stat_activity
WHERE state = 'active' AND now() - query_start > interval '1 second';
```

---

## 🐛 Troubleshooting

### High CPU
```bash
# Check thread usage
top -H -p $(pgrep Miningcore)

# If too high, reduce parallelism in ShareReceiver.cs
```

### Memory Leak
```bash
# Monitor memory over time
watch -n 5 "ps aux | grep Miningcore | grep -v grep | awk '{print \$6}'"

# If increasing, check RecyclableMemoryStream settings
```

### Connection Errors
```bash
# Check for "connection refused"
grep -i "connection refused" logs/miningcore.log

# Check for "too many connections"
grep -i "too many" logs/miningcore.log

# Solution: Increase PostgreSQL max_connections
```

### Share Processing Delays
```bash
# Check for stalls
grep -i "stalled\|timeout" logs/miningcore.log

# Check batch processing
grep "Batch" logs/miningcore.log | tail -20
```

---

## ✅ Success Criteria

Your optimizations are working if:

- ✅ **More miners connected** (50-100% increase)
- ✅ **Lower DB write rate** (check pg_stat_user_tables)
- ✅ **Higher CPU usage** (better utilization, 70-85%)
- ✅ **Stable memory** (no continuous growth)
- ✅ **No errors in logs** (check for "error", "exception")
- ✅ **Shares being recorded** (check shares table)
- ✅ **Lower latency** (faster share acceptance)

---

## 🔄 Quick Rollback

If something goes wrong:

```bash
# Stop Miningcore
killall Miningcore

# Revert code changes
git checkout HEAD -- src/Miningcore/Mining/ShareRecorder.cs
git checkout HEAD -- src/Miningcore/Mining/ShareReceiver.cs
git checkout HEAD -- src/Miningcore/Stratum/StratumConnection.cs

# Rebuild
cd src/Miningcore
dotnet build -c Release

# Restart with original config
cd bin/Release/net8.0
./Miningcore -c ../../../../../config.json
```

---

## 📞 Quick Help

### Common Issues

**"Database connection failed"**
```bash
# Check PostgreSQL is running
sudo systemctl status postgresql

# Check credentials in config.json
```

**"Port already in use"**
```bash
# Find process using port
sudo lsof -i :3032

# Kill it
kill -9 <PID>
```

**"Out of memory"**
```bash
# Check available memory
free -h

# Reduce miner count or increase system RAM
```

**"Too many open files"**
```bash
# Increase limit
ulimit -n 65536

# Make permanent in /etc/security/limits.conf
```

---

## 📚 Full Documentation

- **PERFORMANCE_ANALYSIS_SUMMARY.md** - Overview and findings
- **QUICK_START_OPTIMIZATIONS.md** - Step-by-step implementation
- **PERFORMANCE_OPTIMIZATION_PLAN.md** - Detailed technical plan
- **TESTING_GUIDE.md** - Comprehensive testing procedures
- **QUICK_REFERENCE.md** - This file

---

## 🎯 Testing Workflow

1. **Baseline** → Run load test, record metrics
2. **Optimize** → Make Phase 1 changes
3. **Test** → Run same load test
4. **Compare** → Check metrics improvement
5. **Validate** → Verify data integrity
6. **Deploy** → If successful, deploy to production

**Time estimate**: 2-3 hours for complete testing cycle
