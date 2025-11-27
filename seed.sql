-- =====================================
-- Profils
-- =====================================
insert into profiles (id, full_name, phone, role, region) values
('b5f7da6b-fe1f-4f9d-bd32-57202126ba7d', 'Producer One', '+22890000001', 'producer', 'Lomé'),
('9fe6b605-7e47-42d8-b548-b7c4943e8937', 'Producer Two', '+22890000002', 'producer', 'Sokodé'),
('e04c9148-3695-440a-80a0-1090d48cce8a', 'Producer Three', '+22890000003', 'producer', 'Kara'),
('20a46a87-dd68-4556-bf34-a100ec379318', 'Buyer One', '+22891000001', 'buyer', 'Lomé'),
('6b2a1f3b-60f3-48aa-9b32-5cf39bba7162', 'Buyer Two', '+22891000002', 'buyer', 'Sokodé'),
('6d2a3cd6-0cd8-4a75-99d6-7ac46c2d7a06', 'Buyer Three', '+22891000003', 'buyer', 'Kara');

-- =====================================
-- Produits
-- =====================================
insert into products (producer_id, name, description, price, unit, stock, region, image_url) values
('b5f7da6b-fe1f-4f9d-bd32-57202126ba7d', 'Tomate', 'Tomate locale fraîche', 200, 'kg', 100, 'Lomé', 'https://example.com/tomate.png'),
('b5f7da6b-fe1f-4f9d-bd32-57202126ba7d', 'Oignon', 'Oignon rouge local', 250, 'kg', 50, 'Lomé', 'https://example.com/oignon.png'),
('9fe6b605-7e47-42d8-b548-b7c4943e8937', 'Maïs', 'Maïs bio', 150, 'kg', 200, 'Sokodé', 'https://example.com/mais.png'),
('9fe6b605-7e47-42d8-b548-b7c4943e8937', 'Manioc', 'Manioc frais', 100, 'kg', 150, 'Sokodé', 'https://example.com/manioc.png'),
('e04c9148-3695-440a-80a0-1090d48cce8a', 'Piment', 'Piment rouge', 300, 'kg', 50, 'Kara', 'https://example.com/piment.png');
