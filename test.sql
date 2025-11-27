-- =====================================
-- Orders test
-- =====================================
insert into orders (buyer_id, status, total_amount) values
('20a46a87-dd68-4556-bf34-a100ec379318', 'pending', 400),
('6b2a1f3b-60f3-48aa-9b32-5cf39bba7162', 'confirmed', 550);

-- =====================================
-- Order_items test
-- =====================================
insert into order_items (order_id, product_id, quantity, unit_price) values
(1, 1, 2, 200),  -- Buyer1 commande 2 kg de Tomate
(1, 3, 1, 300),  -- Buyer1 commande 1 kg de Piment
(2, 2, 2, 150),  -- Buyer2 commande 2 kg de Maïs
(2, 3, 1, 300);  -- Buyer2 commande 1 kg de Piment
