// Slip 3 Q1: Hospital management (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (v:Doctor {name:'Dr. Verma'}), (k:Doctor {name:'Dr. Khan'}),
 (c:Department {name:'Cardiology'}), (n:Department {name:'Neurology'}),
 (sita:Patient {name:'Sita'}), (om:Patient {name:'Om'}),
 (ecg:Treatment {name:'ECG'}), (mri:Treatment {name:'MRI'}),
 (v)-[:WORKS_IN]->(c), (k)-[:WORKS_IN]->(n),
 (sita)-[:ASSIGNED_TO]->(v), (om)-[:ASSIGNED_TO]->(k),
 (sita)-[:UNDERGOES]->(ecg), (om)-[:UNDERGOES]->(mri),
 (ecg)-[:PROVIDED_BY]->(c), (mri)-[:PROVIDED_BY]->(n);

// a. Patients of Dr. Verma
MATCH (p:Patient)-[:ASSIGNED_TO]->(:Doctor {name:'Dr. Verma'}) RETURN p.name;
// b. Treatments provided by Cardiology
MATCH (t:Treatment)-[:PROVIDED_BY]->(:Department {name:'Cardiology'}) RETURN t.name;
// c. Number of doctors in each department
MATCH (d:Doctor)-[:WORKS_IN]->(dp:Department) RETURN dp.name, count(d) AS doctors;
// d. Delete treatments undergone by Sita (removes the link, keeps the treatment type)
MATCH (:Patient {name:'Sita'})-[r:UNDERGOES]->(:Treatment) DELETE r;
// e. Patients of Neurology doctors
MATCH (p:Patient)-[:ASSIGNED_TO]->(:Doctor)-[:WORKS_IN]->(:Department {name:'Neurology'}) RETURN p.name;
