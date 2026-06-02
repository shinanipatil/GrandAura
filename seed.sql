USE dinecraft;

-- Admin user: run `npm run seed` in backend after schema import

INSERT INTO categories (name, slug, description, sort_order) VALUES
('Starters', 'starters', 'Exquisite appetizers to begin your culinary journey', 1),
('Main Course', 'main-course', 'Signature mains crafted by our master chefs', 2),
('Desserts', 'desserts', 'Indulgent sweet finales', 3),
('Beverages', 'beverages', 'Premium wines, cocktails & refreshments', 4);

INSERT INTO dishes (category_id, name, slug, description, price, is_featured, is_available) VALUES
(1, 'Truffle Arancini', 'truffle-arancini', 'Crispy risotto balls with black truffle and parmesan', 499.00, TRUE, TRUE),
(1, 'Lobster Bisque', 'lobster-bisque', 'Velvety soup with fresh Maine lobster and cognac cream', 649.00, TRUE, TRUE),
(2, 'Wagyu Ribeye', 'wagyu-ribeye', 'A5 Japanese wagyu with herb butter and seasonal vegetables', 2499.00, TRUE, TRUE),
(2, 'Pan-Seared Salmon', 'pan-seared-salmon', 'Atlantic salmon with lemon beurre blanc and asparagus', 1199.00, FALSE, TRUE),
(3, 'Chocolate Soufflé', 'chocolate-souffle', 'Warm dark chocolate soufflé with vanilla bean ice cream', 449.00, TRUE, TRUE),
(4, 'Signature Old Fashioned', 'signature-old-fashioned', 'Bourbon, bitters, orange peel - house special', 399.00, FALSE, TRUE);

INSERT INTO tables (table_number, capacity, status, location) VALUES
('T1', 2, 'available', 'Window'),
('T2', 4, 'available', 'Main Hall'),
('T3', 4, 'available', 'Main Hall'),
('T4', 6, 'available', 'Private'),
('T5', 8, 'available', 'Banquet'),
('T6', 2, 'available', 'Terrace');

INSERT INTO services (name, slug, category, description, pricing_info) VALUES
('Lunch Buffet', 'lunch-buffet', 'buffet', 'Elegant midday spread with international and Indian cuisines', 'From ₹899 per person'),
('Dinner Buffet', 'dinner-buffet', 'buffet', 'Premium evening buffet with live counters', 'From ₹1299 per person'),
('Weekend Special Buffet', 'weekend-buffet', 'buffet', 'Extended weekend menu with seafood and desserts', 'From ₹1499 per person'),
('Wedding Reception', 'wedding-reception', 'wedding', 'Complete wedding reception arrangements with decoration', 'Custom packages from ₹5,00,000'),
('Engagement Ceremony', 'engagement-ceremony', 'engagement', 'Private hall booking with themed decoration', 'From ₹2,50,000'),
('Birthday Party Package', 'birthday-party', 'birthday', 'Birthday packages with cake and entertainment', 'From ₹75,000'),
('Corporate Events', 'corporate-events', 'corporate', 'Business meetings, conferences, and team lunches', 'From ₹50,000'),
('Outdoor Catering', 'outdoor-catering', 'catering', 'Full-service outdoor catering for any occasion', 'Custom pricing');

INSERT INTO reviews (name, rating, comment, is_featured, is_approved) VALUES
('Priya Sharma', 5, 'An unforgettable dining experience. The wagyu was perfection!', TRUE, TRUE),
('Rajesh Kumar', 5, 'Best wedding venue in the city. Impeccable service and food.', TRUE, TRUE),
('Anita Desai', 5, 'The ambiance rivals five-star hotels. Highly recommended.', TRUE, TRUE);
