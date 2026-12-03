// Slip 18 Q3: Company hierarchy (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (j:Employee {name:'John'}), (m:Employee {name:'Mary'}), (s:Employee {name:'Steve'}), (sm:Employee {name:'Sam'}),
 (j)-[:MANAGES]->(m), (j)-[:MANAGES]->(s), (m)-[:MANAGES]->(sm);

// 1) All subordinates of John (direct and indirect)
MATCH (:Employee {name:'John'})-[:MANAGES*1..]->(e) RETURN e.name;
// 2) Employees managed directly by Mary
MATCH (:Employee {name:'Mary'})-[:MANAGES]->(e) RETURN e.name;
// 3) Delete Steve
MATCH (e:Employee {name:'Steve'}) DETACH DELETE e;
