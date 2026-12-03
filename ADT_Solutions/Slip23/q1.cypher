// Slip 23 Q1: Online shopping system (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (amit:Customer {name:'Amit'}), (neha:Customer {name:'Neha'}),
 (o1:Order {id:'ORD123'}), (o2:Order {id:'ORD124'}),
 (lap:Product {name:'Laptop'}), (shirt:Product {name:'Shirt'}), (ph:Product {name:'Phone'}),
 (el:Category {name:'Electronics'}), (cl:Category {name:'Clothing'}),
 (amit)-[:PLACED]->(o1), (neha)-[:PLACED]->(o2),
 (o1)-[:CONTAINS]->(lap), (o2)-[:CONTAINS]->(shirt), (o2)-[:CONTAINS]->(ph),
 (lap)-[:BELONGS_TO]->(el), (ph)-[:BELONGS_TO]->(el), (shirt)-[:BELONGS_TO]->(cl);

// a. Orders placed by Amit
MATCH (:Customer {name:'Amit'})-[:PLACED]->(o:Order) RETURN o.id;
// b. Products in Electronics
MATCH (p:Product)-[:BELONGS_TO]->(:Category {name:'Electronics'}) RETURN p.name;
// c. Count of products ordered by each customer
MATCH (c:Customer)-[:PLACED]->(:Order)-[:CONTAINS]->(p:Product) RETURN c.name, count(p) AS products;
// e. Customers whose orders contain a Laptop (run before d)
MATCH (c:Customer)-[:PLACED]->(:Order)-[:CONTAINS]->(:Product {name:'Laptop'}) RETURN DISTINCT c.name;
// d. Delete categories of products in order ORD123
MATCH (:Order {id:'ORD123'})-[:CONTAINS]->(:Product)-[:BELONGS_TO]->(c:Category) DETACH DELETE c;
