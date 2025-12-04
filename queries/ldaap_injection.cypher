// ============================================
// LDAP Injection Detection Queries
// ============================================

// Query 1: LDAP Injection Detection (WORKED!)
MATCH (input:CallExpression), (ldap:CallExpression)
WHERE input.localName = "getHeaders"
  AND ldap.localName = "search"
RETURN input.code AS source, ldap.code AS sink

// Query 2: Alternative with getCookie
MATCH (input:CallExpression), (ldap:CallExpression)
WHERE input.code CONTAINS "getCookie"
  AND ldap.code CONTAINS "search("
RETURN input.code AS source, ldap.code AS sink

// Query 3: With Path Visualization
MATCH path = (input:CallExpression)-[*1..5]-(ldap:CallExpression)
WHERE input.localName = "getHeaders"
  AND ldap.localName = "search"
RETURN path
LIMIT 1

// Query 4: Shortest Path
MATCH (input:CallExpression {localName: "getHeaders"})
MATCH (ldap:CallExpression {localName: "search"})
MATCH path = shortestPath((input)-[*..10]-(ldap))
RETURN path

// Query 5: Find All LDAP Operations
MATCH (ldap:CallExpression)
WHERE ldap.localName IN ["search", "getDirContext", "getAttributes"]
   OR ldap.code CONTAINS "DirContext"
RETURN ldap.localName AS operation, ldap.code AS codeSnippet