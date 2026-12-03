// Slip 6 Q1: Social media platform (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (rahul:User {name:'Rahul'}), (priya:User {name:'Priya'}),
 (p1:Post {id:'P123'}), (p2:Post {id:'P456'}),
 (c1:Comment {id:'C1'}), (c2:Comment {id:'C2'}), (g:Group {name:'TechClub'}),
 (rahul)-[:POSTED]->(p1), (rahul)-[:POSTED]->(p2),
 (priya)-[:COMMENTED_ON]->(c1), (priya)-[:COMMENTED_ON]->(c2),
 (p1)-[:HAS_COMMENT]->(c1), (p2)-[:HAS_COMMENT]->(c2),
 (rahul)-[:MEMBER_OF]->(g), (priya)-[:MEMBER_OF]->(g);

// a. Posts by Rahul
MATCH (:User {name:'Rahul'})-[:POSTED]->(p:Post) RETURN p.id;
// b. Users who commented on post P123
MATCH (:Post {id:'P123'})-[:HAS_COMMENT]->(:Comment)<-[:COMMENTED_ON]-(u:User) RETURN DISTINCT u.name;
// c. Members in each group
MATCH (u:User)-[:MEMBER_OF]->(g:Group) RETURN g.name, count(u) AS members;
// d. Delete comments on post P456
MATCH (:Post {id:'P456'})-[:HAS_COMMENT]->(c:Comment) DETACH DELETE c;
// e. Rename TechClub to AIClub
MATCH (g:Group {name:'TechClub'}) SET g.name = 'AIClub' RETURN g.name;
