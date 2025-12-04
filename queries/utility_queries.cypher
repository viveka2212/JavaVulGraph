// ============================================
// Utility Queries for Analysis
// ============================================

// Query 1: Check What Methods Exist in Current File
MATCH (c:CallExpression)
RETURN DISTINCT c.localName AS methodName
ORDER BY methodName

// Query 2: Count Total Nodes in Database
MATCH (n)
RETURN count(n) AS totalNodes

// Query 3: See All Node Types
MATCH (n)
RETURN DISTINCT labels(n) AS nodeType, count(*) AS count
ORDER BY count DESC

// Query 4: See All Relationship Types
MATCH ()-[r]->()
RETURN DISTINCT type(r) AS relationshipType, count(*) AS count
ORDER BY count DESC

// Query 5: View All Code Snippets
MATCH (n:CallExpression)
WHERE n.code IS NOT NULL
RETURN n.localName AS method, n.code AS codeSnippet, n.startLine AS line
ORDER BY n.startLine
LIMIT 20

// Query 6: Find Specific Method by Name
MATCH (c:CallExpression)
WHERE c.localName = "YOUR_METHOD_NAME_HERE"
RETURN c.code, c.startLine, c.startColumn

// Query 7: Show Graph Structure (Limited)
MATCH (n)-[r]->(m)
RETURN n, r, m
LIMIT 50

// Query 8: Clear Database (Use with Caution!)
MATCH (n) DETACH DELETE n

// Query 9: Export Detection Results
MATCH (input:CallExpression), (sink:CallExpression)
WHERE input.localName IN ["getHeader", "getHeaders", "getParameter"]
  AND sink.localName IN ["executeQuery", "start", "search", "setHeader"]
RETURN 
  input.localName AS inputMethod,
  sink.localName AS sinkMethod,
  input.code AS sourceCode,
  sink.code AS sinkCode,
  input.startLine AS sourceLine,
  sink.startLine AS sinkLine

// Query 10: Find Data Flow Paths (General)
MATCH path = (start)-[*1..4]->(end)
WHERE start.localName IN ["getHeader", "getHeaders", "getParameter"]
RETURN path
LIMIT 10