-- Practice Question 2: Design a database schema for a blog system with the following requirements:

-- Users can create posts and comments
-- Posts can have tags (many-to-many relationship)
-- Users can follow other users
-- Track post views and likes
-- Then write queries to:

-- Find the most popular posts (by likes) from users that a specific user follows
-- Get all posts with their tag names and comment counts
-- Find users who haven't posted anything in the last 30 days but are still active (commented recently)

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
    view_count INT DFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
);