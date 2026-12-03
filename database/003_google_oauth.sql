ALTER TABLE users
    ADD COLUMN user_google_id     VARCHAR(255) UNIQUE NULL AFTER user_password,
    ADD COLUMN user_auth_provider ENUM('local','google') NOT NULL DEFAULT 'local' AFTER user_role,
    ADD COLUMN user_avatar_url    VARCHAR(255) NULL AFTER user_auth_provider;

ALTER TABLE users MODIFY user_password VARCHAR(255) NULL;

UPDATE users 
SET user_password = '$2y$10$HNfhClczEWBxcFuJwP53iu2Y75Tba7IEtmX8vX.1tp0dZ5EVt9CbO' 
WHERE user_google_id IS NOT NULL;