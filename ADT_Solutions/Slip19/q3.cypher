// Slip 19 Q3: Follower graph (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (a:User {name:'User1'}), (b:User {name:'User2'}), (c:User {name:'User3'}),
 (a)-[:FOLLOWS]->(b), (a)-[:FOLLOWS]->(c), (c)-[:FOLLOWS]->(a);

// 1) Users followed by User1
MATCH (:User {name:'User1'})-[:FOLLOWS]->(u) RETURN u.name;
// 2) Users who follow User1 back
MATCH (a:User {name:'User1'})-[:FOLLOWS]->(u)-[:FOLLOWS]->(a) RETURN u.name;
// 3) Delete User3
MATCH (u:User {name:'User3'}) DETACH DELETE u;
