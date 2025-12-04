#!/bin/bash

echo "========================================="
echo "Running Vulnerability Detection Analysis"
echo "========================================="
echo ""

CPG_PATH="$HOME/cpg/cpg/cpg-neo4j/build/install/cpg-neo4j/bin/cpg-neo4j"
TEST_CASES_DIR="./test_cases"

# Check if Neo4j is running
if ! nc -z localhost 7687 2>/dev/null; then
    echo "Error: Neo4j is not running!"
    echo "Please start Neo4j with: neo4j start"
    exit 1
fi

# Array of test files
declare -a files=("BenchmarkTest00008.java" "BenchmarkTest00006.java" "BenchmarkTest00013.java" "BenchmarkTest00087.java" "BenchmarkTest00012.java")

echo "Analyzing ${#files[@]} test cases..."
echo ""

for file in "${files[@]}"; do
    echo "----------------------------------------"
    echo "Analyzing: $file"
    echo "----------------------------------------"
    
    # Clear Neo4j database
    echo "Clearing database..."
    cypher-shell -u neo4j -p 00000000 "MATCH (n) DETACH DELETE n" 2>/dev/null
    
    # Run CPG analysis
    echo "Running CPG analysis..."
    cd $TEST_CASES_DIR
    $CPG_PATH \
        --host localhost \
        --port 7687 \
        --user neo4j \
        --password 00000000 \
        --save-depth 0 \
        $file
    cd ..
    
    echo ""
    echo "Analysis complete for $file"
    echo "Check Neo4j Browser (http://localhost:7474) to run detection queries"
    echo ""
    read -p "Press Enter to continue to next file..."
done

echo "========================================="
echo "All analyses complete!"
echo "========================================="
echo ""
echo "Now run the detection queries in Neo4j Browser:"
echo "http://localhost:7474"
echo ""
echo "Queries are available in the queries/ directory"