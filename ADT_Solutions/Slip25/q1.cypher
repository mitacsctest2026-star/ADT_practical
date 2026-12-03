// Slip 25 Q1: Recruitment management (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (r:Recruiter {name:'Rahul'}), (s:Candidate {name:'Sita'}), (m:Candidate {name:'Mohan'}),
 (i1:Interview {id:'I1'}), (i2:Interview {id:'I2'}),
 (j1:Job {id:'J101', title:'Developer'}), (j2:Job {id:'J202', title:'Tester'}),
 (r)-[:SCHEDULED]->(i1), (r)-[:SCHEDULED]->(i2), (s)-[:INTERVIEWED]->(i1), (m)-[:INTERVIEWED]->(i2),
 (i1)-[:FOR_JOB]->(j1), (i2)-[:FOR_JOB]->(j2);

// a. Candidates interviewed by Rahul
MATCH (:Recruiter {name:'Rahul'})-[:SCHEDULED]->(:Interview)<-[:INTERVIEWED]-(c:Candidate) RETURN c.name;
// b. Jobs with scheduled interviews
MATCH (:Recruiter)-[:SCHEDULED]->(:Interview)-[:FOR_JOB]->(j:Job) RETURN DISTINCT j.id, j.title;
// c. Interviews conducted by each recruiter
MATCH (r:Recruiter)-[:SCHEDULED]->(i:Interview) RETURN r.name, count(i) AS interviews;
// d. Delete interviews of Sita
MATCH (:Candidate {name:'Sita'})-[:INTERVIEWED]->(i:Interview) DETACH DELETE i;
// e. Change recruiter of job J202 to Recruiter Meena
MATCH (:Recruiter)-[r:SCHEDULED]->(i:Interview)-[:FOR_JOB]->(:Job {id:'J202'})
DELETE r
MERGE (n:Recruiter {name:'Recruiter Meena'})
MERGE (n)-[:SCHEDULED]->(i)
RETURN n.name, i.id;
