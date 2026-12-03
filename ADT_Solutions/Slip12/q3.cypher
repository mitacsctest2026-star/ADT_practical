// Slip 12 Q3: Person and Movie nodes (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (a:Person {name:'Alice'}), (b:Person {name:'Bob'}), (c:Person {name:'Charlie'}),
 (i:Movie {name:'Inception'}), (m:Movie {name:'The Matrix'}), (s:Movie {name:'Interstellar'}),
 (a)-[:LIKES]->(i), (b)-[:LIKES]->(m), (b)-[:LIKES]->(s), (c)-[:LIKES]->(s);

// 1) Persons whose name starts with A
MATCH (p:Person) WHERE p.name STARTS WITH 'A' RETURN p.name;
// 2) All nodes
MATCH (n) RETURN n;
// 3) Movies liked by Bob
MATCH (:Person {name:'Bob'})-[:LIKES]->(m:Movie) RETURN m.name;
