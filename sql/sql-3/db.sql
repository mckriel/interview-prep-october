-- Practice Question 2: Design a database schema for a blog system with the following requirements:

-- TABLES:
-- Users can create posts and comments
-- Posts can have tags (many-to-many relationship)
-- Users can follow other users
-- Track post views and likes

CREATE TABLE user (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(300) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_follow (
    follower_id INT,
    following_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (follower_id, following_id),
    FOREIGN KEY (follower_id) REFERENCES user(user_id) ON DELETE CASCADE,
    FOREIGN KEY (following_id) REFERENCES user(user_id) ON DELETE CASCADE,
    CONSTRAINT no_self_follow CHECK (follower_id != following_id)
);

CREATE TABLE post (
    post_id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200),
    content TEXT,
    view_count INT DEFAULT 0,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES user(user_id)
);

CREATE TABLE comment (
    comment_id INT PRIMARY KEY AUTO_INCREMENT,
    comment TEXT,
    post_id INT,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (post_id) REFERENCES post(post_id),
    FOREIGN KEY (user_id) REFERENCES user(user_id)
);

CREATE TABLE tag (
    tag_id INT PRIMARY KEY AUTO_INCREMENT,
    tag VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE post_tag (
    post_id INT,
    tag_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (post_id, tag_id),
    FOREIGN KEY (post_id) REFERENCES post(post_id),
    FOREIGN KEY (tag_id) REFERENCES tag(tag_id)
);

CREATE TABLE post_like (
    post_id INT,
    user_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (post_id, user_id),
    FOREIGN KEY (post_id) REFERENCES post(post_id),
    FOREIGN KEY (user_id) REFERENCES user(user_id)
);

INSERT INTO user (username, email, created_at) VALUES
('alice', 'alice@email.com', '2024-01-15 10:00:00'),
('bob', 'bob@email.com', '2024-02-01 10:00:00'),
('charlie', 'charlie@email.com', '2024-03-01 10:00:00'),
('diana', 'diana@email.com', '2024-04-01 10:00:00'),
('eve', 'eve@email.com', '2024-05-01 10:00:00'),
('frank', 'frank@email.com', '2024-06-01 10:00:00');

INSERT INTO user_follow (follower_id, following_id, created_at) VALUES
(1, 2, '2024-01-20 10:00:00'),
(1, 3, '2024-01-25 10:00:00'),
(2, 3, '2024-02-10 10:00:00'),
(4, 2, '2024-04-15 10:00:00'),
(5, 1, '2024-05-15 10:00:00');

INSERT INTO tag (tag, created_at) VALUES
('technology', '2024-01-01 10:00:00'),
('lifestyle', '2024-01-01 10:00:00'),
('travel', '2024-01-01 10:00:00'),
('food', '2024-01-01 10:00:00'),
('programming', '2024-01-01 10:00:00');

INSERT INTO post (title, content, view_count, user_id, created_at) VALUES
('Bob Tech Post', 'Latest tech trends', 150, 2, '2024-10-01 10:00:00'),
('Bob Lifestyle', 'Living your best life', 89, 2, '2024-09-15 10:00:00'),
('Charlie Travel Guide', 'Best places to visit', 200, 3, '2024-09-20 10:00:00'),
('Charlie Food Review', 'Amazing restaurant', 75, 3, '2024-09-25 10:00:00'),
('Alice Programming Tips', 'How to code better', 120, 1, '2024-08-01 10:00:00'),
('Diana Old Post', 'Something from the past', 45, 4, '2024-07-15 10:00:00'),
('Eve Recent Post', 'Fresh content', 30, 5, '2024-09-30 10:00:00');

INSERT INTO post_tag (post_id, tag_id, created_at) VALUES
(1, 1, '2024-10-01 10:00:00'),
(1, 5, '2024-10-01 10:00:00'),
(2, 2, '2024-09-15 10:00:00'),
(3, 3, '2024-09-20 10:00:00'),
(4, 4, '2024-09-25 10:00:00'),
(5, 5, '2024-08-01 10:00:00'),
(6, 2, '2024-07-15 10:00:00'),
(7, 1, '2024-09-30 10:00:00');

INSERT INTO comment (comment, post_id, user_id, created_at) VALUES
('Great insights!', 1, 1, '2024-10-02 11:00:00'),
('Very helpful', 1, 4, '2024-10-01 15:00:00'),
('Love this!', 1, 5, '2024-09-28 09:30:00'),
('Interesting perspective', 2, 3, '2024-09-20 14:00:00'),
('Amazing photos!', 3, 1, '2024-09-22 16:45:00'),
('Want to visit too!', 3, 2, '2024-09-15 12:20:00'),
('Delicious looking!', 4, 5, '2024-09-26 18:10:00'),
('Good tips', 5, 2, '2024-08-15 13:45:00'),
('Thanks for sharing', 6, 1, '2024-08-01 10:30:00'),
('Recent comment from Diana', 1, 4, '2024-10-05 08:15:00'),
('Frank commenting', 2, 6, '2024-10-03 19:22:00'),
('Diana again', 7, 4, '2024-09-05 11:50:00');

INSERT INTO post_like (post_id, user_id, created_at) VALUES
(1, 1, '2024-10-01 11:00:00'),
(1, 3, '2024-10-01 12:00:00'),
(1, 4, '2024-10-01 13:00:00'),
(1, 5, '2024-10-01 14:00:00'),
(3, 1, '2024-09-20 11:00:00'),
(3, 2, '2024-09-20 12:00:00'),
(3, 5, '2024-09-20 13:00:00'),
(2, 1, '2024-09-15 11:00:00'),
(2, 3, '2024-09-15 12:00:00'),
(4, 2, '2024-09-25 11:00:00'),
(4, 5, '2024-09-25 12:00:00'),
(5, 2, '2024-08-01 11:00:00'),
(7, 1, '2024-09-30 11:00:00');

-- QUERIES:
-- Find the most popular posts (by likes) from users that a specific user follows
SELECT p.post_id, p.title, p.user_id, u.username, COUNT(pl.post_id) as like_count
FROM post p
JOIN user u ON p.user_id = u.user_id
JOIN user_follow uf ON p.user_id = uf.following_id
LEFT JOIN post_like pl ON p.post_id = pl.post_id
WHERE uf.follower_id = 1
GROUP BY p.post_id, p.title, p.user_id, u.username
ORDER BY like_count DESC;

-- Get all posts with their tag names and comment counts
SELECT p.post_id, p.title, COUNT(pl.post_id) AS like_count, GROUP_CONCAT(t.tag SEPARATOR ', ') AS tags
FROM post p
JOIN post_like pl ON p.post_id = pl.post_id
JOIN post_tag pt ON p.post_id = pt.post_id
JOIN tag t ON pt.tag_id = t.tag_id
GROUP BY p.post_id, p.title
ORDER BY p.post_id;

-- Find users who haven't posted anything in the last 30 days but are still active (commented recently)

-- [x] havent posted in the last 30 days
-- [x] have commented in the last 30 days
-- select username, comment_count

SELECT u.username, COUNT(p.post_id) as posts, COUNT(c.comment_id) as comments
FROM user u
JOIN comment c ON c.user_id = u.user_id
LEFT JOIN post p ON u.user_id = p.user_id AND p.created_at > DATE_SUB(CURDATE(), INTERVAL 1 MONTH)
WHERE c.created_at >= DATE_SUB(CURDATE(), INTERVAL 1 MONTH) 
GROUP BY u.user_id, u.username
HAVING posts = 0;
