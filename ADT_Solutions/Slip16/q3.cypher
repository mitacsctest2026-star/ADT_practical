// Slip 16 Q3: Social network graph (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (a:Person {name:'Alice'}), (b:Person {name:'Bob'}), (c:Person {name:'Charlie'}), (e:Person {name:'Eve'}),
 (a)-[:FRIEND]->(b), (b)-[:FRIEND]->(c), (a)-[:FRIEND]->(c), (a)-[:KNOWS]->(e);

// 1) All nodes
MATCH (n) RETURN n;
// 2) Friends of Alice (friendship works both ways)
MATCH (:Person {name:'Alice'})-[:FRIEND]-(f) RETURN f.name;
