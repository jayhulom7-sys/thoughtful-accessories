insert into public.products (
  id, name_en, name_pt, category, model_number, compatible_models,
  image_url, regular_price, sale_price, sort_order, active
)
values
  ('case-rixus-bookcase-samsung', 'Rixus Bookcase Samsung Galaxy A41, A32 5G, S21 Ultra', 'Capa Rixus Bookcase para Samsung Galaxy A41, A32 5G e S21 Ultra', 'cases', '', array['Samsung Galaxy A41', 'Samsung Galaxy A32 5G', 'Samsung Galaxy S21 Ultra'], null, null, null, 1, true),
  ('case-rixus-classic03-magsafe', 'Rixus Classic 03 Case MagSafe iPhone 13, iPhone 12 Pro Max', 'Capa Rixus Classic 03 com MagSafe para iPhone 13 e iPhone 12 Pro Max', 'cases', '', array['iPhone 13', 'iPhone 12 Pro Max'], null, null, null, 2, true),
  ('case-90000812889', 'Rixus Aero Neon Shield Case MagSafe iPhone 16 Pro', 'Capa Rixus Aero Neon Shield com MagSafe para iPhone 16 Pro', 'cases', '', array['iPhone 16 Pro'], null, null, null, 3, true),
  ('case-90000812886', 'Rixus Aero Ribbed Shield Case MagSafe iPhone 16 Pro', 'Capa Rixus Aero Ribbed Shield com MagSafe para iPhone 16 Pro', 'cases', '', array['iPhone 16 Pro'], null, null, null, 4, true),
  ('charger-samsung-usbc-45w', 'Samsung USB-C Charger 45W', 'Carregador USB-C Samsung 45 W', 'chargers', '', '{}', null, null, null, 5, true),
  ('wireless-rxwc02', 'Rixus RXWC02 Magnetic Wireless Charger', 'Carregador sem fios magnético Rixus RXWC02', 'chargers', '', '{}', null, null, null, 6, true),
  ('car-charger-rxcc01', 'Rixus RXCC01 Car Charger 60W', 'Carregador de carro Rixus RXCC01 60 W', 'chargers', '', '{}', null, null, null, 7, true),
  ('charger-apple-usbc-30w', 'Apple 30W USB-C Adaptor', 'Adaptador USB-C Apple 30 W', 'chargers', '', '{}', null, null, null, 8, true),
  ('cable-us70001m', 'USB-C to USB-C Cable 100cm 60W Woven White', 'Cabo USB-C para USB-C entrançado branco 60 W — 100 cm', 'cables', '', '{}', null, null, null, 9, true),
  ('cable-usbc-woven-white-200cm', 'USB-C to USB-C Cable 200cm 60W Woven White', 'Cabo USB-C para USB-C entrançado branco 60 W — 200 cm', 'cables', '', '{}', null, null, null, 10, true),
  ('screen-90000812833', 'Rixus Clear HD Tempered Glass iPhone 16 Pro', 'Película de vidro temperado Rixus Clear HD para iPhone 16 Pro', 'screen-protectors', '', array['iPhone 16 Pro'], null, null, null, 11, true),
  ('screen-privacy-iphone-13-14', 'Privacy Screen Protector iPhone 13/14', 'Película de privacidade para iPhone 13/14', 'screen-protectors', '', array['iPhone 13', 'iPhone 14'], null, null, null, 12, true),
  ('power-bank-rxpj01', 'Rixus RXPJ01 PowerSnap', 'Rixus RXPJ01 PowerSnap', 'power-banks', '', '{}', null, null, null, 13, true),
  ('power-bank-rxpb28-5000mah', 'Rixus RXPB28 Power Bank 5000 mAh', 'Power bank Rixus RXPB28 5000 mAh', 'power-banks', '', '{}', null, null, null, 14, true),
  ('earbuds-rxbh63c', 'Rixus RXBH63C Earbuds Beige', 'Auriculares Rixus RXBH63C bege', 'earbuds', '', '{}', null, null, null, 15, true),
  ('speaker-canyon-bsp7', 'Canyon Speaker BSP-7 Black', 'Coluna Canyon BSP-7 preta', 'earbuds', '', '{}', null, null, null, 16, true)
on conflict (id) do update set
  name_en = excluded.name_en,
  name_pt = excluded.name_pt,
  category = excluded.category,
  model_number = excluded.model_number,
  compatible_models = excluded.compatible_models,
  image_url = excluded.image_url,
  regular_price = excluded.regular_price,
  sale_price = excluded.sale_price,
  sort_order = excluded.sort_order;
