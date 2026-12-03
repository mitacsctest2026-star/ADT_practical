// Slip 22 Q1: Real estate management (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (r:Owner {name:'Ravi'}), (m:Agent {name:'Agent Meera'}), (k:Agent {name:'Agent Kiran'}),
 (p1:Property {id:'PLOT101'}), (p2:Property {id:'PLOT102'}),
 (d:Location {name:'Delhi'}), (pu:Location {name:'Pune'}),
 (p1)-[:OWNED_BY]->(r), (p2)-[:OWNED_BY]->(r), (p1)-[:MANAGED_BY]->(k), (p2)-[:MANAGED_BY]->(m),
 (p1)-[:LOCATED_IN]->(pu), (p2)-[:LOCATED_IN]->(d);

// a. Properties of Ravi
MATCH (p:Property)-[:OWNED_BY]->(:Owner {name:'Ravi'}) RETURN p.id;
// b. Properties in Delhi
MATCH (p:Property)-[:LOCATED_IN]->(:Location {name:'Delhi'}) RETURN p.id;
// c. Properties per location
MATCH (p:Property)-[:LOCATED_IN]->(l:Location) RETURN l.name, count(p) AS properties;
// d. Delete properties managed by Agent Meera
MATCH (p:Property)-[:MANAGED_BY]->(:Agent {name:'Agent Meera'}) DETACH DELETE p;
// e. Change location of PLOT101 to Mumbai
MATCH (p:Property {id:'PLOT101'})-[r:LOCATED_IN]->(:Location)
DELETE r
MERGE (l:Location {name:'Mumbai'})
MERGE (p)-[:LOCATED_IN]->(l)
RETURN p.id, l.name;
