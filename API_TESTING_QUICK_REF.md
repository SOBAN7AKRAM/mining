# API Testing Quick Reference

## 🚀 Super Quick Start (5 Minutes)

### Windows
```cmd
setup-local-test.bat
start-miningcore.bat
REM Wait 10 seconds, then in another terminal:
test-api.bat
```

### Linux/Mac
```bash
chmod +x setup-local-test.sh
./setup-local-test.sh
./start-miningcore.sh
# Wait 10 seconds, then in another terminal:
./test-api.sh
```

---

## 📡 API Endpoints

Base URL: `http://localhost:4000`

### Quick Tests

```bash
# 1. Health check
curl http://localhost:4000/api/pools

# 2. Get pool info
curl http://localhost:4000/api/pools/btc-test

# 3. Get blocks
curl http://localhost:4000/api/pools/btc-test/blocks

# 4. Get miner stats
curl http://localhost:4000/api/pools/btc-test/miners/testminer1
```

---

## 🧪 Testing Optimizations via API

### Before Optimizations

```bash
# Record baseline
echo "=== BASELINE ===" > results.txt
date >> results.txt

# Test response time
time curl -s http://localhost:4000/api/pools/btc-test/performance > /dev/null

# Test database
psql -U miningcore -d miningcore_test -c "SELECT COUNT(*) FROM shares;"
```

### Apply Optimizations

Follow **QUICK_START_OPTIMIZATIONS.md**:
1. Edit `ShareRecorder.cs` - Change buffer size
2. Edit `ShareReceiver.cs` - Increase parallelism
3. Edit `StratumConnection.cs` - Increase queue
4. Edit `Program.cs` - Increase thread pool
5. Rebuild: `dotnet build -c Release`

### After Optimizations

```bash
# Test again
echo "=== OPTIMIZED ===" >> results.txt
date >> results.txt

# Test response time
time curl -s http://localhost:4000/api/pools/btc-test/performance > /dev/null

# Compare
cat results.txt
```

---

## 📊 Key Metrics to Check

### 1. API Response Time
```bash
# Test multiple times
for i in {1..10}; do
    time curl -s http://localhost:4000/api/pools/btc-test > /dev/null
done
```

### 2. Database Performance
```sql
-- Connect
psql -U miningcore -d miningcore_test

-- Check query performance
EXPLAIN ANALYZE SELECT * FROM poolstats WHERE poolid='btc-test' ORDER BY created DESC LIMIT 100;

-- Check write stats
SELECT n_tup_ins, n_tup_upd FROM pg_stat_user_tables WHERE tablename='shares';
```

### 3. Memory Usage
```bash
# Linux/Mac
ps aux | grep Miningcore | grep -v grep | awk '{print $6}'

# Windows
tasklist /FI "IMAGENAME eq Miningcore.exe" /FO LIST | findstr "Mem"
```

### 4. CPU Usage
```bash
# Linux/Mac
top -p $(pgrep Miningcore)

# Windows
wmic process where name="Miningcore.exe" get ProcessId,WorkingSetSize,PercentProcessorTime
```

---

## 🔥 Load Testing

### Simple Load Test (Python)
```python
import requests, time, threading

def test():
    for _ in range(100):
        requests.get('http://localhost:4000/api/pools/btc-test')
        time.sleep(0.1)

threads = [threading.Thread(target=test) for _ in range(10)]
[t.start() for t in threads]
[t.join() for t in threads]
print("Done!")
```

### Or use curl in loop
```bash
# 100 requests
for i in {1..100}; do
    curl -s http://localhost:4000/api/pools/btc-test > /dev/null &
done
wait
```

---

## 📈 Expected Improvements

After Phase 1 optimizations:

| Metric | Before | After | Change |
|--------|--------|-------|--------|
| API response time | 50ms | 40ms | -20% |
| DB writes/sec | 200 | 100 | -50% |
| CPU usage | 60% | 75% | +25% |
| Memory stable | Yes | Yes | ✓ |

