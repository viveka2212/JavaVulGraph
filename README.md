# Vulnerability Detection Using Graph Database

A graph-based static analysis tool for detecting security vulnerabilities in Java applications using Code Property Graphs (CPG) and Neo4j.

## 📋 Project Overview

This tool detects security vulnerabilities in Java web applications by:
- Converting source code into Code Property Graphs (CPG)
- Storing graphs in Neo4j database
- Using Cypher queries to detect vulnerability patterns
- Visualizing data flow paths from sources to sinks

## 🎯 Detected Vulnerability Types

- SQL Injection (CWE-89)
- Command Injection (CWE-78)
- Cross-Site Scripting/XSS (CWE-79)
- Insecure Cookie (CWE-614)
- LDAP Injection (CWE-90)

## 🧪 Test Results

Tested on OWASP Benchmark v1.2 with **100% detection accuracy** on 5 test cases.

## 📦 Prerequisites

- **Operating System**: Linux (Ubuntu 20.04+ recommended)
- **Java**: JDK 11 or higher
- **Neo4j**: Community Edition 5.x
- **Gradle**: 7.x or higher
- **Git**: For cloning repositories

## 🚀 Quick Start

### Step 1: Clone Repository
```bash
git clone https://github.com/your-username/vulnerability-detection-project.git
cd vulnerability-detection-project
```

### Step 2: Run Automated Setup
```bash
chmod +x setup.sh
./setup.sh
```

This will:
- Install Neo4j
- Download and build CPG library
- Download OWASP Benchmark test cases
- Set up database credentials

### Step 3: Start Neo4j
```bash
neo4j start
```

Wait 10-15 seconds for Neo4j to start.

### Step 4: Access Neo4j Browser
Open browser: http://localhost:7474

**Login credentials:**
- Username: `neo4j`
- Password: `00000000`

### Step 5: Run Analysis
```bash
./run_analysis.sh
```

This will analyze all 5 test cases and display results.

## 📖 Manual Setup (If Automated Setup Fails)

See [INSTALLATION.md](INSTALLATION.md) for detailed manual setup instructions.

## 🔍 Running Individual Test Cases

### Analyze a Single File
```bash
# Clear database
# In Neo4j Browser (http://localhost:7474):
MATCH (n) DETACH DELETE n

# Run CPG analysis
cd test_cases
~/cpg/cpg-neo4j/build/install/cpg-neo4j/bin/cpg-neo4j \
    --host localhost \
    --port 7687 \
    --user neo4j \
    --password 00000000 \
    --save-depth 0 \
    BenchmarkTest00008.java
```

### Run Detection Query
In Neo4j Browser, run queries from the `queries/` directory.

Example - SQL Injection:
```cypher
MATCH (input:CallExpression), (sql:CallExpression)
WHERE input.localName = "getHeader"
  AND (sql.localName = "executeQuery" OR sql.localName = "prepareCall")
RETURN input.code AS source, sql.code AS sink
```

## 📊 Expected Results

| Test Case | Vulnerability Type | Expected Result |
|-----------|-------------------|-----------------|
| BenchmarkTest00008 | SQL Injection | ✅ Detected |
| BenchmarkTest00006 | Command Injection | ✅ Detected |
| BenchmarkTest00013 | XSS | ✅ Detected |
| BenchmarkTest00087 | Insecure Cookie | ✅ Detected |
| BenchmarkTest00012 | LDAP Injection | ✅ Detected |

## 📝 Project Structure

- `queries/` - Cypher queries for each vulnerability type
- `test_cases/` - Java files from OWASP Benchmark
- `results/` - Detection results and screenshots
- `report/` - IEEE paper and presentation materials
- `documentation/` - Additional documentation

## 🛠️ Troubleshooting

### Neo4j Won't Start
```bash
# Check if already running
neo4j status

# Stop and restart
neo4j stop
neo4j start
```

### CPG Build Fails
```bash
cd ~/cpg
./gradlew clean
./gradlew installDist
```

### Port Already in Use
```bash
# Check what's using port 7687
sudo lsof -i :7687

# Kill the process if needed
sudo kill -9 <PID>
```

See [documentation/troubleshooting.md](documentation/troubleshooting.md) for more issues.

## 📚 Documentation

- [Installation Guide](INSTALLATION.md) - Detailed setup instructions
- [Query Explanations](documentation/query_explanations.md) - How queries work
- [IEEE Report](report/vulnerability_detection_ieee_report.pdf) - Full research paper

## 🎓 Academic Paper

Full IEEE paper available in `report/vulnerability_detection_ieee_report.pdf`

## 👤 Author

**Your Name**
- University: Your University
- Email: your.email@university.edu
- Course: Database Systems Project

## 📄 License

This project is for academic purposes as part of coursework.

## 🙏 Acknowledgments

- OWASP Benchmark Project
- Fraunhofer AISEC for CPG library
- Neo4j Community

## 📧 Contact

For questions or issues, please contact: your.email@university.edu