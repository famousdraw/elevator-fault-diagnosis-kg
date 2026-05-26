// 文件：queries/query1_basic.cypher
// 功能：输入故障现象，输出可能原因及概率

MATCH (f:Fault {name: "电梯运行异响"})-[r:MAY_BE_CAUSED_BY]->(c:Cause)
RETURN c.name AS 可能原因,
       c.category AS 类别,
       r.probability * 100 AS 可能性百分比
ORDER BY r.probability DESC;