---

## 🛠️ Useful Commands

### Start/Stop
```bash
# Start
./start-miningcore.sh  # Linux/Mac
start-miningcore.bat   # Windows

# Stop
./stop-miningcore.sh   # Linux/Mac
stop-miningcore.bat    # Windows

# Or kill directly
killall Miningcore     # Linux/Mac
taskkill /F /IM Miningcore.exe  # Windows
```

### Check Status
```bash
# Is it running?
ps aux | grep Miningcore  # Linux/Mac
tasklist | findstr Miningcore  # Windows

# Check port
netstat -an | grep 4000  # Linux/Mac
netstat -an | findstr 4000  # Windows
```

### View Logs
```bash
# Real-time
tail -f logs/miningcore-local.log  # Linux/Mac
Get-Content logs\miningcore-local.log -Wait  # Windows PowerShell

# Last 50 lines
tail -50 logs/miningcore-local.log  # Linux/Mac
Get-Content logs\miningcore-local.log -Tail 50  # Windows PowerShell
```

### Database Queries
```bash
# Connect
psql -U miningcore -d miningcore_test

# Quick checks
SELECT COUNT(*) FROM shares;
SELECT COUNT(*) FROM blocks;
SELECT COUNT(*) FROM poolstats;
SELECT * FROM poolstats ORDER BY created DESC LIMIT 5;
```

---

## 🎯 Testing Workflow

1. **Setup** (5 min)
   ```bash
   ./setup-local-test.sh  # or .bat on Windows
   ```

2. **Baseline Test** (5 min)
   ```bash
   ./start-miningcore.sh
   # Wait 10 seconds
   ./test-api.sh
   # Record metrics
   ```

3. **Apply Optimizations** (30 min)
   - Follow QUICK_START_OPTIMIZATIONS.md
   - Rebuild project

4. **Optimized Test** (5 min)
   ```bash
   ./start-miningcore.sh
   # Wait 10 seconds
   ./test-api.sh
   # Compare metrics
   ```

5. **Validate** (5 min)
   - Check API responses
   - Verify database data
   - Review logs

**Total Time: ~50 minutes**

---

## 🐛 Troubleshooting

### API returns empty []
```bash
# Check if data exists
psql -U miningcore -d miningcore_test -c "SELECT COUNT(*) FROM poolstats;"

# If 0, re-run setup
./setup-local-test.sh
```

### Can't connect to database
```bash
# Check PostgreSQL is running
sudo systemctl status postgresql  # Linux
pg_ctl status  # Windows

# Test connection
psql -U miningcore -d miningcore_test -c "SELECT 1;"
```

### Port 4000 already in use
```bash
# Find what's using it
lsof -i :4000  # Linux/Mac
netstat -ano | findstr :4000  # Windows

# Kill it or change port in config.local-test.json
```

### Miningcore won't start
```bash
# Check logs
cat logs/miningcore-local.log

# Common issues:
# - Database connection failed → Check credentials
# - Port in use → Change port or kill process
# - Missing dependencies → Run dotnet restore
```

---

## 📚 Full Documentation

- **RUNNING_LOCALLY_GUIDE.md** - Complete setup guide
- **QUICK_START_OPTIMIZATIONS.md** - Apply optimizations
- **TESTING_CHECKLIST.md** - Step-by-step testing
- **PERFORMANCE_ANALYSIS_SUMMARY.md** - What to expect

---

## ✅ Success Checklist

- [ ] Setup script completed successfully
- [ ] Miningcore starts without errors
- [ ] API responds at http://localhost:4000
- [ ] Test data visible in API responses
- [ ] Can query database directly
- [ ] Logs show no errors
- [ ] Ready to apply optimizations!

---

## 🎉 You're Ready!

Everything is set up. Now you can:
1. ✅ Test APIs locally
2. ✅ Apply optimizations
3. ✅ Compare before/after
4. ✅ Validate improvements

**Start testing!** 🚀
