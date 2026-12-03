// Slip 10 Q1: E-learning platform (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (am:Student {name:'Aman'}), (ka:Student {name:'Kavita'}),
 (ml:Course {code:'ML101', name:'Machine Learning'}), (ai:Course {code:'AI100', name:'AI Basics'}),
 (r:Instructor {name:'Prof. Rao'}), (a1:Assignment {title:'A1'}), (a2:Assignment {title:'A2'}),
 (am)-[:ENROLLED]->(ml), (am)-[:ENROLLED]->(ai), (ka)-[:ENROLLED]->(ai),
 (ml)-[:TAUGHT_BY]->(r), (ai)-[:TAUGHT_BY]->(r),
 (am)-[:SUBMITTED]->(a1), (ka)-[:SUBMITTED]->(a2), (a1)-[:ASSIGNED_IN]->(ai), (a2)-[:ASSIGNED_IN]->(ai);

// a. Courses of Aman
MATCH (:Student {name:'Aman'})-[:ENROLLED]->(c:Course) RETURN c.name;
// b. Assignments submitted in AI Basics
MATCH (s:Student)-[:SUBMITTED]->(a:Assignment)-[:ASSIGNED_IN]->(:Course {name:'AI Basics'}) RETURN a.title, s.name;
// c. Number of students in each course
MATCH (s:Student)-[:ENROLLED]->(c:Course) RETURN c.name, count(s) AS students;
// d. Delete assignments submitted by Kavita
MATCH (:Student {name:'Kavita'})-[:SUBMITTED]->(a:Assignment) DETACH DELETE a;
// e. Change instructor of ML101 to Prof. Sen
MATCH (c:Course {code:'ML101'})-[r:TAUGHT_BY]->(:Instructor)
DELETE r
MERGE (i:Instructor {name:'Prof. Sen'})
MERGE (c)-[:TAUGHT_BY]->(i)
RETURN c.code, i.name;
