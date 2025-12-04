// ============================================
// Queries for Graph Visualization
// ============================================

// Query 1: Visualize Complete Vulnerability Path
MATCH (input:CallExpression)
WHERE input.localName IN ["getHeader", "getHeaders"]

MATCH path = (input)-[*1..5]->(target)
RETURN path
LIMIT 20

// Query 2: Show Data Flow Graph (DFG) Only
MATCH path = (start)-[:DFG*1..5]->(end)
WHERE start.localName IN ["getHeader", "getHeaders"]
RETURN path
LIMIT 10

// Query 3: Show Immediate Neighbors of Input
MATCH (input:CallExpression)
WHERE input.localName = "getHeader"

MATCH (input)-[r]-(neighbor)
RETURN input, r, neighbor
LIMIT 20

// Query 4: Show Control Flow from Input
MATCH path = (start)-[:CFG*1..5]->(end)
WHERE start.localName = "getHeader"
RETURN path
LIMIT 10

// Query 5: Explore Around Specific Node
MATCH (center:CallExpression {localName: "YOUR_METHOD"})
MATCH (center)-[r*1..2]-(connected)
RETURN center, r, connected
LIMIT 30