
CREATE TABLE users (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    email TEXT NOT NULL UNIQUE,
    password TEXT NOT NULL,
    nickname TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME
);


INSERT INTO users (email, password, nickname) VALUES
('alice@example.com', 'hashed_pass_1', 'Alice'),
('bob@example.com', 'hashed_pass_2', 'Bobby'),
('carol@example.com', 'hashed_pass_3', 'Carol');


CREATE TABLE travels (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    duration REAL NOT NULL CHECK (duration >= 0),  -- czas trwania w godzinach
    distance REAL NOT NULL CHECK (distance >= 0), -- dystans w km
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX idx_travels_user_id ON travels(user_id);


INSERT INTO travels (user_id, duration, distance) VALUES
(1, 2.5, 15.2),
(2, 1.0, 5.7),
(1, 3.2, 22.4);


CREATE TABLE locations (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    travel_id INTEGER NOT NULL,
    area TEXT NOT NULL,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    FOREIGN KEY (travel_id) REFERENCES travels(id) ON DELETE CASCADE
);

CREATE INDEX idx_locations_travel_id ON locations(travel_id);


INSERT INTO locations (travel_id, area) VALUES
(1, 'Warsaw'),
(1, 'Krakow'),
(2, 'Gdansk');


CREATE TABLE achievements (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    user_id INTEGER NOT NULL,
    total_time REAL NOT NULL CHECK (total_time >= 0),     -- całkowity czas gry
    total_distance REAL NOT NULL CHECK (total_distance >= 0), -- całkowity dystans
    world_rank INTEGER CHECK (world_rank > 0),            -- miejsce na świecie
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    deleted_at DATETIME,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

CREATE INDEX idx_achievements_user_id ON achievements(user_id);


INSERT INTO achievements (user_id, total_time, total_distance, world_rank) VALUES
(1, 50.5, 320.8, 120),
(2, 10.0, 45.2, 980),
(3, 75.2, 540.3, 85);
