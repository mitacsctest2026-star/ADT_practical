// Slip 17 Q3: Movie graph (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (t:Actor:Person {name:'Tom Hanks'}), (r:Director:Person {name:'Robert Zemeckis'}),
 (f:Movie {title:'Forrest Gump'}), (c:Movie {title:'Cast Away'}),
 (t)-[:ACTED_IN]->(f), (r)-[:DIRECTED]->(f), (t)-[:ACTED_IN]->(c);

// 1) Movies directed by Robert Zemeckis
MATCH (:Director {name:'Robert Zemeckis'})-[:DIRECTED]->(m:Movie) RETURN m.title;
// 2) All actors
MATCH (a:Actor) RETURN a.name;
// 3) Delete Tom Hanks
MATCH (a:Actor {name:'Tom Hanks'}) DETACH DELETE a;
