// ============================================
// Insecure Cookie Detection Queries
// ============================================

// Query 1: Check Cookie Security Flags (WORKED!)
MATCH (addCookie:CallExpression)
WHERE addCookie.localName = "addCookie"

MATCH (setSecure:CallExpression)
WHERE setSecure.localName = "setSecure"

RETURN 
  addCookie.code AS cookieAdded,
  setSecure.code AS secureFlag

// Query 2: Full Cookie Security Analysis
MATCH (add:CallExpression {localName: "addCookie"})
MATCH (secure:CallExpression {localName: "setSecure"})
MATCH (httpOnly:CallExpression {localName: "setHttpOnly"})
RETURN add.code, secure.code, httpOnly.code

// Query 3: Detect setSecure(false) - VULNERABLE!
MATCH (secure:CallExpression)
WHERE secure.code CONTAINS "setSecure(false)"
RETURN 
  "VULNERABLE: setSecure(false) detected!" AS alert,
  secure.code AS vulnerableCode,
  secure.startLine AS lineNumber

// Query 4: Check if Cookie Missing Security Flags
MATCH (cookie:CallExpression)
WHERE cookie.code CONTAINS "Cookie("

OPTIONAL MATCH (secure:CallExpression)
WHERE secure.localName = "setSecure"

RETURN 
  cookie.code AS cookieCreation,
  CASE WHEN secure IS NULL 
    THEN "VULNERABLE - No setSecure()" 
    ELSE "SAFE - Has setSecure()" 
  END AS status

// Query 5: Find All Cookie Operations
MATCH (c:CallExpression)
WHERE c.localName IN ["Cookie", "addCookie", "setSecure", "setHttpOnly", "setMaxAge"]
RETURN c.localName AS operation, c.code AS codeSnippet, c.startLine AS line
ORDER BY c.startLine