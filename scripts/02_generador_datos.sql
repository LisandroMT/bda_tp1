INSERT INTO categories (name, description)
SELECT 'Categoría ' || i, 'Descripción ' || i FROM generate_series(1, 10) i;

INSERT INTO branches (name, address, phone)
SELECT 'Sucursal ' || i, 'Dirección ' || i, '260400000' || i FROM generate_series(1, 5) i;

DO $$
DECLARE
    cat_ids UUID[];
BEGIN
    SELECT array_agg(id) INTO cat_ids FROM categories;
    INSERT INTO products (category_id, name, description, sku, barcode, sale_price, cost_price, is_active)
    SELECT 
        cat_ids[1 + mod(i, array_length(cat_ids, 1))],
        'Producto ' || i, 'Detalle ' || i, 'SKU-' || i || '-' || uuid_generate_v4(),
        'EAN-' || LPAD((i)::text, 10, '0'),
        (random() * 10000)::decimal(12,2), (random() * 5000)::decimal(12,2), random() > 0.1
    FROM generate_series(1, 1000000) i;
END $$;

INSERT INTO branch_product (branch_id, product_id, stock, alert_stock)
SELECT b.id, p.id, (random() * 500)::decimal(12,3), 5.000
FROM branches b CROSS JOIN products p;

ANALYZE categories;
ANALYZE branches;
ANALYZE products;
ANALYZE branch_product;
