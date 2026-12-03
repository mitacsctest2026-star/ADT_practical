// Slip 1 Q1: University database (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (anita:Student {name:'Anita'}), (raj:Student {name:'Raj'}),
 (db:Course {name:'Database Systems'}), (os:Course {name:'Operating Systems'}),
 (sh:Professor {name:'Dr. Sharma'}), (me:Professor {name:'Dr. Mehta'}), (cc:Club {name:'Coding Club'}),
 (anita)-[:ENROLLED_IN]->(db), (raj)-[:ENROLLED_IN]->(db), (raj)-[:ENROLLED_IN]->(os),
 (sh)-[:TEACHES]->(db), (me)-[:TEACHES]->(os), (anita)-[:MEMBER_OF]->(cc),
 (me)-[:ADVISOR]->(anita), (me)-[:ADVISOR]->(raj);

// a. Students enrolled in Database Systems
MATCH (s:Student)-[:ENROLLED_IN]->(:Course {name:'Database Systems'}) RETURN s.name;
// b. Courses taught by Dr. Sharma
MATCH (:Professor {name:'Dr. Sharma'})-[:TEACHES]->(c:Course) RETURN c.name;
// c. Count of students in each course
MATCH (s:Student)-[:ENROLLED_IN]->(c:Course) RETURN c.name, count(s) AS students;
// d. Clubs of Anita
MATCH (:Student {name:'Anita'})-[:MEMBER_OF]->(c:Club) RETURN c.name;
// e. Students advised by Dr. Mehta
MATCH (:Professor {name:'Dr. Mehta'})-[:ADVISOR]->(s:Student) RETURN s.name;
