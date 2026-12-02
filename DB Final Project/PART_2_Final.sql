-- -- COUNT() query that counts rows in tables to verify everything loaded correctly
-- SELECT
--   (SELECT COUNT(*) FROM genres) AS genres,
--   (SELECT COUNT(*) FROM album_types) AS album_types,
--   (SELECT COUNT(*) FROM record_label) AS record_labels,
--   (SELECT COUNT(*) FROM formats) AS formats,
--   (SELECT COUNT(*) FROM artists) AS artists,
--   (SELECT COUNT(*) FROM albums) AS albums,
--   (SELECT COUNT(*) FROM songs) AS songs,
--   (SELECT COUNT(*) FROM collection) AS collections;

-- -- created another or add row in genres. I had description spelled wrong so it took a fgew extra steps.
-- INSERT INTO genres (genre_name, description)
-- VALUES
-- ('Rockabilly', 'merged in the early-to-mid 1950s in the American South, blending country music ("hillbilly") with rhythm and blues, blues, boogie-woogie, and western swing');

-- SELECT *
-- FROM genres;

-- -- JOIN the artist that created the song grouped by artist in alphebetical order
-- SELECT
--   artists.artist_name,
--   albums.album_title,
--   albums.release_year
-- FROM artists
-- INNER JOIN albums
-- ON artists.artist_id = albums.artist_id
-- ORDER BY artists.artist_name;

-- -- COUNT the total amount of albums from each artist that I have purchased
-- SELECT
--   artists.artist_name,
--   COUNT(albums.album_id) AS total_albums
-- FROM artists
-- INNER JOIN albums
-- ON artists.artist_id = albums.artist_id
-- GROUP BY artists.artist_name
-- ORDER BY total_albums DESC;

-- Albums that were released before 1980
-- SELECT
--   album_title,
--   release_year,
--   label_name
-- FROM albums
-- WHERE release_year < 1980
-- ORDER BY release_year;


