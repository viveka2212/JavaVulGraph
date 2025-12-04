// ============================================
// SQL Injection Detection Queries
// ============================================

// Query 1: Basic SQL Injection Detection
MATCH (input:CallExpression), (sql:CallExpression)
WHERE input.localName = "getHeader"
  AND (sql.localName = "executeQuery" OR sql.localName = "prepareCall")
RETURN input.code AS source, sql.code AS sink

// Query 2: With Path Visualization (BEST - Shows connections)
MATCH path = (input:CallExpression)-[*1..5]->(sql:CallExpression)
WHERE input.localName = "getHeader"
  AND sql.localName = "executeQuery"
RETURN path
LIMIT 1

// Query 3: Using Shortest Path Algorithm (FASTEST)
MATCH (input:CallExpression {localName: "getHeader"})
MATCH (sql:CallExpression {localName: "executeQuery"})
MATCH path = shortestPath((input)-[*..10]-(sql))
RETURN path

// Query 4: Show All Steps in Detail
MATCH (input:CallExpression)
WHERE input.localName = "getHeader"

MATCH (decode:CallExpression)
WHERE decode.localName = "decode"

MATCH (sql:CallExpression)
WHERE sql.localName = "executeQuery" OR sql.localName = "prepareCall"

RETURN input, decode, sql

// Query 5: Count Total SQL Injection Risks
MATCH (input:CallExpression), (sql:CallExpression)
WHERE input.localName = "getHeader"
  AND sql.localName IN ["executeQuery", "prepareCall"]
RETURN count(*) AS totalSQLInjectionRisks