// Slip 8 Q1: Airline reservation (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (ro:Passenger {name:'Rohit'}), (ne:Passenger {name:'Neha'}),
 (t1:Ticket {id:'TK1'}), (t2:Ticket {id:'TK2'}), (f:Flight {no:'F123'}),
 (d:Airport {name:'Delhi Airport'}), (p:Airport {name:'Pune'}),
 (ro)-[:BOOKED]->(t1), (ne)-[:BOOKED]->(t2), (t1)-[:FOR_FLIGHT]->(f), (t2)-[:FOR_FLIGHT]->(f),
 (f)-[:DEPARTS_FROM]->(d), (f)-[:ARRIVES_AT]->(p);

// a. Tickets of Rohit
MATCH (:Passenger {name:'Rohit'})-[:BOOKED]->(t:Ticket) RETURN t.id;
// b. Flights from Delhi Airport
MATCH (f:Flight)-[:DEPARTS_FROM]->(:Airport {name:'Delhi Airport'}) RETURN f.no;
// c. Number of passengers on each flight
MATCH (p:Passenger)-[:BOOKED]->(:Ticket)-[:FOR_FLIGHT]->(f:Flight) RETURN f.no, count(DISTINCT p) AS passengers;
// d. Delete tickets of Neha
MATCH (:Passenger {name:'Neha'})-[:BOOKED]->(t:Ticket) DETACH DELETE t;
// e. Change destination of F123 to Mumbai
MATCH (f:Flight {no:'F123'})-[r:ARRIVES_AT]->(:Airport)
DELETE r
MERGE (m:Airport {name:'Mumbai'})
MERGE (f)-[:ARRIVES_AT]->(m)
RETURN f.no, m.name;
