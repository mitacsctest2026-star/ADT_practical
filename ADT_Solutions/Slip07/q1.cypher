// Slip 7 Q1: Banking system (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (s:Customer {name:'Sunita'}), (a1:Account {no:'A101'}), (a2:Account {no:'A202'}), (a3:Account {no:'A303'}),
 (t1:Transaction {id:'T1', amount:500}), (t2:Transaction {id:'T2', amount:900}),
 (pb:Branch {name:'Pune Branch'}), (mb:Branch {name:'Mumbai Branch'}),
 (s)-[:OWNS]->(a1), (s)-[:OWNS]->(a2), (a1)-[:TRANSACTS]->(t1), (a2)-[:TRANSACTS]->(t2),
 (a1)-[:LOCATED_IN]->(pb), (a2)-[:LOCATED_IN]->(pb), (a3)-[:LOCATED_IN]->(mb);

// a. Accounts of Sunita
MATCH (:Customer {name:'Sunita'})-[:OWNS]->(a:Account) RETURN a.no;
// b. Transactions of account A101
MATCH (:Account {no:'A101'})-[:TRANSACTS]->(t:Transaction) RETURN t.id, t.amount;
// c. Number of accounts in each branch
MATCH (a:Account)-[:LOCATED_IN]->(b:Branch) RETURN b.name, count(a) AS accounts;
// d. Delete transactions of account A202
MATCH (:Account {no:'A202'})-[:TRANSACTS]->(t:Transaction) DETACH DELETE t;
// e. Move account A303 to Delhi Branch
MATCH (a:Account {no:'A303'})-[r:LOCATED_IN]->(:Branch)
DELETE r
MERGE (d:Branch {name:'Delhi Branch'})
MERGE (a)-[:LOCATED_IN]->(d)
RETURN a.no, d.name;
