// Slip 14 Q3: Music streaming service (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (c:User {name:'Chetak'}), (s:Song {title:'Kabira'}), (a:Artist {name:'Pritam'}),
 (p:Playlist {name:'MyMix'}), (c)-[:LISTENS_TO]->(s), (s)-[:SUNG_BY]->(a),
 (s)-[:ADDED_TO]->(p), (p)-[:CREATED_BY]->(c);

// a. Songs by Pritam
MATCH (s:Song)-[:SUNG_BY]->(:Artist {name:'Pritam'}) RETURN s.title;
// b. Delete playlists created by Chetak
MATCH (p:Playlist)-[:CREATED_BY]->(:User {name:'Chetak'}) DETACH DELETE p;
// c. Count artists
MATCH (a:Artist) RETURN count(a) AS artists;
