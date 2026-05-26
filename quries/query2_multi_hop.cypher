// 文件：queries/query2_multi_hop.cypher
// 功能：输入故障，直接输出最终解决方案

MATCH (f:Fault {name: "电梯启动抖动"})
MATCH path = (f)-[:MAY_BE_CAUSED_BY]->(c:Cause)-[:HAS_SOLUTION]->(s:Solution)
WITH f, c, s, 
     relationships(path)[0].probability AS prob
RETURN f.name AS 故障现象,
       c.name AS 根本原因,
       s.name AS 推荐方案,
       s.steps AS 操作步骤,
       s.estimated_cost AS 预估费用,
       prob * 100 AS 置信度
ORDER BY prob DESC;