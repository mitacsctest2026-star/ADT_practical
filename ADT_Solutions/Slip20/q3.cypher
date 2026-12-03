// Slip 20 Q3: Library graph (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (r1:Reader {name:'Reader1'}), (r2:Reader {name:'Reader2'}),
 (a:Book {name:'BookA'}), (b:Book {name:'BookB'}), (au:Author {name:'Author1'}),
 (r1)-[:BORROWED]->(a), (r2)-[:BORROWED]->(b), (a)-[:WRITTEN_BY]->(au);

// 1) Books borrowed by Reader1
MATCH (:Reader {name:'Reader1'})-[:BORROWED]->(b:Book) RETURN b.name;
// 2) Books written by Author1
MATCH (b:Book)-[:WRITTEN_BY]->(:Author {name:'Author1'}) RETURN b.name;
// 3) Delete BookB
MATCH (b:Book {name:'BookB'}) DETACH DELETE b;
