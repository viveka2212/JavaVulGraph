// ============================================
// Command Injection Detection Queries
// ============================================

// Query 1: Command Injection with ProcessBuilder (WORKED!)
MATCH (input:CallExpression), (cmd:CallExpression)
WHERE input.localName = "getHeader"
  AND cmd.localName = "start"
RETURN input.code AS source, cmd.code AS sink

// Query 2: Alternative - Runtime.exec pattern
MATCH (input:CallExpression), (cmd:CallExpression)
WHERE (input.localName = "getHeader" OR input.localName = "getParameter")
  AND cmd.code CONTAINS "exec("
RETURN input.code AS source, cmd.code AS sink

// Query 3: With Path Visualization
MATCH path = (input:CallExpression)-[*1..5]-(cmd:CallExpression)
WHERE input.localName = "getHeader"
  AND cmd.localName = "start"
RETURN path
LIMIT 1

// Query 4: Shortest Path
MATCH (input:CallExpression {localName: "getHeader"})
MATCH (cmd:CallExpression {localName: "start"})
MATCH path = shortestPath((input)-[*..10]-(cmd))
RETURN path

// Query 5: Find All Command Execution Methods
MATCH (cmd:CallExpression)
WHERE cmd.localName = "start" 
   OR cmd.code CONTAINS "exec("
   OR cmd.code CONTAINS "ProcessBuilder"
RETURN cmd.code, cmd.localName, cmd.startLine