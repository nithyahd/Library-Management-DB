USE librarydb;

-- Insert authors
INSERT INTO authors (name, bio) VALUES
('J.K. Rowling', 'Author of Harry Potter series'),
('George Orwell', 'Author of 1984 and Animal Farm'),
('Agatha Christie', 'Mystery novelist');

-- Insert books
INSERT INTO books (title, author_id, isbn, published_year, available_copies) VALUES
('Harry Potter and the Sorcerer''s Stone', 1, '9780439708180', 1997, 5),
('1984', 2, '9780451524935', 1949, 3),
('Murder on the Orient Express', 3, '9780062073501', 1934, 4);

-- Insert members
INSERT INTO members (name, email, phone) VALUES
('Alice Johnson', 'alice@example.com', '1234567890'),
('Bob Smith', 'bob@example.com', '9876543210');

INSERT INTO loans (book_id, member_id, loan_date, return_date) VALUES
(1, 1, '2025-09-01', NULL),   -- Alice borrowed Harry Potter (not yet returned)
(2, 2, '2025-08-28', '2025-09-02'); -- Bob borrowed 1984 and returned it

INSERT INTO reservations (book_id, member_id, reservation_date) VALUES
(3, 1, '2025-09-03'),   -- Alice reserved "Murder on the Orient Express"
(1, 2, '2025-09-03');   -- Bob reserved "Harry Potter"

INSERT INTO fines (member_id, amount, paid) VALUES
(1, 50.00, FALSE),   -- Alice has an unpaid fine
(2, 20.00, TRUE);    -- Bob paid his fine
