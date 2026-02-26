-- social.sql

CREATE DATABASE IF NOT EXISTS pet_platform;
USE pet_platform;

CREATE TABLE messages (
    message_id INT PRIMARY KEY AUTO_INCREMENT,
    sender_id INT NOT NULL,
    receiver_id INT NOT NULL,
    parent_id INT,
    content TEXT NOT NULL,
    sent_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (sender_id) REFERENCES users(user_id),
    FOREIGN KEY (receiver_id) REFERENCES users(user_id),
    FOREIGN KEY (parent_id) REFERENCES messages(message_id)
);

START TRANSACTION;

INSERT INTO messages (message_id, sender_id, receiver_id, parent_id, content, sent_at) VALUES
(1, 1, 2, NULL, 'Hi Erik! Do you want to go for a dog walk tomorrow?', '2025-01-15 10:30:00'),
(2, 2, 1, 1,    'Absolutely! 10 AM by the park?', '2025-01-15 11:00:00'),
(3, 1, 2, 2,    'Perfect, see you there!', '2025-01-15 11:15:00'),
(4, 3, 5, NULL, 'Hi Sara! What food do you give your rabbit?', '2025-01-18 09:00:00'),
(5, 5, 3, 4,    'Hay and pellets from PetFood, works great!', '2025-01-18 09:45:00'),
(6, 4, 5, NULL, 'Hey! Do you have tips for good aquarium accessories?', '2025-02-01 14:00:00');

COMMIT;

