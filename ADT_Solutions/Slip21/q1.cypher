// Slip 21 Q1: Insurance system (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (aj:Customer {name:'Ajay'}), (ag:Agent {name:'Agent Ravi'}),
 (p1:Policy {id:'P202'}), (p2:Policy {id:'P303'}), (p3:Policy {id:'P404'}),
 (c1:Claim {id:'CL1'}), (c2:Claim {id:'CL2'}),
 (p1)-[:OWNED_BY]->(aj), (p2)-[:OWNED_BY]->(aj), (p3)-[:OWNED_BY]->(aj),
 (p1)-[:SOLD_BY]->(ag), (p2)-[:SOLD_BY]->(ag), (p3)-[:SOLD_BY]->(ag),
 (p1)-[:HAS_CLAIM]->(c1), (p2)-[:HAS_CLAIM]->(c2);

// a. Policies of Ajay
MATCH (p:Policy)-[:OWNED_BY]->(:Customer {name:'Ajay'}) RETURN p.id;
// b. Claims under policy P202
MATCH (:Policy {id:'P202'})-[:HAS_CLAIM]->(c:Claim) RETURN c.id;
// c. Policies sold by each agent
MATCH (p:Policy)-[:SOLD_BY]->(a:Agent) RETURN a.name, count(p) AS policies;
// d. Delete claims of policy P303
MATCH (:Policy {id:'P303'})-[:HAS_CLAIM]->(c:Claim) DETACH DELETE c;
// e. Change agent of P404 to Agent Suresh
MATCH (p:Policy {id:'P404'})-[r:SOLD_BY]->(:Agent)
DELETE r
MERGE (a:Agent {name:'Agent Suresh'})
MERGE (p)-[:SOLD_BY]->(a)
RETURN p.id, a.name;
