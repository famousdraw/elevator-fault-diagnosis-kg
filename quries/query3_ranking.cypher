// 文件：queries/query3_ranking.cypher
// 功能：综合考虑置信度、维修时间、成本，推荐最优方案

MATCH (f:Fault {name: "平层精度超差"})
MATCH path = (f)-[:MAY_BE_CAUSED_BY]->(c:Cause)-[:HAS_SOLUTION]->(s:Solution)

WITH f, c, s,
     relationships(path)[0].probability AS confidence,
     c.avg_repair_time AS repair_hours,
     s.estimated_cost AS cost

// 综合评分 = 置信度*0.5 + (1/维修时间)*0.3 + (1/成本*1000)*0.2
LET score = confidence * 0.5 + (1.0 / repair_hours) * 0.3 + (1000.0 / cost) * 0.2

RETURN f.name AS 故障,
       c.name AS 原因,
       s.name AS 方案,
       confidence * 100 AS 置信度,
       repair_hours AS 预计工时,
       cost AS 费用,
       round(score * 100) / 100 AS 综合评分
ORDER BY score DESC;