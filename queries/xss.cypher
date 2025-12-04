// ============================================
// Cross-Site Scripting (XSS) Detection Queries
// ============================================

// Query 1: XSS Detection (WORKED with getHeaders!)
MATCH (input:CallExpression), (output:CallExpression)
WHERE input.localName = "getHeaders"
  AND output.localName = "setHeader"
RETURN input.code AS source, output.code AS sink

// Query 2: Alternative - println output
MATCH (input:CallExpression), (output:CallExpression)
WHERE input.localName = "getHeader"
  AND (output.localName = "println" OR output.localName = "print")
RETURN input.code AS source, output.code AS sink

// Query 3: Alternative - getWriter output
MATCH (input:CallExpression), (output:CallExpression)
WHERE input.localName = "getHeader"
  AND output.localName = "getWriter"
RETURN input.code AS source, output.code AS sink

// Query 4: Comprehensive XSS Detection (all patterns)
MATCH (input:CallExpression), (output:CallExpression)
WHERE (input.localName = "getHeader" OR input.localName = "getHeaders")
  AND (output.localName IN ["println", "print", "getWriter", "setHeader"])
RETURN input.code AS source, output.code AS sink

// Query 5: With Path Visualization
MATCH path = (input:CallExpression)-[*1..5]-(output:CallExpression)
WHERE input.localName = "getHeaders"
  AND output.localName = "setHeader"
RETURN path
LIMIT 1