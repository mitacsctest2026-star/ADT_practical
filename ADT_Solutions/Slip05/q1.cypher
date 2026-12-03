// Slip 5 Q1: Movie database (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (pk:Movie {title:'PK'}), (id:Movie {title:'3 Idiots'}), (sh:Movie {title:'Sholay'}),
 (ab:Actor {name:'Amitabh Bachchan'}), (ak:Actor {name:'Aamir Khan'}),
 (rh:Director {name:'Rajkumar Hirani'}), (rs:Director {name:'Ramesh Sippy'}),
 (co:Genre {name:'Comedy'}), (dr:Genre {name:'Drama'}), (ac:Genre {name:'Action'}),
 (ab)-[:ACTED_IN]->(sh), (ab)-[:ACTED_IN]->(pk), (ak)-[:ACTED_IN]->(pk), (ak)-[:ACTED_IN]->(id),
 (pk)-[:DIRECTED_BY]->(rh), (id)-[:DIRECTED_BY]->(rh), (sh)-[:DIRECTED_BY]->(rs),
 (pk)-[:HAS_GENRE]->(co), (id)-[:HAS_GENRE]->(co), (id)-[:HAS_GENRE]->(dr), (sh)-[:HAS_GENRE]->(ac);

// a. Movies of Amitabh Bachchan
MATCH (:Actor {name:'Amitabh Bachchan'})-[:ACTED_IN]->(m:Movie) RETURN m.title;
// b. Movies directed by Rajkumar Hirani
MATCH (m:Movie)-[:DIRECTED_BY]->(:Director {name:'Rajkumar Hirani'}) RETURN m.title;
// c. Number of movies in each genre
MATCH (m:Movie)-[:HAS_GENRE]->(g:Genre) RETURN g.name, count(m) AS movies;
// d. Genres of 3 Idiots
MATCH (:Movie {title:'3 Idiots'})-[:HAS_GENRE]->(g:Genre) RETURN g.name;
// e. Actors in Comedy movies
MATCH (a:Actor)-[:ACTED_IN]->(:Movie)-[:HAS_GENRE]->(:Genre {name:'Comedy'}) RETURN DISTINCT a.name;
