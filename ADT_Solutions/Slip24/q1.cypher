// Slip 24 Q1: Logistics management (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (k1:Package {id:'PK1'}), (k2:Package {id:'PK2'}),
 (d1:Delivery {id:'D123'}), (d2:Delivery {id:'D202'}),
 (v1:Vehicle {name:'Van V1'}), (v2:Vehicle {name:'Van V2'}),
 (s:Driver {name:'Suresh'}), (a:Driver {name:'Ajay'}),
 (k1)-[:DELIVERED_BY]->(d1), (k2)-[:DELIVERED_BY]->(d2),
 (d1)-[:CARRIED_IN]->(v1), (d2)-[:CARRIED_IN]->(v2), (v1)-[:DRIVEN_BY]->(s), (v2)-[:DRIVEN_BY]->(a);

// a. Packages delivered by Suresh
MATCH (p:Package)-[:DELIVERED_BY]->(:Delivery)-[:CARRIED_IN]->(:Vehicle)-[:DRIVEN_BY]->(:Driver {name:'Suresh'}) RETURN p.id;
// b. Vehicle used for delivery D123
MATCH (:Delivery {id:'D123'})-[:CARRIED_IN]->(v:Vehicle) RETURN v.name;
// c. Packages delivered by each driver
MATCH (p:Package)-[:DELIVERED_BY]->(:Delivery)-[:CARRIED_IN]->(:Vehicle)-[:DRIVEN_BY]->(d:Driver) RETURN d.name, count(p) AS packages;
// e. Change vehicle of D202 to Truck T1 (run before d, which deletes D202)
MATCH (d:Delivery {id:'D202'})-[r:CARRIED_IN]->(old:Vehicle)-[:DRIVEN_BY]->(dr:Driver)
DELETE r
MERGE (t:Vehicle {name:'Truck T1'})
MERGE (t)-[:DRIVEN_BY]->(dr)
MERGE (d)-[:CARRIED_IN]->(t)
RETURN d.id, t.name;
// d. Delete deliveries made by Ajay
MATCH (d:Delivery)-[:CARRIED_IN]->(:Vehicle)-[:DRIVEN_BY]->(:Driver {name:'Ajay'}) DETACH DELETE d;
