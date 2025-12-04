#!/bin/bash

echo "========================================="
echo "Vulnerability Detection Tool - Setup"
echo "========================================="
echo ""

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Check if running on Linux
if [[ "$OSTYPE" != "linux-gnu"* ]]; then
    echo -e "${RED}This script is designed for Linux systems${NC}"
    exit 1
fi

echo "Step 1: Checking Java installation..."
if ! command -v java &> /dev/null; then
    echo -e "${YELLOW}Java not found. Installing...${NC}"
    sudo apt update
    sudo apt install openjdk-11-jdk -y
else
    echo -e "${GREEN}Java is installed${NC}"
    java -version
fi

echo ""
echo "Step 2: Checking Neo4j installation..."
if ! command -v neo4j &> /dev/null; then
    echo -e "${YELLOW}Neo4j not found. Installing...${NC}"
    wget -O - https://debian.neo4j.com/neotechnology.gpg.key | sudo apt-key add -
    echo 'deb https://debian.neo4j.com stable latest' | sudo tee /etc/apt/sources.list.d/neo4j.list
    sudo apt update
    sudo apt install neo4j -y
else
    echo -e "${GREEN}Neo4j is installed${NC}"
fi

echo ""
echo "Step 3: Setting up CPG..."
if [ ! -d "$HOME/cpg" ]; then
    echo -e "${YELLOW}Cloning CPG repository...${NC}"
    mkdir -p $HOME/cpg
    cd $HOME/cpg
    git clone https://github.com/Fraunhofer-AISEC/cpg.git
    cd cpg
    echo -e "${YELLOW}Building CPG (this may take 5-10 minutes)...${NC}"
    ./gradlew :cpg-neo4j:installDist
else
    echo -e "${GREEN}CPG directory exists${NC}"
fi

echo ""
echo "Step 4: Downloading OWASP Benchmark..."
if [ ! -d "$HOME/vulnerability-analysis/Benchmark" ]; then
    echo -e "${YELLOW}Cloning OWASP Benchmark...${NC}"
    mkdir -p $HOME/vulnerability-analysis
    cd $HOME/vulnerability-analysis
    git clone https://github.com/OWASP/Benchmark.git
else
    echo -e "${GREEN}OWASP Benchmark already exists${NC}"
fi

echo ""
echo "Step 5: Copying test cases..."
mkdir -p ./test_cases
cp $HOME/vulnerability-analysis/Benchmark/src/main/java/org/owasp/benchmark/testcode/BenchmarkTest00008.java ./test_cases/
cp $HOME/vulnerability-analysis/Benchmark/src/main/java/org/owasp/benchmark/testcode/BenchmarkTest00006.java ./test_cases/
cp $HOME/vulnerability-analysis/Benchmark/src/main/java/org/owasp/benchmark/testcode/BenchmarkTest00013.java ./test_cases/
cp $HOME/vulnerability-analysis/Benchmark/src/main/java/org/owasp/benchmark/testcode/BenchmarkTest00087.java ./test_cases/
cp $HOME/vulnerability-analysis/Benchmark/src/main/java/org/owasp/benchmark/testcode/BenchmarkTest00012.java ./test_cases/
echo -e "${GREEN}Test cases copied to ./test_cases/${NC}"

echo ""
echo "========================================="
echo -e "${GREEN}Setup Complete!${NC}"
echo "========================================="
echo ""
echo "Next steps:"
echo "1. Start Neo4j: neo4j start"
echo "2. Access Neo4j Browser: http://localhost:7474"
echo "3. Login with username: neo4j, password: neo4j"
echo "4. Set new password to: 00000000"
echo "5. Run analysis: ./run_analysis.sh"
echo ""