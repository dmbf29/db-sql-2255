-- Livecode Queries - cRud

-- 1. List all customers (names + email), ordered alphabetically (no extra information)
-- (Should yield 59 results)
-- SELECT first_name, last_name, email FROM customers
-- ORDER BY last_name ASC ;

-- 2. Count the number of tracks that are shorter than 2 minutes
-- -- (Should yield 93 results)
-- SELECT COUNT(*) FROM tracks
-- WHERE milliseconds < 120000;

-- 3. List all 'Rock' tracks (only names)
-- (Should yield 1297 results)
-- SELECT tracks.name FROM tracks
-- JOIN genres ON genres.id = tracks.genre_id WHERE genres.name = 'Rock';

-- 4. List tracks (Name + Composer) of the 'Classical' playlist
-- (Should yield 75 results)
-- SELECT tracks.name, tracks.composer FROM tracks
-- JOIN playlist_tracks ON tracks.id = playlist_tracks.track_id
-- JOIN playlists ON playlists.id = playlist_tracks.playlist_id
-- WHERE playlists.name = 'Classical';


-- 5. Which customers (first_name, last_name) have spent the most money and how much?
-- (Helena Holý should be first with 49.62)
-- SELECT first_name, last_name, SUM(invoices.total) tot FROM customers
-- JOIN invoices ON customers.id = invoices.customer_id
-- GROUP BY customers.id
-- ORDER BY tot DESC;


-- 6. List the 10 artists most listed in all playlists
-- (First result should be Iron Maiden with 516 results)
-- SELECT artists.name, COUNT(*) c FROM artists
-- JOIN albums ON albums.artist_id = artists.id
-- JOIN tracks ON tracks.album_id = albums.id
-- JOIN playlist_tracks ON playlist_tracks.track_id = tracks.id
-- GROUP BY artists.id
-- ORDER BY c DESC
-- LIMIT 10;


-- 7. List the tracks(composer + name) which have been purchased at least twice, ordered by number of purchases
-- (Should yield 265 results Steve Harris - The Trooper having 5 purchases)
SELECT tracks.composer, tracks.name, COUNT(*) purchases FROM tracks
JOIN invoice_lines ON track_id = tracks.id
GROUP BY tracks.id
HAVING purchases >= 2
ORDER BY purchases DESC;
-- purchases is NOT a column so we cant use where
