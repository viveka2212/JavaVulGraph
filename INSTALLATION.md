# Detailed Installation Guide

This guide provides step-by-step instructions for setting up the vulnerability detection system.

## System Requirements

### Hardware
- RAM: Minimum 4GB (8GB recommended)
- Storage: 5GB free space
- CPU: Multi-core processor recommended

### Software
- Ubuntu 20.04 LTS or later (or similar Linux distribution)
- Internet connection for downloading dependencies

## Step-by-Step Installation

### 1. Install Java Development Kit (JDK)
```bash
# Check if Java is installed
java -version

# If not installed:
sudo apt update
sudo apt install openjdk-11-jdk -y

# Verify installation
java -version
javac -version
```

### 2. Install Neo4j Database
```bash
# Add Neo4j repository
wget -O - https://debian.neo4j.com/neotechnology.gpg.key | sudo apt-key add -
echo 'deb https://debian.neo4j.com stable latest' | sudo tee /etc/apt/sources.list.d/neo4j.list

# Install Neo4j
sudo apt update
sudo apt install neo4j -y

# Start Neo4j
sudo systemctl start neo4j
sudo systemctl enable neo4j

# Check status
sudo systemctl status neo4j
```

**Set Initial Password:**
```bash
# Access Neo4j browser
Open: http://localhost:7474

# Default login:
Username: neo4j
Password: neo4j

# When prompted, set new password to: 00000000
```

### 3. Install Gradle
```bash
# Install SDKMAN (Gradle version manager)
curl -s "https://get.sdkman.io" | bash
source "$HOME/.sdkman/bin/sdkman-init.sh"

# Install Gradle
sdk install gradle 7.6

# Verify
gradle -version
```

### 4. Clone and Build CPG Library
```bash
# Create workspace
mkdir -p ~/cpg
cd ~/cpg

# Clone CPG repository
git clone https://github.com/Fraunhofer-AISEC/cpg.git
cd cpg

# Build CPG (this takes 5-10 minutes)
./gradlew :cpg-neo4j:installDist

# Verify build
ls cpg-neo4j/build/install/cpg-neo4j/bin/
```

### 5. Download OWASP Benchmark
```bash
# Create project directory
mkdir -p ~/vulnerability-analysis
cd ~/vulnerability-analysis

# Clone OWASP Benchmark
git clone https://github.com/OWASP/Benchmark.git

# Navigate to test files
cd Benchmark/src/main/java/org/owasp/benchmark/testcode/

# Verify files exist
ls BenchmarkTest*.java | head -10
```

### 6. Set Environment Variables

Add to your `~/.bashrc`:
```bash
export NEO4J_HOME=/var/lib/neo4j
export CPG_HOME=~/cpg/cpg
export BENCHMARK_HOME=~/vulnerability-analysis/Benchmark
```

Apply changes:
```bash
source ~/.bashrc
```

### 7. Verify Installation
```bash
# Check Neo4j
neo4j status

# Check CPG
~/cpg/cpg/cpg-neo4j/build/install/cpg-neo4j/bin/cpg-neo4j --help

# Check test files
ls ~/vulnerability-analysis/Benchmark/src/main/java/org/owasp/benchmark/testcode/ | wc -l
```

## Post-Installation Setup

### Configure Neo4j Memory (Optional)

Edit `/etc/neo4j/neo4j.conf`:
```bash
sudo nano /etc/neo4j/neo4j.conf
```

Adjust these settings:
```
dbms.memory.heap.initial_size=512m
dbms.memory.heap.max_size=2G
dbms.memory.pagecache.size=512m
```

Restart Neo4j:
```bash
sudo systemctl restart neo4j
```

## Troubleshooting Installation

### Issue: "java: command not found"
```bash
# Install Java
sudo apt install openjdk-11-jdk -y

# Set JAVA_HOME
export JAVA_HOME=/usr/lib/jvm/java-11-openjdk-amd64
```

### Issue: Neo4j won't start
```bash
# Check logs
sudo journalctl -u neo4j -n 50

# Check port availability
sudo lsof -i :7474
sudo lsof -i :7687
```

### Issue: CPG build fails
```bash
# Clean and rebuild
cd ~/cpg/cpg
./gradlew clean
./gradlew :cpg-neo4j:installDist --stacktrace
```

### Issue: Permission denied
```bash
# Fix permissions
chmod +x ~/cpg/cpg/cpg-neo4j/build/install/cpg-neo4j/bin/cpg-neo4j
```

## Next Steps

After successful installation, return to [README.md](README.md) for usage instructions.