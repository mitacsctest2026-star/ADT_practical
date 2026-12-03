// Slip 11 Q1: Supply chain management (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (a:Supplier {name:'Supplier A'}), (b:Supplier {name:'Supplier B'}),
 (lap:Product {name:'Laptop'}), (mob:Product {name:'Mobile'}), (tab:Product {name:'Tablet'}),
 (w1:Warehouse {name:'Pune'}), (w2:Warehouse {name:'Mumbai'}), (o:Order {id:'O456'}),
 (a)-[:SUPPLIES]->(lap), (a)-[:SUPPLIES]->(mob), (b)-[:SUPPLIES]->(tab),
 (lap)-[:STORED_IN]->(w1), (mob)-[:STORED_IN]->(w1), (tab)-[:STORED_IN]->(w2), (o)-[:CONTAINS]->(tab);

// a. Products supplied by Supplier A
MATCH (:Supplier {name:'Supplier A'})-[:SUPPLIES]->(p:Product) RETURN p.name;
// Warehouses storing Laptop
MATCH (:Product {name:'Laptop'})-[:STORED_IN]->(w:Warehouse) RETURN w.name;
// Number of products in each warehouse
MATCH (p:Product)-[:STORED_IN]->(w:Warehouse) RETURN w.name, count(p) AS products;
// Delete products in order O456
MATCH (:Order {id:'O456'})-[:CONTAINS]->(p:Product) DETACH DELETE p;
// Change supplier of Mobile to Supplier B
MATCH (:Supplier)-[r:SUPPLIES]->(p:Product {name:'Mobile'})
DELETE r
WITH p
MATCH (s:Supplier {name:'Supplier B'})
MERGE (s)-[:SUPPLIES]->(p)
RETURN s.name, p.name;
