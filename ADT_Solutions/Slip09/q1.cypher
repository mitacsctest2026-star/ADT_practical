// Slip 9 Q1: Music streaming service (Neo4j)
// Run on an empty practice database: the next line deletes all nodes
MATCH (n) DETACH DELETE n;

// Sample data
CREATE (an:User {name:'Anjali'}), (s1:Song {title:'Tum Hi Ho'}), (s2:Song {title:'SongX'}),
 (ar:Artist {name:'Arijit Singh'}), (x:Artist {name:'Old Artist'}),
 (p1:Playlist {name:'BollywoodHits'}), (p2:Playlist {name:'Chill'}),
 (an)-[:LISTENS_TO]->(s1), (s1)-[:SUNG_BY]->(ar), (s2)-[:SUNG_BY]->(x),
 (s1)-[:ADDED_TO]->(p1), (s2)-[:ADDED_TO]->(p2),
 (p1)-[:CREATED_BY]->(an), (p2)-[:CREATED_BY]->(an);

// a. Songs by Arijit Singh
MATCH (s:Song)-[:SUNG_BY]->(:Artist {name:'Arijit Singh'}) RETURN s.title;
// b. Playlists created by Anjali
MATCH (p:Playlist)-[:CREATED_BY]->(:User {name:'Anjali'}) RETURN p.name;
// c. Number of songs in each playlist
MATCH (s:Song)-[:ADDED_TO]->(p:Playlist) RETURN p.name, count(s) AS songs;
// d. Delete songs in BollywoodHits
MATCH (s:Song)-[:ADDED_TO]->(:Playlist {name:'BollywoodHits'}) DETACH DELETE s;
// e. Change artist of SongX to Shreya Ghoshal
MATCH (s:Song {title:'SongX'})-[r:SUNG_BY]->(:Artist)
DELETE r
MERGE (a:Artist {name:'Shreya Ghoshal'})
MERGE (s)-[:SUNG_BY]->(a)
RETURN s.title, a.name;
