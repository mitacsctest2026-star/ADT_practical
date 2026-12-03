// Slip 2 Q1: Library management (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (b1:Book {title:'Half Girlfriend'}), (b2:Book {title:'Python Programming'}), (b3:Book {title:'Dune'}),
 (cb:Author {name:'Chetan Bhagat'}), (gv:Author {name:'Guido'}), (fh:Author {name:'Frank Herbert'}),
 (ravi:Member {name:'Ravi'}), (sima:Member {name:'Sima'}),
 (f:Category {name:'Fiction'}), (p:Category {name:'Programming'}), (sf:Category {name:'Science Fiction'}),
 (b1)-[:WRITTEN_BY]->(cb), (b2)-[:WRITTEN_BY]->(gv), (b3)-[:WRITTEN_BY]->(fh),
 (b1)-[:BORROWED_BY]->(ravi), (b2)-[:BORROWED_BY]->(ravi), (b3)-[:BORROWED_BY]->(sima),
 (b1)-[:BELONGS_TO]->(f), (b2)-[:BELONGS_TO]->(p), (b3)-[:BELONGS_TO]->(sf);

// a. Books by Chetan Bhagat
MATCH (b:Book)-[:WRITTEN_BY]->(:Author {name:'Chetan Bhagat'}) RETURN b.title;
// b. Books borrowed by Ravi
MATCH (b:Book)-[:BORROWED_BY]->(:Member {name:'Ravi'}) RETURN b.title;
// c. Number of books in each category
MATCH (b:Book)-[:BELONGS_TO]->(c:Category) RETURN c.name, count(b) AS books;
// d. Categories of Python Programming
MATCH (:Book {title:'Python Programming'})-[:BELONGS_TO]->(c:Category) RETURN c.name;
// e. Members who borrowed Science Fiction books
MATCH (:Category {name:'Science Fiction'})<-[:BELONGS_TO]-(:Book)-[:BORROWED_BY]->(m:Member) RETURN DISTINCT m.name;
