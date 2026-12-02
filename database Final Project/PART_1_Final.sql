

CREATE TABLE genres (
  genre_name VARCHAR(50) PRIMARY KEY,
  description TEXT
);

CREATE TABLE album_types (
  album_type VARCHAR(50) PRIMARY KEY,
  description TEXT
);

CREATE TABLE record_label (
  label_name VARCHAR(100) PRIMARY KEY,
  description TEXT
);

CREATE TABLE formats (
  format_id INTEGER PRIMARY KEY,
  format_name VARCHAR(50),
  description TEXT
);



CREATE TABLE artists (
  artist_id INTEGER PRIMARY KEY, 
  artist_name VARCHAR(150) NOT NULL, -- not null requires every artist to have a name
  genre_name VARCHAR(50) REFERENCES genres(genre_name),
  country VARCHAR(100),
  year_started INTEGER  
);

CREATE TABLE albums (
  album_id INTEGER PRIMARY KEY,
  artist_id INTEGER REFERENCES artists(artist_id),
  album_title VARCHAR(150) NOT NULL,
  release_year INTEGER,
  label_name VARCHAR(150) REFERENCES record_label(label_name),
  best_song_id INTEGER,
  album_type VARCHAR(50) REFERENCES album_types(album_type)
);

CREATE TABLE songs (
  best_song_id INTEGER PRIMARY KEY,
  album_id INTEGER REFERENCES albums(album_id),
  song_title VARCHAR(150) NOT NULL
);

CREATE TABLE collection (
  collections_id INTEGER PRIMARY KEY,
  album_id INTEGER REFERENCES albums(album_id),
  format_id INTEGER REFERENCES formats(format_id),
  purchase_date DATE,
  purchase_price NUMERIC(10,2)
);


SELECT * 
FROM albums
ORDER BY album_id;


SELECT *
FROM album_types;

SELECT *
FROM albums;

SELECT *
FROM artists;

SELECT * 
FROM collection;

SELECT * 
FROM formats;

SELECT *
FROM genres;

SELECT *
FROM record_label;

SELECT *
FROM SONGS;

-- run after importing tables
-- ALTER TABLE albums
-- ADD CONSTRAINT fk_best_song
-- FOREIGN KEY (best_song_id)
-- REFERENCES songs(best_song_id);

