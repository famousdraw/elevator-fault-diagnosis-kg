// ============================================
// 1. 创建唯一性约束
// ============================================
CREATE CONSTRAINT IF NOT EXISTS FOR (f:Fault) REQUIRE f.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (c:Cause) REQUIRE c.id IS UNIQUE;
CREATE CONSTRAINT IF NOT EXISTS FOR (s:Solution) REQUIRE s.id IS UNIQUE;

// ============================================
// 2. 导入故障节点
// ============================================
LOAD CSV WITH HEADERS FROM 'file:///faults.csv' AS row
CREATE (f:Fault)
SET f.id = row.id,
    f.name = row.name,
    f.severity = toFloat(row.severity),
    f.description = row.description;

// ============================================
// 3. 导入原因节点
// ============================================
LOAD CSV WITH HEADERS FROM 'file:///causes.csv' AS row
CREATE (c:Cause)
SET c.id = row.id,
    c.name = row.name,
    c.category = row.category,
    c.avg_repair_time = toFloat(row.avg_repair_time);

// ============================================
// 4. 导入解决方案节点
// ============================================
LOAD CSV WITH HEADERS FROM 'file:///solutions.csv' AS row
CREATE (s:Solution)
SET s.id = row.id,
    s.name = row.name,
    s.steps = row.steps,
    s.estimated_cost = toInteger(row.estimated_cost);

// ============================================
// 5. 导入故障→原因关系
// ============================================
LOAD CSV WITH HEADERS FROM 'file:///relationships.csv' AS row
MATCH (f:Fault {id: row.from_id})
MATCH (c:Cause {id: row.to_id})
CREATE (f)-[:MAY_BE_CAUSED_BY {probability: toFloat(row.probability)}]->(c);

// ============================================
// 6. 导入原因→解决方案关系
// ============================================
LOAD CSV WITH HEADERS FROM 'file:///cause_solution_relations.csv' AS row
MATCH (c:Cause {id: row.from_id})
MATCH (s:Solution {id: row.to_id})
CREATE (c)-[:HAS_SOLUTION]->(s);